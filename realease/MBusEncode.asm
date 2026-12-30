;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnU1Org+0,32
	.bits	0,16			; _bEnU1Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnZ2Org+0,32
	.bits	0,16			; _bEnZ2Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnZ1Org+0,32
	.bits	0,16			; _bEnZ1Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnXOrg+0,32
	.bits	0,16			; _bEnXOrg @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnYOrg+0,32
	.bits	0,16			; _bEnYOrg @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnU3Org+0,32
	.bits	0,16			; _bEnU3Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnU2Org+0,32
	.bits	0,16			; _bEnU2Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnZ3Org+0,32
	.bits	0,16			; _bEnZ3Org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_MotorsFlags+0,32
	.bits	0,16			; _MotorsFlags @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_b485Ini+0,32
	.bits	0,16			; _b485Ini @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_b485Busy+0,32
	.bits	0,16			; _b485Busy @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_U3OrgEncoder+0,32
	.bits	0,32			; _U3OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_yfactor+0,32
	.xfloat	$strtod("0x1p+0")		; _yfactor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_z1factor+0,32
	.xfloat	$strtod("0x1p+0")		; _z1factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_xfactor+0,32
	.xfloat	$strtod("0x1p+0")		; _xfactor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_z2factor+0,32
	.xfloat	$strtod("0x1p+0")		; _z2factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_XOrgEncoder+0,32
	.bits	0,32			; _XOrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_z3factor+0,32
	.xfloat	$strtod("0x1p+0")		; _z3factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_u2factor+0,32
	.xfloat	$strtod("0x1p+0")		; _u2factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_u1factor+0,32
	.xfloat	$strtod("0x1p+0")		; _u1factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_u3factor+0,32
	.xfloat	$strtod("0x1p+0")		; _u3factor @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_U2OrgEncoder+0,32
	.bits	0,32			; _U2OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Z3OrgEncoder+0,32
	.bits	0,32			; _Z3OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Z2OrgEncoder+0,32
	.bits	0,32			; _Z2OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Z1OrgEncoder+0,32
	.bits	0,32			; _Z1OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_U1OrgEncoder+0,32
	.bits	0,32			; _U1OrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_YOrgEncoder+0,32
	.bits	0,32			; _YOrgEncoder @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_CmdDataAddr+0,32
	.bits	49,16			; _CmdDataAddr._SlaveMBAddr @ 0
	.bits	3,16			; _CmdDataAddr._cmd @ 16
	.bits	2000,16			; _CmdDataAddr._dataAddr @ 32
	.space	16
	.bits	0,32			; _CmdDataAddr._value @ 64
	.bits	0,32			; _CmdDataAddr._RevDataAddr @ 96
$C$IR_1:	.set	8

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_2,16
	.field  	_SVstates+0,32
	.bits	-1,16			; _SVstates[0] @ 0
	.bits	-1,16			; _SVstates[1] @ 16
	.bits	-1,16			; _SVstates[2] @ 32
	.bits	-1,16			; _SVstates[3] @ 48
	.bits	-1,16			; _SVstates[4] @ 64
	.bits	-1,16			; _SVstates[5] @ 80
	.bits	-1,16			; _SVstates[6] @ 96
	.bits	-1,16			; _SVstates[7] @ 112
	.bits	-1,16			; _SVstates[8] @ 128
	.bits	-1,16			; _SVstates[9] @ 144
	.bits	-1,16			; _SVstates[10] @ 160
	.bits	-1,16			; _SVstates[11] @ 176
	.bits	-1,16			; _SVstates[12] @ 192
	.bits	-1,16			; _SVstates[13] @ 208
	.bits	-1,16			; _SVstates[14] @ 224
	.bits	-1,16			; _SVstates[15] @ 240
$C$IR_2:	.set	16

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_3,16
	.field  	_GPRS_version+0,32
	.bits	0,16			; _GPRS_version[0] @ 0
	.bits	0,16			; _GPRS_version[1] @ 16
	.bits	0,16			; _GPRS_version[2] @ 32
	.bits	0,16			; _GPRS_version[3] @ 48
	.bits	0,16			; _GPRS_version[4] @ 64
	.bits	0,16			; _GPRS_version[5] @ 80
	.bits	0,16			; _GPRS_version[6] @ 96
	.bits	0,16			; _GPRS_version[7] @ 112
	.bits	0,16			; _GPRS_version[8] @ 128
	.bits	0,16			; _GPRS_version[9] @ 144
	.bits	0,16			; _GPRS_version[10] @ 160
	.bits	0,16			; _GPRS_version[11] @ 176
	.bits	0,16			; _GPRS_version[12] @ 192
	.bits	14,16			; _GPRS_version[13] @ 208
	.bits	15,16			; _GPRS_version[14] @ 224
	.bits	0,16			; _GPRS_version[15] @ 240
$C$IR_3:	.set	16

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_4,16
	.field  	_PLCVerStr+0,32
	.bits	48,16			; _PLCVerStr[0] @ 0
	.bits	48,16			; _PLCVerStr[1] @ 16
	.bits	48,16			; _PLCVerStr[2] @ 32
	.bits	48,16			; _PLCVerStr[3] @ 48
	.bits	48,16			; _PLCVerStr[4] @ 64
	.bits	48,16			; _PLCVerStr[5] @ 80
	.bits	48,16			; _PLCVerStr[6] @ 96
	.bits	48,16			; _PLCVerStr[7] @ 112
	.bits	48,16			; _PLCVerStr[8] @ 128
	.bits	48,16			; _PLCVerStr[9] @ 144
	.bits	48,16			; _PLCVerStr[10] @ 160
	.bits	48,16			; _PLCVerStr[11] @ 176
	.bits	48,16			; _PLCVerStr[12] @ 192
	.bits	48,16			; _PLCVerStr[13] @ 208
	.bits	48,16			; _PLCVerStr[14] @ 224
	.bits	48,16			; _PLCVerStr[15] @ 240
	.bits	48,16			; _PLCVerStr[16] @ 256
$C$IR_4:	.set	17


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("EnableScicRxTx")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_EnableScicRxTx")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("FlagRepDisp")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_FlagRepDisp")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$2


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("scic_fifo_init")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_scic_fifo_init")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
	.dwendtag $C$DW$4


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("ClrLastErr")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_ClrLastErr")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
	.dwendtag $C$DW$5

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("ctrbit")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_ctrbit")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("IniScicComMode")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_IniScicComMode")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$7


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("ssprintf")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$120)

$C$DW$11	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$9


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$116)

	.dwendtag $C$DW$12


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("OSTimeDly")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_OSTimeDly")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$123)

	.dwendtag $C$DW$14


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("SendDatasToSCIA_2")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$10)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$120)

	.dwendtag $C$DW$16


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("MBerrShow")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_MBerrShow")
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$120)

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$20)

	.dwendtag $C$DW$21

	.global	_bEnU1Org
_bEnU1Org:	.usect	".ebss",1,1,0
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("bEnU1Org")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_bEnU1Org")
	.dwattr $C$DW$24, DW_AT_location[DW_OP_addr _bEnU1Org]
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$24, DW_AT_external

	.global	_bEnZ2Org
_bEnZ2Org:	.usect	".ebss",1,1,0
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("bEnZ2Org")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_bEnZ2Org")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_addr _bEnZ2Org]
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_external

	.global	_bEnZ1Org
_bEnZ1Org:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("bEnZ1Org")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_bEnZ1Org")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _bEnZ1Org]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_external

	.global	_bEnXOrg
_bEnXOrg:	.usect	".ebss",1,1,0
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("bEnXOrg")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_bEnXOrg")
	.dwattr $C$DW$27, DW_AT_location[DW_OP_addr _bEnXOrg]
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$27, DW_AT_external

	.global	_bEnYOrg
_bEnYOrg:	.usect	".ebss",1,1,0
$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("bEnYOrg")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_bEnYOrg")
	.dwattr $C$DW$28, DW_AT_location[DW_OP_addr _bEnYOrg]
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$28, DW_AT_external

$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("bEnSV485Com")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_bEnSV485Com")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external

$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("selectIO")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_selectIO")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external

	.global	_bEnU3Org
_bEnU3Org:	.usect	".ebss",1,1,0
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("bEnU3Org")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_bEnU3Org")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_addr _bEnU3Org]
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_external

	.global	_bEnU2Org
_bEnU2Org:	.usect	".ebss",1,1,0
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("bEnU2Org")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_bEnU2Org")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_addr _bEnU2Org]
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_external

	.global	_bEnZ3Org
_bEnZ3Org:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("bEnZ3Org")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_bEnZ3Org")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _bEnZ3Org]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$33, DW_AT_external

	.global	_MotorsFlags
_MotorsFlags:	.usect	".ebss",1,1,0
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("MotorsFlags")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_MotorsFlags")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_addr _MotorsFlags]
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$34, DW_AT_external

	.global	_b485Ini
_b485Ini:	.usect	".ebss",1,1,0
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("b485Ini")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_b485Ini")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_addr _b485Ini]
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$35, DW_AT_external

	.global	_b485Busy
_b485Busy:	.usect	".ebss",1,1,0
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("b485Busy")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_b485Busy")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_addr _b485Busy]
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$36, DW_AT_external

$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("bManualPannel")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_bManualPannel")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("xMBFetchCHARtoINT")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_xMBFetchCHARtoINT")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$22)

	.dwendtag $C$DW$39


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("xMBFetch4BytesData")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_xMBFetch4BytesData")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$22)

	.dwendtag $C$DW$41


$C$DW$43	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$43, DW_AT_name("eMBRTUSend")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_eMBRTUSend")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$43, DW_AT_declaration
	.dwattr $C$DW$43, DW_AT_external
$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$30)

$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$32)

$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$30)

$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$31)

$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$31)

	.dwendtag $C$DW$43


$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("GetLastErr")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_GetLastErr")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external
	.dwendtag $C$DW$49


$C$DW$50	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$50, DW_AT_name("sprintf")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_sprintf")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$50, DW_AT_declaration
	.dwattr $C$DW$50, DW_AT_external
$C$DW$51	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$141)

$C$DW$52	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$120)

$C$DW$53	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$50


$C$DW$54	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$54, DW_AT_name("eMBInit")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_eMBInit")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$54, DW_AT_declaration
	.dwattr $C$DW$54, DW_AT_external
$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$55)

$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$30)

$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$30)

$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$56)

$C$DW$59	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$58)

	.dwendtag $C$DW$54


$C$DW$60	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$60, DW_AT_name("IsThereHead")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_IsThereHead")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_declaration
	.dwattr $C$DW$60, DW_AT_external
	.dwendtag $C$DW$60


$C$DW$61	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$61, DW_AT_name("GetSocketheadModel")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_GetSocketheadModel")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external
$C$DW$62	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$61

	.global	_U3OrgEncoder
_U3OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("U3OrgEncoder")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_U3OrgEncoder")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_addr _U3OrgEncoder]
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$63, DW_AT_external

	.global	_yfactor
_yfactor:	.usect	".ebss",2,1,1
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("yfactor")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_yfactor")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_addr _yfactor]
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$64, DW_AT_external

	.global	_z1factor
_z1factor:	.usect	".ebss",2,1,1
$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("z1factor")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_z1factor")
	.dwattr $C$DW$65, DW_AT_location[DW_OP_addr _z1factor]
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$65, DW_AT_external


$C$DW$66	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$66, DW_AT_name("FtoINT")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_FtoINT")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$66, DW_AT_declaration
	.dwattr $C$DW$66, DW_AT_external
$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$158)

	.dwendtag $C$DW$66

	.global	_xfactor
_xfactor:	.usect	".ebss",2,1,1
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("xfactor")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_xfactor")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_addr _xfactor]
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$68, DW_AT_external

	.global	_z2factor
_z2factor:	.usect	".ebss",2,1,1
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("z2factor")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_z2factor")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_addr _z2factor]
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$69, DW_AT_external

	.global	_XOrgEncoder
_XOrgEncoder:	.usect	".ebss",2,1,1
$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("XOrgEncoder")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_XOrgEncoder")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_addr _XOrgEncoder]
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$70, DW_AT_external

	.global	_z3factor
_z3factor:	.usect	".ebss",2,1,1
$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("z3factor")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_z3factor")
	.dwattr $C$DW$71, DW_AT_location[DW_OP_addr _z3factor]
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$71, DW_AT_external

	.global	_u2factor
_u2factor:	.usect	".ebss",2,1,1
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("u2factor")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_u2factor")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_addr _u2factor]
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$72, DW_AT_external

	.global	_u1factor
_u1factor:	.usect	".ebss",2,1,1
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("u1factor")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_u1factor")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_addr _u1factor]
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$73, DW_AT_external

	.global	_u3factor
_u3factor:	.usect	".ebss",2,1,1
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("u3factor")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_u3factor")
	.dwattr $C$DW$74, DW_AT_location[DW_OP_addr _u3factor]
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$74, DW_AT_external

	.global	_U2OrgEncoder
_U2OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("U2OrgEncoder")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_U2OrgEncoder")
	.dwattr $C$DW$75, DW_AT_location[DW_OP_addr _U2OrgEncoder]
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$75, DW_AT_external

	.global	_Z3OrgEncoder
_Z3OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("Z3OrgEncoder")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_Z3OrgEncoder")
	.dwattr $C$DW$76, DW_AT_location[DW_OP_addr _Z3OrgEncoder]
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$76, DW_AT_external

	.global	_Z2OrgEncoder
_Z2OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("Z2OrgEncoder")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_Z2OrgEncoder")
	.dwattr $C$DW$77, DW_AT_location[DW_OP_addr _Z2OrgEncoder]
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$77, DW_AT_external

	.global	_Z1OrgEncoder
_Z1OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("Z1OrgEncoder")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_Z1OrgEncoder")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_addr _Z1OrgEncoder]
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$78, DW_AT_external

	.global	_U1OrgEncoder
_U1OrgEncoder:	.usect	".ebss",2,1,1
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("U1OrgEncoder")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_U1OrgEncoder")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_addr _U1OrgEncoder]
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$79, DW_AT_external

	.global	_YOrgEncoder
_YOrgEncoder:	.usect	".ebss",2,1,1
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("YOrgEncoder")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_YOrgEncoder")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_addr _YOrgEncoder]
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$80, DW_AT_external

$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("xFuncHandlers")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_xFuncHandlers")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$81, DW_AT_declaration
	.dwattr $C$DW$81, DW_AT_external

	.global	_CmdDataAddr
_CmdDataAddr:	.usect	".ebss",8,1,1
$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("CmdDataAddr")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_CmdDataAddr")
	.dwattr $C$DW$82, DW_AT_location[DW_OP_addr _CmdDataAddr]
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$82, DW_AT_external

	.global	_SVstates
_SVstates:	.usect	".ebss",16,1,0
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("SVstates")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_SVstates")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_addr _SVstates]
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$167)
	.dwattr $C$DW$83, DW_AT_external

	.global	_GPRS_version
_GPRS_version:	.usect	".ebss",16,1,0
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("GPRS_version")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_GPRS_version")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_addr _GPRS_version]
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$196)
	.dwattr $C$DW$84, DW_AT_external

	.global	_PLCVerStr
_PLCVerStr:	.usect	".ebss",17,1,0
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("PLCVerStr")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_PLCVerStr")
	.dwattr $C$DW$85, DW_AT_location[DW_OP_addr _PLCVerStr]
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$85, DW_AT_external

$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("SpecialPara")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_SpecialPara")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$86, DW_AT_declaration
	.dwattr $C$DW$86, DW_AT_external

	.global	_SendFrame
_SendFrame:	.usect	"MODBUSRAMBLOCK",300,1,0
$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("SendFrame")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_SendFrame")
	.dwattr $C$DW$87, DW_AT_location[DW_OP_addr _SendFrame]
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$137)
	.dwattr $C$DW$87, DW_AT_external

$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("m_Para")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_m_Para")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$88, DW_AT_declaration
	.dwattr $C$DW$88, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/MBusEncode.if F:/iECHO_LASER_cut/realease/MBusEncode.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\073802 
	.sect	".text"
	.clink
	.global	_InitialSCICToCom

$C$DW$89	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$89, DW_AT_name("InitialSCICToCom")
	.dwattr $C$DW$89, DW_AT_low_pc(_InitialSCICToCom)
	.dwattr $C$DW$89, DW_AT_high_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_InitialSCICToCom")
	.dwattr $C$DW$89, DW_AT_external
	.dwattr $C$DW$89, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$89, DW_AT_TI_begin_line(0x40)
	.dwattr $C$DW$89, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$89, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 65,column 1,is_stmt,address _InitialSCICToCom,isa 0

	.dwfde $C$DW$CIE, _InitialSCICToCom
;----------------------------------------------------------------------
;  64 | void InitialSCICToCom() // scic 手操器初始化                     
;  66 | CPU_SR_ALLOC();                                                        
;  68 | eMBErrorCode    eStatus = MB_ENOERR;                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitialSCICToCom             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_InitialSCICToCom:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _cpu_sr
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("cpu_sr")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg6]

;* AR1   assigned to _eStatus
$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("eStatus")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_eStatus")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 69,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  69 | IniScicComMode(IS485COMMOD);        // 初始化 接收数据 处理 �
;     | �数                                                                   
;----------------------------------------------------------------------
        MOVB      XAR0,#200             ; [CPU_] |69| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |69| 
        AND       AL,*+XAR4[AR0],#0x000f ; [CPU_] |69| 
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_name("_IniScicComMode")
	.dwattr $C$DW$92, DW_AT_TI_call

        LCR       #_IniScicComMode      ; [CPU_] |69| 
        ; call occurs [#_IniScicComMode] ; [] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 70,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  70 | if(IS485COMMOD) // 485 设                      bManualPannel ; //     
;  72 |         bManualPannel = 0 ;  // 设为 485 通信                      
;  73 |         do{                                                            
;  74 |                 eStatus = eMBInit(MB_RTU,m_Para.ExpandPara[202],3,38400
;     | ,MB_PAR_NONE ); // 485 地址                                          
;  75 |                 if(eStatus == MB_ENOERR)                               
;  77 |                         EnableScicRxTx();       // 开启              
;  78 |                 }else{                                                 
;  79 |                         ESTOP0;                                        
;  80 |                         FlagRepDisp(FUNCCALLERROR); // ExpandPara[202]
;     | 设置错误, 该机型 无 Modbus 功能 , 直到按取消键         
;  82 |         }while(eStatus != MB_ENOERR); // 设置不成功 则不退出  
;  83 |         b485Ini = 1;    // 设置成功                                
;  85 | else    // 手操器                                                   
;----------------------------------------------------------------------
        MOVB      XAR0,#200             ; [CPU_] |70| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |70| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |70| 
        ANDB      AL,#0x0f              ; [CPU_] |70| 
        B         $C$L1,NEQ             ; [CPU_] |70| 
        ; branchcc occurs ; [] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 87,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  87 | bManualPannel = 1;      // 设 为 手操器 通信                    
;----------------------------------------------------------------------
        MOVW      DP,#_bManualPannel    ; [CPU_U] 
        MOVB      @_bManualPannel,#1,UNC ; [CPU_] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 88,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  88 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$93, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |88| 
        ; call occurs [#_CPU_SR_Save] ; [] |88| 
        MOVZ      AR1,AL                ; [CPU_] |88| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 89,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | scic_fifo_init();       //初始化                                    
;----------------------------------------------------------------------
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_name("_scic_fifo_init")
	.dwattr $C$DW$94, DW_AT_TI_call

        LCR       #_scic_fifo_init      ; [CPU_] |89| 
        ; call occurs [#_scic_fifo_init] ; [] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 90,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  90 | EnableScicRxTx();       // 开启                                      
;----------------------------------------------------------------------
$C$DW$95	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$95, DW_AT_low_pc(0x00)
	.dwattr $C$DW$95, DW_AT_name("_EnableScicRxTx")
	.dwattr $C$DW$95, DW_AT_TI_call

        LCR       #_EnableScicRxTx      ; [CPU_] |90| 
        ; call occurs [#_EnableScicRxTx] ; [] |90| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 91,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |91| 
$C$DW$96	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$96, DW_AT_low_pc(0x00)
	.dwattr $C$DW$96, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$96, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |91| 
        ; call occurs [#_CPU_SR_Restore] ; [] |91| 
        B         $C$L5,UNC             ; [CPU_] |91| 
        ; branch occurs ; [] |91| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 72,column 3,is_stmt,isa 0
        MOVW      DP,#_bManualPannel    ; [CPU_U] 
        MOV       @_bManualPannel,#0    ; [CPU_] |72| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 74,column 4,is_stmt,isa 0
        MOVB      *-SP[1],#3,UNC        ; [CPU_] |74| 
        MOVL      XAR6,#38400           ; [CPU_U] |74| 
        MOVB      XAR0,#202             ; [CPU_] |74| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |74| 
        MOV       *-SP[2],#0            ; [CPU_] |74| 
        MOVL      ACC,XAR6              ; [CPU_] |74| 
        MOVZ      AR5,*+XAR4[AR0]       ; [CPU_] |74| 
        MOVB      XAR4,#0               ; [CPU_] |74| 
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_name("_eMBInit")
	.dwattr $C$DW$97, DW_AT_TI_call

        LCR       #_eMBInit             ; [CPU_] |74| 
        ; call occurs [#_eMBInit] ; [] |74| 
        MOVZ      AR1,AL                ; [CPU_] |74| 
        CMPB      AL,#0                 ; [CPU_] |74| 
        B         $C$L3,NEQ             ; [CPU_] |74| 
        ; branchcc occurs ; [] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 77,column 5,is_stmt,isa 0
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_EnableScicRxTx")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_EnableScicRxTx      ; [CPU_] |77| 
        ; call occurs [#_EnableScicRxTx] ; [] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 78,column 4,is_stmt,isa 0
        B         $C$L4,UNC             ; [CPU_] |78| 
        ; branch occurs ; [] |78| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 79,column 5,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 80,column 5,is_stmt,isa 0
        MOVB      AL,#38                ; [CPU_] |80| 
        SPM       #0                    ; [CPU_] 
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_FlagRepDisp")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_FlagRepDisp         ; [CPU_] |80| 
        ; call occurs [#_FlagRepDisp] ; [] |80| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 82,column 10,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L2,NEQ             ; [CPU_] |82| 
        ; branchcc occurs ; [] |82| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 83,column 3,is_stmt,isa 0
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOVB      @_b485Ini,#1,UNC      ; [CPU_] |83| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 93,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$89, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$89, DW_AT_TI_end_line(0x5d)
	.dwattr $C$DW$89, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$89

	.sect	".text"
	.clink
	.global	_eMBrwDevice

$C$DW$101	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$101, DW_AT_name("eMBrwDevice")
	.dwattr $C$DW$101, DW_AT_low_pc(_eMBrwDevice)
	.dwattr $C$DW$101, DW_AT_high_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_eMBrwDevice")
	.dwattr $C$DW$101, DW_AT_external
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$101, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$101, DW_AT_TI_begin_line(0x75)
	.dwattr $C$DW$101, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$101, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 118,column 1,is_stmt,address _eMBrwDevice,isa 0

	.dwfde $C$DW$CIE, _eMBrwDevice
$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_name("mcAddr")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg0]

$C$DW$103	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$103, DW_AT_name("cmd")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg1]

$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_name("dataAddr")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_breg20 -19]

$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("CntOrConent")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_CntOrConent")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_breg20 -20]

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_name("pval")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg12]

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("bRead")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_breg20 -21]

$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("recStr")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_recStr")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 117 | eMBErrorCode eMBrwDevice(UCHAR mcAddr,UCHAR cmd,USHORT dataAddr,USHORT
;     | CntOrConent,long **pval,int bRead,int *recStr)   // 读/写 485        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBrwDevice                  FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  7 Auto,  8 SOE     *
;***************************************************************

_eMBrwDevice:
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
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -18
$C$DW$109	.dwtag  DW_TAG_variable
	.dwattr $C$DW$109, DW_AT_name("mcAddr")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_breg20 -2]

$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("cmd")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_breg20 -3]

;* AR2   assigned to _dataAddr
$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("dataAddr")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _CntOrConent
$C$DW$112	.dwtag  DW_TAG_variable
	.dwattr $C$DW$112, DW_AT_name("CntOrConent")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_CntOrConent")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg10]

;* AR4   assigned to _pval
$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("pval")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg12]

$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("bRead")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -4]

$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("recStr")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_recStr")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_breg20 -8]

;* AR1   assigned to _i
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("i")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _errCode1
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("errCode1")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_errCode1")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg0]

$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("errCode")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_breg20 -5]

;* AR4   assigned to _pStr
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("pStr")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _RecLen
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("RecLen")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_RecLen")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 119 | int i;                                                                 
; 120 | //U32 DelayTime;                                                       
;----------------------------------------------------------------------
        MOV32     R4H,XAR4              ; [CPU_] |118| 
        MOVZ      AR7,*-SP[21]          ; [CPU_] |118| 
        MOVZ      AR3,*-SP[20]          ; [CPU_] |118| 
        MOVZ      AR2,*-SP[19]          ; [CPU_] |118| 
        MOV       *-SP[3],AH            ; [CPU_] |118| 
        MOV       *-SP[2],AL            ; [CPU_] |118| 
        MOVL      *-SP[8],XAR5          ; [CPU_] |118| 
        MOV       *-SP[4],AR7           ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 121,column 31,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | eMBErrorCode errCode1,errCode=MB_ENOERR;                               
; 122 | CPU_SR_ALLOC();                                                        
; 125 | //--------等 空闲 并加锁 ------------                            
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 126,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | while(b485Busy)  // 有其它 线程 调用 则等待                  
;----------------------------------------------------------------------
        MOVW      DP,#_b485Busy         ; [CPU_U] 
        MOV       AL,@_b485Busy         ; [CPU_] |126| 
        B         $C$L7,EQ              ; [CPU_] |126| 
        ; branchcc occurs ; [] |126| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 128,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | OSTimeDly(5);   // 等 10ms                                            
;----------------------------------------------------------------------
        MOVB      ACC,#5                ; [CPU_] |128| 
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_name("_OSTimeDly")
	.dwattr $C$DW$121, DW_AT_TI_call

        LCR       #_OSTimeDly           ; [CPU_] |128| 
        ; call occurs [#_OSTimeDly] ; [] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 126,column 2,is_stmt,isa 0
        MOVW      DP,#_b485Busy         ; [CPU_U] 
        MOV       AL,@_b485Busy         ; [CPU_] |126| 
        B         $C$L6,NEQ             ; [CPU_] |126| 
        ; branchcc occurs ; [] |126| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 130,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | DisableInterrupt;       //OSSchedLock(); // 锁锁定 切换           
;----------------------------------------------------------------------
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$122, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |130| 
        ; call occurs [#_CPU_SR_Save] ; [] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 131,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | b485Busy = 1;   // 防止 其它 线程 调用                         
;----------------------------------------------------------------------
        MOVW      DP,#_b485Busy         ; [CPU_U] 
        MOVB      @_b485Busy,#1,UNC     ; [CPU_] |131| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 132,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | EnableInterrupt;        //OSSchedUnlock();                             
; 134 | //----- 初始 化时, xFuncHandlers.pcmdaddr 已指向 CmdDataAddr----
;     | 全局变量 ，注: 接收的字符串在 xFuncHandlers.pcmdaddr->RevD
;     | ataAddr中-----                                                        
;----------------------------------------------------------------------
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |132| 
        ; call occurs [#_CPU_SR_Restore] ; [] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | xFuncHandlers.pcmdAddr->SlaveMBAddr = mcAddr;                          
;----------------------------------------------------------------------
        MOVW      DP,#_xFuncHandlers+2  ; [CPU_U] 
        MOVL      XAR4,@_xFuncHandlers+2 ; [CPU_] |135| 
        MOV       AL,*-SP[2]            ; [CPU_] |135| 
        MOV       *+XAR4[0],AL          ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 136,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | xFuncHandlers.pcmdAddr->cmd             = cmd;                         
;----------------------------------------------------------------------
        MOVL      XAR4,@_xFuncHandlers+2 ; [CPU_] |136| 
        MOV       AL,*-SP[3]            ; [CPU_] |136| 
        MOV       *+XAR4[1],AL          ; [CPU_] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 137,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | xFuncHandlers.pcmdAddr->dataAddr        = dataAddr;  // 文件时为  �
;     | ��号                                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,@_xFuncHandlers+2 ; [CPU_] |137| 
        MOV       *+XAR4[2],AR2         ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | xFuncHandlers.pcmdAddr->value           = **pval;    // 发送数据   
;----------------------------------------------------------------------
        MOV32     XAR4,R4H              ; [CPU_] 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |138| 
        MOVL      XAR5,@_xFuncHandlers+2 ; [CPU_] |138| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |138| 
        MOVL      *+XAR5[4],ACC         ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 139,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | if(bRead)       xFuncHandlers.pxHandler = xMBFetch4BytesData; // 设置
;     |  接收 处理函数                                                   
; 140 | else            xFuncHandlers.pxHandler = 0;                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] 
        B         $C$L8,EQ              ; [CPU_] |139| 
        ; branchcc occurs ; [] |139| 
        MOVL      XAR4,#_xMBFetch4BytesData ; [CPU_U] |139| 
        B         $C$L9,UNC             ; [CPU_] |139| 
        ; branch occurs ; [] |139| 
$C$L8:    
        MOVB      XAR4,#0               ; [CPU_] |139| 
$C$L9:    
        MOVL      @_xFuncHandlers,XAR4  ; [CPU_] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 141,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | if(cmd == 0x14 )        {                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] 
        CMPB      AL,#20                ; [CPU_] |141| 
        B         $C$L10,NEQ            ; [CPU_] |141| 
        ; branchcc occurs ; [] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 142,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | xFuncHandlers.pxHandler = xMBFetchCHARtoINT;    // 读写文件纪录
;     | 采用  该函数。                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_xMBFetchCHARtoINT ; [CPU_U] |142| 
        MOVL      @_xFuncHandlers,XAR4  ; [CPU_] |142| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | if(recStr && bRead)     xFuncHandlers.pxHandler = 0; // 有            
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] 
        B         $C$L11,EQ             ; [CPU_] |144| 
        ; branchcc occurs ; [] |144| 
        MOV       AL,*-SP[4]            ; [CPU_] 
        B         $C$L11,EQ             ; [CPU_] |144| 
        ; branchcc occurs ; [] |144| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 144,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | //------ 发送 -------------                                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |144| 
        MOVL      @_xFuncHandlers,ACC   ; [CPU_] |144| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 146,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | for(i=0;i<3;i++) // 3次                                               
; 148 |         // 发送，--SendFrame 帧地址，CntOrConent 个数或 （�
;     | �）内容。--接收的字符串在 xFuncHandlers.pcmdaddr->RevDataAdd
;     | r中----                                                               
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |146| 
        MOV       AL,AR1                ; [CPU_] |146| 
        CMPB      AL,#3                 ; [CPU_] |146| 
        B         $C$L14,GEQ            ; [CPU_] |146| 
        ; branchcc occurs ; [] |146| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 149,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | errCode = eMBRTUSend(mcAddr ,SendFrame,cmd,dataAddr, CntOrConent );  //
;     | 发送, 接收的字符串在 xFuncHandlers.pcmdaddr->RevDataAddr中-�
;     | � 发送数据 ，最多等 160ms 接收回应。,接收数据 在     
; 151 | if(errCode == MB_ENOERR) // 发送 无错                              
;----------------------------------------------------------------------
        MOV       *-SP[1],AR3           ; [CPU_] |149| 
        MOVL      XAR4,#_SendFrame      ; [CPU_U] |149| 
        MOVZ      AR5,AR2               ; [CPU_] |149| 
        MOV       AL,*-SP[2]            ; [CPU_] |149| 
        MOV       AH,*-SP[3]            ; [CPU_] |149| 
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_name("_eMBRTUSend")
	.dwattr $C$DW$124, DW_AT_TI_call

        LCR       #_eMBRTUSend          ; [CPU_] |149| 
        ; call occurs [#_eMBRTUSend] ; [] |149| 
        MOV       *-SP[5],AL            ; [CPU_] |149| 
        CMPB      AL,#0                 ; [CPU_] |149| 
        B         $C$L13,NEQ            ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 153,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | errCode1 = GetLastErr();        // 取出  接收 错码               
; 154 | if(errCode1 == MB_ENOERR) break;        // 无错 则 退出           
;----------------------------------------------------------------------
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_GetLastErr")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_GetLastErr          ; [CPU_] |153| 
        ; call occurs [#_GetLastErr] ; [] |153| 
        CMPB      AL,#0                 ; [CPU_] |153| 
        B         $C$L14,EQ             ; [CPU_] |153| 
        ; branchcc occurs ; [] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 155,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | MBerrShow("\n Rev:",errCode1);  // 显示 出错码                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |155| 
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_name("_MBerrShow")
	.dwattr $C$DW$126, DW_AT_TI_call

        LCR       #_MBerrShow           ; [CPU_] |155| 
        ; call occurs [#_MBerrShow] ; [] |155| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 157,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | MBerrShow("\n Send:",errCode);  // 显示 出错码                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |157| 
        MOV       AL,*-SP[5]            ; [CPU_] |157| 
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_MBerrShow")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_MBerrShow           ; [CPU_] |157| 
        ; call occurs [#_MBerrShow] ; [] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 158,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | ClrLastErr();                                                          
; 160 | //------- 取字符串 --------------                                  
;----------------------------------------------------------------------
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_ClrLastErr")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_ClrLastErr          ; [CPU_] |158| 
        ; call occurs [#_ClrLastErr] ; [] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 146,column 14,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |146| 
        MOV       AL,AR1                ; [CPU_] |146| 
        CMPB      AL,#3                 ; [CPU_] |146| 
        B         $C$L12,LT             ; [CPU_] |146| 
        ; branchcc occurs ; [] |146| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 161,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | if(recStr && bRead) {                                                  
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] 
        B         $C$L19,EQ             ; [CPU_] |161| 
        ; branchcc occurs ; [] |161| 
        MOV       AL,*-SP[4]            ; [CPU_] 
        B         $C$L19,EQ             ; [CPU_] |161| 
        ; branchcc occurs ; [] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 162,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | if(errCode == MB_ENOERR ){                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] 
        B         $C$L18,NEQ            ; [CPU_] |162| 
        ; branchcc occurs ; [] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 163,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | UCHAR *pStr = xFuncHandlers.pcmdAddr->RevDataAddr;                     
;----------------------------------------------------------------------
        MOVW      DP,#_xFuncHandlers+2  ; [CPU_U] 
        MOVL      XAR4,@_xFuncHandlers+2 ; [CPU_] |163| 
        MOVL      XAR4,*+XAR4[6]        ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 164,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | UCHAR RecLen = pStr[1]; // 取数据长度                             
;----------------------------------------------------------------------
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 165,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | if(RecLen < CntOrConent*2 )     ESTOP0;                                
;----------------------------------------------------------------------
        MOV       ACC,AR3 << #1         ; [CPU_] |165| 
        CMP       AL,AR6                ; [CPU_] |165| 
        B         $C$L15,LOS            ; [CPU_] |165| 
        ; branchcc occurs ; [] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 165,column 32,is_stmt,isa 0
 ESTOP0
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 166,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | pStr += 2;      // 指向 字符串                                    
;----------------------------------------------------------------------
        ADDB      XAR4,#2               ; [CPU_] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 167,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | for(i=0; i< RecLen; i++){                                              
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |167| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L17,UNC            ; [CPU_] |167| 
        ; branch occurs ; [] |167| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 168,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | recStr[i] = pStr[i];                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |168| 
        ADD       ACC,AR1               ; [CPU_] |168| 
        MOVL      XAR7,ACC              ; [CPU_] |168| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |168| 
        ADD       ACC,AR1               ; [CPU_] |168| 
        MOVL      XAR5,ACC              ; [CPU_] |168| 
        MOV       AL,*XAR7              ; [CPU_] |168| 
        MOV       *+XAR5[0],AL          ; [CPU_] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 167,column 24,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |167| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 167,column 13,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        CMP       AL,AR1                ; [CPU_] |167| 
        B         $C$L16,HI             ; [CPU_] |167| 
        ; branchcc occurs ; [] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 170,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | recStr[i] = 0;                                                         
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR1               ; [CPU_] |170| 
        MOVL      XAR4,ACC              ; [CPU_] |170| 
        MOV       *+XAR4[0],#0          ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 171,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | }else{                                                                 
;----------------------------------------------------------------------
        B         $C$L19,UNC            ; [CPU_] |171| 
        ; branch occurs ; [] |171| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 172,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | recStr[0] = 0;                                                         
; 175 | //---- 取数 解锁 ---------                                         
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[8]          ; [CPU_] 
        MOV       *+XAR4[0],#0          ; [CPU_] |172| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 176,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | *pval = &xFuncHandlers.pcmdAddr->value;                                
;----------------------------------------------------------------------
        MOV32     XAR4,R4H              ; [CPU_] |176| 
        MOVB      ACC,#4                ; [CPU_] |176| 
        MOVW      DP,#_xFuncHandlers+2  ; [CPU_U] 
        ADDL      ACC,@_xFuncHandlers+2 ; [CPU_] |176| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 177,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | DisableInterrupt;       //      OSSchedLock(); // 锁锁定 切换     
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$129, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |177| 
        ; call occurs [#_CPU_SR_Save] ; [] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | b485Busy = 0;   // 开启 其它 线程 调用                         
;----------------------------------------------------------------------
        MOVW      DP,#_b485Busy         ; [CPU_U] 
        MOV       @_b485Busy,#0         ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 179,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | EnableInterrupt;        //OSSchedUnlock();                             
;----------------------------------------------------------------------
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$130, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |179| 
        ; call occurs [#_CPU_SR_Restore] ; [] |179| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | return errCode;                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 181,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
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
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$101, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$101, DW_AT_TI_end_line(0xb5)
	.dwattr $C$DW$101, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$101

	.sect	".text"
	.clink
	.global	_eMBReadRecoder

$C$DW$132	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$132, DW_AT_name("eMBReadRecoder")
	.dwattr $C$DW$132, DW_AT_low_pc(_eMBReadRecoder)
	.dwattr $C$DW$132, DW_AT_high_pc(0x00)
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_eMBReadRecoder")
	.dwattr $C$DW$132, DW_AT_external
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$132, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$132, DW_AT_TI_begin_line(0xb9)
	.dwattr $C$DW$132, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$132, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 186,column 1,is_stmt,address _eMBReadRecoder,isa 0

	.dwfde $C$DW$CIE, _eMBReadRecoder
$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_name("mcAddr")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg0]

$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_name("recoderno")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg1]

$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 185 | eMBErrorCode eMBReadRecoder(UCHAR mcAddr,USHORT recoderno,int cnt_bytes
;     | )        // *pval 指向 所取数据地址. 读 485 的 编码器值  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadRecoder               FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_eMBReadRecoder:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR7   assigned to _recoderno
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("recoderno")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg18]

;* AR4   assigned to _cnt_bytes
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg12]

$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("value")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -6]

$C$DW$139	.dwtag  DW_TAG_variable
	.dwattr $C$DW$139, DW_AT_name("valx")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 187 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 188,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | long value = 0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |188| 
        MOVL      *-SP[6],XAR6          ; [CPU_] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 189,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | long *valx =&value;                                                    
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |189| 
        SUBB      XAR5,#6               ; [CPU_U] |189| 
        MOVZ      AR6,AR5               ; [CPU_] |189| 
        MOVL      *-SP[8],XAR6          ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | errorCode = eMBrwDevice(mcAddr,0x14,recoderno,cnt_bytes,&valx,READMODE,
;     | 0); // RecoderData 发送 用 。此处无用，只点位位           
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |190| 
        MOVB      AH,#20                ; [CPU_] |190| 
        MOVB      XAR5,#0               ; [CPU_] |190| 
        MOV       *-SP[1],AR7           ; [CPU_] |190| 
        SUBB      XAR6,#8               ; [CPU_U] |190| 
        MOV       *-SP[2],AR4           ; [CPU_] |190| 
        MOVZ      AR4,AR6               ; [CPU_] |190| 
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |190| 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_eMBrwDevice")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_eMBrwDevice         ; [CPU_] |190| 
        ; call occurs [#_eMBrwDevice] ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 192,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$132, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$132, DW_AT_TI_end_line(0xc0)
	.dwattr $C$DW$132, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$132

	.sect	".text"
	.clink
	.global	_eMBReadStr

$C$DW$142	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$142, DW_AT_name("eMBReadStr")
	.dwattr $C$DW$142, DW_AT_low_pc(_eMBReadStr)
	.dwattr $C$DW$142, DW_AT_high_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_eMBReadStr")
	.dwattr $C$DW$142, DW_AT_external
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$142, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$142, DW_AT_TI_begin_line(0xc1)
	.dwattr $C$DW$142, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$142, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 194,column 1,is_stmt,address _eMBReadStr,isa 0

	.dwfde $C$DW$CIE, _eMBReadStr
$C$DW$143	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$143, DW_AT_name("mcAddr")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg0]

$C$DW$144	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$144, DW_AT_name("strAddr")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_strAddr")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg1]

$C$DW$145	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$145, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg14]

$C$DW$146	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$146, DW_AT_name("pstr")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 193 | eMBErrorCode eMBReadStr(UCHAR mcAddr,USHORT strAddr,int cnt_bytes,int *
;     | pstr)    // *pval 指向 所取数据地址. 读 485 的 编码器值  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadStr                   FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_eMBReadStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR7   assigned to _strAddr
$C$DW$147	.dwtag  DW_TAG_variable
	.dwattr $C$DW$147, DW_AT_name("strAddr")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_strAddr")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _cnt_bytes
$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg14]

;* AR4   assigned to _pstr
$C$DW$149	.dwtag  DW_TAG_variable
	.dwattr $C$DW$149, DW_AT_name("pstr")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg12]

$C$DW$150	.dwtag  DW_TAG_variable
	.dwattr $C$DW$150, DW_AT_name("value")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_breg20 -6]

$C$DW$151	.dwtag  DW_TAG_variable
	.dwattr $C$DW$151, DW_AT_name("valx")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$151, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 195 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |194| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 196,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | long value = 0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |196| 
        MOVL      *-SP[6],XAR6          ; [CPU_] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 197,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | long *valx =&value;                                                    
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |197| 
        SUBB      XAR6,#6               ; [CPU_U] |197| 
        MOVZ      AR6,AR6               ; [CPU_] |197| 
        MOVL      *-SP[8],XAR6          ; [CPU_] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 198,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 198 | errorCode = eMBrwDevice(mcAddr,0x03,strAddr,cnt_bytes,&valx,READMODE,ps
;     | tr); // RecoderData 发送 用 。此处无用，只点位位          
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |198| 
        MOVB      AH,#3                 ; [CPU_] |198| 
        MOV       *-SP[1],AR7           ; [CPU_] |198| 
        SUBB      XAR6,#8               ; [CPU_U] |198| 
        MOV       *-SP[2],AR5           ; [CPU_] |198| 
        MOVL      XAR5,XAR4             ; [CPU_] |198| 
        MOVZ      AR4,AR6               ; [CPU_] |198| 
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |198| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_eMBrwDevice")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_eMBrwDevice         ; [CPU_] |198| 
        ; call occurs [#_eMBrwDevice] ; [] |198| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 199,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 200,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$142, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$142, DW_AT_TI_end_line(0xc8)
	.dwattr $C$DW$142, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$142

	.sect	".text"
	.clink
	.global	_eMBWriteRecoder

$C$DW$154	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$154, DW_AT_name("eMBWriteRecoder")
	.dwattr $C$DW$154, DW_AT_low_pc(_eMBWriteRecoder)
	.dwattr $C$DW$154, DW_AT_high_pc(0x00)
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_eMBWriteRecoder")
	.dwattr $C$DW$154, DW_AT_external
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$154, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$154, DW_AT_TI_begin_line(0xcb)
	.dwattr $C$DW$154, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$154, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 204,column 1,is_stmt,address _eMBWriteRecoder,isa 0

	.dwfde $C$DW$CIE, _eMBWriteRecoder
$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_name("mcAddr")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg0]

$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_name("recoderno")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg1]

$C$DW$157	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$157, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 203 | eMBErrorCode eMBWriteRecoder(UCHAR mcAddr,USHORT recoderno,int cnt_byte
;     | s)       // *pval 指向 所取数据地址. 读 485 的 编码器值  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBWriteRecoder              FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_eMBWriteRecoder:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR7   assigned to _recoderno
$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("recoderno")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg18]

;* AR4   assigned to _cnt_bytes
$C$DW$159	.dwtag  DW_TAG_variable
	.dwattr $C$DW$159, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg12]

$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("value")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_breg20 -6]

$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("valx")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 205 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 206,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 206 | long value = 0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |206| 
        MOVL      *-SP[6],XAR6          ; [CPU_] |206| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 207,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | long *valx =&value;                                                    
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |207| 
        SUBB      XAR5,#6               ; [CPU_U] |207| 
        MOVZ      AR6,AR5               ; [CPU_] |207| 
        MOVL      *-SP[8],XAR6          ; [CPU_] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 208,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | errorCode = eMBrwDevice(mcAddr,0x15,recoderno,cnt_bytes,&valx,WRITEMODE
;     | ,0); // RecoderData 发送 用 。此处无用，只点位位          
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |208| 
        MOVB      AH,#21                ; [CPU_] |208| 
        MOVB      XAR5,#0               ; [CPU_] |208| 
        MOV       *-SP[1],AR7           ; [CPU_] |208| 
        SUBB      XAR6,#8               ; [CPU_U] |208| 
        MOV       *-SP[2],AR4           ; [CPU_] |208| 
        MOVZ      AR4,AR6               ; [CPU_] |208| 
        MOV       *-SP[3],#0            ; [CPU_] |208| 
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_eMBrwDevice")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_eMBrwDevice         ; [CPU_] |208| 
        ; call occurs [#_eMBrwDevice] ; [] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 209,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 210,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$154, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$154, DW_AT_TI_end_line(0xd2)
	.dwattr $C$DW$154, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$154

	.sect	".text"
	.clink
	.global	_eMBReadByCMD

$C$DW$164	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$164, DW_AT_name("eMBReadByCMD")
	.dwattr $C$DW$164, DW_AT_low_pc(_eMBReadByCMD)
	.dwattr $C$DW$164, DW_AT_high_pc(0x00)
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_eMBReadByCMD")
	.dwattr $C$DW$164, DW_AT_external
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$164, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$164, DW_AT_TI_begin_line(0xd5)
	.dwattr $C$DW$164, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$164, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 214,column 1,is_stmt,address _eMBReadByCMD,isa 0

	.dwfde $C$DW$CIE, _eMBReadByCMD
$C$DW$165	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$165, DW_AT_name("mcAddr")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg0]

$C$DW$166	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$166, DW_AT_name("dataAddr")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg1]

$C$DW$167	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$167, DW_AT_name("pval")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg12]

$C$DW$168	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$168, DW_AT_name("cmd")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg14]

$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_breg20 -13]

;----------------------------------------------------------------------
; 213 | eMBErrorCode eMBReadByCMD(UCHAR mcAddr,USHORT dataAddr,long *pval,int c
;     | md,int cnt_bytes)        // *pval 指向 所取数据地址. 读 485 �
;     | � 编码器值                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadByCMD                 FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  5 Auto,  2 SOE     *
;***************************************************************

_eMBReadByCMD:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR6   assigned to _dataAddr
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("dataAddr")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _pval
$C$DW$171	.dwtag  DW_TAG_variable
	.dwattr $C$DW$171, DW_AT_name("pval")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg6]

;* AH    assigned to _cmd
$C$DW$172	.dwtag  DW_TAG_variable
	.dwattr $C$DW$172, DW_AT_name("cmd")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$172, DW_AT_location[DW_OP_reg1]

;* AR7   assigned to _cnt_bytes
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("cnt_bytes")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_cnt_bytes")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_reg18]

;* AL    assigned to _errorCode
$C$DW$174	.dwtag  DW_TAG_variable
	.dwattr $C$DW$174, DW_AT_name("errorCode")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg0]

$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("value")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_breg20 -6]

$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("valx")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 215 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |214| 
        MOVZ      AR6,AH                ; [CPU_] |214| 
        MOV       AH,AR5                ; [CPU_] |214| 
        MOVZ      AR7,*-SP[13]          ; [CPU_] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 216,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | long value = *pval;                                                    
;----------------------------------------------------------------------
        MOVL      P,*+XAR1[0]           ; [CPU_] |216| 
        MOVL      *-SP[6],P             ; [CPU_] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 217,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | long *valx =&value;                                                    
; 218 | //long *valx=0L;                                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |217| 
        MOV       PH,#0                 ; [CPU_] |217| 
        SUBB      XAR4,#6               ; [CPU_U] |217| 
        MOV       PL,AR4                ; [CPU_] |217| 
        MOVL      *-SP[8],P             ; [CPU_] |217| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 219,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | errorCode = eMBrwDevice(mcAddr,cmd,dataAddr,cnt_bytes,&valx,READMODE,0)
;     | ; // RecoderData 此处无用, 纯粹占位用                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |219| 
        MOVB      XAR5,#0               ; [CPU_] |219| 
        SUBB      XAR4,#8               ; [CPU_U] |219| 
        MOV       *-SP[1],AR6           ; [CPU_] |219| 
        MOVZ      AR4,AR4               ; [CPU_] |219| 
        MOV       *-SP[2],AR7           ; [CPU_] |219| 
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |219| 
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_eMBrwDevice")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_eMBrwDevice         ; [CPU_] |219| 
        ; call occurs [#_eMBrwDevice] ; [] |219| 
        CMPB      AL,#0                 ; [CPU_] |219| 
        B         $C$L20,NEQ            ; [CPU_] |219| 
        ; branchcc occurs ; [] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 220,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | if(errorCode == MB_ENOERR) *pval = *valx;                              
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[8]          ; [CPU_] |220| 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |220| 
        MOVL      *+XAR1[0],XAR6        ; [CPU_] |220| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 221,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 222,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$164, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$164, DW_AT_TI_end_line(0xde)
	.dwattr $C$DW$164, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$164

	.sect	".text"
	.clink
	.global	_eMBReadBytes

$C$DW$179	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$179, DW_AT_name("eMBReadBytes")
	.dwattr $C$DW$179, DW_AT_low_pc(_eMBReadBytes)
	.dwattr $C$DW$179, DW_AT_high_pc(0x00)
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_eMBReadBytes")
	.dwattr $C$DW$179, DW_AT_external
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$179, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$179, DW_AT_TI_begin_line(0xe1)
	.dwattr $C$DW$179, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$179, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 226,column 1,is_stmt,address _eMBReadBytes,isa 0

	.dwfde $C$DW$CIE, _eMBReadBytes
$C$DW$180	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$180, DW_AT_name("mcAddr")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_reg0]

$C$DW$181	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$181, DW_AT_name("dataAddr")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg1]

$C$DW$182	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$182, DW_AT_name("pval")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 225 | eMBErrorCode eMBReadBytes(UCHAR mcAddr,USHORT dataAddr,int *pval)
;     |  // *pval 指向 所取数据地址. 读 485 的 编码器值          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadBytes                 FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  3 Auto,  4 SOE     *
;***************************************************************

_eMBReadBytes:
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
;* AR1   assigned to _pval
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("pval")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _errorCode
$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("errorCode")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_reg0]

$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("value")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_breg20 -4]

;* AR2   assigned to _valx
$C$DW$186	.dwtag  DW_TAG_variable
	.dwattr $C$DW$186, DW_AT_name("valx")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$186, DW_AT_location[DW_OP_reg8]

;----------------------------------------------------------------------
; 227 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 228,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | long value = *pval;                                                    
; 229 | long *valx =&value;                                                    
;----------------------------------------------------------------------
        MOVX      TL,*+XAR1[0]          ; [CPU_] |228| 
        MOVL      *-SP[4],XT            ; [CPU_] |228| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 230,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 230 | errorCode = eMBReadByCMD(mcAddr,dataAddr,valx,3,1);     // 3 读, 1-- 1
;     | 个 16位                                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |230| 
        SUBB      XAR4,#4               ; [CPU_U] |230| 
        MOVZ      AR2,AR4               ; [CPU_] |230| 
        MOVB      XAR5,#3               ; [CPU_] |230| 
        MOVB      *-SP[1],#1,UNC        ; [CPU_] |230| 
        MOVL      XAR4,XAR2             ; [CPU_] |230| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_eMBReadByCMD")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_eMBReadByCMD        ; [CPU_] |230| 
        ; call occurs [#_eMBReadByCMD] ; [] |230| 
        CMPB      AL,#0                 ; [CPU_] |230| 
        B         $C$L21,NEQ            ; [CPU_] |230| 
        ; branchcc occurs ; [] |230| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 231,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | if(errorCode == MB_ENOERR) *pval = *valx;                              
;----------------------------------------------------------------------
        MOVL      XAR7,XAR2             ; [CPU_] 
        MOV       AH,*XAR7              ; [CPU_] |231| 
        MOV       *+XAR1[0],AH          ; [CPU_] |231| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 232,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 232 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 233,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$179, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$179, DW_AT_TI_end_line(0xe9)
	.dwattr $C$DW$179, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$179

	.sect	".text"
	.clink
	.global	_eMBReadWord

$C$DW$189	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$189, DW_AT_name("eMBReadWord")
	.dwattr $C$DW$189, DW_AT_low_pc(_eMBReadWord)
	.dwattr $C$DW$189, DW_AT_high_pc(0x00)
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_eMBReadWord")
	.dwattr $C$DW$189, DW_AT_external
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$189, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$189, DW_AT_TI_begin_line(0xeb)
	.dwattr $C$DW$189, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$189, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 236,column 1,is_stmt,address _eMBReadWord,isa 0

	.dwfde $C$DW$CIE, _eMBReadWord
$C$DW$190	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$190, DW_AT_name("mcAddr")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$190, DW_AT_location[DW_OP_reg0]

$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_name("dataAddr")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg1]

$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_name("pval")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 235 | eMBErrorCode eMBReadWord(UCHAR mcAddr,USHORT dataAddr,long *pval)
;     |  // *pval 指向 所取数据地址. 读 485 的 编码器值          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadWord                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_eMBReadWord:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 237,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | return eMBReadByCMD(mcAddr,dataAddr,pval,3,2);  // 3 读, 2-- 2个 16�
;     | �                                                                      
;----------------------------------------------------------------------
        MOVB      XAR5,#3               ; [CPU_] |237| 
        MOVB      *-SP[1],#2,UNC        ; [CPU_] |237| 
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_name("_eMBReadByCMD")
	.dwattr $C$DW$193, DW_AT_TI_call

        LCR       #_eMBReadByCMD        ; [CPU_] |237| 
        ; call occurs [#_eMBReadByCMD] ; [] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 238,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$194	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$194, DW_AT_low_pc(0x00)
	.dwattr $C$DW$194, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$189, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$189, DW_AT_TI_end_line(0xee)
	.dwattr $C$DW$189, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$189

	.sect	".text"
	.clink
	.global	_eMBReadBits

$C$DW$195	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$195, DW_AT_name("eMBReadBits")
	.dwattr $C$DW$195, DW_AT_low_pc(_eMBReadBits)
	.dwattr $C$DW$195, DW_AT_high_pc(0x00)
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_eMBReadBits")
	.dwattr $C$DW$195, DW_AT_external
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$195, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$195, DW_AT_TI_begin_line(0xf0)
	.dwattr $C$DW$195, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$195, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 241,column 1,is_stmt,address _eMBReadBits,isa 0

	.dwfde $C$DW$CIE, _eMBReadBits
$C$DW$196	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$196, DW_AT_name("mcAddr")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg0]

$C$DW$197	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$197, DW_AT_name("dataAddr")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg1]

$C$DW$198	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$198, DW_AT_name("pval")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 240 | eMBErrorCode eMBReadBits(UCHAR mcAddr,USHORT dataAddr,long *pval)
;     |  // *pval 指向 所取数据地址. 读 485 的 编码器值          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBReadBits                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_eMBReadBits:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 242,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | return eMBReadByCMD(mcAddr,dataAddr,pval,2,0x10);       // 2 位 读, 0
;     | x10--  16位                                                           
;----------------------------------------------------------------------
        MOVB      XAR5,#2               ; [CPU_] |242| 
        MOVB      *-SP[1],#16,UNC       ; [CPU_] |242| 
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_eMBReadByCMD")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_eMBReadByCMD        ; [CPU_] |242| 
        ; call occurs [#_eMBReadByCMD] ; [] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 243,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$195, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$195, DW_AT_TI_end_line(0xf3)
	.dwattr $C$DW$195, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$195

	.sect	".text"
	.clink
	.global	_eMBWriteByCmd

$C$DW$201	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$201, DW_AT_name("eMBWriteByCmd")
	.dwattr $C$DW$201, DW_AT_low_pc(_eMBWriteByCmd)
	.dwattr $C$DW$201, DW_AT_high_pc(0x00)
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_eMBWriteByCmd")
	.dwattr $C$DW$201, DW_AT_external
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$201, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$201, DW_AT_TI_begin_line(0xf6)
	.dwattr $C$DW$201, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$201, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 247,column 1,is_stmt,address _eMBWriteByCmd,isa 0

	.dwfde $C$DW$CIE, _eMBWriteByCmd
$C$DW$202	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$202, DW_AT_name("mcAddr")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$202, DW_AT_location[DW_OP_reg0]

$C$DW$203	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$203, DW_AT_name("dataAddr")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg1]

$C$DW$204	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$204, DW_AT_name("pval")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg12]

$C$DW$205	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$205, DW_AT_name("cmd")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 246 | eMBErrorCode eMBWriteByCmd(UCHAR mcAddr,USHORT dataAddr,long *pval,int
;     | cmd)     // *pval 指向 所取数据地址. 读 485 的 编码器值  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBWriteByCmd                FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  5 Auto,  2 SOE     *
;***************************************************************

_eMBWriteByCmd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR6   assigned to _dataAddr
$C$DW$206	.dwtag  DW_TAG_variable
	.dwattr $C$DW$206, DW_AT_name("dataAddr")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _pval
$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("pval")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg6]

;* AH    assigned to _cmd
$C$DW$208	.dwtag  DW_TAG_variable
	.dwattr $C$DW$208, DW_AT_name("cmd")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg1]

;* AR6   assigned to _errorCode
$C$DW$209	.dwtag  DW_TAG_variable
	.dwattr $C$DW$209, DW_AT_name("errorCode")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$209, DW_AT_location[DW_OP_reg16]

$C$DW$210	.dwtag  DW_TAG_variable
	.dwattr $C$DW$210, DW_AT_name("value")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$210, DW_AT_location[DW_OP_breg20 -6]

$C$DW$211	.dwtag  DW_TAG_variable
	.dwattr $C$DW$211, DW_AT_name("valx")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$211, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 248 | eMBErrorCode errorCode;                                                
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |247| 
        MOVZ      AR6,AH                ; [CPU_] |247| 
        MOV       AH,AR5                ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 249,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | long value = *pval;                                                    
;----------------------------------------------------------------------
        MOVL      XAR7,*+XAR1[0]        ; [CPU_] |249| 
        MOVL      *-SP[6],XAR7          ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 250,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | long *valx =&value;                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |250| 
        SUBB      XAR4,#6               ; [CPU_U] |250| 
        MOVZ      AR7,AR4               ; [CPU_] |250| 
        MOVL      *-SP[8],XAR7          ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | errorCode = eMBrwDevice(mcAddr,cmd,dataAddr,value,&valx,WRITEMODE,0); /
;     | / RecoderData 此处无用, 纯粹占位用                            
; 253 | if(errorCode == MB_ENOERR) // 无错                                   
; 255 |         if( *pval != *valx) // valx 中为 取回的值                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |252| 
        MOV       *-SP[1],AR6           ; [CPU_] |252| 
        MOVZ      AR6,*-SP[6]           ; [CPU_] |252| 
        SUBB      XAR4,#8               ; [CPU_U] |252| 
        MOVB      XAR5,#0               ; [CPU_] |252| 
        MOVZ      AR4,AR4               ; [CPU_] |252| 
        MOV       *-SP[2],AR6           ; [CPU_] |252| 
        MOV       *-SP[3],#0            ; [CPU_] |252| 
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_eMBrwDevice")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_eMBrwDevice         ; [CPU_] |252| 
        ; call occurs [#_eMBrwDevice] ; [] |252| 
        CMPB      AL,#0                 ; [CPU_] |252| 
        MOVZ      AR6,AL                ; [CPU_] |252| 
        B         $C$L22,NEQ            ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
        MOVL      XAR4,*-SP[8]          ; [CPU_] |252| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |252| 
        CMPL      ACC,*+XAR1[0]         ; [CPU_] |252| 
        B         $C$L22,EQ             ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 256,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | errorCode = MB_WRITE_ERR; // 写数不成功                           
;----------------------------------------------------------------------
        MOVB      XAR6,#6               ; [CPU_] |256| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 259,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$201, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$201, DW_AT_TI_end_line(0x103)
	.dwattr $C$DW$201, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$201

	.sect	".text"
	.clink
	.global	_eMBWriteBytes

$C$DW$214	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$214, DW_AT_name("eMBWriteBytes")
	.dwattr $C$DW$214, DW_AT_low_pc(_eMBWriteBytes)
	.dwattr $C$DW$214, DW_AT_high_pc(0x00)
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_eMBWriteBytes")
	.dwattr $C$DW$214, DW_AT_external
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$214, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$214, DW_AT_TI_begin_line(0x105)
	.dwattr $C$DW$214, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$214, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 262,column 1,is_stmt,address _eMBWriteBytes,isa 0

	.dwfde $C$DW$CIE, _eMBWriteBytes
$C$DW$215	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$215, DW_AT_name("mcAddr")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg0]

$C$DW$216	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$216, DW_AT_name("dataAddr")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg1]

$C$DW$217	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$217, DW_AT_name("pval")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 261 | eMBErrorCode eMBWriteBytes(UCHAR mcAddr,USHORT dataAddr,long *pval)
;     |  // *pval 指向 所取数据地址. 读 485 的 编码器值          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBWriteBytes                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_eMBWriteBytes:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | return eMBWriteByCmd(mcAddr,dataAddr,pval,6);   // 写 参数 命令 6 
;----------------------------------------------------------------------
        MOVB      XAR5,#6               ; [CPU_] |263| 
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_eMBWriteByCmd")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_eMBWriteByCmd       ; [CPU_] |263| 
        ; call occurs [#_eMBWriteByCmd] ; [] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 264,column 1,is_stmt,isa 0
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$214, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$214, DW_AT_TI_end_line(0x108)
	.dwattr $C$DW$214, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$214

	.sect	".text"
	.clink
	.global	_eMBWriteBitCMD

$C$DW$220	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$220, DW_AT_name("eMBWriteBitCMD")
	.dwattr $C$DW$220, DW_AT_low_pc(_eMBWriteBitCMD)
	.dwattr $C$DW$220, DW_AT_high_pc(0x00)
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_eMBWriteBitCMD")
	.dwattr $C$DW$220, DW_AT_external
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$220, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$220, DW_AT_TI_begin_line(0x10c)
	.dwattr $C$DW$220, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$220, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 269,column 1,is_stmt,address _eMBWriteBitCMD,isa 0

	.dwfde $C$DW$CIE, _eMBWriteBitCMD
$C$DW$221	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$221, DW_AT_name("mcAddr")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_mcAddr")
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$221, DW_AT_location[DW_OP_reg0]

$C$DW$222	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$222, DW_AT_name("dataAddr")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg1]

$C$DW$223	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$223, DW_AT_name("pval")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 268 | eMBErrorCode eMBWriteBitCMD(UCHAR mcAddr,USHORT dataAddr,long *pval)
;     |  // *pval 指向 所取数据地址. 读 485 的 编码器值          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBWriteBitCMD               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_eMBWriteBitCMD:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | return eMBWriteByCmd(mcAddr,dataAddr,pval,5);  // 位写 命令 5      
;----------------------------------------------------------------------
        MOVB      XAR5,#5               ; [CPU_] |270| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_eMBWriteByCmd")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_eMBWriteByCmd       ; [CPU_] |270| 
        ; call occurs [#_eMBWriteByCmd] ; [] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 271,column 1,is_stmt,isa 0
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$220, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$220, DW_AT_TI_end_line(0x10f)
	.dwattr $C$DW$220, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$220

	.sect	".text"
	.clink
	.global	_SendPLCBitCMD

$C$DW$226	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$226, DW_AT_name("SendPLCBitCMD")
	.dwattr $C$DW$226, DW_AT_low_pc(_SendPLCBitCMD)
	.dwattr $C$DW$226, DW_AT_high_pc(0x00)
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_SendPLCBitCMD")
	.dwattr $C$DW$226, DW_AT_external
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$226, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$226, DW_AT_TI_begin_line(0x111)
	.dwattr $C$DW$226, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$226, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 274,column 1,is_stmt,address _SendPLCBitCMD,isa 0

	.dwfde $C$DW$CIE, _SendPLCBitCMD
$C$DW$227	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$227, DW_AT_name("CmdAddr")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_CmdAddr")
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$227, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 273 | int SendPLCBitCMD(int CmdAddr)  // 发送 PLC 位命令.(  送料 用) 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCBitCMD                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SendPLCBitCMD:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AH    assigned to _CmdAddr
$C$DW$228	.dwtag  DW_TAG_variable
	.dwattr $C$DW$228, DW_AT_name("CmdAddr")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_CmdAddr")
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg1]

$C$DW$229	.dwtag  DW_TAG_variable
	.dwattr $C$DW$229, DW_AT_name("val")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$229, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 275 | eMBErrorCode errCode;                                                  
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 276,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | long val = 0xFF00;      // 起动位置 1                              
;----------------------------------------------------------------------
        MOVL      XAR4,#65280           ; [CPU_U] |276| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | if(b485Ini){                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |277| 
        B         $C$L23,EQ             ; [CPU_] |277| 
        ; branchcc occurs ; [] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 278,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | errCode = eMBWriteBitCMD(0x50,CmdAddr,&val);                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |278| 
        MOVB      AL,#80                ; [CPU_] |278| 
        SUBB      XAR4,#2               ; [CPU_U] |278| 
        MOVZ      AR4,AR4               ; [CPU_] |278| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_eMBWriteBitCMD")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_eMBWriteBitCMD      ; [CPU_] |278| 
        ; call occurs [#_eMBWriteBitCMD] ; [] |278| 
        CMPB      AL,#0                 ; [CPU_] |278| 
        B         $C$L23,EQ             ; [CPU_] |278| 
        ; branchcc occurs ; [] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 279,column 28,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | if(errCode != MB_ENOERR) return SETPLCERROR;    // 返回设置出错  
;----------------------------------------------------------------------
        MOVB      AL,#196               ; [CPU_] |279| 
        B         $C$L24,UNC            ; [CPU_] |279| 
        ; branch occurs ; [] |279| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 281,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |281| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 282,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$226, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$226, DW_AT_TI_end_line(0x11a)
	.dwattr $C$DW$226, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$226

	.sect	".text"
	.clink
	.global	_SendMxBit

$C$DW$232	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$232, DW_AT_name("SendMxBit")
	.dwattr $C$DW$232, DW_AT_low_pc(_SendMxBit)
	.dwattr $C$DW$232, DW_AT_high_pc(0x00)
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_SendMxBit")
	.dwattr $C$DW$232, DW_AT_external
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$232, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$232, DW_AT_TI_begin_line(0x12c)
	.dwattr $C$DW$232, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$232, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 301,column 1,is_stmt,address _SendMxBit,isa 0

	.dwfde $C$DW$CIE, _SendMxBit
$C$DW$233	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$233, DW_AT_name("x")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 300 | int SendMxBit(int x) //M0 ~ Mx 发送                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendMxBit                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendMxBit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _x
$C$DW$234	.dwtag  DW_TAG_variable
	.dwattr $C$DW$234, DW_AT_name("x")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$234, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _addrx
$C$DW$235	.dwtag  DW_TAG_variable
	.dwattr $C$DW$235, DW_AT_name("addrx")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_addrx")
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$235, DW_AT_location[DW_OP_reg1]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 302,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | I16 addrx = 0x0800;                                                    
;----------------------------------------------------------------------
        MOV       AH,#2048              ; [CPU_] |302| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 303,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | if(x < 0) { ESTOP0; return SUCCEED; }                                  
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |303| 
        B         $C$L25,GEQ            ; [CPU_] |303| 
        ; branchcc occurs ; [] |303| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 303,column 14,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 303,column 22,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |303| 
        B         $C$L26,UNC            ; [CPU_] |303| 
        ; branch occurs ; [] |303| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 304,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | addrx += x;                                                            
;----------------------------------------------------------------------
        ADD       AH,AL                 ; [CPU_] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 305,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | return SendPLCBitCMD(addrx); // 发送                                 
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |305| 
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_name("_SendPLCBitCMD")
	.dwattr $C$DW$236, DW_AT_TI_call

        LCR       #_SendPLCBitCMD       ; [CPU_] |305| 
        ; call occurs [#_SendPLCBitCMD] ; [] |305| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 306,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$237	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$237, DW_AT_low_pc(0x00)
	.dwattr $C$DW$237, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$232, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$232, DW_AT_TI_end_line(0x132)
	.dwattr $C$DW$232, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$232

	.sect	".text"
	.clink
	.global	_SendPLCTransStart

$C$DW$238	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$238, DW_AT_name("SendPLCTransStart")
	.dwattr $C$DW$238, DW_AT_low_pc(_SendPLCTransStart)
	.dwattr $C$DW$238, DW_AT_high_pc(0x00)
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_SendPLCTransStart")
	.dwattr $C$DW$238, DW_AT_external
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$238, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$238, DW_AT_TI_begin_line(0x134)
	.dwattr $C$DW$238, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$238, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 309,column 1,is_stmt,address _SendPLCTransStart,isa 0

	.dwfde $C$DW$CIE, _SendPLCTransStart
;----------------------------------------------------------------------
; 308 | int SendPLCTransStart() // PK2, 拉布机, 前进 送料开始 通知 P
;     | LC                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCTransStart            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendPLCTransStart:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 310,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | return SendMxBit(M0);   // M0, return SendPLCBitCMD(0x0800); // 送料�
;     | ��始                                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |310| 
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |310| 
        ; call occurs [#_SendMxBit] ; [] |310| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 311,column 1,is_stmt,isa 0
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$238, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$238, DW_AT_TI_end_line(0x137)
	.dwattr $C$DW$238, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$238

	.sect	".text"
	.clink
	.global	_SendPLCTransFinsh

$C$DW$241	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$241, DW_AT_name("SendPLCTransFinsh")
	.dwattr $C$DW$241, DW_AT_low_pc(_SendPLCTransFinsh)
	.dwattr $C$DW$241, DW_AT_high_pc(0x00)
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_SendPLCTransFinsh")
	.dwattr $C$DW$241, DW_AT_external
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$241, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$241, DW_AT_TI_begin_line(0x139)
	.dwattr $C$DW$241, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$241, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 314,column 1,is_stmt,address _SendPLCTransFinsh,isa 0

	.dwfde $C$DW$CIE, _SendPLCTransFinsh
;----------------------------------------------------------------------
; 313 | int SendPLCTransFinsh() // PK2 送料 结速  , 拉布机 无 。 通�
;     | � PLC                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCTransFinsh            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendPLCTransFinsh:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 315,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | return SendMxBit(M1);   //return SendPLCBitCMD(M1); // 送料 终止   
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |315| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |315| 
        ; call occurs [#_SendMxBit] ; [] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 316,column 1,is_stmt,isa 0
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$241, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$241, DW_AT_TI_end_line(0x13c)
	.dwattr $C$DW$241, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$241

	.sect	".text"
	.clink
	.global	_LBJ_Reset

$C$DW$244	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$244, DW_AT_name("LBJ_Reset")
	.dwattr $C$DW$244, DW_AT_low_pc(_LBJ_Reset)
	.dwattr $C$DW$244, DW_AT_high_pc(0x00)
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_LBJ_Reset")
	.dwattr $C$DW$244, DW_AT_external
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$244, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$244, DW_AT_TI_begin_line(0x13e)
	.dwattr $C$DW$244, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$244, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 319,column 1,is_stmt,address _LBJ_Reset,isa 0

	.dwfde $C$DW$CIE, _LBJ_Reset
;----------------------------------------------------------------------
; 318 | int LBJ_Reset() // 拉布机: 复位  PK2: 图文刀1 控制,          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LBJ_Reset                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_LBJ_Reset:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 320,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | return SendMxBit(M2);   //      拉布机: 复位  PK2: 图文刀1 控�
;     | ��,                                                                    
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |320| 
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |320| 
        ; call occurs [#_SendMxBit] ; [] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 321,column 1,is_stmt,isa 0
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$244, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$244, DW_AT_TI_end_line(0x141)
	.dwattr $C$DW$244, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$244

	.sect	".text"
	.clink
	.global	_PK2_TUWENG2

$C$DW$247	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$247, DW_AT_name("PK2_TUWENG2")
	.dwattr $C$DW$247, DW_AT_low_pc(_PK2_TUWENG2)
	.dwattr $C$DW$247, DW_AT_high_pc(0x00)
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_PK2_TUWENG2")
	.dwattr $C$DW$247, DW_AT_external
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$247, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$247, DW_AT_TI_begin_line(0x143)
	.dwattr $C$DW$247, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$247, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 324,column 1,is_stmt,address _PK2_TUWENG2,isa 0

	.dwfde $C$DW$CIE, _PK2_TUWENG2
;----------------------------------------------------------------------
; 323 | int PK2_TUWENG2()               // 拉布机: 无  PK2: 图文刀2 控�
;     | ��,                                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PK2_TUWENG2                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PK2_TUWENG2:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 325,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | return SendMxBit(M3);// 拉布机: 无  PK2: 图文刀2 控制,        
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |325| 
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$248, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |325| 
        ; call occurs [#_SendMxBit] ; [] |325| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 326,column 1,is_stmt,isa 0
$C$DW$249	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$249, DW_AT_low_pc(0x00)
	.dwattr $C$DW$249, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$247, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$247, DW_AT_TI_end_line(0x146)
	.dwattr $C$DW$247, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$247

	.sect	".text"
	.clink
	.global	_LBJ_Pause_start

$C$DW$250	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$250, DW_AT_name("LBJ_Pause_start")
	.dwattr $C$DW$250, DW_AT_low_pc(_LBJ_Pause_start)
	.dwattr $C$DW$250, DW_AT_high_pc(0x00)
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_LBJ_Pause_start")
	.dwattr $C$DW$250, DW_AT_external
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$250, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$250, DW_AT_TI_begin_line(0x148)
	.dwattr $C$DW$250, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$250, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 329,column 1,is_stmt,address _LBJ_Pause_start,isa 0

	.dwfde $C$DW$CIE, _LBJ_Pause_start
;----------------------------------------------------------------------
; 328 | int LBJ_Pause_start() // 拉布机: 继续  PK2: 除静电 控制,     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LBJ_Pause_start              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_LBJ_Pause_start:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | return SendMxBit(M4);   //      拉布机: 继续  PK2: 除静电  控�
;     | ��,                                                                    
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |330| 
$C$DW$251	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$251, DW_AT_low_pc(0x00)
	.dwattr $C$DW$251, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$251, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |330| 
        ; call occurs [#_SendMxBit] ; [] |330| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 331,column 1,is_stmt,isa 0
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$250, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$250, DW_AT_TI_end_line(0x14b)
	.dwattr $C$DW$250, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$250

	.sect	".text"
	.clink
	.global	_LBJ_Cylinder_Up

$C$DW$253	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$253, DW_AT_name("LBJ_Cylinder_Up")
	.dwattr $C$DW$253, DW_AT_low_pc(_LBJ_Cylinder_Up)
	.dwattr $C$DW$253, DW_AT_high_pc(0x00)
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_LBJ_Cylinder_Up")
	.dwattr $C$DW$253, DW_AT_external
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$253, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$253, DW_AT_TI_begin_line(0x14d)
	.dwattr $C$DW$253, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$253, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 334,column 1,is_stmt,address _LBJ_Cylinder_Up,isa 0

	.dwfde $C$DW$CIE, _LBJ_Cylinder_Up
;----------------------------------------------------------------------
; 333 | int LBJ_Cylinder_Up() // 拉布机: 气 缸 抬   PK2: 平台上升,   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LBJ_Cylinder_Up              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_LBJ_Cylinder_Up:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 335,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | return SendMxBit(M5);   //      拉布机: 气 缸 抬  PK2: 平台上�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |335| 
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |335| 
        ; call occurs [#_SendMxBit] ; [] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 336,column 1,is_stmt,isa 0
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$253, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$253, DW_AT_TI_end_line(0x150)
	.dwattr $C$DW$253, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$253

	.sect	".text"
	.clink
	.global	_PK2_Cylinder_Down

$C$DW$256	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$256, DW_AT_name("PK2_Cylinder_Down")
	.dwattr $C$DW$256, DW_AT_low_pc(_PK2_Cylinder_Down)
	.dwattr $C$DW$256, DW_AT_high_pc(0x00)
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_PK2_Cylinder_Down")
	.dwattr $C$DW$256, DW_AT_external
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$256, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$256, DW_AT_TI_begin_line(0x152)
	.dwattr $C$DW$256, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$256, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 339,column 1,is_stmt,address _PK2_Cylinder_Down,isa 0

	.dwfde $C$DW$CIE, _PK2_Cylinder_Down
;----------------------------------------------------------------------
; 338 | int PK2_Cylinder_Down() // 拉布机: 无  PK2: 平台 下降          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PK2_Cylinder_Down            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PK2_Cylinder_Down:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | return SendMxBit(M6);   //      拉布机: 无  PK2:  平台 下降    
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |340| 
$C$DW$257	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$257, DW_AT_low_pc(0x00)
	.dwattr $C$DW$257, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$257, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |340| 
        ; call occurs [#_SendMxBit] ; [] |340| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 341,column 1,is_stmt,isa 0
$C$DW$258	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$258, DW_AT_low_pc(0x00)
	.dwattr $C$DW$258, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$256, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$256, DW_AT_TI_end_line(0x155)
	.dwattr $C$DW$256, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$256

	.sect	".text"
	.clink
	.global	_PK2_Alarm_Clean

$C$DW$259	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$259, DW_AT_name("PK2_Alarm_Clean")
	.dwattr $C$DW$259, DW_AT_low_pc(_PK2_Alarm_Clean)
	.dwattr $C$DW$259, DW_AT_high_pc(0x00)
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_PK2_Alarm_Clean")
	.dwattr $C$DW$259, DW_AT_external
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$259, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$259, DW_AT_TI_begin_line(0x157)
	.dwattr $C$DW$259, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$259, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 344,column 1,is_stmt,address _PK2_Alarm_Clean,isa 0

	.dwfde $C$DW$CIE, _PK2_Alarm_Clean
;----------------------------------------------------------------------
; 343 | int PK2_Alarm_Clean() // 拉布机: 无  PK2: 清 报警 信号        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PK2_Alarm_Clean              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PK2_Alarm_Clean:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 345,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | return SendMxBit(M7);   //      拉布机: 无  PK2:  清 报警 信号
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |345| 
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |345| 
        ; call occurs [#_SendMxBit] ; [] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 346,column 1,is_stmt,isa 0
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$259, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$259, DW_AT_TI_end_line(0x15a)
	.dwattr $C$DW$259, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$259

	.sect	".text"
	.clink
	.global	_PK2_StartSingle

$C$DW$262	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$262, DW_AT_name("PK2_StartSingle")
	.dwattr $C$DW$262, DW_AT_low_pc(_PK2_StartSingle)
	.dwattr $C$DW$262, DW_AT_high_pc(0x00)
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_PK2_StartSingle")
	.dwattr $C$DW$262, DW_AT_external
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$262, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$262, DW_AT_TI_begin_line(0x15c)
	.dwattr $C$DW$262, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$262, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 349,column 1,is_stmt,address _PK2_StartSingle,isa 0

	.dwfde $C$DW$CIE, _PK2_StartSingle
;----------------------------------------------------------------------
; 348 | int PK2_StartSingle() // 拉布机: 无  PK2: 启动 信号            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PK2_StartSingle              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PK2_StartSingle:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 350,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | return SendMxBit(M8);   //      拉布机: 无  PK2:  启动 信号    
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |350| 
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |350| 
        ; call occurs [#_SendMxBit] ; [] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 351,column 1,is_stmt,isa 0
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$262, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$262, DW_AT_TI_end_line(0x15f)
	.dwattr $C$DW$262, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$262

	.sect	".text"
	.clink
	.global	_SendPLCTransStop

$C$DW$265	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$265, DW_AT_name("SendPLCTransStop")
	.dwattr $C$DW$265, DW_AT_low_pc(_SendPLCTransStop)
	.dwattr $C$DW$265, DW_AT_high_pc(0x00)
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_SendPLCTransStop")
	.dwattr $C$DW$265, DW_AT_external
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$265, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$265, DW_AT_TI_begin_line(0x161)
	.dwattr $C$DW$265, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$265, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 354,column 1,is_stmt,address _SendPLCTransStop,isa 0

	.dwfde $C$DW$CIE, _SendPLCTransStop
;----------------------------------------------------------------------
; 353 | int SendPLCTransStop() //  拉布机: 送料 取消  PK2: 送料 取消
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCTransStop             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendPLCTransStop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 355,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | return SendMxBit(M9);// 拉布机: 送料 取消  PK2: 送料 取消   
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |355| 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |355| 
        ; call occurs [#_SendMxBit] ; [] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 356,column 1,is_stmt,isa 0
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$265, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$265, DW_AT_TI_end_line(0x164)
	.dwattr $C$DW$265, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$265

	.sect	".text"
	.clink
	.global	_SendPLCTransPause

$C$DW$268	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$268, DW_AT_name("SendPLCTransPause")
	.dwattr $C$DW$268, DW_AT_low_pc(_SendPLCTransPause)
	.dwattr $C$DW$268, DW_AT_high_pc(0x00)
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_SendPLCTransPause")
	.dwattr $C$DW$268, DW_AT_external
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$268, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$268, DW_AT_TI_begin_line(0x166)
	.dwattr $C$DW$268, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$268, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 359,column 1,is_stmt,address _SendPLCTransPause,isa 0

	.dwfde $C$DW$CIE, _SendPLCTransPause
;----------------------------------------------------------------------
; 358 | int SendPLCTransPause()         //  拉布机: 暂停  PK2: 暂停     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCTransPause            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendPLCTransPause:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | return SendMxBit(M10);//  拉布机: 暂停  PK2: 暂停               
;----------------------------------------------------------------------
        MOVB      AL,#10                ; [CPU_] |360| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |360| 
        ; call occurs [#_SendMxBit] ; [] |360| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 361,column 1,is_stmt,isa 0
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$268, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$268, DW_AT_TI_end_line(0x169)
	.dwattr $C$DW$268, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$268

	.sect	".text"
	.clink
	.global	_SendPLCRevTransStart

$C$DW$271	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$271, DW_AT_name("SendPLCRevTransStart")
	.dwattr $C$DW$271, DW_AT_low_pc(_SendPLCRevTransStart)
	.dwattr $C$DW$271, DW_AT_high_pc(0x00)
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_SendPLCRevTransStart")
	.dwattr $C$DW$271, DW_AT_external
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$271, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$271, DW_AT_TI_begin_line(0x16b)
	.dwattr $C$DW$271, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$271, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 364,column 1,is_stmt,address _SendPLCRevTransStart,isa 0

	.dwfde $C$DW$CIE, _SendPLCRevTransStart
;----------------------------------------------------------------------
; 363 | int SendPLCRevTransStart() // 拉布机, 反向 送料  PK2: 无       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendPLCRevTransStart         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SendPLCRevTransStart:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 365,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | return SendMxBit(M11);  //      拉布机: 反向 送料  PK2: 无     
;----------------------------------------------------------------------
        MOVB      AL,#11                ; [CPU_] |365| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_SendMxBit")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_SendMxBit           ; [CPU_] |365| 
        ; call occurs [#_SendMxBit] ; [] |365| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 366,column 1,is_stmt,isa 0
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$271, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$271, DW_AT_TI_end_line(0x16e)
	.dwattr $C$DW$271, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$271

	.sect	".text"
	.clink
	.global	_GetPLCStatus

$C$DW$274	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$274, DW_AT_name("GetPLCStatus")
	.dwattr $C$DW$274, DW_AT_low_pc(_GetPLCStatus)
	.dwattr $C$DW$274, DW_AT_high_pc(0x00)
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_GetPLCStatus")
	.dwattr $C$DW$274, DW_AT_external
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$274, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$274, DW_AT_TI_begin_line(0x171)
	.dwattr $C$DW$274, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$274, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 370,column 1,is_stmt,address _GetPLCStatus,isa 0

	.dwfde $C$DW$CIE, _GetPLCStatus
$C$DW$275	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$275, DW_AT_name("pval")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$275, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 369 | int GetPLCStatus(long *pval)    // 读 PLC 状态 , 送料用          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetPLCStatus                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetPLCStatus:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _errcode
$C$DW$276	.dwtag  DW_TAG_variable
	.dwattr $C$DW$276, DW_AT_name("errcode")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_errcode")
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 371 | eMBErrorCode errcode;                                                  
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 372,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 372 | if(b485Ini) {   // 在用 PLC 并初始                                
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |372| 
        B         $C$L28,EQ             ; [CPU_] |372| 
        ; branchcc occurs ; [] |372| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 373,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | errcode = eMBReadBits(0x50,0x0814,pval); // 0x0814 为状态地址     
; 374 | if(errcode != MB_ENOERR) {                                             
;----------------------------------------------------------------------
        MOVB      AL,#80                ; [CPU_] |373| 
        MOV       AH,#2068              ; [CPU_] |373| 
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_eMBReadBits")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_eMBReadBits         ; [CPU_] |373| 
        ; call occurs [#_eMBReadBits] ; [] |373| 
        CMPB      AL,#0                 ; [CPU_] |373| 
        B         $C$L28,EQ             ; [CPU_] |373| 
        ; branchcc occurs ; [] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 375,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | if(errcode == MB_EIO) return READPLC_CRCERROR;  // CRC 出错          
; 376 | return READPLCERROR;                                                   
;----------------------------------------------------------------------
        CMPB      AL,#11                ; [CPU_] |375| 
        B         $C$L27,NEQ            ; [CPU_] |375| 
        ; branchcc occurs ; [] |375| 
        MOVB      AL,#203               ; [CPU_] |375| 
        B         $C$L29,UNC            ; [CPU_] |375| 
        ; branch occurs ; [] |375| 
$C$L27:    
        MOVB      AL,#197               ; [CPU_] |375| 
        B         $C$L29,UNC            ; [CPU_] |375| 
        ; branch occurs ; [] |375| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 379,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |379| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 380,column 1,is_stmt,isa 0
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$274, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$274, DW_AT_TI_end_line(0x17c)
	.dwattr $C$DW$274, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$274

	.sect	".text"
	.clink
	.global	_FetchStrFormLong

$C$DW$279	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$279, DW_AT_name("FetchStrFormLong")
	.dwattr $C$DW$279, DW_AT_low_pc(_FetchStrFormLong)
	.dwattr $C$DW$279, DW_AT_high_pc(0x00)
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_FetchStrFormLong")
	.dwattr $C$DW$279, DW_AT_external
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$279, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$279, DW_AT_TI_begin_line(0x180)
	.dwattr $C$DW$279, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$279, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 385,column 1,is_stmt,address _FetchStrFormLong,isa 0

	.dwfde $C$DW$CIE, _FetchStrFormLong
$C$DW$280	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$280, DW_AT_name("Lval")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_Lval")
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg0]

$C$DW$281	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$281, DW_AT_name("pstr")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$281, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 384 | int FetchStrFormLong(long Lval,char *pstr) // 从 Mbus long 取 字符�
;     | ��                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FetchStrFormLong             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FetchStrFormLong:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR0   assigned to _Lval
$C$DW$282	.dwtag  DW_TAG_variable
	.dwattr $C$DW$282, DW_AT_name("Lval")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_Lval")
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$282, DW_AT_location[DW_OP_reg4]

;* AR6   assigned to _i
$C$DW$283	.dwtag  DW_TAG_variable
	.dwattr $C$DW$283, DW_AT_name("i")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$283, DW_AT_location[DW_OP_reg16]

        MOVL      XAR0,ACC              ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 386,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | int i=0;                                                               
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | pstr[i++] = (Lval>>8) & 0x00FF;                                        
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |387| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |387| 
        MOVZ      AR7,AL                ; [CPU_] |387| 
        MOVL      ACC,XAR4              ; [CPU_] |387| 
        ADD       ACC,AR6               ; [CPU_] |387| 
        MOVL      XAR5,ACC              ; [CPU_] |387| 
        MOVZ      AR6,AR7               ; [CPU_] |387| 
        MOVL      ACC,XAR0              ; [CPU_] |387| 
        SFR       ACC,8                 ; [CPU_] |387| 
        ANDB      AL,#0xff              ; [CPU_] |387| 
        MOV       *+XAR5[0],AL          ; [CPU_] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 388,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | pstr[i++] = (Lval>>0) & 0x00FF;                                        
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |388| 
        ADD       AL,AR6                ; [CPU_] |388| 
        MOVZ      AR7,AL                ; [CPU_] |388| 
        MOVL      ACC,XAR4              ; [CPU_] |388| 
        ADD       ACC,AR6               ; [CPU_] |388| 
        MOVL      XAR5,ACC              ; [CPU_] |388| 
        MOVZ      AR6,AR7               ; [CPU_] |388| 
        MOV       AL,AR0                ; [CPU_] |388| 
        ANDB      AL,#0xff              ; [CPU_] |388| 
        MOV       *+XAR5[0],AL          ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 389,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 389 | pstr[i++] = (Lval>>24) & 0x00FF;                                       
;----------------------------------------------------------------------
        MOV       T,#24                 ; [CPU_] |389| 
        MOV       PL,#1                 ; [CPU_] |389| 
        MOVL      ACC,XAR0              ; [CPU_] |389| 
        ASRL      ACC,T                 ; [CPU_] |389| 
        ANDB      AL,#0xff              ; [CPU_] |389| 
        MOVZ      AR7,AL                ; [CPU_] |389| 
        MOV       AL,PL                 ; [CPU_] |389| 
        ADD       AL,AR6                ; [CPU_] |389| 
        MOV       PL,AL                 ; [CPU_] |389| 
        MOVL      ACC,XAR4              ; [CPU_] |389| 
        ADD       ACC,AR6               ; [CPU_] |389| 
        MOVL      XAR5,ACC              ; [CPU_] |389| 
        MOVZ      AR6,PL                ; [CPU_] |389| 
        MOV       *+XAR5[0],AR7         ; [CPU_] |389| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 390,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 390 | pstr[i++] = (Lval>>16) & 0x00FF;                                       
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |390| 
        ADD       AL,AR6                ; [CPU_] |390| 
        MOVZ      AR7,AL                ; [CPU_] |390| 
        MOVL      ACC,XAR4              ; [CPU_] |390| 
        ADD       ACC,AR6               ; [CPU_] |390| 
        MOVL      XAR4,ACC              ; [CPU_] |390| 
        MOVZ      AR6,AR7               ; [CPU_] |390| 
        MOVL      ACC,XAR0              ; [CPU_] |390| 
        ANDB      AH,#0xff              ; [CPU_] |390| 
        MOV       *+XAR4[0],AH          ; [CPU_] |390| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 391,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 392,column 1,is_stmt,isa 0
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$279, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$279, DW_AT_TI_end_line(0x188)
	.dwattr $C$DW$279, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$279

	.sect	".text"
	.clink
	.global	_IsThereLBJ

$C$DW$285	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$285, DW_AT_name("IsThereLBJ")
	.dwattr $C$DW$285, DW_AT_low_pc(_IsThereLBJ)
	.dwattr $C$DW$285, DW_AT_high_pc(0x00)
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_IsThereLBJ")
	.dwattr $C$DW$285, DW_AT_external
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$285, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$285, DW_AT_TI_begin_line(0x18a)
	.dwattr $C$DW$285, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$285, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 395,column 1,is_stmt,address _IsThereLBJ,isa 0

	.dwfde $C$DW$CIE, _IsThereLBJ
;----------------------------------------------------------------------
; 394 | int IsThereLBJ() // 有拉布机 吗                                   
; 396 | if( b485Ini){                                                          
; 397 |         if(PLCVerStr[0] == 'L' && PLCVerStr[1] == 'B' && PLCVerStr[2] =
;     | = 'J')   return 1;                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsThereLBJ                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsThereLBJ:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 398,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | else
;     |                                                                  return
;     |  0;                                                                    
; 399 | }else
;     |                                                                        
;     |   return 0;                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |398| 
        B         $C$L31,EQ             ; [CPU_] |398| 
        ; branchcc occurs ; [] |398| 
        MOVW      DP,#_PLCVerStr        ; [CPU_U] 
        MOVB      AH,#0                 ; [CPU_] |398| 
        MOV       AL,@_PLCVerStr        ; [CPU_] |398| 
        CMPB      AL,#76                ; [CPU_] |398| 
        B         $C$L30,NEQ            ; [CPU_] |398| 
        ; branchcc occurs ; [] |398| 
        MOV       AL,@_PLCVerStr+1      ; [CPU_] |398| 
        CMPB      AL,#66                ; [CPU_] |398| 
        B         $C$L30,NEQ            ; [CPU_] |398| 
        ; branchcc occurs ; [] |398| 
        MOV       AL,@_PLCVerStr+2      ; [CPU_] |398| 
        CMPB      AL,#74                ; [CPU_] |398| 
        B         $C$L30,NEQ            ; [CPU_] |398| 
        ; branchcc occurs ; [] |398| 
        MOVB      AH,#1                 ; [CPU_] |398| 
$C$L30:    
        MOV       AL,AH                 ; [CPU_] |398| 
        B         $C$L32,UNC            ; [CPU_] |398| 
        ; branch occurs ; [] |398| 
$C$L31:    
        MOVB      AL,#0                 ; [CPU_] |398| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 400,column 1,is_stmt,isa 0
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$285, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$285, DW_AT_TI_end_line(0x190)
	.dwattr $C$DW$285, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$285

	.sect	".text"
	.clink
	.global	_GetPLCVersion

$C$DW$287	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$287, DW_AT_name("GetPLCVersion")
	.dwattr $C$DW$287, DW_AT_low_pc(_GetPLCVersion)
	.dwattr $C$DW$287, DW_AT_high_pc(0x00)
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_GetPLCVersion")
	.dwattr $C$DW$287, DW_AT_external
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$287, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$287, DW_AT_TI_begin_line(0x192)
	.dwattr $C$DW$287, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$287, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 403,column 1,is_stmt,address _GetPLCVersion,isa 0

	.dwfde $C$DW$CIE, _GetPLCVersion
;----------------------------------------------------------------------
; 402 | int GetPLCVersion()     // 取 PLC 版 本号                          
; 404 | eMBErrorCode eMBErrorCode;                                             
; 405 | int i;                                                                 
; 406 | long val[4];                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetPLCVersion                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_GetPLCVersion:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* PH    assigned to _i
$C$DW$288	.dwtag  DW_TAG_variable
	.dwattr $C$DW$288, DW_AT_name("i")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$288, DW_AT_location[DW_OP_reg3]

$C$DW$289	.dwtag  DW_TAG_variable
	.dwattr $C$DW$289, DW_AT_name("val")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$190)
	.dwattr $C$DW$289, DW_AT_location[DW_OP_breg20 -8]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 408 | if( b485Ini) {  // ENPLCPEN， 在用 PLC 并初始                    
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |408| 
        B         $C$L36,EQ             ; [CPU_] |408| 
        ; branchcc occurs ; [] |408| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 409,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | eMBErrorCode = eMBReadWord(0x50,0x124E  ,&val[0]);                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |409| 
        MOVB      AL,#80                ; [CPU_] |409| 
        MOV       AH,#4686              ; [CPU_] |409| 
        SUBB      XAR4,#8               ; [CPU_U] |409| 
        MOVZ      AR4,AR4               ; [CPU_] |409| 
$C$DW$290	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$290, DW_AT_low_pc(0x00)
	.dwattr $C$DW$290, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$290, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |409| 
        ; call occurs [#_eMBReadWord] ; [] |409| 
        CMPB      AL,#0                 ; [CPU_] |409| 
        B         $C$L33,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 410,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | if(eMBErrorCode != MB_ENOERR) return READPLCERROR;      // 读 PLC 出�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#197               ; [CPU_] |410| 
        B         $C$L38,UNC            ; [CPU_] |410| 
        ; branch occurs ; [] |410| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 411,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | eMBErrorCode = eMBReadWord(0x50,0x1250  ,&val[1]);                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |411| 
        MOVB      AL,#80                ; [CPU_] |411| 
        MOV       AH,#4688              ; [CPU_] |411| 
        SUBB      XAR4,#6               ; [CPU_U] |411| 
        MOVZ      AR4,AR4               ; [CPU_] |411| 
$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |411| 
        ; call occurs [#_eMBReadWord] ; [] |411| 
        CMPB      AL,#0                 ; [CPU_] |411| 
        B         $C$L34,EQ             ; [CPU_] |411| 
        ; branchcc occurs ; [] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 412,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 412 | if(eMBErrorCode != MB_ENOERR) return READPLCERROR;      // 读 PLC 出�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#197               ; [CPU_] |412| 
        B         $C$L38,UNC            ; [CPU_] |412| 
        ; branch occurs ; [] |412| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 413,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | eMBErrorCode = eMBReadWord(0x50,0x1252  ,&val[2]);                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |413| 
        MOVB      AL,#80                ; [CPU_] |413| 
        MOV       AH,#4690              ; [CPU_] |413| 
        SUBB      XAR4,#4               ; [CPU_U] |413| 
        MOVZ      AR4,AR4               ; [CPU_] |413| 
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$292, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |413| 
        ; call occurs [#_eMBReadWord] ; [] |413| 
        CMPB      AL,#0                 ; [CPU_] |413| 
        B         $C$L35,EQ             ; [CPU_] |413| 
        ; branchcc occurs ; [] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 414,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | if(eMBErrorCode != MB_ENOERR) return READPLCERROR;      // 读 PLC 出�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#197               ; [CPU_] |414| 
        B         $C$L38,UNC            ; [CPU_] |414| 
        ; branch occurs ; [] |414| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 415,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 415 | eMBErrorCode = eMBReadWord(0x50,0x1254  ,&val[3]);                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |415| 
        MOVB      AL,#80                ; [CPU_] |415| 
        MOV       AH,#4692              ; [CPU_] |415| 
        SUBB      XAR4,#2               ; [CPU_U] |415| 
        MOVZ      AR4,AR4               ; [CPU_] |415| 
$C$DW$293	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$293, DW_AT_low_pc(0x00)
	.dwattr $C$DW$293, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$293, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |415| 
        ; call occurs [#_eMBReadWord] ; [] |415| 
        CMPB      AL,#0                 ; [CPU_] |415| 
        B         $C$L36,EQ             ; [CPU_] |415| 
        ; branchcc occurs ; [] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 416,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | if(eMBErrorCode != MB_ENOERR) return READPLCERROR;      // 读 PLC 出�
;     | ��                                                                     
; 418 | //---- 送入 PLCVerStr ---------                                      
;----------------------------------------------------------------------
        MOVB      AL,#197               ; [CPU_] |416| 
        B         $C$L38,UNC            ; [CPU_] |416| 
        ; branch occurs ; [] |416| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 419,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |419| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 420,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | i += FetchStrFormLong(val[0],&PLCVerStr[i]);                           
;----------------------------------------------------------------------
        MOVL      XAR4,#_PLCVerStr      ; [CPU_U] |420| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |420| 
        ADD       ACC,PH                ; [CPU_] |420| 
        MOVL      XAR4,ACC              ; [CPU_] |420| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |420| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_FetchStrFormLong")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_FetchStrFormLong    ; [CPU_] |420| 
        ; call occurs [#_FetchStrFormLong] ; [] |420| 
        ADD       PH,AL                 ; [CPU_] |420| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 421,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | i += FetchStrFormLong(val[1],&PLCVerStr[i]);                           
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR4,#_PLCVerStr      ; [CPU_U] |421| 
        MOVL      ACC,XAR4              ; [CPU_] |421| 
        ADD       ACC,PH                ; [CPU_] |421| 
        MOVL      XAR4,ACC              ; [CPU_] |421| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |421| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_FetchStrFormLong")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_FetchStrFormLong    ; [CPU_] |421| 
        ; call occurs [#_FetchStrFormLong] ; [] |421| 
        ADD       PH,AL                 ; [CPU_] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 422,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | i += FetchStrFormLong(val[2],&PLCVerStr[i]);                           
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR4,#_PLCVerStr      ; [CPU_U] |422| 
        MOVL      ACC,XAR4              ; [CPU_] |422| 
        ADD       ACC,PH                ; [CPU_] |422| 
        MOVL      XAR4,ACC              ; [CPU_] |422| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |422| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_FetchStrFormLong")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_FetchStrFormLong    ; [CPU_] |422| 
        ; call occurs [#_FetchStrFormLong] ; [] |422| 
        ADD       PH,AL                 ; [CPU_] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 423,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 423 | i += FetchStrFormLong(val[3],&PLCVerStr[i]);                           
; 424 | //------------ 拉 布 机 检测 -------                              
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR4,#_PLCVerStr      ; [CPU_U] |423| 
        MOVL      ACC,XAR4              ; [CPU_] |423| 
        ADD       ACC,PH                ; [CPU_] |423| 
        MOVL      XAR4,ACC              ; [CPU_] |423| 
        MOVL      ACC,*-SP[2]           ; [CPU_] |423| 
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("_FetchStrFormLong")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #_FetchStrFormLong    ; [CPU_] |423| 
        ; call occurs [#_FetchStrFormLong] ; [] |423| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 425,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 425 | if(IsThereLBJ() && m_Para.ExpandPara[213] == 0)  // 自动 档 则 设�
;     | ��                                                                     
;----------------------------------------------------------------------
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_name("_IsThereLBJ")
	.dwattr $C$DW$298, DW_AT_TI_call

        LCR       #_IsThereLBJ          ; [CPU_] |425| 
        ; call occurs [#_IsThereLBJ] ; [] |425| 
        CMPB      AL,#0                 ; [CPU_] |425| 
        B         $C$L37,EQ             ; [CPU_] |425| 
        ; branchcc occurs ; [] |425| 
        MOVB      XAR0,#213             ; [CPU_] |425| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |425| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |425| 
        B         $C$L37,NEQ            ; [CPU_] |425| 
        ; branchcc occurs ; [] |425| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 426,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 426 | m_Para.ExpandPara[213] = 1; //自动 设为 拉 布机                 
;----------------------------------------------------------------------
        MOVB      XAR0,#213             ; [CPU_] |426| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |426| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 428,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 428 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |428| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 429,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$287, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$287, DW_AT_TI_end_line(0x1ad)
	.dwattr $C$DW$287, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$287

	.sect	".text"
	.clink
	.global	_SetBit

$C$DW$300	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$300, DW_AT_name("SetBit")
	.dwattr $C$DW$300, DW_AT_low_pc(_SetBit)
	.dwattr $C$DW$300, DW_AT_high_pc(0x00)
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_SetBit")
	.dwattr $C$DW$300, DW_AT_external
	.dwattr $C$DW$300, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$300, DW_AT_TI_begin_line(0x1bc)
	.dwattr $C$DW$300, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$300, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 445,column 1,is_stmt,address _SetBit,isa 0

	.dwfde $C$DW$CIE, _SetBit
$C$DW$301	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$301, DW_AT_name("ucByte")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_ucByte")
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg12]

$C$DW$302	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$302, DW_AT_name("bitno")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg0]

$C$DW$303	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$303, DW_AT_name("bitValue")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_bitValue")
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$303, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 444 | void SetBit(U16 *ucByte,U16 bitno, BOOL bitValue)                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetBit                       FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetBit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _ucByte
$C$DW$304	.dwtag  DW_TAG_variable
	.dwattr $C$DW$304, DW_AT_name("ucByte")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_ucByte")
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$304, DW_AT_location[DW_OP_reg12]

;* T     assigned to _bitno
$C$DW$305	.dwtag  DW_TAG_variable
	.dwattr $C$DW$305, DW_AT_name("bitno")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$305, DW_AT_location[DW_OP_reg22]

;* AR6   assigned to _bitValue
$C$DW$306	.dwtag  DW_TAG_variable
	.dwattr $C$DW$306, DW_AT_name("bitValue")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_bitValue")
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$306, DW_AT_location[DW_OP_reg16]

        MOVZ      AR6,AH                ; [CPU_] |445| 
        MOV       T,AL                  ; [CPU_] |445| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 446,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 446 | *ucByte &= (U16)( ~(1L<<bitno)); // 先清 0                           
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |446| 
        LSLL      ACC,T                 ; [CPU_] |446| 
        NOT       AL                    ; [CPU_] |446| 
        AND       *+XAR4[0],AL          ; [CPU_] |446| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 447,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | if(bitValue)    *ucByte |= (U16)(1L<<bitno);  // 置 1                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L39,EQ             ; [CPU_] |447| 
        ; branchcc occurs ; [] |447| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 447,column 15,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |447| 
        LSLL      ACC,T                 ; [CPU_] |447| 
        OR        *+XAR4[0],AL          ; [CPU_] |447| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 448,column 1,is_stmt,isa 0
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$300, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$300, DW_AT_TI_end_line(0x1c0)
	.dwattr $C$DW$300, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$300

	.sect	".text"
	.clink
	.global	_GetBitValue

$C$DW$308	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$308, DW_AT_name("GetBitValue")
	.dwattr $C$DW$308, DW_AT_low_pc(_GetBitValue)
	.dwattr $C$DW$308, DW_AT_high_pc(0x00)
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_GetBitValue")
	.dwattr $C$DW$308, DW_AT_external
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$308, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$308, DW_AT_TI_begin_line(0x1c2)
	.dwattr $C$DW$308, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$308, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 451,column 1,is_stmt,address _GetBitValue,isa 0

	.dwfde $C$DW$CIE, _GetBitValue
$C$DW$309	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$309, DW_AT_name("ucByte")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_ucByte")
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg12]

$C$DW$310	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$310, DW_AT_name("bitno")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$310, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 450 | int GetBitValue(U16 *ucByte,U16 bitno)                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetBitValue                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetBitValue:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _ucByte
$C$DW$311	.dwtag  DW_TAG_variable
	.dwattr $C$DW$311, DW_AT_name("ucByte")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_ucByte")
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$311, DW_AT_location[DW_OP_reg12]

;* T     assigned to _bitno
$C$DW$312	.dwtag  DW_TAG_variable
	.dwattr $C$DW$312, DW_AT_name("bitno")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$312, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 452 | U16 ix = *ucByte & (U16)( 1L<<bitno); // 取值                        
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |451| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 453,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 453 | if(ix)  return 1;       // 1 则返回 1                               
; 454 | else    return 0;       // 0 则返回 0                               
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |453| 
        LSLL      ACC,T                 ; [CPU_] |453| 
        MOVB      AH,#0                 ; [CPU_] |453| 
        AND       AL,*+XAR4[0]          ; [CPU_] |453| 
        CMPB      AL,#0                 ; [CPU_] |453| 
        B         $C$L40,EQ             ; [CPU_] |453| 
        ; branchcc occurs ; [] |453| 
        MOVB      AH,#1                 ; [CPU_] |453| 
$C$L40:    
        MOV       AL,AH                 ; [CPU_] |453| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 455,column 1,is_stmt,isa 0
$C$DW$313	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$313, DW_AT_low_pc(0x00)
	.dwattr $C$DW$313, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$308, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$308, DW_AT_TI_end_line(0x1c7)
	.dwattr $C$DW$308, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$308

	.sect	".text"
	.clink
	.global	_MakeBitMask

$C$DW$314	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$314, DW_AT_name("MakeBitMask")
	.dwattr $C$DW$314, DW_AT_low_pc(_MakeBitMask)
	.dwattr $C$DW$314, DW_AT_high_pc(0x00)
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_MakeBitMask")
	.dwattr $C$DW$314, DW_AT_external
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$314, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$314, DW_AT_TI_begin_line(0x1ca)
	.dwattr $C$DW$314, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$314, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 459,column 1,is_stmt,address _MakeBitMask,isa 0

	.dwfde $C$DW$CIE, _MakeBitMask
$C$DW$315	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$315, DW_AT_name("bitno")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 458 | U16 MakeBitMask(U16 bitno)                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MakeBitMask                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MakeBitMask:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* T     assigned to _bitno
$C$DW$316	.dwtag  DW_TAG_variable
	.dwattr $C$DW$316, DW_AT_name("bitno")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 460 | U16 mask;                                                              
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |459| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 461,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | if(bitno > 15) return 0;        // 超 15 位 为 0                    
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |461| 
        B         $C$L41,LOS            ; [CPU_] |461| 
        ; branchcc occurs ; [] |461| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 461,column 17,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |461| 
        B         $C$L42,UNC            ; [CPU_] |461| 
        ; branch occurs ; [] |461| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | mask = (1L<<bitno);                                                    
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |462| 
        LSLL      ACC,T                 ; [CPU_] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | return mask;                                                           
;----------------------------------------------------------------------
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 464,column 1,is_stmt,isa 0
$C$DW$317	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$317, DW_AT_low_pc(0x00)
	.dwattr $C$DW$317, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$314, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$314, DW_AT_TI_end_line(0x1d0)
	.dwattr $C$DW$314, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$314

	.sect	".text"
	.clink
	.global	_GetMachineMotors

$C$DW$318	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$318, DW_AT_name("GetMachineMotors")
	.dwattr $C$DW$318, DW_AT_low_pc(_GetMachineMotors)
	.dwattr $C$DW$318, DW_AT_high_pc(0x00)
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_GetMachineMotors")
	.dwattr $C$DW$318, DW_AT_external
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$318, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$318, DW_AT_TI_begin_line(0x1d3)
	.dwattr $C$DW$318, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$318, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 468,column 1,is_stmt,address _GetMachineMotors,isa 0

	.dwfde $C$DW$CIE, _GetMachineMotors
;----------------------------------------------------------------------
; 467 | U16 GetMachineMotors()  //   取  电机 控制 值                    
; 469 | int i ;                                                                
; 470 | int sockethead;                                                        
; 472 | // 定 X,Y,X1 电机                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetMachineMotors             FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_GetMachineMotors:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _i
$C$DW$319	.dwtag  DW_TAG_variable
	.dwattr $C$DW$319, DW_AT_name("i")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$319, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 473,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 473 | MotorsFlags = 0;                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       @_MotorsFlags,#0      ; [CPU_] |473| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 474,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 474 | if(!ISSV485CMD) return MotorsFlags;     // 伺服 不 使用 485 通信
;----------------------------------------------------------------------
        MOVB      XAR0,#201             ; [CPU_] |474| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |474| 
        TBIT      *+XAR4[AR0],#0        ; [CPU_] |474| 
        B         $C$L43,TC             ; [CPU_] |474| 
        ; branchcc occurs ; [] |474| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 474,column 18,is_stmt,isa 0
        MOV       AL,@_MotorsFlags      ; [CPU_] |474| 
        B         $C$L66,UNC            ; [CPU_] |474| 
        ; branch occurs ; [] |474| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 475,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | if(ENABLEXY485) // 允许                                              
;----------------------------------------------------------------------
        MOVB      XAR0,#201             ; [CPU_] |475| 
        TBIT      *+XAR4[AR0],#1        ; [CPU_] |475| 
        B         $C$L44,NTC            ; [CPU_] |475| 
        ; branchcc occurs ; [] |475| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 477,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 477 | SetBit(&MotorsFlags,XM,1);      // X motor                             
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |477| 
        MOVB      AH,#1                 ; [CPU_] |477| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |477| 
$C$DW$320	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$320, DW_AT_low_pc(0x00)
	.dwattr $C$DW$320, DW_AT_name("_SetBit")
	.dwattr $C$DW$320, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |477| 
        ; call occurs [#_SetBit] ; [] |477| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 478,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 478 | SetBit(&MotorsFlags,YM,1);      // y motor                             
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |478| 
        MOVB      AH,#1                 ; [CPU_] |478| 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_name("_SetBit")
	.dwattr $C$DW$321, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |478| 
        ; call occurs [#_SetBit] ; [] |478| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 480,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 480 | switch(MachineModel)                                                   
; 482 |         case GLK_MACHINE:       //                                     
; 483 |                 if(!(DisX2AxisReset || GLS || GLT) && ENABLEXY485) // �
;     | �� 禁止 X1, 非 GLS(GLK 子号 1) , 非 GLT (GLK 子号 2)           
; 484 |                         SetBit(&MotorsFlags,X1M,1);     // X1 motor    
; 485 |                 SetBit(&MotorsFlags,Z1M,1);     // 方向              
; 486 |                 SetBit(&MotorsFlags,ZDM,1);     // 裁刀 ,.           
; 487 |                 SetBit(&MotorsFlags,GCM,1);     // 过窗              
; 488 |                 return MotorsFlags;                                    
; 490 |         case SC_MACHINE:                                               
; 491 |                 if(!DisX2AxisReset)     // 未禁止 X1                
; 492 |                         SetBit(&MotorsFlags,X1M,1);     // X1 motor    
; 493 |                 SetBit(&MotorsFlags,Z1M,1);     // 方向              
; 494 |                 return MotorsFlags;                                    
; 495 |         case SC_TMACHINE:       //                                     
; 496 |                 if(!DisX2AxisReset)     // 未禁止 X1                
; 497 |                         SetBit(&MotorsFlags,X1M,1);     // X1 motor    
; 498 |                 SetBit(&MotorsFlags,Z1M,1);     // 方向              
; 499 |                 return MotorsFlags;                                    
; 500 |         case BK_MACHINE:                                               
; 501 |         case PK2_MACHINE:                                              
; 502 |         case BKM_MACHINE: // BKM 已不支持                          
; 503 |         case SK_MACHINE:                                               
; 504 |                 break;                                                 
; 505 |         case TK_MACHINE:                                               
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |480| 
        CMPB      AL,#11                ; [CPU_] |480| 
        B         $C$L64,EQ             ; [CPU_] |480| 
        ; branchcc occurs ; [] |480| 
        CMPB      AL,#12                ; [CPU_] |480| 
        B         $C$L62,EQ             ; [CPU_] |480| 
        ; branchcc occurs ; [] |480| 
        CMPB      AL,#13                ; [CPU_] |480| 
        B         $C$L60,EQ             ; [CPU_] |480| 
        ; branchcc occurs ; [] |480| 
        CMPB      AL,#34                ; [CPU_] |480| 
        B         $C$L45,NEQ            ; [CPU_] |480| 
        ; branchcc occurs ; [] |480| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 506,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | if(TK3S_MACHINE)        // TK3S 需 X1                                 
;----------------------------------------------------------------------
        CMPB      AL,#34                ; [CPU_] |506| 
        B         $C$L45,NEQ            ; [CPU_] |506| 
        ; branchcc occurs ; [] |506| 
        MOV       AL,@_SpecialPara+47   ; [CPU_] |506| 
        ANDB      AL,#0x03              ; [CPU_] |506| 
        CMPB      AL,#1                 ; [CPU_] |506| 
        B         $C$L45,NEQ            ; [CPU_] |506| 
        ; branchcc occurs ; [] |506| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 507,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 507 | SetBit(&MotorsFlags,X1M,1);     // X1 motor                            
; 508 | break;                                                                 
; 509 | default:                                                               
; 510 | break;                                                                 
; 512 | //------- 定 机 头 电机 --------------------                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |507| 
        MOVB      AH,#1                 ; [CPU_] |507| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |507| 
$C$DW$322	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_name("_SetBit")
	.dwattr $C$DW$322, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |507| 
        ; call occurs [#_SetBit] ; [] |507| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 513,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | if(!IsThereHead()) return MotorsFlags;  // 无机 头                  
;----------------------------------------------------------------------
$C$DW$323	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$323, DW_AT_low_pc(0x00)
	.dwattr $C$DW$323, DW_AT_name("_IsThereHead")
	.dwattr $C$DW$323, DW_AT_TI_call

        LCR       #_IsThereHead         ; [CPU_] |513| 
        ; call occurs [#_IsThereHead] ; [] |513| 
        CMPB      AL,#0                 ; [CPU_] |513| 
        B         $C$L46,NEQ            ; [CPU_] |513| 
        ; branchcc occurs ; [] |513| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 513,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 515 | //-----------机头-----BK,SK,TK----机  -------------------------     
;----------------------------------------------------------------------
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |513| 
        B         $C$L66,UNC            ; [CPU_] |513| 
        ; branch occurs ; [] |513| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 516,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | for(i=0;i<4;i++)  //  485 总线 控制 位                            
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |516| 
        MOV       AL,AR1                ; [CPU_] |516| 
        CMPB      AL,#4                 ; [CPU_] |516| 
        B         $C$L59,GEQ            ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 518,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | sockethead = GetSocketheadModel(i);  // 从 SpecialPara中取          
;----------------------------------------------------------------------
$C$DW$324	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$324, DW_AT_low_pc(0x00)
	.dwattr $C$DW$324, DW_AT_name("_GetSocketheadModel")
	.dwattr $C$DW$324, DW_AT_TI_call

        LCR       #_GetSocketheadModel  ; [CPU_] |518| 
        ; call occurs [#_GetSocketheadModel] ; [] |518| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 519,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | switch(sockethead)                                                     
; 521 |         case GLKHEAD:                                                  
; 522 |         case SCTHEAD:  // sct 机头                                   
; 523 |         case NOHEAD:    //无机头                                    
; 524 |                 break;                                                 
; 525 |         case MAXONHEAD: // 无 485 通信                              
; 526 |                 break;                                                 
; 527 |         case ZRESETHEAD:        // 伺服电 Z 复位信号 复位     
; 528 |         case DELTAHEAD:  // 只设报警信号                         
; 529 |         case PTMHEAD:   //PTM  有 高 度 及 旋 转                 
; 530 |         case DBLHMILLHEAD:      // 双高度 delta 铣刀机头        
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |519| 
        B         $C$L48,GT             ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        CMPB      AL,#9                 ; [CPU_] |519| 
        B         $C$L49,GEQ            ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        CMPB      AL,#2                 ; [CPU_] |519| 
        B         $C$L49,EQ             ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        CMPB      AL,#3                 ; [CPU_] |519| 
        B         $C$L52,EQ             ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        CMPB      AL,#8                 ; [CPU_] |519| 
        B         $C$L55,EQ             ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        B         $C$L58,UNC            ; [CPU_] |519| 
        ; branch occurs ; [] |519| 
$C$L48:    
        CMPB      AL,#11                ; [CPU_] |519| 
        B         $C$L52,EQ             ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
        CMPB      AL,#13                ; [CPU_] |519| 
        B         $C$L58,NEQ            ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 531,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 531 | if(i == 0)      {SetBit(&MotorsFlags,Z1M,1); SetBit(&MotorsFlags,U1M,1)
;     | ;}       // 旋转 高度  485 总线控制 位                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L50,NEQ            ; [CPU_] |531| 
        ; branchcc occurs ; [] |531| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 531,column 17,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |531| 
        MOVB      AH,#1                 ; [CPU_] |531| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |531| 
$C$DW$325	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$325, DW_AT_low_pc(0x00)
	.dwattr $C$DW$325, DW_AT_name("_SetBit")
	.dwattr $C$DW$325, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |531| 
        ; call occurs [#_SetBit] ; [] |531| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 531,column 45,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |531| 
        MOVB      AH,#1                 ; [CPU_] |531| 
$C$DW$326	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$326, DW_AT_low_pc(0x00)
	.dwattr $C$DW$326, DW_AT_name("_SetBit")
	.dwattr $C$DW$326, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |531| 
        ; call occurs [#_SetBit] ; [] |531| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 532,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 532 | if(i == 1)      {SetBit(&MotorsFlags,Z2M,1); SetBit(&MotorsFlags,U2M,1)
;     | ;}                                                                     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |532| 
        B         $C$L51,NEQ            ; [CPU_] |532| 
        ; branchcc occurs ; [] |532| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 532,column 18,is_stmt,isa 0
        MOVB      AL,#5                 ; [CPU_] |532| 
        MOVB      AH,#1                 ; [CPU_] |532| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |532| 
$C$DW$327	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$327, DW_AT_low_pc(0x00)
	.dwattr $C$DW$327, DW_AT_name("_SetBit")
	.dwattr $C$DW$327, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |532| 
        ; call occurs [#_SetBit] ; [] |532| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 532,column 46,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |532| 
        MOVB      AH,#1                 ; [CPU_] |532| 
$C$DW$328	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$328, DW_AT_low_pc(0x00)
	.dwattr $C$DW$328, DW_AT_name("_SetBit")
	.dwattr $C$DW$328, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |532| 
        ; call occurs [#_SetBit] ; [] |532| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 533,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 533 | if(i == 2)      {SetBit(&MotorsFlags,Z3M,1); SetBit(&MotorsFlags,U3M,1)
;     | ;}                                                                     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |533| 
        B         $C$L58,NEQ            ; [CPU_] |533| 
        ; branchcc occurs ; [] |533| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 533,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 534 | break;                                                                 
; 535 | case MAM_DHEAD:         // MAM_D 无高度, 无旋转                  
; 536 | break;                                                                 
; 537 | case PTMSHEAD:  // PTMS 无 高 度 有 旋 转                        
; 538 | case PPTHEAD:  // 只旋转, 没高度 PTM 在上                      
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |533| 
        MOVB      AH,#1                 ; [CPU_] |533| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |533| 
$C$DW$329	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$329, DW_AT_low_pc(0x00)
	.dwattr $C$DW$329, DW_AT_name("_SetBit")
	.dwattr $C$DW$329, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |533| 
        ; call occurs [#_SetBit] ; [] |533| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 533,column 45,is_stmt,isa 0
        MOVB      AL,#8                 ; [CPU_] |533| 
        MOVB      AH,#1                 ; [CPU_] |533| 
$C$DW$330	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$330, DW_AT_low_pc(0x00)
	.dwattr $C$DW$330, DW_AT_name("_SetBit")
	.dwattr $C$DW$330, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |533| 
        ; call occurs [#_SetBit] ; [] |533| 
        B         $C$L58,UNC            ; [CPU_] |533| 
        ; branch occurs ; [] |533| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 539,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | if(i == 0)      {SetBit(&MotorsFlags,Z1M,1);}   // 只有  旋 转     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L53,NEQ            ; [CPU_] |539| 
        ; branchcc occurs ; [] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 539,column 17,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |539| 
        MOVB      AH,#1                 ; [CPU_] |539| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |539| 
$C$DW$331	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$331, DW_AT_low_pc(0x00)
	.dwattr $C$DW$331, DW_AT_name("_SetBit")
	.dwattr $C$DW$331, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |539| 
        ; call occurs [#_SetBit] ; [] |539| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 540,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 540 | if(i == 1)      {SetBit(&MotorsFlags,Z2M,1);}                          
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |540| 
        B         $C$L54,NEQ            ; [CPU_] |540| 
        ; branchcc occurs ; [] |540| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 540,column 18,is_stmt,isa 0
        MOVB      AL,#5                 ; [CPU_] |540| 
        MOVB      AH,#1                 ; [CPU_] |540| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |540| 
$C$DW$332	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$332, DW_AT_low_pc(0x00)
	.dwattr $C$DW$332, DW_AT_name("_SetBit")
	.dwattr $C$DW$332, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |540| 
        ; call occurs [#_SetBit] ; [] |540| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 541,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | if(i == 2)      {SetBit(&MotorsFlags,Z3M,1);}                          
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |541| 
        B         $C$L58,NEQ            ; [CPU_] |541| 
        ; branchcc occurs ; [] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 541,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | break;                                                                 
; 543 | case DELTAMILLHEAD:     // 只高度,   大铣刀 机头               
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |541| 
        MOVB      AH,#1                 ; [CPU_] |541| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |541| 
$C$DW$333	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$333, DW_AT_low_pc(0x00)
	.dwattr $C$DW$333, DW_AT_name("_SetBit")
	.dwattr $C$DW$333, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |541| 
        ; call occurs [#_SetBit] ; [] |541| 
        B         $C$L58,UNC            ; [CPU_] |541| 
        ; branch occurs ; [] |541| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 544,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | if(i == 0)      { SetBit(&MotorsFlags,U1M,1);}  // 只有 高度       
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L56,NEQ            ; [CPU_] |544| 
        ; branchcc occurs ; [] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 544,column 18,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |544| 
        MOVB      AH,#1                 ; [CPU_] |544| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |544| 
$C$DW$334	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$334, DW_AT_low_pc(0x00)
	.dwattr $C$DW$334, DW_AT_name("_SetBit")
	.dwattr $C$DW$334, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |544| 
        ; call occurs [#_SetBit] ; [] |544| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 545,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | if(i == 1)      { SetBit(&MotorsFlags,U2M,1);}                         
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |545| 
        B         $C$L57,NEQ            ; [CPU_] |545| 
        ; branchcc occurs ; [] |545| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 545,column 19,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |545| 
        MOVB      AH,#1                 ; [CPU_] |545| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |545| 
$C$DW$335	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$335, DW_AT_low_pc(0x00)
	.dwattr $C$DW$335, DW_AT_name("_SetBit")
	.dwattr $C$DW$335, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |545| 
        ; call occurs [#_SetBit] ; [] |545| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 546,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | if(i == 2)      { SetBit(&MotorsFlags,U3M,1);}                         
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |546| 
        B         $C$L58,NEQ            ; [CPU_] |546| 
        ; branchcc occurs ; [] |546| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 546,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 547 | break;                                                                 
; 548 | default:                                                               
; 549 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |546| 
        MOVB      AH,#1                 ; [CPU_] |546| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |546| 
$C$DW$336	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$336, DW_AT_low_pc(0x00)
	.dwattr $C$DW$336, DW_AT_name("_SetBit")
	.dwattr $C$DW$336, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |546| 
        ; call occurs [#_SetBit] ; [] |546| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 516,column 14,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |516| 
        MOV       AL,AR1                ; [CPU_] |516| 
        CMPB      AL,#4                 ; [CPU_] |516| 
        B         $C$L47,LT             ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 552,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 552 | return MotorsFlags;     // 返回 出错码                            
;----------------------------------------------------------------------
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |552| 
        B         $C$L66,UNC            ; [CPU_] |552| 
        ; branch occurs ; [] |552| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 483,column 4,is_stmt,isa 0
        MOVB      XAR0,#30              ; [CPU_] |483| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |483| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |483| 
        B         $C$L61,NEQ            ; [CPU_] |483| 
        ; branchcc occurs ; [] |483| 
        MOV       AL,@_SpecialPara+47   ; [CPU_] |483| 
        ANDB      AL,#0x03              ; [CPU_] |483| 
        CMPB      AL,#1                 ; [CPU_] |483| 
        B         $C$L61,EQ             ; [CPU_] |483| 
        ; branchcc occurs ; [] |483| 
        MOV       AL,@_SpecialPara+47   ; [CPU_] |483| 
        ANDB      AL,#0x03              ; [CPU_] |483| 
        CMPB      AL,#2                 ; [CPU_] |483| 
        B         $C$L61,EQ             ; [CPU_] |483| 
        ; branchcc occurs ; [] |483| 
        MOVB      XAR0,#201             ; [CPU_] |483| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |483| 
        TBIT      *+XAR4[AR0],#1        ; [CPU_] |483| 
        B         $C$L61,NTC            ; [CPU_] |483| 
        ; branchcc occurs ; [] |483| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 484,column 5,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |484| 
        MOVB      AH,#1                 ; [CPU_] |484| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |484| 
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_name("_SetBit")
	.dwattr $C$DW$337, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |484| 
        ; call occurs [#_SetBit] ; [] |484| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 485,column 4,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |485| 
        MOVB      AH,#1                 ; [CPU_] |485| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |485| 
$C$DW$338	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$338, DW_AT_low_pc(0x00)
	.dwattr $C$DW$338, DW_AT_name("_SetBit")
	.dwattr $C$DW$338, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |485| 
        ; call occurs [#_SetBit] ; [] |485| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 486,column 4,is_stmt,isa 0
        MOVB      AL,#9                 ; [CPU_] |486| 
        MOVB      AH,#1                 ; [CPU_] |486| 
$C$DW$339	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$339, DW_AT_low_pc(0x00)
	.dwattr $C$DW$339, DW_AT_name("_SetBit")
	.dwattr $C$DW$339, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |486| 
        ; call occurs [#_SetBit] ; [] |486| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 487,column 4,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |487| 
        MOVB      AH,#1                 ; [CPU_] |487| 
$C$DW$340	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$340, DW_AT_low_pc(0x00)
	.dwattr $C$DW$340, DW_AT_name("_SetBit")
	.dwattr $C$DW$340, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |487| 
        ; call occurs [#_SetBit] ; [] |487| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 488,column 4,is_stmt,isa 0
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |488| 
        B         $C$L66,UNC            ; [CPU_] |488| 
        ; branch occurs ; [] |488| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 496,column 4,is_stmt,isa 0
        MOVB      XAR0,#30              ; [CPU_] |496| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |496| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |496| 
        B         $C$L63,NEQ            ; [CPU_] |496| 
        ; branchcc occurs ; [] |496| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 497,column 5,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |497| 
        MOVB      AH,#1                 ; [CPU_] |497| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |497| 
$C$DW$341	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$341, DW_AT_low_pc(0x00)
	.dwattr $C$DW$341, DW_AT_name("_SetBit")
	.dwattr $C$DW$341, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |497| 
        ; call occurs [#_SetBit] ; [] |497| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 498,column 4,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |498| 
        MOVB      AH,#1                 ; [CPU_] |498| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |498| 
$C$DW$342	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$342, DW_AT_low_pc(0x00)
	.dwattr $C$DW$342, DW_AT_name("_SetBit")
	.dwattr $C$DW$342, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |498| 
        ; call occurs [#_SetBit] ; [] |498| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 499,column 4,is_stmt,isa 0
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |499| 
        B         $C$L66,UNC            ; [CPU_] |499| 
        ; branch occurs ; [] |499| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 491,column 4,is_stmt,isa 0
        MOVB      XAR0,#30              ; [CPU_] |491| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |491| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |491| 
        B         $C$L65,NEQ            ; [CPU_] |491| 
        ; branchcc occurs ; [] |491| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 492,column 5,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |492| 
        MOVB      AH,#1                 ; [CPU_] |492| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |492| 
$C$DW$343	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$343, DW_AT_low_pc(0x00)
	.dwattr $C$DW$343, DW_AT_name("_SetBit")
	.dwattr $C$DW$343, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |492| 
        ; call occurs [#_SetBit] ; [] |492| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 493,column 4,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |493| 
        MOVB      AH,#1                 ; [CPU_] |493| 
        MOVL      XAR4,#_MotorsFlags    ; [CPU_U] |493| 
$C$DW$344	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$344, DW_AT_low_pc(0x00)
	.dwattr $C$DW$344, DW_AT_name("_SetBit")
	.dwattr $C$DW$344, DW_AT_TI_call

        LCR       #_SetBit              ; [CPU_] |493| 
        ; call occurs [#_SetBit] ; [] |493| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 494,column 4,is_stmt,isa 0
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |494| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 553,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$345	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$345, DW_AT_low_pc(0x00)
	.dwattr $C$DW$345, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$318, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$318, DW_AT_TI_end_line(0x229)
	.dwattr $C$DW$318, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$318

	.sect	".text"
	.clink
	.global	_ReadMotorEnCoder

$C$DW$346	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$346, DW_AT_name("ReadMotorEnCoder")
	.dwattr $C$DW$346, DW_AT_low_pc(_ReadMotorEnCoder)
	.dwattr $C$DW$346, DW_AT_high_pc(0x00)
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_ReadMotorEnCoder")
	.dwattr $C$DW$346, DW_AT_external
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$346, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$346, DW_AT_TI_begin_line(0x23b)
	.dwattr $C$DW$346, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$346, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 572,column 1,is_stmt,address _ReadMotorEnCoder,isa 0

	.dwfde $C$DW$CIE, _ReadMotorEnCoder
$C$DW$347	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$347, DW_AT_name("MotorNo")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$347, DW_AT_location[DW_OP_reg0]

$C$DW$348	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$348, DW_AT_name("pval")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$348, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 571 | eMBErrorCode ReadMotorEnCoder(UCHAR MotorNo,I32 *pval) // 读 编码器
;     |  , p0-09 (0x0012) 的值                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadMotorEnCoder             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadMotorEnCoder:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _MotorNo
$C$DW$349	.dwtag  DW_TAG_variable
	.dwattr $C$DW$349, DW_AT_name("MotorNo")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$349, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 573 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 575,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |575| 
        B         $C$L67,LOS            ; [CPU_] |575| 
        ; branchcc occurs ; [] |575| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 575,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |575| 
        B         $C$L68,UNC            ; [CPU_] |575| 
        ; branch occurs ; [] |575| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 576,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 577 | // 读 p0-9(0x0012) 值 , 编码器值 , 注: p0-17 需设为 0, 否则
;     |  出错                                                                
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 578,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | return eMBReadWord(motoraddr,0x0012,pval);                             
;----------------------------------------------------------------------
        MOVB      AH,#18                ; [CPU_] |578| 
$C$DW$350	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$350, DW_AT_low_pc(0x00)
	.dwattr $C$DW$350, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$350, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |578| 
        ; call occurs [#_eMBReadWord] ; [] |578| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 579,column 1,is_stmt,isa 0
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$346, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$346, DW_AT_TI_end_line(0x243)
	.dwattr $C$DW$346, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$346

	.sect	".text"
	.clink
	.global	_ReadMotorErrorCode

$C$DW$352	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$352, DW_AT_name("ReadMotorErrorCode")
	.dwattr $C$DW$352, DW_AT_low_pc(_ReadMotorErrorCode)
	.dwattr $C$DW$352, DW_AT_high_pc(0x00)
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_ReadMotorErrorCode")
	.dwattr $C$DW$352, DW_AT_external
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$352, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$352, DW_AT_TI_begin_line(0x246)
	.dwattr $C$DW$352, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$352, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 583,column 1,is_stmt,address _ReadMotorErrorCode,isa 0

	.dwfde $C$DW$CIE, _ReadMotorErrorCode
$C$DW$353	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$353, DW_AT_name("MotorNo")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$353, DW_AT_location[DW_OP_reg0]

$C$DW$354	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$354, DW_AT_name("pval")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$354, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 582 | eMBErrorCode ReadMotorErrorCode(UCHAR MotorNo,int *pval) // 读 p0-01 (
;     | 0x0002) 的值                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadMotorErrorCode           FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadMotorErrorCode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _MotorNo
$C$DW$355	.dwtag  DW_TAG_variable
	.dwattr $C$DW$355, DW_AT_name("MotorNo")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$355, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 584 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 586,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 586 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |586| 
        B         $C$L69,LOS            ; [CPU_] |586| 
        ; branchcc occurs ; [] |586| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 586,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |586| 
        B         $C$L70,UNC            ; [CPU_] |586| 
        ; branch occurs ; [] |586| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 587,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |587| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 588,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 588 | return eMBReadBytes(motoraddr,0x0002,pval);                            
;----------------------------------------------------------------------
        MOVB      AH,#2                 ; [CPU_] |588| 
$C$DW$356	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$356, DW_AT_low_pc(0x00)
	.dwattr $C$DW$356, DW_AT_name("_eMBReadBytes")
	.dwattr $C$DW$356, DW_AT_TI_call

        LCR       #_eMBReadBytes        ; [CPU_] |588| 
        ; call occurs [#_eMBReadBytes] ; [] |588| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 589,column 1,is_stmt,isa 0
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$352, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$352, DW_AT_TI_end_line(0x24d)
	.dwattr $C$DW$352, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$352

	.sect	".text"
	.clink
	.global	_SendMerrToPC

$C$DW$358	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$358, DW_AT_name("SendMerrToPC")
	.dwattr $C$DW$358, DW_AT_low_pc(_SendMerrToPC)
	.dwattr $C$DW$358, DW_AT_high_pc(0x00)
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_SendMerrToPC")
	.dwattr $C$DW$358, DW_AT_external
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$358, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$358, DW_AT_TI_begin_line(0x253)
	.dwattr $C$DW$358, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$358, DW_AT_TI_max_frame_size(-112)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 596,column 1,is_stmt,address _SendMerrToPC,isa 0

	.dwfde $C$DW$CIE, _SendMerrToPC
$C$DW$359	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$359, DW_AT_name("Sendbit")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_Sendbit")
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$359, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 595 | int SendMerrToPC(int Sendbit) //送 到 PC                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SendMerrToPC                 FR SIZE: 110           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 101 Auto,  6 SOE     *
;***************************************************************

_SendMerrToPC:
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
        ADDB      SP,#104               ; [CPU_U] 
	.dwcfi	cfa_offset, -112
$C$DW$360	.dwtag  DW_TAG_variable
	.dwattr $C$DW$360, DW_AT_name("Sendbit")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_Sendbit")
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$360, DW_AT_location[DW_OP_breg20 -104]

;* AR3   assigned to _i
$C$DW$361	.dwtag  DW_TAG_variable
	.dwattr $C$DW$361, DW_AT_name("i")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$361, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _j
$C$DW$362	.dwtag  DW_TAG_variable
	.dwattr $C$DW$362, DW_AT_name("j")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$362, DW_AT_location[DW_OP_reg6]

$C$DW$363	.dwtag  DW_TAG_variable
	.dwattr $C$DW$363, DW_AT_name("str")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$197)
	.dwattr $C$DW$363, DW_AT_location[DW_OP_breg20 -103]

;----------------------------------------------------------------------
; 597 | char str[100]; // 16*6=96 字节                                       
; 598 | int i,j;                                                               
;----------------------------------------------------------------------
        MOVL      XAR0,#8               ; [CPU_] |596| 
        MOV       *+FP[AR0],AL          ; [CPU_] |596| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 600,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 600 | if(Sendbit)                                                            
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |600| 
        B         $C$L75,EQ             ; [CPU_] |600| 
        ; branchcc occurs ; [] |600| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 602,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 602 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |602| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 603,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 603 | for(i=0;i<16;i++)                                                      
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |603| 
        MOV       AL,AR3                ; [CPU_] |603| 
        CMPB      AL,#16                ; [CPU_] |603| 
        B         $C$L74,GEQ            ; [CPU_] |603| 
        ; branchcc occurs ; [] |603| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 605,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 605 | if(Sendbit & MakeBitMask(i) ) // 0xFFFF 未初始化, && SVstates[i] !=
;     |  -1 x1为0 , x为 1                                                    
; 607 |         j += sprintf(&str[j],"%hX,",SVstates[i]);                      
; 608 | }else{                                                                 
; 609 |         //str[j++] = '0';                                              
;----------------------------------------------------------------------
$C$DW$364	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$364, DW_AT_low_pc(0x00)
	.dwattr $C$DW$364, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$364, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |605| 
        ; call occurs [#_MakeBitMask] ; [] |605| 
        MOVL      XAR0,#8               ; [CPU_] |605| 
        AND       AL,*+FP[AR0]          ; [CPU_] |605| 
        B         $C$L72,NEQ            ; [CPU_] |605| 
        ; branchcc occurs ; [] |605| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 610,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 610 | str[j++] = ',';                                                        
; 613 | //printf(str);  // use for debug 显示, debug , 查看 格式 是否�
;     | �确                                                                   
;----------------------------------------------------------------------
        MOVZ      AR6,AR1               ; [CPU_] |610| 
        MOVZ      AR4,SP                ; [CPU_] |610| 
        MOVB      AL,#1                 ; [CPU_] |610| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |610| 
        SUBB      XAR4,#103             ; [CPU_U] |610| 
        MOVZ      AR1,AL                ; [CPU_] |610| 
        MOVU      ACC,AR4               ; [CPU_] |610| 
        ADD       ACC,AR6               ; [CPU_] |610| 
        MOVL      XAR4,ACC              ; [CPU_] |610| 
        MOVB      *+XAR4[0],#44,UNC     ; [CPU_] |610| 
        B         $C$L73,UNC            ; [CPU_] |610| 
        ; branch occurs ; [] |610| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 607,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |607| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |607| 
        MOVL      XAR4,#_SVstates       ; [CPU_U] |607| 
        MOVL      ACC,XAR4              ; [CPU_] |607| 
        MOVZ      AR4,SP                ; [CPU_] |607| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR3               ; [CPU_] |607| 
        MOVL      XAR7,ACC              ; [CPU_] |607| 
        SUBB      XAR4,#103             ; [CPU_U] |607| 
        MOV       AL,*XAR7              ; [CPU_] |607| 
        MOV       *-SP[3],AL            ; [CPU_] |607| 
        MOVU      ACC,AR4               ; [CPU_] |607| 
        ADD       ACC,AR1               ; [CPU_] |607| 
        MOVL      XAR4,ACC              ; [CPU_] |607| 
$C$DW$365	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$365, DW_AT_low_pc(0x00)
	.dwattr $C$DW$365, DW_AT_name("_sprintf")
	.dwattr $C$DW$365, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |607| 
        ; call occurs [#_sprintf] ; [] |607| 
        ADD       AR1,AL                ; [CPU_] |607| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 603,column 16,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |603| 
        MOV       AL,AR3                ; [CPU_] |603| 
        CMPB      AL,#16                ; [CPU_] |603| 
        B         $C$L71,LT             ; [CPU_] |603| 
        ; branchcc occurs ; [] |603| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 614,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 614 | SendDatasToSCIA_2(READSVSTATE ,Sendbit,j,str);  // 该函有 阻止 线
;     | 程 切换 锁 . 向 PC 发送 错误码                               
;----------------------------------------------------------------------
        MOVL      XAR0,#8               ; [CPU_] |614| 
        MOVZ      AR4,SP                ; [CPU_] |614| 
        MOVB      AL,#28                ; [CPU_] |614| 
        MOVZ      AR5,AR1               ; [CPU_] |614| 
        MOV       AH,*+FP[AR0]          ; [CPU_] |614| 
        SUBB      XAR4,#103             ; [CPU_U] |614| 
        MOVZ      AR4,AR4               ; [CPU_] |614| 
$C$DW$366	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$366, DW_AT_low_pc(0x00)
	.dwattr $C$DW$366, DW_AT_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$366, DW_AT_TI_call

        LCR       #_SendDatasToSCIA_2   ; [CPU_] |614| 
        ; call occurs [#_SendDatasToSCIA_2] ; [] |614| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 616,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | return j;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |616| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 617,column 1,is_stmt,isa 0
        SUBB      SP,#104               ; [CPU_U] 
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
$C$DW$367	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$367, DW_AT_low_pc(0x00)
	.dwattr $C$DW$367, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$358, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$358, DW_AT_TI_end_line(0x269)
	.dwattr $C$DW$358, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$358

	.sect	".text"
	.clink
	.global	_ReadAllMotorErrorCode

$C$DW$368	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$368, DW_AT_name("ReadAllMotorErrorCode")
	.dwattr $C$DW$368, DW_AT_low_pc(_ReadAllMotorErrorCode)
	.dwattr $C$DW$368, DW_AT_high_pc(0x00)
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_ReadAllMotorErrorCode")
	.dwattr $C$DW$368, DW_AT_external
	.dwattr $C$DW$368, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$368, DW_AT_TI_begin_line(0x26c)
	.dwattr $C$DW$368, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$368, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 621,column 1,is_stmt,address _ReadAllMotorErrorCode,isa 0

	.dwfde $C$DW$CIE, _ReadAllMotorErrorCode
$C$DW$369	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$369, DW_AT_name("userBit")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_userBit")
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$369, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 620 | void ReadAllMotorErrorCode(int userBit)  //  TimeDispatch_TSK 的 Mtime
;     | Dispatch 不能调用 call , 因为 有等待                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadAllMotorErrorCode        FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_ReadAllMotorErrorCode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _bitFlag
$C$DW$370	.dwtag  DW_TAG_variable
	.dwattr $C$DW$370, DW_AT_name("bitFlag")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_bitFlag")
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$370, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _i
$C$DW$371	.dwtag  DW_TAG_variable
	.dwattr $C$DW$371, DW_AT_name("i")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$371, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 622,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 622 | int bitFlag = (MotorsFlags & userBit);                                 
; 623 | int i;                                                                 
; 625 | //------ 设置 X1,X,Y 电机 监控 值 ----------                    
;----------------------------------------------------------------------
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        AND       AL,@_MotorsFlags      ; [CPU_] |622| 
        MOVZ      AR2,AL                ; [CPU_] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 626,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | for(i=0;i<16;i++)                                                      
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |626| 
        MOV       AL,AR1                ; [CPU_] |626| 
        CMPB      AL,#16                ; [CPU_] |626| 
        B         $C$L78,GEQ            ; [CPU_] |626| 
        ; branchcc occurs ; [] |626| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 628,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | if(bitFlag & MakeBitMask(i)) // x1为0 , x为 1                        
;----------------------------------------------------------------------
$C$DW$372	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$372, DW_AT_low_pc(0x00)
	.dwattr $C$DW$372, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$372, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |628| 
        ; call occurs [#_MakeBitMask] ; [] |628| 
        AND       AL,AR2                ; [CPU_] |628| 
        B         $C$L77,EQ             ; [CPU_] |628| 
        ; branchcc occurs ; [] |628| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 630,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | ReadMotorErrorCode(i,&SVstates[i]);     // 预监控对象             
; 633 | //----------送到 PC -----------------                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_SVstates       ; [CPU_U] |630| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |630| 
        ADD       ACC,AR1               ; [CPU_] |630| 
        MOVL      XAR4,ACC              ; [CPU_] |630| 
        MOV       AL,AR1                ; [CPU_] |630| 
$C$DW$373	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$373, DW_AT_low_pc(0x00)
	.dwattr $C$DW$373, DW_AT_name("_ReadMotorErrorCode")
	.dwattr $C$DW$373, DW_AT_TI_call

        LCR       #_ReadMotorErrorCode  ; [CPU_] |630| 
        ; call occurs [#_ReadMotorErrorCode] ; [] |630| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 626,column 15,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |626| 
        MOV       AL,AR1                ; [CPU_] |626| 
        CMPB      AL,#16                ; [CPU_] |626| 
        B         $C$L76,LT             ; [CPU_] |626| 
        ; branchcc occurs ; [] |626| 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 634,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | SendMerrToPC(bitFlag); // 送到 pc                                    
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |634| 
$C$DW$374	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$374, DW_AT_low_pc(0x00)
	.dwattr $C$DW$374, DW_AT_name("_SendMerrToPC")
	.dwattr $C$DW$374, DW_AT_TI_call

        LCR       #_SendMerrToPC        ; [CPU_] |634| 
        ; call occurs [#_SendMerrToPC] ; [] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 636,column 1,is_stmt,isa 0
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
	.dwattr $C$DW$368, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$368, DW_AT_TI_end_line(0x27c)
	.dwattr $C$DW$368, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$368

	.sect	".text"
	.clink
	.global	_ReadMotorTorque

$C$DW$376	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$376, DW_AT_name("ReadMotorTorque")
	.dwattr $C$DW$376, DW_AT_low_pc(_ReadMotorTorque)
	.dwattr $C$DW$376, DW_AT_high_pc(0x00)
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_ReadMotorTorque")
	.dwattr $C$DW$376, DW_AT_external
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$376, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$376, DW_AT_TI_begin_line(0x27f)
	.dwattr $C$DW$376, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$376, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 640,column 1,is_stmt,address _ReadMotorTorque,isa 0

	.dwfde $C$DW$CIE, _ReadMotorTorque
$C$DW$377	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$377, DW_AT_name("MotorNo")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$377, DW_AT_location[DW_OP_reg0]

$C$DW$378	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$378, DW_AT_name("pval")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$378, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 639 | eMBErrorCode ReadMotorTorque(UCHAR MotorNo,int *pval) // 读 力矩 , p
;     | 0-10 (0x0014) 的值                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadMotorTorque              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadMotorTorque:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _MotorNo
$C$DW$379	.dwtag  DW_TAG_variable
	.dwattr $C$DW$379, DW_AT_name("MotorNo")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$379, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 641 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 643,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |643| 
        B         $C$L79,LOS            ; [CPU_] |643| 
        ; branchcc occurs ; [] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 643,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |643| 
        B         $C$L80,UNC            ; [CPU_] |643| 
        ; branch occurs ; [] |643| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 644,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 644 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 645 | // 读 p0-10(0x0014) 值                                               
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |644| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 646,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | return eMBReadBytes(motoraddr,0x0014,pval);                            
;----------------------------------------------------------------------
        MOVB      AH,#20                ; [CPU_] |646| 
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_name("_eMBReadBytes")
	.dwattr $C$DW$380, DW_AT_TI_call

        LCR       #_eMBReadBytes        ; [CPU_] |646| 
        ; call occurs [#_eMBReadBytes] ; [] |646| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 647,column 1,is_stmt,isa 0
$C$DW$381	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$381, DW_AT_low_pc(0x00)
	.dwattr $C$DW$381, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$376, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$376, DW_AT_TI_end_line(0x287)
	.dwattr $C$DW$376, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$376

	.sect	".text"
	.clink
	.global	_ReadMotorInputPls

$C$DW$382	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$382, DW_AT_name("ReadMotorInputPls")
	.dwattr $C$DW$382, DW_AT_low_pc(_ReadMotorInputPls)
	.dwattr $C$DW$382, DW_AT_high_pc(0x00)
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_ReadMotorInputPls")
	.dwattr $C$DW$382, DW_AT_external
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$382, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$382, DW_AT_TI_begin_line(0x28a)
	.dwattr $C$DW$382, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$382, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 651,column 1,is_stmt,address _ReadMotorInputPls,isa 0

	.dwfde $C$DW$CIE, _ReadMotorInputPls
$C$DW$383	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$383, DW_AT_name("MotorNo")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$383, DW_AT_location[DW_OP_reg0]

$C$DW$384	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$384, DW_AT_name("pval")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_pval")
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$384, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 650 | eMBErrorCode ReadMotorInputPls(UCHAR MotorNo,I32 *pval) // 读 输入�
;     | � 冲 , p0-11 (0x0016) 的值                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadMotorInputPls            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadMotorInputPls:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _MotorNo
$C$DW$385	.dwtag  DW_TAG_variable
	.dwattr $C$DW$385, DW_AT_name("MotorNo")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$385, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 652 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 654,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 654 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |654| 
        B         $C$L81,LOS            ; [CPU_] |654| 
        ; branchcc occurs ; [] |654| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 654,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |654| 
        B         $C$L82,UNC            ; [CPU_] |654| 
        ; branch occurs ; [] |654| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 655,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 656 | // 读 p0-11(0x0016) 值                                               
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 657,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 657 | return eMBReadWord(motoraddr,0x0016,pval);                             
;----------------------------------------------------------------------
        MOVB      AH,#22                ; [CPU_] |657| 
$C$DW$386	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$386, DW_AT_low_pc(0x00)
	.dwattr $C$DW$386, DW_AT_name("_eMBReadWord")
	.dwattr $C$DW$386, DW_AT_TI_call

        LCR       #_eMBReadWord         ; [CPU_] |657| 
        ; call occurs [#_eMBReadWord] ; [] |657| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 658,column 1,is_stmt,isa 0
$C$DW$387	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$387, DW_AT_low_pc(0x00)
	.dwattr $C$DW$387, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$382, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$382, DW_AT_TI_end_line(0x292)
	.dwattr $C$DW$382, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$382

	.sect	".text"
	.clink
	.global	_WritePLCPara

$C$DW$388	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$388, DW_AT_name("WritePLCPara")
	.dwattr $C$DW$388, DW_AT_low_pc(_WritePLCPara)
	.dwattr $C$DW$388, DW_AT_high_pc(0x00)
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_WritePLCPara")
	.dwattr $C$DW$388, DW_AT_external
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$388, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$388, DW_AT_TI_begin_line(0x296)
	.dwattr $C$DW$388, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$388, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 663,column 1,is_stmt,address _WritePLCPara,isa 0

	.dwfde $C$DW$CIE, _WritePLCPara
$C$DW$389	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$389, DW_AT_name("DataAddr")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_DataAddr")
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$389, DW_AT_location[DW_OP_reg0]

$C$DW$390	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$390, DW_AT_name("data")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$390, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 662 | eMBErrorCode WritePLCPara(U16 DataAddr,int data) // p0-17, p0-9 设置
;     | 编码器 为 监控 对象                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePLCPara                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_WritePLCPara:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR6   assigned to _DataAddr
$C$DW$391	.dwtag  DW_TAG_variable
	.dwattr $C$DW$391, DW_AT_name("DataAddr")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_DataAddr")
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$391, DW_AT_location[DW_OP_reg16]

;* AL    assigned to _data
$C$DW$392	.dwtag  DW_TAG_variable
	.dwattr $C$DW$392, DW_AT_name("data")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$392, DW_AT_location[DW_OP_reg0]

$C$DW$393	.dwtag  DW_TAG_variable
	.dwattr $C$DW$393, DW_AT_name("val")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$393, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 664 | UCHAR Machineaddr = 0x50;                                              
;----------------------------------------------------------------------
        MOVZ      AR6,AH                ; [CPU_] |663| 
        MOV       AH,AL                 ; [CPU_] |663| 
        MOV       AL,AR6                ; [CPU_] |663| 
        MOVZ      AR6,AH                ; [CPU_] |663| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 665,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | long val = data; //  值                                               
; 666 | // 设置 p0-17（0x0022) = 0; 指向 编码器                        
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |665| 
        MOVL      *-SP[2],ACC           ; [CPU_] |665| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 667,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 667 | return eMBWriteBytes(Machineaddr,DataAddr,&val); //                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |667| 
        MOVB      AL,#80                ; [CPU_] |667| 
        SUBB      XAR4,#2               ; [CPU_U] |667| 
        MOV       AH,AR6                ; [CPU_] |667| 
        MOVZ      AR4,AR4               ; [CPU_] |667| 
$C$DW$394	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$394, DW_AT_low_pc(0x00)
	.dwattr $C$DW$394, DW_AT_name("_eMBWriteBytes")
	.dwattr $C$DW$394, DW_AT_TI_call

        LCR       #_eMBWriteBytes       ; [CPU_] |667| 
        ; call occurs [#_eMBWriteBytes] ; [] |667| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 668,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$395	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$395, DW_AT_low_pc(0x00)
	.dwattr $C$DW$395, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$388, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$388, DW_AT_TI_end_line(0x29c)
	.dwattr $C$DW$388, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$388

	.sect	".text"
	.clink
	.global	_WritePLCPressure

$C$DW$396	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$396, DW_AT_name("WritePLCPressure")
	.dwattr $C$DW$396, DW_AT_low_pc(_WritePLCPressure)
	.dwattr $C$DW$396, DW_AT_high_pc(0x00)
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_WritePLCPressure")
	.dwattr $C$DW$396, DW_AT_external
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$396, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$396, DW_AT_TI_begin_line(0x29e)
	.dwattr $C$DW$396, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$396, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 671,column 1,is_stmt,address _WritePLCPressure,isa 0

	.dwfde $C$DW$CIE, _WritePLCPressure
$C$DW$397	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$397, DW_AT_name("Penno")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_Penno")
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$397, DW_AT_location[DW_OP_reg0]

$C$DW$398	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$398, DW_AT_name("HLevelTime")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$398, DW_AT_location[DW_OP_reg1]

$C$DW$399	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$399, DW_AT_name("FaillingPressure")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_FaillingPressure")
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$399, DW_AT_location[DW_OP_reg12]

$C$DW$400	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$400, DW_AT_name("NormalPressure")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$400, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 670 | int WritePLCPressure(int Penno,int HLevelTime,U16 FaillingPressure,U16
;     | NormalPressure)  // 写 PLC 刀压, FaillingPressure 暂时不写      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePLCPressure             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_WritePLCPressure:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR7   assigned to _Penno
$C$DW$401	.dwtag  DW_TAG_variable
	.dwattr $C$DW$401, DW_AT_name("Penno")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_Penno")
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$401, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _HLevelTime
$C$DW$402	.dwtag  DW_TAG_variable
	.dwattr $C$DW$402, DW_AT_name("HLevelTime")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$402, DW_AT_location[DW_OP_reg16]

;* AL    assigned to _NormalPressure
$C$DW$403	.dwtag  DW_TAG_variable
	.dwattr $C$DW$403, DW_AT_name("NormalPressure")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$403, DW_AT_location[DW_OP_reg0]

;* AR2   assigned to _PressureClass
$C$DW$404	.dwtag  DW_TAG_variable
	.dwattr $C$DW$404, DW_AT_name("PressureClass")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_PressureClass")
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$404, DW_AT_location[DW_OP_reg8]

;* AH    assigned to _dataAddr1
$C$DW$405	.dwtag  DW_TAG_variable
	.dwattr $C$DW$405, DW_AT_name("dataAddr1")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_dataAddr1")
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$405, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _dataAddr2
$C$DW$406	.dwtag  DW_TAG_variable
	.dwattr $C$DW$406, DW_AT_name("dataAddr2")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_dataAddr2")
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$406, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 672 | eMBErrorCode errCode = MB_ENOERR; //                                   
; 673 | int PressureClass;                                                     
; 674 | int dataAddr1,dataAddr2;                                               
; 676 | //------图文刀   --------                                           
;----------------------------------------------------------------------
        MOVZ      AR7,AL                ; [CPU_] |671| 
        MOVZ      AR6,AH                ; [CPU_] |671| 
        MOV       AL,AR5                ; [CPU_] |671| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 677,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 677 | if(!b485Ini)    return SUCCEED;         // 未初始化则跳过       
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AH,@_b485Ini          ; [CPU_] |677| 
        B         $C$L83,NEQ            ; [CPU_] |677| 
        ; branchcc occurs ; [] |677| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 677,column 15,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |677| 
        B         $C$L91,UNC            ; [CPU_] |677| 
        ; branch occurs ; [] |677| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 678,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 678 | if(Penno == 1)  {                                                      
; 679 |         dataAddr1 = 0x11F6;                                            
; 680 |         dataAddr2 = 0x11F4;                                            
; 681 | }else{                                                                 
;----------------------------------------------------------------------
        MOV       AH,AR7                ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |678| 
        B         $C$L84,EQ             ; [CPU_] |678| 
        ; branchcc occurs ; [] |678| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 682,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 682 | dataAddr1 = 0x11FA;                                                    
;----------------------------------------------------------------------
        MOV       AH,#4602              ; [CPU_] |682| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 683,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 683 | dataAddr2 = 0x11F8;                                                    
; 685 | //-----------------------------------                                  
;----------------------------------------------------------------------
        MOVL      XAR1,#4600            ; [CPU_] |683| 
        B         $C$L85,UNC            ; [CPU_] |683| 
        ; branch occurs ; [] |683| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 679,column 3,is_stmt,isa 0
        MOV       AH,#4598              ; [CPU_] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 680,column 3,is_stmt,isa 0
        MOVL      XAR1,#4596            ; [CPU_] |680| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 686,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 686 | NormalPressure /= 2;                                                   
;----------------------------------------------------------------------
        LSR       AL,1                  ; [CPU_] |686| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 687,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 687 | NormalPressure -= 10;                                                  
; 688 | if(NormalPressure == 0)         PressureClass = 1;                     
;----------------------------------------------------------------------
        ADDB      AL,#-10               ; [CPU_] |687| 
        B         $C$L87,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 689,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 689 | else if(NormalPressure > 5)     PressureClass = 5;                     
;----------------------------------------------------------------------
        CMPB      AL,#5                 ; [CPU_] |689| 
        B         $C$L86,HI             ; [CPU_] |689| 
        ; branchcc occurs ; [] |689| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 690,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | else                                            PressureClass = NormalP
;     | ressure;                                                               
; 691 | errCode = WritePLCPara(dataAddr1,HLevelTime); // 11F6 即 D502 落刀�
;     | �间 unit:ms                                                           
;----------------------------------------------------------------------
        MOVZ      AR2,AL                ; [CPU_] |690| 
        B         $C$L88,UNC            ; [CPU_] |690| 
        ; branch occurs ; [] |690| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 689,column 30,is_stmt,isa 0
        MOVB      XAR2,#5               ; [CPU_] |689| 
        B         $C$L88,UNC            ; [CPU_] |689| 
        ; branch occurs ; [] |689| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 688,column 27,is_stmt,isa 0
        MOVB      XAR2,#1               ; [CPU_] |688| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 692,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | if(errCode != MB_ENOERR) return SETPLCERROR;                           
; 693 | errCode = WritePLCPara(dataAddr2,PressureClass); // 11F6 即 D500 保�
;     | �笔压 1~5级                                                         
; 694 | if(errCode != MB_ENOERR) return SETPLCERROR;                           
; 695 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |692| 
        MOV       AH,AR6                ; [CPU_] |692| 
$C$DW$407	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$407, DW_AT_low_pc(0x00)
	.dwattr $C$DW$407, DW_AT_name("_WritePLCPara")
	.dwattr $C$DW$407, DW_AT_TI_call

        LCR       #_WritePLCPara        ; [CPU_] |692| 
        ; call occurs [#_WritePLCPara] ; [] |692| 
        CMPB      AL,#0                 ; [CPU_] |692| 
        B         $C$L89,EQ             ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
        MOVB      AL,#196               ; [CPU_] |692| 
        B         $C$L91,UNC            ; [CPU_] |692| 
        ; branch occurs ; [] |692| 
$C$L89:    
        MOV       AL,AR1                ; [CPU_] |692| 
        MOV       AH,AR2                ; [CPU_] |692| 
$C$DW$408	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$408, DW_AT_low_pc(0x00)
	.dwattr $C$DW$408, DW_AT_name("_WritePLCPara")
	.dwattr $C$DW$408, DW_AT_TI_call

        LCR       #_WritePLCPara        ; [CPU_] |692| 
        ; call occurs [#_WritePLCPara] ; [] |692| 
        CMPB      AL,#0                 ; [CPU_] |692| 
        B         $C$L90,EQ             ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
        MOVB      AL,#196               ; [CPU_] |692| 
        B         $C$L91,UNC            ; [CPU_] |692| 
        ; branch occurs ; [] |692| 
$C$L90:    
        MOVB      AL,#0                 ; [CPU_] |692| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 696,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$409	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$409, DW_AT_low_pc(0x00)
	.dwattr $C$DW$409, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$396, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$396, DW_AT_TI_end_line(0x2b8)
	.dwattr $C$DW$396, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$396

	.sect	".text"
	.clink
	.global	_WritePLCLong2Val

$C$DW$410	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$410, DW_AT_name("WritePLCLong2Val")
	.dwattr $C$DW$410, DW_AT_low_pc(_WritePLCLong2Val)
	.dwattr $C$DW$410, DW_AT_high_pc(0x00)
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_WritePLCLong2Val")
	.dwattr $C$DW$410, DW_AT_external
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$410, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$410, DW_AT_TI_begin_line(0x2ba)
	.dwattr $C$DW$410, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$410, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 699,column 1,is_stmt,address _WritePLCLong2Val,isa 0

	.dwfde $C$DW$CIE, _WritePLCLong2Val
$C$DW$411	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$411, DW_AT_name("dataAddr1")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_dataAddr1")
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$411, DW_AT_location[DW_OP_reg0]

$C$DW$412	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$412, DW_AT_name("dataAddr2")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_dataAddr2")
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$412, DW_AT_location[DW_OP_reg1]

$C$DW$413	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$413, DW_AT_name("Lenmm")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_Lenmm")
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$413, DW_AT_location[DW_OP_reg12]

$C$DW$414	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$414, DW_AT_name("Velmms")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_Velmms")
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$414, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 698 | int WritePLCLong2Val(int dataAddr1,int dataAddr2,U16 Lenmm,U16 Velmms)
;     |  // unit: mm , mm/s .写 PLC 刀压, FaillingPressure 暂时不写     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePLCLong2Val             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_WritePLCLong2Val:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AH    assigned to _dataAddr1
$C$DW$415	.dwtag  DW_TAG_variable
	.dwattr $C$DW$415, DW_AT_name("dataAddr1")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_dataAddr1")
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$415, DW_AT_location[DW_OP_reg1]

;* AR2   assigned to _dataAddr2
$C$DW$416	.dwtag  DW_TAG_variable
	.dwattr $C$DW$416, DW_AT_name("dataAddr2")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_dataAddr2")
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$416, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _Lenmm
$C$DW$417	.dwtag  DW_TAG_variable
	.dwattr $C$DW$417, DW_AT_name("Lenmm")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_Lenmm")
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$417, DW_AT_location[DW_OP_reg12]

;* AR1   assigned to _Velmms
$C$DW$418	.dwtag  DW_TAG_variable
	.dwattr $C$DW$418, DW_AT_name("Velmms")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_Velmms")
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$418, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 700 | eMBErrorCode errCode = MB_ENOERR; //                                   
; 702 | //------ 拉布机 送 料 长度 及速度   --------                 
; 703 | if(!b485Ini)    return SUCCEED;         // 未初始化则跳过       
; 704 | errCode = WritePLCPara(dataAddr1,Lenmm); // D500  送料 长度 mm     
;----------------------------------------------------------------------
        MOVZ      AR1,AR5               ; [CPU_] |699| 
        MOVZ      AR2,AH                ; [CPU_] |699| 
        MOV       AH,AL                 ; [CPU_] |699| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 705,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 705 | if(errCode != MB_ENOERR) return SETPLCERROR;                           
; 706 | errCode = WritePLCPara(dataAddr2,Velmms); // D502 送料 速度 mm/s   
; 707 | if(errCode != MB_ENOERR) return SETPLCERROR;                           
; 708 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |705| 
        B         $C$L94,EQ             ; [CPU_] |705| 
        ; branchcc occurs ; [] |705| 
        MOV       AL,AH                 ; [CPU_] |705| 
        MOV       AH,AR4                ; [CPU_] |705| 
$C$DW$419	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$419, DW_AT_low_pc(0x00)
	.dwattr $C$DW$419, DW_AT_name("_WritePLCPara")
	.dwattr $C$DW$419, DW_AT_TI_call

        LCR       #_WritePLCPara        ; [CPU_] |705| 
        ; call occurs [#_WritePLCPara] ; [] |705| 
        CMPB      AL,#0                 ; [CPU_] |705| 
        B         $C$L92,EQ             ; [CPU_] |705| 
        ; branchcc occurs ; [] |705| 
        MOVB      AL,#196               ; [CPU_] |705| 
        B         $C$L95,UNC            ; [CPU_] |705| 
        ; branch occurs ; [] |705| 
$C$L92:    
        MOV       AL,AR2                ; [CPU_] |705| 
        MOV       AH,AR1                ; [CPU_] |705| 
$C$DW$420	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$420, DW_AT_low_pc(0x00)
	.dwattr $C$DW$420, DW_AT_name("_WritePLCPara")
	.dwattr $C$DW$420, DW_AT_TI_call

        LCR       #_WritePLCPara        ; [CPU_] |705| 
        ; call occurs [#_WritePLCPara] ; [] |705| 
        CMPB      AL,#0                 ; [CPU_] |705| 
        B         $C$L93,EQ             ; [CPU_] |705| 
        ; branchcc occurs ; [] |705| 
        MOVB      AL,#196               ; [CPU_] |705| 
        B         $C$L95,UNC            ; [CPU_] |705| 
        ; branch occurs ; [] |705| 
$C$L93:    
        MOVB      AL,#0                 ; [CPU_] |705| 
        B         $C$L95,UNC            ; [CPU_] |705| 
        ; branch occurs ; [] |705| 
$C$L94:    
        MOVB      AL,#0                 ; [CPU_] |705| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 709,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$421	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$421, DW_AT_low_pc(0x00)
	.dwattr $C$DW$421, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$410, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$410, DW_AT_TI_end_line(0x2c5)
	.dwattr $C$DW$410, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$410

	.sect	".text"
	.clink
	.global	_WritePLCTransLen_Vel

$C$DW$422	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$422, DW_AT_name("WritePLCTransLen_Vel")
	.dwattr $C$DW$422, DW_AT_low_pc(_WritePLCTransLen_Vel)
	.dwattr $C$DW$422, DW_AT_high_pc(0x00)
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_WritePLCTransLen_Vel")
	.dwattr $C$DW$422, DW_AT_external
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$422, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$422, DW_AT_TI_begin_line(0x2c7)
	.dwattr $C$DW$422, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$422, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 712,column 1,is_stmt,address _WritePLCTransLen_Vel,isa 0

	.dwfde $C$DW$CIE, _WritePLCTransLen_Vel
$C$DW$423	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$423, DW_AT_name("Lenmm")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_Lenmm")
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$423, DW_AT_location[DW_OP_reg0]

$C$DW$424	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$424, DW_AT_name("Velmms")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_Velmms")
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$424, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 711 | int WritePLCTransLen_Vel(U16 Lenmm,U16 Velmms)                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePLCTransLen_Vel         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_WritePLCTransLen_Vel:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _Lenmm
$C$DW$425	.dwtag  DW_TAG_variable
	.dwattr $C$DW$425, DW_AT_name("Lenmm")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_Lenmm")
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$425, DW_AT_location[DW_OP_reg12]

;* AH    assigned to _Velmms
$C$DW$426	.dwtag  DW_TAG_variable
	.dwattr $C$DW$426, DW_AT_name("Velmms")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_Velmms")
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$426, DW_AT_location[DW_OP_reg1]

;* AL    assigned to _dAddr1
$C$DW$427	.dwtag  DW_TAG_variable
	.dwattr $C$DW$427, DW_AT_name("dAddr1")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_dAddr1")
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$427, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _dAddr2
$C$DW$428	.dwtag  DW_TAG_variable
	.dwattr $C$DW$428, DW_AT_name("dAddr2")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_dAddr2")
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$428, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 713 | int dAddr1,dAddr2;                                                     
; 714 | dAddr1 = 0x11F4;  // D500  送料 长度 mm                            
; 715 | dAddr2 = 0x11F6;  // D502  送料 速度 mm/s                          
;----------------------------------------------------------------------
        MOVZ      AR4,AL                ; [CPU_] |712| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 716,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 716 | return WritePLCLong2Val(dAddr1,dAddr2,Lenmm,Velmms);                   
;----------------------------------------------------------------------
        MOVL      XAR6,#4598            ; [CPU_] |716| 
        MOVZ      AR5,AH                ; [CPU_] |716| 
        MOV       AL,#4596              ; [CPU_] |716| 
        MOV       AH,AR6                ; [CPU_] |716| 
$C$DW$429	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$429, DW_AT_low_pc(0x00)
	.dwattr $C$DW$429, DW_AT_name("_WritePLCLong2Val")
	.dwattr $C$DW$429, DW_AT_TI_call

        LCR       #_WritePLCLong2Val    ; [CPU_] |716| 
        ; call occurs [#_WritePLCLong2Val] ; [] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 717,column 1,is_stmt,isa 0
$C$DW$430	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$430, DW_AT_low_pc(0x00)
	.dwattr $C$DW$430, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$422, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$422, DW_AT_TI_end_line(0x2cd)
	.dwattr $C$DW$422, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$422

	.sect	".text"
	.clink
	.global	_SetEncoderMonitor

$C$DW$431	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$431, DW_AT_name("SetEncoderMonitor")
	.dwattr $C$DW$431, DW_AT_low_pc(_SetEncoderMonitor)
	.dwattr $C$DW$431, DW_AT_high_pc(0x00)
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_SetEncoderMonitor")
	.dwattr $C$DW$431, DW_AT_external
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$431, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$431, DW_AT_TI_begin_line(0x2d0)
	.dwattr $C$DW$431, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$431, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 721,column 1,is_stmt,address _SetEncoderMonitor,isa 0

	.dwfde $C$DW$CIE, _SetEncoderMonitor
$C$DW$432	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$432, DW_AT_name("MotorNo")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$432, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 720 | eMBErrorCode SetEncoderMonitor(UCHAR MotorNo) // p0-17, p0-9 设置 编
;     | 码器 为 监控 对象                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetEncoderMonitor            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SetEncoderMonitor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AL    assigned to _MotorNo
$C$DW$433	.dwtag  DW_TAG_variable
	.dwattr $C$DW$433, DW_AT_name("MotorNo")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$433, DW_AT_location[DW_OP_reg0]

$C$DW$434	.dwtag  DW_TAG_variable
	.dwattr $C$DW$434, DW_AT_name("val")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$434, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 722 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 723,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 723 | long val = 0; // 指向 编码器 值                                  
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |723| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |723| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 725,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 725 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |725| 
        B         $C$L96,LOS            ; [CPU_] |725| 
        ; branchcc occurs ; [] |725| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 725,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |725| 
        B         $C$L97,UNC            ; [CPU_] |725| 
        ; branch occurs ; [] |725| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 726,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 726 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 727 | // 设置 p0-17（0x0022) = 0; 指向 编码器                        
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |726| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 728,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 728 | return eMBWriteBytes(motoraddr,0x0022,&val); //                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |728| 
        MOVB      AH,#34                ; [CPU_] |728| 
        SUBB      XAR4,#2               ; [CPU_U] |728| 
        MOVZ      AR4,AR4               ; [CPU_] |728| 
$C$DW$435	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$435, DW_AT_low_pc(0x00)
	.dwattr $C$DW$435, DW_AT_name("_eMBWriteBytes")
	.dwattr $C$DW$435, DW_AT_TI_call

        LCR       #_eMBWriteBytes       ; [CPU_] |728| 
        ; call occurs [#_eMBWriteBytes] ; [] |728| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 729,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$436	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$436, DW_AT_low_pc(0x00)
	.dwattr $C$DW$436, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$431, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$431, DW_AT_TI_end_line(0x2d9)
	.dwattr $C$DW$431, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$431

	.sect	".text"
	.clink
	.global	_SetTorqueMonitor

$C$DW$437	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$437, DW_AT_name("SetTorqueMonitor")
	.dwattr $C$DW$437, DW_AT_low_pc(_SetTorqueMonitor)
	.dwattr $C$DW$437, DW_AT_high_pc(0x00)
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_SetTorqueMonitor")
	.dwattr $C$DW$437, DW_AT_external
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$437, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$437, DW_AT_TI_begin_line(0x2db)
	.dwattr $C$DW$437, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$437, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 732,column 1,is_stmt,address _SetTorqueMonitor,isa 0

	.dwfde $C$DW$CIE, _SetTorqueMonitor
$C$DW$438	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$438, DW_AT_name("MotorNo")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$438, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 731 | eMBErrorCode SetTorqueMonitor(UCHAR MotorNo) // p0-18,p0-10 设置 平�
;     | ��力矩 为 监控 对象                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetTorqueMonitor             FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SetTorqueMonitor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AL    assigned to _MotorNo
$C$DW$439	.dwtag  DW_TAG_variable
	.dwattr $C$DW$439, DW_AT_name("MotorNo")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$439, DW_AT_location[DW_OP_reg0]

$C$DW$440	.dwtag  DW_TAG_variable
	.dwattr $C$DW$440, DW_AT_name("val")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$440, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 733 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 734,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 734 | long val = 12; // 指向 平均 力矩                                 
;----------------------------------------------------------------------
        MOVB      XAR6,#12              ; [CPU_] |734| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |734| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 736,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |736| 
        B         $C$L98,LOS            ; [CPU_] |736| 
        ; branchcc occurs ; [] |736| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 736,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |736| 
        B         $C$L99,UNC            ; [CPU_] |736| 
        ; branch occurs ; [] |736| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 737,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 738 | // 设置 p0-18（0x0024) = 0; 指向 平均力矩                     
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |737| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 739,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | return eMBWriteBytes(motoraddr,0x0024,&val); //                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |739| 
        MOVB      AH,#36                ; [CPU_] |739| 
        SUBB      XAR4,#2               ; [CPU_U] |739| 
        MOVZ      AR4,AR4               ; [CPU_] |739| 
$C$DW$441	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$441, DW_AT_low_pc(0x00)
	.dwattr $C$DW$441, DW_AT_name("_eMBWriteBytes")
	.dwattr $C$DW$441, DW_AT_TI_call

        LCR       #_eMBWriteBytes       ; [CPU_] |739| 
        ; call occurs [#_eMBWriteBytes] ; [] |739| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 740,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$442	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$442, DW_AT_low_pc(0x00)
	.dwattr $C$DW$442, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$437, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$437, DW_AT_TI_end_line(0x2e4)
	.dwattr $C$DW$437, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$437

	.sect	".text"
	.clink
	.global	_SetInPluseMonitor

$C$DW$443	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$443, DW_AT_name("SetInPluseMonitor")
	.dwattr $C$DW$443, DW_AT_low_pc(_SetInPluseMonitor)
	.dwattr $C$DW$443, DW_AT_high_pc(0x00)
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_SetInPluseMonitor")
	.dwattr $C$DW$443, DW_AT_external
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$443, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$443, DW_AT_TI_begin_line(0x2e6)
	.dwattr $C$DW$443, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$443, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 743,column 1,is_stmt,address _SetInPluseMonitor,isa 0

	.dwfde $C$DW$CIE, _SetInPluseMonitor
$C$DW$444	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$444, DW_AT_name("MotorNo")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$444, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 742 | eMBErrorCode SetInPluseMonitor(UCHAR MotorNo) // p0-19,p0-11 设置 输
;     | 入脉冲数 为 监控 对象                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetInPluseMonitor            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SetInPluseMonitor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AL    assigned to _MotorNo
$C$DW$445	.dwtag  DW_TAG_variable
	.dwattr $C$DW$445, DW_AT_name("MotorNo")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$445, DW_AT_location[DW_OP_reg0]

$C$DW$446	.dwtag  DW_TAG_variable
	.dwattr $C$DW$446, DW_AT_name("val")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$446, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 744 | UCHAR motoraddr = 0;                                                   
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 745,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 745 | long val = 1; // 指向 输入脉冲数                                
;----------------------------------------------------------------------
        MOVB      XAR6,#1               ; [CPU_] |745| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |745| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 747,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 747 | if(MotorNo > 0x0F) return MB_MOTORNOERR;        // 调用参数出错,
;     | 使用了不存在的 电机号                                        
;----------------------------------------------------------------------
        CMPB      AL,#15                ; [CPU_] |747| 
        B         $C$L100,LOS           ; [CPU_] |747| 
        ; branchcc occurs ; [] |747| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 747,column 21,is_stmt,isa 0
        MOVB      AL,#16                ; [CPU_] |747| 
        B         $C$L101,UNC           ; [CPU_] |747| 
        ; branch occurs ; [] |747| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 748,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 748 | motoraddr = MotorNo + 0x30;     // 化为 485 地址                   
; 749 | // 设置 p0-19（0x0026) = 0; 指向 平均力矩                     
;----------------------------------------------------------------------
        ADD       AL,#48                ; [CPU_] |748| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 750,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 750 | return eMBWriteBytes(motoraddr,0x0026,&val); //                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |750| 
        MOVB      AH,#38                ; [CPU_] |750| 
        SUBB      XAR4,#2               ; [CPU_U] |750| 
        MOVZ      AR4,AR4               ; [CPU_] |750| 
$C$DW$447	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$447, DW_AT_low_pc(0x00)
	.dwattr $C$DW$447, DW_AT_name("_eMBWriteBytes")
	.dwattr $C$DW$447, DW_AT_TI_call

        LCR       #_eMBWriteBytes       ; [CPU_] |750| 
        ; call occurs [#_eMBWriteBytes] ; [] |750| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 751,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$448	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$448, DW_AT_low_pc(0x00)
	.dwattr $C$DW$448, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$443, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$443, DW_AT_TI_end_line(0x2ef)
	.dwattr $C$DW$443, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$443

	.sect	".text"
	.clink
	.global	_MotorpreSet

$C$DW$449	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$449, DW_AT_name("MotorpreSet")
	.dwattr $C$DW$449, DW_AT_low_pc(_MotorpreSet)
	.dwattr $C$DW$449, DW_AT_high_pc(0x00)
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_MotorpreSet")
	.dwattr $C$DW$449, DW_AT_external
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$449, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$449, DW_AT_TI_begin_line(0x2f2)
	.dwattr $C$DW$449, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$449, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 755,column 1,is_stmt,address _MotorpreSet,isa 0

	.dwfde $C$DW$CIE, _MotorpreSet
$C$DW$450	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$450, DW_AT_name("MotorNo")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$450, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 754 | eMBErrorCode MotorpreSet(UCHAR MotorNo) // 电机值 预设 监控 对�
;     | ��                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MotorpreSet                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_MotorpreSet:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _MotorNo
$C$DW$451	.dwtag  DW_TAG_variable
	.dwattr $C$DW$451, DW_AT_name("MotorNo")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_MotorNo")
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$451, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _errCode
$C$DW$452	.dwtag  DW_TAG_variable
	.dwattr $C$DW$452, DW_AT_name("errCode")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$452, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 756 | eMBErrorCode errCode = MB_ENOERR; //                                   
; 757 | //------ 预设 编码器 监控 --------                              
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |755| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 758,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 758 | errCode = SetEncoderMonitor(MotorNo);                                  
;----------------------------------------------------------------------
$C$DW$453	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$453, DW_AT_low_pc(0x00)
	.dwattr $C$DW$453, DW_AT_name("_SetEncoderMonitor")
	.dwattr $C$DW$453, DW_AT_TI_call

        LCR       #_SetEncoderMonitor   ; [CPU_] |758| 
        ; call occurs [#_SetEncoderMonitor] ; [] |758| 
        CMPB      AL,#0                 ; [CPU_] |758| 
        B         $C$L102,NEQ           ; [CPU_] |758| 
        ; branchcc occurs ; [] |758| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 759,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 759 | if(errCode != MB_ENOERR) return errCode;                               
; 761 | //-----预设 力矩 监控 -----------                                
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 762,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 762 | errCode = SetTorqueMonitor(MotorNo);                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |762| 
$C$DW$454	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$454, DW_AT_low_pc(0x00)
	.dwattr $C$DW$454, DW_AT_name("_SetTorqueMonitor")
	.dwattr $C$DW$454, DW_AT_TI_call

        LCR       #_SetTorqueMonitor    ; [CPU_] |762| 
        ; call occurs [#_SetTorqueMonitor] ; [] |762| 
        CMPB      AL,#0                 ; [CPU_] |762| 
        B         $C$L102,NEQ           ; [CPU_] |762| 
        ; branchcc occurs ; [] |762| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 763,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 763 | if(errCode != MB_ENOERR) return errCode;                               
; 765 | //-----预设 输入脉冲 监控 -----------                          
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 766,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 766 | errCode = SetInPluseMonitor(MotorNo);                                  
; 767 | //if(errCode != MB_ENOERR) return errCode;                             
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |766| 
$C$DW$455	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$455, DW_AT_low_pc(0x00)
	.dwattr $C$DW$455, DW_AT_name("_SetInPluseMonitor")
	.dwattr $C$DW$455, DW_AT_TI_call

        LCR       #_SetInPluseMonitor   ; [CPU_] |766| 
        ; call occurs [#_SetInPluseMonitor] ; [] |766| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 769,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 769 | return errCode;                                                        
;----------------------------------------------------------------------
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 770,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$456	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$456, DW_AT_low_pc(0x00)
	.dwattr $C$DW$456, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$449, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$449, DW_AT_TI_end_line(0x302)
	.dwattr $C$DW$449, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$449

	.sect	".text"
	.clink
	.global	_preSV485Com

$C$DW$457	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$457, DW_AT_name("preSV485Com")
	.dwattr $C$DW$457, DW_AT_low_pc(_preSV485Com)
	.dwattr $C$DW$457, DW_AT_high_pc(0x00)
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_preSV485Com")
	.dwattr $C$DW$457, DW_AT_external
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$457, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$457, DW_AT_TI_begin_line(0x306)
	.dwattr $C$DW$457, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$457, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 775,column 1,is_stmt,address _preSV485Com,isa 0

	.dwfde $C$DW$CIE, _preSV485Com
$C$DW$458	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$458, DW_AT_name("bitFlag")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_bitFlag")
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$458, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 774 | eMBErrorCode preSV485Com(int bitFlag) // 只由主程序调用 , 定时
;     | 调用 会失败 ， 因为接收是 定时程序 , 所以 等待时不
;     | 会接收                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _preSV485Com                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_preSV485Com:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _bitFlag
$C$DW$459	.dwtag  DW_TAG_variable
	.dwattr $C$DW$459, DW_AT_name("bitFlag")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_bitFlag")
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$459, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _errorCode
$C$DW$460	.dwtag  DW_TAG_variable
	.dwattr $C$DW$460, DW_AT_name("errorCode")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$460, DW_AT_location[DW_OP_reg16]

        MOVZ      AR1,AL                ; [CPU_] |775| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 776,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 776 | eMBErrorCode errorCode=MB_ENOERR;                                      
; 778 | //------ 设置 X1,X,Y 电机 监控 值 ----------                    
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |776| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 779,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 779 | if(bitFlag & MakeBitMask(X1M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |779| 
$C$DW$461	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$461, DW_AT_low_pc(0x00)
	.dwattr $C$DW$461, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$461, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |779| 
        ; call occurs [#_MakeBitMask] ; [] |779| 
        AND       AL,AR1                ; [CPU_] |779| 
        B         $C$L103,EQ            ; [CPU_] |779| 
        ; branchcc occurs ; [] |779| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 781,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 781 | errorCode = MotorpreSet(X1M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |781| 
$C$DW$462	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$462, DW_AT_low_pc(0x00)
	.dwattr $C$DW$462, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$462, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |781| 
        ; call occurs [#_MotorpreSet] ; [] |781| 
        CMPB      AL,#0                 ; [CPU_] |781| 
        MOVZ      AR6,AL                ; [CPU_] |781| 
        B         $C$L112,NEQ           ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 782,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 782 | if(errorCode != MB_ENOERR) return errorCode;                           
;----------------------------------------------------------------------
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 784,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 784 | if(bitFlag & MakeBitMask(XM)) // X1 电机 ( 实为 x2, 此处 x0 为 x
;     | 电机)                                                                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |784| 
$C$DW$463	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$463, DW_AT_low_pc(0x00)
	.dwattr $C$DW$463, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$463, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |784| 
        ; call occurs [#_MakeBitMask] ; [] |784| 
        AND       AL,AR1                ; [CPU_] |784| 
        B         $C$L104,EQ            ; [CPU_] |784| 
        ; branchcc occurs ; [] |784| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 786,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 786 | errorCode = MotorpreSet(XM);    // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |786| 
$C$DW$464	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$464, DW_AT_low_pc(0x00)
	.dwattr $C$DW$464, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$464, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |786| 
        ; call occurs [#_MotorpreSet] ; [] |786| 
        CMPB      AL,#0                 ; [CPU_] |786| 
        MOVZ      AR6,AL                ; [CPU_] |786| 
        B         $C$L112,NEQ           ; [CPU_] |786| 
        ; branchcc occurs ; [] |786| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 787,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 787 | if(errorCode != MB_ENOERR) return errorCode;                           
;----------------------------------------------------------------------
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 789,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 789 | if(bitFlag & MakeBitMask(YM)) // X1 电机 ( 实为 x2, 此处 x0 为 x
;     | 电机)                                                                
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |789| 
$C$DW$465	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$465, DW_AT_low_pc(0x00)
	.dwattr $C$DW$465, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$465, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |789| 
        ; call occurs [#_MakeBitMask] ; [] |789| 
        AND       AL,AR1                ; [CPU_] |789| 
        B         $C$L105,EQ            ; [CPU_] |789| 
        ; branchcc occurs ; [] |789| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 791,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 791 | errorCode = MotorpreSet(YM);    // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |791| 
$C$DW$466	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$466, DW_AT_low_pc(0x00)
	.dwattr $C$DW$466, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$466, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |791| 
        ; call occurs [#_MotorpreSet] ; [] |791| 
        CMPB      AL,#0                 ; [CPU_] |791| 
        MOVZ      AR6,AL                ; [CPU_] |791| 
        B         $C$L112,NEQ           ; [CPU_] |791| 
        ; branchcc occurs ; [] |791| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 792,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 792 | if(errorCode != MB_ENOERR) return errorCode;                           
; 794 | //---- head1 -------------------                                       
;----------------------------------------------------------------------
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 795,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 795 | if(bitFlag & MakeBitMask(Z1M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |795| 
$C$DW$467	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$467, DW_AT_low_pc(0x00)
	.dwattr $C$DW$467, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$467, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |795| 
        ; call occurs [#_MakeBitMask] ; [] |795| 
        AND       AL,AR1                ; [CPU_] |795| 
        B         $C$L106,EQ            ; [CPU_] |795| 
        ; branchcc occurs ; [] |795| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 797,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 797 | errorCode = MotorpreSet(Z1M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |797| 
$C$DW$468	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$468, DW_AT_low_pc(0x00)
	.dwattr $C$DW$468, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$468, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |797| 
        ; call occurs [#_MotorpreSet] ; [] |797| 
        CMPB      AL,#0                 ; [CPU_] |797| 
        MOVZ      AR6,AL                ; [CPU_] |797| 
        B         $C$L112,NEQ           ; [CPU_] |797| 
        ; branchcc occurs ; [] |797| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 798,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 798 | if(errorCode != MB_ENOERR) return errorCode;                           
;----------------------------------------------------------------------
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 800,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 800 | if(bitFlag & MakeBitMask(U1M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |800| 
$C$DW$469	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$469, DW_AT_low_pc(0x00)
	.dwattr $C$DW$469, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$469, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |800| 
        ; call occurs [#_MakeBitMask] ; [] |800| 
        AND       AL,AR1                ; [CPU_] |800| 
        B         $C$L107,EQ            ; [CPU_] |800| 
        ; branchcc occurs ; [] |800| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 802,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 802 | errorCode = MotorpreSet(U1M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |802| 
$C$DW$470	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$470, DW_AT_low_pc(0x00)
	.dwattr $C$DW$470, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$470, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |802| 
        ; call occurs [#_MotorpreSet] ; [] |802| 
        CMPB      AL,#0                 ; [CPU_] |802| 
        MOVZ      AR6,AL                ; [CPU_] |802| 
        B         $C$L112,NEQ           ; [CPU_] |802| 
        ; branchcc occurs ; [] |802| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 803,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 803 | if(errorCode != MB_ENOERR) return errorCode;                           
; 805 | //---- head2 -------------------                                       
;----------------------------------------------------------------------
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 806,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 806 | if(bitFlag & MakeBitMask(Z2M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |806| 
$C$DW$471	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$471, DW_AT_low_pc(0x00)
	.dwattr $C$DW$471, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$471, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |806| 
        ; call occurs [#_MakeBitMask] ; [] |806| 
        AND       AL,AR1                ; [CPU_] |806| 
        B         $C$L108,EQ            ; [CPU_] |806| 
        ; branchcc occurs ; [] |806| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 808,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 808 | errorCode = MotorpreSet(Z2M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |808| 
$C$DW$472	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$472, DW_AT_low_pc(0x00)
	.dwattr $C$DW$472, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$472, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |808| 
        ; call occurs [#_MotorpreSet] ; [] |808| 
        CMPB      AL,#0                 ; [CPU_] |808| 
        MOVZ      AR6,AL                ; [CPU_] |808| 
        B         $C$L112,NEQ           ; [CPU_] |808| 
        ; branchcc occurs ; [] |808| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 809,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 809 | if(errorCode != MB_ENOERR) return errorCode;                           
;----------------------------------------------------------------------
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 811,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 811 | if(bitFlag & MakeBitMask(U2M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |811| 
$C$DW$473	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$473, DW_AT_low_pc(0x00)
	.dwattr $C$DW$473, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$473, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |811| 
        ; call occurs [#_MakeBitMask] ; [] |811| 
        AND       AL,AR1                ; [CPU_] |811| 
        B         $C$L109,EQ            ; [CPU_] |811| 
        ; branchcc occurs ; [] |811| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 813,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 813 | errorCode = MotorpreSet(U2M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |813| 
$C$DW$474	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$474, DW_AT_low_pc(0x00)
	.dwattr $C$DW$474, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$474, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |813| 
        ; call occurs [#_MotorpreSet] ; [] |813| 
        CMPB      AL,#0                 ; [CPU_] |813| 
        MOVZ      AR6,AL                ; [CPU_] |813| 
        B         $C$L112,NEQ           ; [CPU_] |813| 
        ; branchcc occurs ; [] |813| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 814,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 814 | if(errorCode != MB_ENOERR) return errorCode;                           
; 816 | //---- head3 -------------------                                       
;----------------------------------------------------------------------
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 817,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 817 | if(bitFlag & MakeBitMask(Z3M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |817| 
$C$DW$475	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$475, DW_AT_low_pc(0x00)
	.dwattr $C$DW$475, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$475, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |817| 
        ; call occurs [#_MakeBitMask] ; [] |817| 
        AND       AL,AR1                ; [CPU_] |817| 
        B         $C$L110,EQ            ; [CPU_] |817| 
        ; branchcc occurs ; [] |817| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 819,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 819 | errorCode = MotorpreSet(Z3M);   // 预监控对象                     
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |819| 
$C$DW$476	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$476, DW_AT_low_pc(0x00)
	.dwattr $C$DW$476, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$476, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |819| 
        ; call occurs [#_MotorpreSet] ; [] |819| 
        CMPB      AL,#0                 ; [CPU_] |819| 
        MOVZ      AR6,AL                ; [CPU_] |819| 
        B         $C$L112,NEQ           ; [CPU_] |819| 
        ; branchcc occurs ; [] |819| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 820,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 820 | if(errorCode != MB_ENOERR) return errorCode;                           
;----------------------------------------------------------------------
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 822,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 822 | if(bitFlag & MakeBitMask(U3M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |822| 
$C$DW$477	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$477, DW_AT_low_pc(0x00)
	.dwattr $C$DW$477, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$477, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |822| 
        ; call occurs [#_MakeBitMask] ; [] |822| 
        AND       AL,AR1                ; [CPU_] |822| 
        B         $C$L111,EQ            ; [CPU_] |822| 
        ; branchcc occurs ; [] |822| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 824,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 824 | errorCode = MotorpreSet(U3M);   // 预监控对象                     
; 825 | if(errorCode != MB_ENOERR) return errorCode;                           
; 827 | //-------- 返回 -----------                                          
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |824| 
$C$DW$478	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$478, DW_AT_low_pc(0x00)
	.dwattr $C$DW$478, DW_AT_name("_MotorpreSet")
	.dwattr $C$DW$478, DW_AT_TI_call

        LCR       #_MotorpreSet         ; [CPU_] |824| 
        ; call occurs [#_MotorpreSet] ; [] |824| 
        MOVZ      AR6,AL                ; [CPU_] |824| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 828,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 828 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 830,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$479	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$479, DW_AT_low_pc(0x00)
	.dwattr $C$DW$479, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$457, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$457, DW_AT_TI_end_line(0x33e)
	.dwattr $C$DW$457, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$457

	.sect	".text"
	.clink
	.global	_GetCurrentMotorNo

$C$DW$480	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$480, DW_AT_name("GetCurrentMotorNo")
	.dwattr $C$DW$480, DW_AT_low_pc(_GetCurrentMotorNo)
	.dwattr $C$DW$480, DW_AT_high_pc(0x00)
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_GetCurrentMotorNo")
	.dwattr $C$DW$480, DW_AT_external
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$480, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$480, DW_AT_TI_begin_line(0x358)
	.dwattr $C$DW$480, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$480, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 857,column 1,is_stmt,address _GetCurrentMotorNo,isa 0

	.dwfde $C$DW$CIE, _GetCurrentMotorNo
$C$DW$481	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$481, DW_AT_name("bRotate")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_bRotate")
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$481, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 856 | U16 GetCurrentMotorNo(int bRotate)      // selectIO  取 方向 高度
;     | 电机 控制 号                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCurrentMotorNo            FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_GetCurrentMotorNo:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _bRotate
$C$DW$482	.dwtag  DW_TAG_variable
	.dwattr $C$DW$482, DW_AT_name("bRotate")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_bRotate")
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$482, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _Motorno
$C$DW$483	.dwtag  DW_TAG_variable
	.dwattr $C$DW$483, DW_AT_name("Motorno")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_Motorno")
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$483, DW_AT_location[DW_OP_reg6]

        MOVZ      AR2,AL                ; [CPU_] |857| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 858,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 858 | int Motorno = 0 ;                                                      
; 859 | int sockethead;                                                        
; 861 | // 定 X,Y,X1 电机                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |858| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 862,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 862 | switch(MachineModel)                                                   
; 864 |         case GLK_MACHINE:       //                                     
; 865 |         case SC_MACHINE:                                               
; 866 |         case SC_TMACHINE:       //                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |862| 
        ADDB      AL,#-11               ; [CPU_] |862| 
        CMPB      AL,#2                 ; [CPU_] |862| 
        B         $C$L114,HI            ; [CPU_] |862| 
        ; branchcc occurs ; [] |862| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 867,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 867 | if(bRotate)     return Z1M;             // 旋转                      
; 868 | else            return 0;               // 高度无                   
; 869 | case BK_MACHINE:                                                       
; 870 | case PK2_MACHINE:                                                      
; 871 | case BKM_MACHINE: // BKM 已不支持                                  
; 872 | case SK_MACHINE:                                                       
; 873 | case TK_MACHINE:                                                       
; 874 | default:                                                               
; 875 | break;                                                                 
; 877 | //------- 定 机 头 电机 --------------------                      
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L113,EQ            ; [CPU_] |867| 
        ; branchcc occurs ; [] |867| 
        MOVB      AL,#3                 ; [CPU_] |867| 
        B         $C$L133,UNC           ; [CPU_] |867| 
        ; branch occurs ; [] |867| 
$C$L113:    
        MOVB      AL,#0                 ; [CPU_] |867| 
        B         $C$L133,UNC           ; [CPU_] |867| 
        ; branch occurs ; [] |867| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 878,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 878 | if(!IsThereHead()) return 0;    // 无机 头                          
;----------------------------------------------------------------------
$C$DW$484	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$484, DW_AT_low_pc(0x00)
	.dwattr $C$DW$484, DW_AT_name("_IsThereHead")
	.dwattr $C$DW$484, DW_AT_TI_call

        LCR       #_IsThereHead         ; [CPU_] |878| 
        ; call occurs [#_IsThereHead] ; [] |878| 
        CMPB      AL,#0                 ; [CPU_] |878| 
        B         $C$L115,NEQ           ; [CPU_] |878| 
        ; branchcc occurs ; [] |878| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 878,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 880 | //-----------机头-----BK,SK,TK----机  -------------------------     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |878| 
        B         $C$L133,UNC           ; [CPU_] |878| 
        ; branch occurs ; [] |878| 
$C$L115:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 881,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 881 | if(selectIO < 0 || selectIO > 2)  return 0;     // 无                 
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       AL,@_selectIO         ; [CPU_] |881| 
        B         $C$L116,LT            ; [CPU_] |881| 
        ; branchcc occurs ; [] |881| 
        CMPB      AL,#2                 ; [CPU_] |881| 
        B         $C$L117,LEQ           ; [CPU_] |881| 
        ; branchcc occurs ; [] |881| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 881,column 36,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |881| 
        B         $C$L133,UNC           ; [CPU_] |881| 
        ; branch occurs ; [] |881| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 882,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 882 | sockethead = GetSocketheadModel(selectIO);  // 从 SpecialPara中取   
;----------------------------------------------------------------------
$C$DW$485	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$485, DW_AT_low_pc(0x00)
	.dwattr $C$DW$485, DW_AT_name("_GetSocketheadModel")
	.dwattr $C$DW$485, DW_AT_TI_call

        LCR       #_GetSocketheadModel  ; [CPU_] |882| 
        ; call occurs [#_GetSocketheadModel] ; [] |882| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 883,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 883 | switch(sockethead)                                                     
; 885 |         case GLKHEAD:                                                  
; 886 |         case SCTHEAD:  // sct 机头                                   
; 887 |         case NOHEAD:    //无                                       
; 888 |         case MAXONHEAD: // 无 485 通信                              
;----------------------------------------------------------------------
        CMPB      AL,#7                 ; [CPU_] |883| 
        B         $C$L118,GT            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#7                 ; [CPU_] |883| 
        B         $C$L119,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#1                 ; [CPU_] |883| 
        B         $C$L119,LOS           ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#2                 ; [CPU_] |883| 
        B         $C$L120,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#3                 ; [CPU_] |883| 
        B         $C$L126,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#5                 ; [CPU_] |883| 
        B         $C$L119,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        B         $C$L132,UNC           ; [CPU_] |883| 
        ; branch occurs ; [] |883| 
$C$L118:    
        CMPB      AL,#8                 ; [CPU_] |883| 
        B         $C$L129,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        MOV       AH,AL                 ; [CPU_] |883| 
        ADDB      AH,#-9                ; [CPU_] |883| 
        CMPB      AH,#1                 ; [CPU_] |883| 
        B         $C$L120,LOS           ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#11                ; [CPU_] |883| 
        B         $C$L126,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        CMPB      AL,#13                ; [CPU_] |883| 
        B         $C$L120,EQ            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
        B         $C$L132,UNC           ; [CPU_] |883| 
        ; branch occurs ; [] |883| 
$C$L119:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 889,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 889 | return 0;                                                              
; 890 | case ZRESETHEAD:        // 伺服电 Z 复位信号 复位             
; 891 | case DELTAHEAD:  // 只设报警信号                                 
; 892 | case PTMHEAD:   //PTM  有 高  及 旋 转                            
; 893 | case DBLHMILLHEAD:      // 双高度 delta 铣刀机头                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |889| 
        B         $C$L133,UNC           ; [CPU_] |889| 
        ; branch occurs ; [] |889| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 894,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 894 | if(selectIO == 0)       {if(bRotate) Motorno = Z1M; else Motorno = U1M;
;     | break;}  // 旋转 高度 485 总线 控制 位                        
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       AL,@_selectIO         ; [CPU_] |894| 
        B         $C$L124,EQ            ; [CPU_] |894| 
        ; branchcc occurs ; [] |894| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 895,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 895 | if(selectIO == 1)       {if(bRotate) Motorno = Z2M; else Motorno = U2M;
;     | break;}                                                                
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |895| 
        B         $C$L122,EQ            ; [CPU_] |895| 
        ; branchcc occurs ; [] |895| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 896,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 896 | if(selectIO == 2)       {if(bRotate) Motorno = Z3M; else Motorno = U3M;
;     | break;}                                                                
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |896| 
        B         $C$L132,NEQ           ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 896,column 35,is_stmt,isa 0
;----------------------------------------------------------------------
; 897 | break;                                                                 
; 898 | case MAM_DHEAD:         // MAM_D 无高度, 无旋转                  
; 899 | break;                                                                 
; 900 | case PTMSHEAD:  // PTMS 无 高 度 有 旋 转                        
; 901 | case PPTHEAD:  // 只旋转, 没高度 PTM 在上                      
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L121,EQ            ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
        MOVB      XAR1,#7               ; [CPU_] |896| 
        B         $C$L132,UNC           ; [CPU_] |896| 
        ; branch occurs ; [] |896| 
$C$L121:    
        MOVB      XAR1,#8               ; [CPU_] |896| 
        B         $C$L132,UNC           ; [CPU_] |896| 
        ; branch occurs ; [] |896| 
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 895,column 36,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L123,EQ            ; [CPU_] |895| 
        ; branchcc occurs ; [] |895| 
        MOVB      XAR1,#5               ; [CPU_] |895| 
        B         $C$L132,UNC           ; [CPU_] |895| 
        ; branch occurs ; [] |895| 
$C$L123:    
        MOVB      XAR1,#6               ; [CPU_] |895| 
        B         $C$L132,UNC           ; [CPU_] |895| 
        ; branch occurs ; [] |895| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 894,column 35,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L125,EQ            ; [CPU_] |894| 
        ; branchcc occurs ; [] |894| 
        MOVB      XAR1,#3               ; [CPU_] |894| 
        B         $C$L132,UNC           ; [CPU_] |894| 
        ; branch occurs ; [] |894| 
$C$L125:    
        MOVB      XAR1,#4               ; [CPU_] |894| 
        B         $C$L132,UNC           ; [CPU_] |894| 
        ; branch occurs ; [] |894| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 902,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 902 | if(selectIO == 0)       {if(bRotate) Motorno = Z1M;break; }     // 只�
;     | ��  旋 转                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       AL,@_selectIO         ; [CPU_] |902| 
        B         $C$L127,NEQ           ; [CPU_] |902| 
        ; branchcc occurs ; [] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 902,column 23,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,EQ            ; [CPU_] |902| 
        ; branchcc occurs ; [] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 902,column 35,is_stmt,isa 0
        MOVB      XAR1,#3               ; [CPU_] |902| 
        B         $C$L132,UNC           ; [CPU_] |902| 
        ; branch occurs ; [] |902| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 903,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 903 | if(selectIO == 1)       {if(bRotate) Motorno = Z2M;break; }            
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |903| 
        B         $C$L128,EQ            ; [CPU_] |903| 
        ; branchcc occurs ; [] |903| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 904,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 904 | if(selectIO == 2)       {if(bRotate) Motorno = Z3M;break; }            
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |904| 
        B         $C$L132,NEQ           ; [CPU_] |904| 
        ; branchcc occurs ; [] |904| 
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,EQ            ; [CPU_] |904| 
        ; branchcc occurs ; [] |904| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 904,column 35,is_stmt,isa 0
;----------------------------------------------------------------------
; 905 | break;                                                                 
; 906 | case DELTAMILLHEAD:     // 只高度,   大铣刀 机头               
;----------------------------------------------------------------------
        MOVB      XAR1,#7               ; [CPU_] |904| 
        B         $C$L132,UNC           ; [CPU_] |904| 
        ; branch occurs ; [] |904| 
$C$L128:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 903,column 24,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,EQ            ; [CPU_] |903| 
        ; branchcc occurs ; [] |903| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 903,column 36,is_stmt,isa 0
        MOVB      XAR1,#5               ; [CPU_] |903| 
        B         $C$L132,UNC           ; [CPU_] |903| 
        ; branch occurs ; [] |903| 
$C$L129:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 907,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 907 | if(selectIO == 0)       { if(!bRotate) Motorno = U1M;break; }   // 只�
;     | �� 高度                                                              
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       AL,@_selectIO         ; [CPU_] |907| 
        B         $C$L130,NEQ           ; [CPU_] |907| 
        ; branchcc occurs ; [] |907| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 907,column 24,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,NEQ           ; [CPU_] |907| 
        ; branchcc occurs ; [] |907| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 907,column 37,is_stmt,isa 0
        MOVB      XAR1,#4               ; [CPU_] |907| 
        B         $C$L132,UNC           ; [CPU_] |907| 
        ; branch occurs ; [] |907| 
$C$L130:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 908,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 908 | if(selectIO == 1)       { if(!bRotate) Motorno = U2M;break; }          
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |908| 
        B         $C$L131,EQ            ; [CPU_] |908| 
        ; branchcc occurs ; [] |908| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 909,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 909 | if(selectIO == 2)       { if(!bRotate) Motorno = U3M;break; }          
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |909| 
        B         $C$L132,NEQ           ; [CPU_] |909| 
        ; branchcc occurs ; [] |909| 
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,NEQ           ; [CPU_] |909| 
        ; branchcc occurs ; [] |909| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 909,column 37,is_stmt,isa 0
;----------------------------------------------------------------------
; 910 | break;                                                                 
; 911 | default:                                                               
; 912 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#8               ; [CPU_] |909| 
        B         $C$L132,UNC           ; [CPU_] |909| 
        ; branch occurs ; [] |909| 
$C$L131:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 908,column 25,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L132,NEQ           ; [CPU_] |908| 
        ; branchcc occurs ; [] |908| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 908,column 38,is_stmt,isa 0
        MOVB      XAR1,#6               ; [CPU_] |908| 
$C$L132:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 914,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 914 | return Motorno;                                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |914| 
$C$L133:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 915,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$486	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$486, DW_AT_low_pc(0x00)
	.dwattr $C$DW$486, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$480, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$480, DW_AT_TI_end_line(0x393)
	.dwattr $C$DW$480, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$480

	.sect	".text"
	.clink
	.global	_FetchValAddr

$C$DW$487	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$487, DW_AT_name("FetchValAddr")
	.dwattr $C$DW$487, DW_AT_low_pc(_FetchValAddr)
	.dwattr $C$DW$487, DW_AT_high_pc(0x00)
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_FetchValAddr")
	.dwattr $C$DW$487, DW_AT_external
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$487, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$487, DW_AT_TI_begin_line(0x3c5)
	.dwattr $C$DW$487, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$487, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 966,column 1,is_stmt,address _FetchValAddr,isa 0

	.dwfde $C$DW$CIE, _FetchValAddr
$C$DW$488	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$488, DW_AT_name("Axisno")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_Axisno")
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$488, DW_AT_location[DW_OP_reg0]

$C$DW$489	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$489, DW_AT_name("pOrgVal")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_pOrgVal")
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$489, DW_AT_location[DW_OP_reg12]

$C$DW$490	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$490, DW_AT_name("pbOrg")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_pbOrg")
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$139)
	.dwattr $C$DW$490, DW_AT_location[DW_OP_reg14]

$C$DW$491	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$491, DW_AT_name("factor")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_factor")
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$160)
	.dwattr $C$DW$491, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 965 | int FetchValAddr(int Axisno,I32 **pOrgVal,int **pbOrg,F32 **factor)    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FetchValAddr                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FetchValAddr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _pOrgVal
$C$DW$492	.dwtag  DW_TAG_variable
	.dwattr $C$DW$492, DW_AT_name("pOrgVal")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_pOrgVal")
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$492, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pbOrg
$C$DW$493	.dwtag  DW_TAG_variable
	.dwattr $C$DW$493, DW_AT_name("pbOrg")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_pbOrg")
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$139)
	.dwattr $C$DW$493, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _factor
$C$DW$494	.dwtag  DW_TAG_variable
	.dwattr $C$DW$494, DW_AT_name("factor")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_factor")
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$160)
	.dwattr $C$DW$494, DW_AT_location[DW_OP_reg16]

        MOVL      XAR6,*-SP[4]          ; [CPU_] |966| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 967,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 967 | switch(Axisno)                                                         
; 969 |         case XM:                                                       
; 970 |         case X1M:                                                      
; 971 |                 *pOrgVal = &XOrgEncoder ;                              
; 972 |                 *pbOrg  = &bEnXOrg;                                    
; 973 |                 *factor = &xfactor;                                    
; 974 |                 break;                                                 
; 975 |         case YM:                                                       
; 976 |                 *pOrgVal = &YOrgEncoder ;                              
; 977 |                 *pbOrg  = &bEnYOrg;                                    
; 978 |                 *factor = &yfactor;                                    
; 979 |                 break;                                                 
; 980 |         case Z1M:                                                      
; 981 |                 *pOrgVal = &Z1OrgEncoder ;                             
; 982 |                 *pbOrg  = &bEnZ1Org;                                   
; 983 |                 *factor = &z1factor;                                   
; 984 |                 break;                                                 
; 985 |         case U1M:                                                      
; 986 |                 *pOrgVal = &U1OrgEncoder ;                             
; 987 |                 *pbOrg  = &bEnU1Org;                                   
; 988 |                 *factor = &u1factor;                                   
; 989 |                 break;                                                 
; 990 |         case Z2M:                                                      
; 991 |                 *pOrgVal = &Z2OrgEncoder ;                             
; 992 |                 *pbOrg  = &bEnZ2Org;                                   
; 993 |                 *factor = &z2factor;                                   
; 994 |                 break;                                                 
; 995 |         case U2M:                                                      
; 996 |                 *pOrgVal = &U2OrgEncoder ;                             
; 997 |                 *pbOrg  = &bEnU2Org;                                   
; 998 |                 *factor = &u2factor;                                   
; 999 |                 break;                                                 
; 1000 |         case Z3M:                                                      
; 1001 |                 *pOrgVal = &Z3OrgEncoder ;                             
; 1002 |                 *pbOrg  = &bEnZ3Org;                                   
; 1003 |                 *factor = &z3factor;                                   
; 1004 |                 break;                                                 
; 1005 |         case U3M:                                                      
; 1006 |                 *pOrgVal = &U3OrgEncoder ;                             
; 1007 |                 *pbOrg  = &bEnU3Org;                                   
; 1008 |                 *factor = &u3factor;                                   
; 1009 |                 break;                                                 
; 1010 |         default:                                                       
;----------------------------------------------------------------------
        CMPB      AL,#5                 ; [CPU_] |967| 
        B         $C$L134,GT            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#5                 ; [CPU_] |967| 
        B         $C$L139,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#1                 ; [CPU_] |967| 
        B         $C$L143,LOS           ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#2                 ; [CPU_] |967| 
        B         $C$L142,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#3                 ; [CPU_] |967| 
        B         $C$L141,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#4                 ; [CPU_] |967| 
        B         $C$L140,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        B         $C$L135,UNC           ; [CPU_] |967| 
        ; branch occurs ; [] |967| 
$C$L134:    
        CMPB      AL,#6                 ; [CPU_] |967| 
        B         $C$L138,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#7                 ; [CPU_] |967| 
        B         $C$L137,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
        CMPB      AL,#8                 ; [CPU_] |967| 
        B         $C$L136,EQ            ; [CPU_] |967| 
        ; branchcc occurs ; [] |967| 
$C$L135:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1011,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1011 | ESTOP0;         return FUNCCALLERROR;                                  
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1011,column 12,is_stmt,isa 0
        MOVB      AL,#38                ; [CPU_] |1011| 
        B         $C$L145,UNC           ; [CPU_] |1011| 
        ; branch occurs ; [] |1011| 
$C$L136:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1006,column 4,is_stmt,isa 0
        MOVL      XAR7,#_U3OrgEncoder   ; [CPU_U] |1006| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |1006| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1007,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnU3Org       ; [CPU_U] |1007| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |1007| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1008,column 4,is_stmt,isa 0
        MOVL      XAR4,#_u3factor       ; [CPU_U] |1008| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |1008| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1009,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |1009| 
        ; branch occurs ; [] |1009| 
$C$L137:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1001,column 4,is_stmt,isa 0
        MOVL      XAR7,#_Z3OrgEncoder   ; [CPU_U] |1001| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |1001| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1002,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnZ3Org       ; [CPU_U] |1002| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |1002| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1003,column 4,is_stmt,isa 0
        MOVL      XAR4,#_z3factor       ; [CPU_U] |1003| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1004,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |1004| 
        ; branch occurs ; [] |1004| 
$C$L138:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 996,column 4,is_stmt,isa 0
        MOVL      XAR7,#_U2OrgEncoder   ; [CPU_U] |996| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |996| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 997,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnU2Org       ; [CPU_U] |997| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |997| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 998,column 4,is_stmt,isa 0
        MOVL      XAR4,#_u2factor       ; [CPU_U] |998| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |998| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 999,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |999| 
        ; branch occurs ; [] |999| 
$C$L139:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 991,column 4,is_stmt,isa 0
        MOVL      XAR7,#_Z2OrgEncoder   ; [CPU_U] |991| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |991| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 992,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnZ2Org       ; [CPU_U] |992| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |992| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 993,column 4,is_stmt,isa 0
        MOVL      XAR4,#_z2factor       ; [CPU_U] |993| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |993| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 994,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |994| 
        ; branch occurs ; [] |994| 
$C$L140:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 986,column 4,is_stmt,isa 0
        MOVL      XAR7,#_U1OrgEncoder   ; [CPU_U] |986| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |986| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 987,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnU1Org       ; [CPU_U] |987| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |987| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 988,column 4,is_stmt,isa 0
        MOVL      XAR4,#_u1factor       ; [CPU_U] |988| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |988| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 989,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |989| 
        ; branch occurs ; [] |989| 
$C$L141:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 981,column 4,is_stmt,isa 0
        MOVL      XAR7,#_Z1OrgEncoder   ; [CPU_U] |981| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |981| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 982,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnZ1Org       ; [CPU_U] |982| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |982| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 983,column 4,is_stmt,isa 0
        MOVL      XAR4,#_z1factor       ; [CPU_U] |983| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |983| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 984,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |984| 
        ; branch occurs ; [] |984| 
$C$L142:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 976,column 4,is_stmt,isa 0
        MOVL      XAR7,#_YOrgEncoder    ; [CPU_U] |976| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |976| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 977,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnYOrg        ; [CPU_U] |977| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |977| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 978,column 4,is_stmt,isa 0
        MOVL      XAR4,#_yfactor        ; [CPU_U] |978| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |978| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 979,column 4,is_stmt,isa 0
        B         $C$L144,UNC           ; [CPU_] |979| 
        ; branch occurs ; [] |979| 
$C$L143:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 971,column 4,is_stmt,isa 0
        MOVL      XAR7,#_XOrgEncoder    ; [CPU_U] |971| 
        MOVL      *+XAR4[0],XAR7        ; [CPU_] |971| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 972,column 4,is_stmt,isa 0
        MOVL      XAR4,#_bEnXOrg        ; [CPU_U] |972| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |972| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 973,column 4,is_stmt,isa 0
        MOVL      XAR4,#_xfactor        ; [CPU_U] |973| 
        MOVL      *+XAR6[0],XAR4        ; [CPU_] |973| 
$C$L144:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1013,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1013 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1013| 
$C$L145:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1014,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$495	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$495, DW_AT_low_pc(0x00)
	.dwattr $C$DW$495, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$487, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$487, DW_AT_TI_end_line(0x3f6)
	.dwattr $C$DW$487, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$487

	.sect	".text"
	.clink
	.global	_GetCurrentMBOrg

$C$DW$496	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$496, DW_AT_name("GetCurrentMBOrg")
	.dwattr $C$DW$496, DW_AT_low_pc(_GetCurrentMBOrg)
	.dwattr $C$DW$496, DW_AT_high_pc(0x00)
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_GetCurrentMBOrg")
	.dwattr $C$DW$496, DW_AT_external
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$496, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$496, DW_AT_TI_begin_line(0x3f8)
	.dwattr $C$DW$496, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$496, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1017,column 1,is_stmt,address _GetCurrentMBOrg,isa 0

	.dwfde $C$DW$CIE, _GetCurrentMBOrg
$C$DW$497	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$497, DW_AT_name("motorno")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_motorno")
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$497, DW_AT_location[DW_OP_reg0]

$C$DW$498	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$498, DW_AT_name("pVal")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_pVal")
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$498, DW_AT_location[DW_OP_reg12]

$C$DW$499	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$499, DW_AT_name("pfactor")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_pfactor")
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$499, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 1016 | int GetCurrentMBOrg(int motorno,I32 *pVal,F32 *pfactor) // 检测 是�
;     | �存有原 点                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCurrentMBOrg              FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  6 Auto,  2 SOE     *
;***************************************************************

_GetCurrentMBOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR1   assigned to _pVal
$C$DW$500	.dwtag  DW_TAG_variable
	.dwattr $C$DW$500, DW_AT_name("pVal")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_pVal")
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$500, DW_AT_location[DW_OP_reg6]

;* AR0   assigned to _pfactor
$C$DW$501	.dwtag  DW_TAG_variable
	.dwattr $C$DW$501, DW_AT_name("pfactor")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_pfactor")
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$501, DW_AT_location[DW_OP_reg4]

$C$DW$502	.dwtag  DW_TAG_variable
	.dwattr $C$DW$502, DW_AT_name("factor")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_factor")
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$502, DW_AT_location[DW_OP_breg20 -4]

$C$DW$503	.dwtag  DW_TAG_variable
	.dwattr $C$DW$503, DW_AT_name("pOrgVal")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_pOrgVal")
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$503, DW_AT_location[DW_OP_breg20 -6]

$C$DW$504	.dwtag  DW_TAG_variable
	.dwattr $C$DW$504, DW_AT_name("bEnOrg")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_bEnOrg")
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$504, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1018 | int nRet;                                                              
; 1019 | F32 *factor;                                                           
; 1020 | I32 *pOrgVal;                                                          
; 1021 | int *bEnOrg;                                                           
;----------------------------------------------------------------------
        MOVL      XAR0,XAR5             ; [CPU_] |1017| 
        MOVL      XAR1,XAR4             ; [CPU_] |1017| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1024,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1024 | nRet = FetchValAddr(motorno,&pOrgVal,&bEnOrg,&factor);                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1024| 
        MOVZ      AR5,SP                ; [CPU_] |1024| 
        SUBB      XAR4,#4               ; [CPU_U] |1024| 
        MOVZ      AR6,AR4               ; [CPU_] |1024| 
        MOVZ      AR4,SP                ; [CPU_] |1024| 
        SUBB      XAR5,#8               ; [CPU_U] |1024| 
        MOVZ      AR5,AR5               ; [CPU_] |1024| 
        SUBB      XAR4,#6               ; [CPU_U] |1024| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |1024| 
        MOVZ      AR4,AR4               ; [CPU_] |1024| 
$C$DW$505	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$505, DW_AT_low_pc(0x00)
	.dwattr $C$DW$505, DW_AT_name("_FetchValAddr")
	.dwattr $C$DW$505, DW_AT_TI_call

        LCR       #_FetchValAddr        ; [CPU_] |1024| 
        ; call occurs [#_FetchValAddr] ; [] |1024| 
        CMPB      AL,#0                 ; [CPU_] |1024| 
        B         $C$L146,EQ            ; [CPU_] |1024| 
        ; branchcc occurs ; [] |1024| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1025,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 1025 | if(nRet != SUCCEED)     return 0;  // 返回 失败                    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1025| 
        B         $C$L147,UNC           ; [CPU_] |1025| 
        ; branch occurs ; [] |1025| 
$C$L146:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1026,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1026 | *pfactor        = *factor;                                             
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1026| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1026| 
        MOVL      *+XAR0[0],ACC         ; [CPU_] |1026| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1027,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1027 | *pVal           = *pOrgVal;                                            
; 1028 | if( *bEnOrg == 0 )      return 0;       // 无 原点 标志           
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |1027| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1027| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |1027| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1029,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1029 | return 1;  // 返回 成功                                            
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[8]          ; [CPU_] |1029| 
        MOVB      AL,#0                 ; [CPU_] |1029| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1029| 
        CMPB      AH,#0                 ; [CPU_] |1029| 
        B         $C$L147,EQ            ; [CPU_] |1029| 
        ; branchcc occurs ; [] |1029| 
        MOVB      AL,#1                 ; [CPU_] |1029| 
$C$L147:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1030,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$506	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$506, DW_AT_low_pc(0x00)
	.dwattr $C$DW$506, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$496, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$496, DW_AT_TI_end_line(0x406)
	.dwattr $C$DW$496, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$496

	.sect	".text"
	.clink
	.global	_GetCurrentDefferent

$C$DW$507	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$507, DW_AT_name("GetCurrentDefferent")
	.dwattr $C$DW$507, DW_AT_low_pc(_GetCurrentDefferent)
	.dwattr $C$DW$507, DW_AT_high_pc(0x00)
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_GetCurrentDefferent")
	.dwattr $C$DW$507, DW_AT_external
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$507, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$507, DW_AT_TI_begin_line(0x408)
	.dwattr $C$DW$507, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$507, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1033,column 1,is_stmt,address _GetCurrentDefferent,isa 0

	.dwfde $C$DW$CIE, _GetCurrentDefferent
$C$DW$508	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$508, DW_AT_name("px")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$508, DW_AT_location[DW_OP_reg12]

$C$DW$509	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$509, DW_AT_name("bRotate")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_bRotate")
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$509, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1032 | int GetCurrentDefferent(I32 *px,int bRotate) // Encoder PK2 返回 差�
;     | �� 0  取 当前 差值 , 返回  真假                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCurrentDefferent          FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  6 Auto,  2 SOE     *
;***************************************************************

_GetCurrentDefferent:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR1   assigned to _px
$C$DW$510	.dwtag  DW_TAG_variable
	.dwattr $C$DW$510, DW_AT_name("px")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$510, DW_AT_location[DW_OP_reg6]

;* PL    assigned to _axisno
$C$DW$511	.dwtag  DW_TAG_variable
	.dwattr $C$DW$511, DW_AT_name("axisno")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_axisno")
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$511, DW_AT_location[DW_OP_reg2]

$C$DW$512	.dwtag  DW_TAG_variable
	.dwattr $C$DW$512, DW_AT_name("orgval")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_orgval")
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$512, DW_AT_location[DW_OP_breg20 -4]

$C$DW$513	.dwtag  DW_TAG_variable
	.dwattr $C$DW$513, DW_AT_name("curval")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_curval")
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$513, DW_AT_location[DW_OP_breg20 -6]

$C$DW$514	.dwtag  DW_TAG_variable
	.dwattr $C$DW$514, DW_AT_name("factor")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_factor")
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$514, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1034 | eMBErrorCode errCode;                                                  
; 1035 | int axisno;                                                            
; 1036 | I32 orgval,curval;                                                     
; 1037 | F32 offsetpps;                                                         
; 1038 | F32 factor;                                                            
; 1040 | //---- PK2 不需要 电机 切换 , 所以 差值为 0 -------        
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |1033| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1041,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1041 | if(MachineModel == PK2_MACHINE){                                       
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AH,@_SpecialPara      ; [CPU_] |1041| 
        CMPB      AH,#38                ; [CPU_] |1041| 
        B         $C$L148,NEQ           ; [CPU_] |1041| 
        ; branchcc occurs ; [] |1041| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1042,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1042 | *px = 0L;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1042| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |1042| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1043,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1043 | return 1;               // 返回 成功                               
; 1045 | //---------取机头 MB 原点 -----                                   
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1043| 
        B         $C$L151,UNC           ; [CPU_] |1043| 
        ; branch occurs ; [] |1043| 
$C$L148:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1046,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1046 | axisno = GetCurrentMotorNo(bRotate); // 取旋转 原点值            
;----------------------------------------------------------------------
$C$DW$515	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$515, DW_AT_low_pc(0x00)
	.dwattr $C$DW$515, DW_AT_name("_GetCurrentMotorNo")
	.dwattr $C$DW$515, DW_AT_TI_call

        LCR       #_GetCurrentMotorNo   ; [CPU_] |1046| 
        ; call occurs [#_GetCurrentMotorNo] ; [] |1046| 
        MOV       PL,AL                 ; [CPU_] |1046| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1047,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1047 | if(!GetCurrentMBOrg(axisno,&orgval,&factor))  return 0; // 取值不成
;     | 功 , 无原点                                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1047| 
        MOVZ      AR5,SP                ; [CPU_] |1047| 
        SUBB      XAR4,#4               ; [CPU_U] |1047| 
        SUBB      XAR5,#8               ; [CPU_U] |1047| 
        MOVZ      AR4,AR4               ; [CPU_] |1047| 
        MOVZ      AR5,AR5               ; [CPU_] |1047| 
$C$DW$516	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$516, DW_AT_low_pc(0x00)
	.dwattr $C$DW$516, DW_AT_name("_GetCurrentMBOrg")
	.dwattr $C$DW$516, DW_AT_TI_call

        LCR       #_GetCurrentMBOrg     ; [CPU_] |1047| 
        ; call occurs [#_GetCurrentMBOrg] ; [] |1047| 
        CMPB      AL,#0                 ; [CPU_] |1047| 
        B         $C$L149,NEQ           ; [CPU_] |1047| 
        ; branchcc occurs ; [] |1047| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1047,column 48,is_stmt,isa 0
;----------------------------------------------------------------------
; 1048 | //--------- 取当前值 ---------                                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1047| 
        B         $C$L151,UNC           ; [CPU_] |1047| 
        ; branch occurs ; [] |1047| 
$C$L149:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1049,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1049 | errCode = ReadMotorEnCoder(axisno,&curval); //                         
; 1050 | if(errCode != MB_ENOERR) {                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1049| 
        MOV       AL,PL                 ; [CPU_] |1049| 
        SUBB      XAR4,#6               ; [CPU_U] |1049| 
        MOVZ      AR4,AR4               ; [CPU_] |1049| 
$C$DW$517	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$517, DW_AT_low_pc(0x00)
	.dwattr $C$DW$517, DW_AT_name("_ReadMotorEnCoder")
	.dwattr $C$DW$517, DW_AT_TI_call

        LCR       #_ReadMotorEnCoder    ; [CPU_] |1049| 
        ; call occurs [#_ReadMotorEnCoder] ; [] |1049| 
        CMPB      AL,#0                 ; [CPU_] |1049| 
        B         $C$L150,EQ            ; [CPU_] |1049| 
        ; branchcc occurs ; [] |1049| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1051,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1051 | ssprintf(" MB_R_ERR "); return 0; // 485 通信 不成功 , 返回失�
;     | �                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |1051| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1051| 
$C$DW$518	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$518, DW_AT_low_pc(0x00)
	.dwattr $C$DW$518, DW_AT_name("_ssprintf")
	.dwattr $C$DW$518, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1051| 
        ; call occurs [#_ssprintf] ; [] |1051| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1051,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1053 | //------ 取差值 ----factor = encoder/pps , 一个  encode 对应的
;     |  pps ---------                                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1051| 
        B         $C$L151,UNC           ; [CPU_] |1051| 
        ; branch occurs ; [] |1051| 
$C$L150:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1054,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1054 | offsetpps = curval - orgval;  // encoder                               
; 1055 | offsetpps /= factor;  // encode-->pps                                  
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |1054| 
        SUBL      ACC,*-SP[4]           ; [CPU_] |1054| 
        MOV32     R0H,ACC               ; [CPU_] |1054| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     R1H,*-SP[8]           ; [CPU_] |1054| 
        I32TOF32  R0H,R0H               ; [CPU_] |1054| 
$C$DW$519	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$519, DW_AT_low_pc(0x00)
	.dwattr $C$DW$519, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$519, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1054| 
        ; call occurs [#FS$$DIV] ; [] |1054| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1056,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1056 | *px = FtoINT(offsetpps);                                               
;----------------------------------------------------------------------
$C$DW$520	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$520, DW_AT_low_pc(0x00)
	.dwattr $C$DW$520, DW_AT_name("_FtoINT")
	.dwattr $C$DW$520, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |1056| 
        ; call occurs [#_FtoINT] ; [] |1056| 
        F32TOI32  R0H,R0H               ; [CPU_] |1056| 
        NOP       ; [CPU_] 
        MOV32     *+XAR1[0],R0H         ; [CPU_] |1056| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1058,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1058 | return 1; // 返回 成功                                             
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1058| 
$C$L151:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1059,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$521	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$521, DW_AT_low_pc(0x00)
	.dwattr $C$DW$521, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$507, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$507, DW_AT_TI_end_line(0x423)
	.dwattr $C$DW$507, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$507

	.sect	".text"
	.clink
	.global	_SetModbusOrg

$C$DW$522	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$522, DW_AT_name("SetModbusOrg")
	.dwattr $C$DW$522, DW_AT_low_pc(_SetModbusOrg)
	.dwattr $C$DW$522, DW_AT_high_pc(0x00)
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_SetModbusOrg")
	.dwattr $C$DW$522, DW_AT_external
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$522, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$522, DW_AT_TI_begin_line(0x426)
	.dwattr $C$DW$522, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$522, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1063,column 1,is_stmt,address _SetModbusOrg,isa 0

	.dwfde $C$DW$CIE, _SetModbusOrg
$C$DW$523	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$523, DW_AT_name("Axisno")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_Axisno")
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$523, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1062 | int SetModbusOrg(int Axisno)                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetModbusOrg                 FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  6 Auto,  2 SOE     *
;***************************************************************

_SetModbusOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AH    assigned to _Axisno
$C$DW$524	.dwtag  DW_TAG_variable
	.dwattr $C$DW$524, DW_AT_name("Axisno")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_Axisno")
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$524, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _nRet
$C$DW$525	.dwtag  DW_TAG_variable
	.dwattr $C$DW$525, DW_AT_name("nRet")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$525, DW_AT_location[DW_OP_reg6]

$C$DW$526	.dwtag  DW_TAG_variable
	.dwattr $C$DW$526, DW_AT_name("factor")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_factor")
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$526, DW_AT_location[DW_OP_breg20 -4]

$C$DW$527	.dwtag  DW_TAG_variable
	.dwattr $C$DW$527, DW_AT_name("pOrgVal")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_pOrgVal")
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$527, DW_AT_location[DW_OP_breg20 -6]

$C$DW$528	.dwtag  DW_TAG_variable
	.dwattr $C$DW$528, DW_AT_name("pbOrg")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_pbOrg")
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$528, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1064 | int nRet = SUCCEED;                                                    
; 1065 | eMBErrorCode errCode;                                                  
; 1066 | F32 *factor;                                                           
; 1067 | I32 *pOrgVal;                                                          
; 1068 | int *pbOrg;                                                            
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |1063| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1070,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1070 | nRet = FetchValAddr(Axisno,&pOrgVal,&pbOrg,&factor);                   
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1070| 
        MOVZ      AR5,SP                ; [CPU_] |1070| 
        SUBB      XAR4,#4               ; [CPU_U] |1070| 
        MOVZ      AR6,AR4               ; [CPU_] |1070| 
        MOVZ      AR4,SP                ; [CPU_] |1070| 
        SUBB      XAR5,#8               ; [CPU_U] |1070| 
        MOVZ      AR5,AR5               ; [CPU_] |1070| 
        SUBB      XAR4,#6               ; [CPU_U] |1070| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |1070| 
        MOVZ      AR4,AR4               ; [CPU_] |1070| 
$C$DW$529	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$529, DW_AT_low_pc(0x00)
	.dwattr $C$DW$529, DW_AT_name("_FetchValAddr")
	.dwattr $C$DW$529, DW_AT_TI_call

        LCR       #_FetchValAddr        ; [CPU_] |1070| 
        ; call occurs [#_FetchValAddr] ; [] |1070| 
        CMPB      AL,#0                 ; [CPU_] |1070| 
        MOVZ      AR1,AL                ; [CPU_] |1070| 
        B         $C$L154,NEQ           ; [CPU_] |1070| 
        ; branchcc occurs ; [] |1070| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1071,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 1071 | if(nRet != SUCCEED)     return nRet;                                   
; 1073 | //-------- 设置 --------------------                                 
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1074,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1074 | errCode = ReadMotorEnCoder(Axisno,pOrgVal);                            
; 1075 | if(errCode == MB_ENOERR)                                               
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |1074| 
        MOVL      XAR4,*-SP[6]          ; [CPU_] |1074| 
$C$DW$530	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$530, DW_AT_low_pc(0x00)
	.dwattr $C$DW$530, DW_AT_name("_ReadMotorEnCoder")
	.dwattr $C$DW$530, DW_AT_TI_call

        LCR       #_ReadMotorEnCoder    ; [CPU_] |1074| 
        ; call occurs [#_ReadMotorEnCoder] ; [] |1074| 
        CMPB      AL,#0                 ; [CPU_] |1074| 
        B         $C$L152,NEQ           ; [CPU_] |1074| 
        ; branchcc occurs ; [] |1074| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1076,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1076 | *pbOrg = 1;     // 设  原点可用                                   
; 1077 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[8]          ; [CPU_] |1076| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |1076| 
        B         $C$L153,UNC           ; [CPU_] |1076| 
        ; branch occurs ; [] |1076| 
$C$L152:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1078,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1078 | nRet = SETMODBUSORGERR; // 设置 Modbus 失败                        
;----------------------------------------------------------------------
        MOVB      XAR1,#190             ; [CPU_] |1078| 
$C$L153:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1079,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1079 | return nRet;    // 返回                                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
$C$L154:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1080,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$531	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$531, DW_AT_low_pc(0x00)
	.dwattr $C$DW$531, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$522, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$522, DW_AT_TI_end_line(0x438)
	.dwattr $C$DW$522, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$522

	.sect	".text"
	.clink
	.global	_SetModbusZOrg

$C$DW$532	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$532, DW_AT_name("SetModbusZOrg")
	.dwattr $C$DW$532, DW_AT_low_pc(_SetModbusZOrg)
	.dwattr $C$DW$532, DW_AT_high_pc(0x00)
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_SetModbusZOrg")
	.dwattr $C$DW$532, DW_AT_external
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$532, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$532, DW_AT_TI_begin_line(0x43b)
	.dwattr $C$DW$532, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$532, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1084,column 1,is_stmt,address _SetModbusZOrg,isa 0

	.dwfde $C$DW$CIE, _SetModbusZOrg
;----------------------------------------------------------------------
; 1083 | int SetModbusZOrg()                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetModbusZOrg                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetModbusZOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1085,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1085 | int axisno = selectIO * 2 + 3;                                         
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       ACC,@_selectIO << #1  ; [CPU_] |1085| 
        ADDB      AL,#3                 ; [CPU_] |1085| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1086,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1086 | int nRet = SetModbusOrg(axisno);  // set Z mb org                      
;----------------------------------------------------------------------
$C$DW$533	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$533, DW_AT_low_pc(0x00)
	.dwattr $C$DW$533, DW_AT_name("_SetModbusOrg")
	.dwattr $C$DW$533, DW_AT_TI_call

        LCR       #_SetModbusOrg        ; [CPU_] |1086| 
        ; call occurs [#_SetModbusOrg] ; [] |1086| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1087,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1087 | return nRet;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1088,column 1,is_stmt,isa 0
$C$DW$534	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$534, DW_AT_low_pc(0x00)
	.dwattr $C$DW$534, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$532, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$532, DW_AT_TI_end_line(0x440)
	.dwattr $C$DW$532, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$532

	.sect	".text"
	.clink
	.global	_SetModbusUOrg

$C$DW$535	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$535, DW_AT_name("SetModbusUOrg")
	.dwattr $C$DW$535, DW_AT_low_pc(_SetModbusUOrg)
	.dwattr $C$DW$535, DW_AT_high_pc(0x00)
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_SetModbusUOrg")
	.dwattr $C$DW$535, DW_AT_external
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$535, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$535, DW_AT_TI_begin_line(0x442)
	.dwattr $C$DW$535, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$535, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1091,column 1,is_stmt,address _SetModbusUOrg,isa 0

	.dwfde $C$DW$CIE, _SetModbusUOrg
;----------------------------------------------------------------------
; 1090 | int SetModbusUOrg()                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetModbusUOrg                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetModbusUOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _axisno
$C$DW$536	.dwtag  DW_TAG_variable
	.dwattr $C$DW$536, DW_AT_name("axisno")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_axisno")
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$536, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1092,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1092 | int axisno = selectIO * 2 + 4;                                         
;----------------------------------------------------------------------
        MOVW      DP,#_selectIO         ; [CPU_U] 
        MOV       AL,@_selectIO         ; [CPU_] |1092| 
        ADDB      AL,#2                 ; [CPU_] |1092| 
        MOV       ACC,AL << #1          ; [CPU_] |1092| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1093,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1093 | int nRet = SetModbusOrg(axisno); // set U mb org                       
;----------------------------------------------------------------------
$C$DW$537	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$537, DW_AT_low_pc(0x00)
	.dwattr $C$DW$537, DW_AT_name("_SetModbusOrg")
	.dwattr $C$DW$537, DW_AT_TI_call

        LCR       #_SetModbusOrg        ; [CPU_] |1093| 
        ; call occurs [#_SetModbusOrg] ; [] |1093| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1094,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1094 | return nRet;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1095,column 1,is_stmt,isa 0
$C$DW$538	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$538, DW_AT_low_pc(0x00)
	.dwattr $C$DW$538, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$535, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$535, DW_AT_TI_end_line(0x447)
	.dwattr $C$DW$535, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$535

	.sect	".text"
	.clink
	.global	_SetModbusXYOrg

$C$DW$539	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$539, DW_AT_name("SetModbusXYOrg")
	.dwattr $C$DW$539, DW_AT_low_pc(_SetModbusXYOrg)
	.dwattr $C$DW$539, DW_AT_high_pc(0x00)
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_SetModbusXYOrg")
	.dwattr $C$DW$539, DW_AT_external
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$539, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$539, DW_AT_TI_begin_line(0x44a)
	.dwattr $C$DW$539, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$539, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1099,column 1,is_stmt,address _SetModbusXYOrg,isa 0

	.dwfde $C$DW$CIE, _SetModbusXYOrg
;----------------------------------------------------------------------
; 1098 | int SetModbusXYOrg()                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetModbusXYOrg               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetModbusXYOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _nRet
$C$DW$540	.dwtag  DW_TAG_variable
	.dwattr $C$DW$540, DW_AT_name("nRet")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$540, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1100,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1100 | int nRet = SUCCEED;                                                    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1100| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1101,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1101 | if(ENABLEXY485)                                                        
;----------------------------------------------------------------------
        MOVB      XAR0,#201             ; [CPU_] |1101| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1101| 
        TBIT      *+XAR4[AR0],#1        ; [CPU_] |1101| 
        B         $C$L155,NTC           ; [CPU_] |1101| 
        ; branchcc occurs ; [] |1101| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1103,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1103 | nRet = SetModbusOrg(XM);  // set X mb org                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1103| 
$C$DW$541	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$541, DW_AT_low_pc(0x00)
	.dwattr $C$DW$541, DW_AT_name("_SetModbusOrg")
	.dwattr $C$DW$541, DW_AT_TI_call

        LCR       #_SetModbusOrg        ; [CPU_] |1103| 
        ; call occurs [#_SetModbusOrg] ; [] |1103| 
        CMPB      AL,#0                 ; [CPU_] |1103| 
        B         $C$L156,NEQ           ; [CPU_] |1103| 
        ; branchcc occurs ; [] |1103| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1104,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1104 | if(nRet != SUCCEED) return nRet;                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1105,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1105 | nRet = SetModbusOrg(YM);  // set Y mb org                              
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |1105| 
$C$DW$542	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$542, DW_AT_low_pc(0x00)
	.dwattr $C$DW$542, DW_AT_name("_SetModbusOrg")
	.dwattr $C$DW$542, DW_AT_TI_call

        LCR       #_SetModbusOrg        ; [CPU_] |1105| 
        ; call occurs [#_SetModbusOrg] ; [] |1105| 
$C$L155:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1107 | return nRet;                                                           
;----------------------------------------------------------------------
$C$L156:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1108,column 1,is_stmt,isa 0
$C$DW$543	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$543, DW_AT_low_pc(0x00)
	.dwattr $C$DW$543, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$539, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$539, DW_AT_TI_end_line(0x454)
	.dwattr $C$DW$539, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$539

	.sect	".text"
	.clink
	.global	_SetModbusXYZHOrg

$C$DW$544	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$544, DW_AT_name("SetModbusXYZHOrg")
	.dwattr $C$DW$544, DW_AT_low_pc(_SetModbusXYZHOrg)
	.dwattr $C$DW$544, DW_AT_high_pc(0x00)
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_SetModbusXYZHOrg")
	.dwattr $C$DW$544, DW_AT_external
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$544, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$544, DW_AT_TI_begin_line(0x457)
	.dwattr $C$DW$544, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$544, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1112,column 1,is_stmt,address _SetModbusXYZHOrg,isa 0

	.dwfde $C$DW$CIE, _SetModbusXYZHOrg
;----------------------------------------------------------------------
; 1111 | int SetModbusXYZHOrg() //  设置 旋转 高度原点                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetModbusXYZHOrg             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetModbusXYZHOrg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _bitFlag
$C$DW$545	.dwtag  DW_TAG_variable
	.dwattr $C$DW$545, DW_AT_name("bitFlag")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_bitFlag")
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$545, DW_AT_location[DW_OP_reg16]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1113,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1113 | int bitFlag = MotorsFlags;                                             
; 1115 | if(!bEnSV485Com) return SUCCEED;// 无 sv 485 通信 , 不设置  , 直
;     | 接返回 真                                                          
; 1117 | //---- X Y 原点 编码值 --------                                   
; 1118 | if(ENABLEXY485 && (!bEnXOrg || !bEnYOrg))       return SETMODBUSORGERR;
; 1120 | //---- head1 -------------------                                       
; 1121 | if(bitFlag & MakeBitMask(Z1M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
; 1123 |         if(!bEnZ1Org) return SETMODBUSORGERR;                          
; 1125 | if(bitFlag & MakeBitMask(U1M)) // X1 电机 ( 实为 x2, 此处 x0 为
;     | x电机)                                                               
; 1127 |         if(!bEnU1Org) return SETMODBUSORGERR;                          
; 1129 | //---- head2 -------------------                                       
; 1130 | if(bitFlag & MakeBitMask(Z2M)) //                                      
; 1132 |         if(!bEnZ2Org) return SETMODBUSORGERR;                          
; 1134 | if(bitFlag & MakeBitMask(U2M)) //                                      
; 1136 |         if(!bEnU2Org) return SETMODBUSORGERR;                          
; 1138 | //---- head3 -------------------                                       
; 1139 | if(bitFlag & MakeBitMask(Z3M)) //                                      
; 1141 |         if(!bEnZ3Org) return SETMODBUSORGERR;                          
; 1143 | if(bitFlag & MakeBitMask(U3M)) //                                      
; 1145 |         if(!bEnU3Org) return SETMODBUSORGERR;                          
; 1148 | //-------- 返回, 1 表示 成功  -----------                        
;----------------------------------------------------------------------
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOVZ      AR6,@_MotorsFlags     ; [CPU_] |1113| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1149 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_bEnSV485Com      ; [CPU_U] 
        MOV       AL,@_bEnSV485Com      ; [CPU_] |1149| 
        B         $C$L171,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVB      XAR0,#201             ; [CPU_] |1149| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1149| 
        TBIT      *+XAR4[AR0],#1        ; [CPU_] |1149| 
        B         $C$L157,NTC           ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnXOrg          ; [CPU_U] 
        MOV       AL,@_bEnXOrg          ; [CPU_] |1149| 
        B         $C$L170,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOV       AL,@_bEnYOrg          ; [CPU_] |1149| 
        B         $C$L170,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L157:    
        MOVB      AL,#3                 ; [CPU_] |1149| 
$C$DW$546	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$546, DW_AT_low_pc(0x00)
	.dwattr $C$DW$546, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$546, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L158,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnZ1Org         ; [CPU_U] 
        MOV       AL,@_bEnZ1Org         ; [CPU_] |1149| 
        B         $C$L169,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L158:    
        MOVB      AL,#4                 ; [CPU_] |1149| 
$C$DW$547	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$547, DW_AT_low_pc(0x00)
	.dwattr $C$DW$547, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$547, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L159,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnU1Org         ; [CPU_U] 
        MOV       AL,@_bEnU1Org         ; [CPU_] |1149| 
        B         $C$L168,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L159:    
        MOVB      AL,#5                 ; [CPU_] |1149| 
$C$DW$548	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$548, DW_AT_low_pc(0x00)
	.dwattr $C$DW$548, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$548, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L160,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnZ2Org         ; [CPU_U] 
        MOV       AL,@_bEnZ2Org         ; [CPU_] |1149| 
        B         $C$L167,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L160:    
        MOVB      AL,#6                 ; [CPU_] |1149| 
$C$DW$549	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$549, DW_AT_low_pc(0x00)
	.dwattr $C$DW$549, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$549, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L161,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnU2Org         ; [CPU_U] 
        MOV       AL,@_bEnU2Org         ; [CPU_] |1149| 
        B         $C$L166,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L161:    
        MOVB      AL,#7                 ; [CPU_] |1149| 
$C$DW$550	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$550, DW_AT_low_pc(0x00)
	.dwattr $C$DW$550, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$550, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L162,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnZ3Org         ; [CPU_U] 
        MOV       AL,@_bEnZ3Org         ; [CPU_] |1149| 
        B         $C$L165,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L162:    
        MOVB      AL,#8                 ; [CPU_] |1149| 
$C$DW$551	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$551, DW_AT_low_pc(0x00)
	.dwattr $C$DW$551, DW_AT_name("_MakeBitMask")
	.dwattr $C$DW$551, DW_AT_TI_call

        LCR       #_MakeBitMask         ; [CPU_] |1149| 
        ; call occurs [#_MakeBitMask] ; [] |1149| 
        AND       AL,AR6                ; [CPU_] |1149| 
        B         $C$L163,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVW      DP,#_bEnU3Org         ; [CPU_U] 
        MOV       AL,@_bEnU3Org         ; [CPU_] |1149| 
        B         $C$L164,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
$C$L163:    
        MOVB      AL,#0                 ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L164:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L165:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L166:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L167:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L168:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L169:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L170:    
        MOVB      AL,#190               ; [CPU_] |1149| 
        B         $C$L172,UNC           ; [CPU_] |1149| 
        ; branch occurs ; [] |1149| 
$C$L171:    
        MOVB      AL,#0                 ; [CPU_] |1149| 
$C$L172:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1151,column 1,is_stmt,isa 0
$C$DW$552	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$552, DW_AT_low_pc(0x00)
	.dwattr $C$DW$552, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$544, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$544, DW_AT_TI_end_line(0x47f)
	.dwattr $C$DW$544, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$544

	.sect	".text"
	.clink
	.global	_ReadGPRSVersion

$C$DW$553	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$553, DW_AT_name("ReadGPRSVersion")
	.dwattr $C$DW$553, DW_AT_low_pc(_ReadGPRSVersion)
	.dwattr $C$DW$553, DW_AT_high_pc(0x00)
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_ReadGPRSVersion")
	.dwattr $C$DW$553, DW_AT_external
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$553, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$553, DW_AT_TI_begin_line(0x531)
	.dwattr $C$DW$553, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$553, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1330,column 1,is_stmt,address _ReadGPRSVersion,isa 0

	.dwfde $C$DW$CIE, _ReadGPRSVersion
;----------------------------------------------------------------------
; 1329 | int ReadGPRSVersion() // 取 GPRS 版本号                            
; 1331 | eMBErrorCode err;                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadGPRSVersion              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadGPRSVersion:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _Machineaddr
$C$DW$554	.dwtag  DW_TAG_variable
	.dwattr $C$DW$554, DW_AT_name("Machineaddr")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_Machineaddr")
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$554, DW_AT_location[DW_OP_reg16]

;* AH    assigned to _DataAddr
$C$DW$555	.dwtag  DW_TAG_variable
	.dwattr $C$DW$555, DW_AT_name("DataAddr")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_DataAddr")
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$555, DW_AT_location[DW_OP_reg1]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1332,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1332 | UCHAR Machineaddr = 0x52;                                              
;----------------------------------------------------------------------
        MOVB      XAR6,#82              ; [CPU_] |1332| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1333,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 1333 | U16 DataAddr  = 0x1110; // 高度巡航 结束 标志 对应的寄存�
;     | � 地址                                                               
;----------------------------------------------------------------------
        MOV       AH,#4368              ; [CPU_] |1333| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1335,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1335 | if( b485Ini) {  // ENPLCPEN， 在用 PLC 并初始                    
; 1336 |         err = eMBReadStr(Machineaddr,DataAddr,7,(int *)GPRS_version); /
;     | / 读 14 位 版本号                                                 
; 1337 |         if(err == MB_ENOERR)    return 1;                              
;----------------------------------------------------------------------
        MOVW      DP,#_b485Ini          ; [CPU_U] 
        MOV       AL,@_b485Ini          ; [CPU_] |1335| 
        B         $C$L174,EQ            ; [CPU_] |1335| 
        ; branchcc occurs ; [] |1335| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1338,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1338 | else                                    return -1;                     
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |1338| 
        MOVB      XAR5,#7               ; [CPU_] |1338| 
        MOVL      XAR4,#_GPRS_version   ; [CPU_U] |1338| 
$C$DW$556	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$556, DW_AT_low_pc(0x00)
	.dwattr $C$DW$556, DW_AT_name("_eMBReadStr")
	.dwattr $C$DW$556, DW_AT_TI_call

        LCR       #_eMBReadStr          ; [CPU_] |1338| 
        ; call occurs [#_eMBReadStr] ; [] |1338| 
        CMPB      AL,#0                 ; [CPU_] |1338| 
        B         $C$L173,EQ            ; [CPU_] |1338| 
        ; branchcc occurs ; [] |1338| 
        MOV       AL,#-1                ; [CPU_] |1338| 
        B         $C$L175,UNC           ; [CPU_] |1338| 
        ; branch occurs ; [] |1338| 
$C$L173:    
        MOVB      AL,#1                 ; [CPU_] |1338| 
        B         $C$L175,UNC           ; [CPU_] |1338| 
        ; branch occurs ; [] |1338| 
$C$L174:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1340 | GPRS_version[0] = 0xFF; // 设为 未初始化                         
;----------------------------------------------------------------------
        MOVW      DP,#_GPRS_version     ; [CPU_U] 
        MOVB      @_GPRS_version,#255,UNC ; [CPU_] |1340| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1341 | return -1;                                                             
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |1341| 
$C$L175:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1342,column 1,is_stmt,isa 0
$C$DW$557	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$557, DW_AT_low_pc(0x00)
	.dwattr $C$DW$557, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$553, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$553, DW_AT_TI_end_line(0x53e)
	.dwattr $C$DW$553, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$553

	.sect	".text"
	.clink
	.global	_WriteHighMapEnd

$C$DW$558	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$558, DW_AT_name("WriteHighMapEnd")
	.dwattr $C$DW$558, DW_AT_low_pc(_WriteHighMapEnd)
	.dwattr $C$DW$558, DW_AT_high_pc(0x00)
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_WriteHighMapEnd")
	.dwattr $C$DW$558, DW_AT_external
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$558, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$558, DW_AT_TI_begin_line(0x540)
	.dwattr $C$DW$558, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$558, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1345,column 1,is_stmt,address _WriteHighMapEnd,isa 0

	.dwfde $C$DW$CIE, _WriteHighMapEnd
;----------------------------------------------------------------------
; 1344 | int WriteHighMapEnd() // 高度巡航 写 参数  结束               
; 1346 | eMBErrorCode err;                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteHighMapEnd              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_WriteHighMapEnd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AH    assigned to _DataAddr
$C$DW$559	.dwtag  DW_TAG_variable
	.dwattr $C$DW$559, DW_AT_name("DataAddr")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_DataAddr")
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$559, DW_AT_location[DW_OP_reg1]

$C$DW$560	.dwtag  DW_TAG_variable
	.dwattr $C$DW$560, DW_AT_name("val")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$560, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1347,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1347 | UCHAR Machineaddr = 0x52;                                              
;----------------------------------------------------------------------
        MOVB      AL,#82                ; [CPU_] |1347| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1348,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 1348 | U16 DataAddr  = 0x2117; // 高度巡航 结束 标志 对应的寄存�
;     | � 地址                                                               
;----------------------------------------------------------------------
        MOV       AH,#8471              ; [CPU_] |1348| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1349,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1349 | long val = 1; //  高度巡航 结束 标志 对应的寄存器 的 值
; 1350 | // 设置 p0-17（0x0022) = 0; 指向 编码器                        
; 1351 | err = eMBWriteBytes(Machineaddr,DataAddr,&val); //                     
; 1352 | if(err == MB_ENOERR)    return 1;                                      
;----------------------------------------------------------------------
        MOVB      XAR6,#1               ; [CPU_] |1349| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |1349| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1353,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1353 | else                                    return -1;                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1353| 
        SUBB      XAR4,#2               ; [CPU_U] |1353| 
        MOVZ      AR4,AR4               ; [CPU_] |1353| 
$C$DW$561	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$561, DW_AT_low_pc(0x00)
	.dwattr $C$DW$561, DW_AT_name("_eMBWriteBytes")
	.dwattr $C$DW$561, DW_AT_TI_call

        LCR       #_eMBWriteBytes       ; [CPU_] |1353| 
        ; call occurs [#_eMBWriteBytes] ; [] |1353| 
        CMPB      AL,#0                 ; [CPU_] |1353| 
        B         $C$L176,EQ            ; [CPU_] |1353| 
        ; branchcc occurs ; [] |1353| 
        MOV       AL,#-1                ; [CPU_] |1353| 
        B         $C$L177,UNC           ; [CPU_] |1353| 
        ; branch occurs ; [] |1353| 
$C$L176:    
        MOVB      AL,#1                 ; [CPU_] |1353| 
$C$L177:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1354,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$562	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$562, DW_AT_low_pc(0x00)
	.dwattr $C$DW$562, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$558, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$558, DW_AT_TI_end_line(0x54a)
	.dwattr $C$DW$558, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$558

	.sect	".text"
	.clink
	.global	_HighMapRead

$C$DW$563	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$563, DW_AT_name("HighMapRead")
	.dwattr $C$DW$563, DW_AT_low_pc(_HighMapRead)
	.dwattr $C$DW$563, DW_AT_high_pc(0x00)
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_HighMapRead")
	.dwattr $C$DW$563, DW_AT_external
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$563, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$563, DW_AT_TI_begin_line(0x54d)
	.dwattr $C$DW$563, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$563, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1358,column 1,is_stmt,address _HighMapRead,isa 0

	.dwfde $C$DW$CIE, _HighMapRead
$C$DW$564	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$564, DW_AT_name("RecoderNo")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_RecoderNo")
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$564, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1357 | int HighMapRead(int RecoderNo) // 高度巡航 数据 读取           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HighMapRead                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_HighMapRead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AH    assigned to _RecoderNo
$C$DW$565	.dwtag  DW_TAG_variable
	.dwattr $C$DW$565, DW_AT_name("RecoderNo")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_RecoderNo")
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$565, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _recoderLen
$C$DW$566	.dwtag  DW_TAG_variable
	.dwattr $C$DW$566, DW_AT_name("recoderLen")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_recoderLen")
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$566, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 1359 | eMBErrorCode err;                                                      
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |1358| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1360,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1360 | U16 mcAddr = 0x52;      // GPRS 板 地址                             
;----------------------------------------------------------------------
        MOVB      AL,#82                ; [CPU_] |1360| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1361,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 1361 | int recoderLen = HIGHMAPFORMWORDSIZE;                                  
; 1362 | err = eMBReadRecoder(mcAddr,RecoderNo,recoderLen);                     
; 1363 | if(err == MB_ENOERR)    return recoderLen;                             
;----------------------------------------------------------------------
        MOVB      XAR1,#120             ; [CPU_] |1361| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1364,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1364 | else                                    return -1;                     
;----------------------------------------------------------------------
        MOVZ      AR4,AR1               ; [CPU_] |1364| 
$C$DW$567	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$567, DW_AT_low_pc(0x00)
	.dwattr $C$DW$567, DW_AT_name("_eMBReadRecoder")
	.dwattr $C$DW$567, DW_AT_TI_call

        LCR       #_eMBReadRecoder      ; [CPU_] |1364| 
        ; call occurs [#_eMBReadRecoder] ; [] |1364| 
        CMPB      AL,#0                 ; [CPU_] |1364| 
        B         $C$L178,EQ            ; [CPU_] |1364| 
        ; branchcc occurs ; [] |1364| 
        MOV       AL,#-1                ; [CPU_] |1364| 
        B         $C$L179,UNC           ; [CPU_] |1364| 
        ; branch occurs ; [] |1364| 
$C$L178:    
        MOV       AL,AR1                ; [CPU_] |1364| 
$C$L179:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1365,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$568	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$568, DW_AT_low_pc(0x00)
	.dwattr $C$DW$568, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$563, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$563, DW_AT_TI_end_line(0x555)
	.dwattr $C$DW$563, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$563

	.sect	".text"
	.clink
	.global	_HighMapWrite

$C$DW$569	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$569, DW_AT_name("HighMapWrite")
	.dwattr $C$DW$569, DW_AT_low_pc(_HighMapWrite)
	.dwattr $C$DW$569, DW_AT_high_pc(0x00)
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_HighMapWrite")
	.dwattr $C$DW$569, DW_AT_external
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$569, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$569, DW_AT_TI_begin_line(0x557)
	.dwattr $C$DW$569, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$569, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1368,column 1,is_stmt,address _HighMapWrite,isa 0

	.dwfde $C$DW$CIE, _HighMapWrite
$C$DW$570	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$570, DW_AT_name("RecoderNo")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_RecoderNo")
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$570, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1367 | int HighMapWrite(int RecoderNo) // 高度巡航 数据 写入          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HighMapWrite                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_HighMapWrite:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AH    assigned to _RecoderNo
$C$DW$571	.dwtag  DW_TAG_variable
	.dwattr $C$DW$571, DW_AT_name("RecoderNo")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_RecoderNo")
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$571, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _recoderLen
$C$DW$572	.dwtag  DW_TAG_variable
	.dwattr $C$DW$572, DW_AT_name("recoderLen")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_recoderLen")
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$572, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 1369 | eMBErrorCode err;                                                      
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |1368| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1370,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1370 | U16 mcAddr = 0x52;      // GPRS 板 地址                             
;----------------------------------------------------------------------
        MOVB      AL,#82                ; [CPU_] |1370| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1371,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 1371 | int recoderLen = HIGHMAPFORMWORDSIZE;                                  
; 1372 | err = eMBWriteRecoder(mcAddr,RecoderNo,recoderLen);                    
; 1373 | if(err == MB_ENOERR)    return recoderLen;                             
;----------------------------------------------------------------------
        MOVB      XAR1,#120             ; [CPU_] |1371| 
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1374,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1374 | else                                    return -1;                     
;----------------------------------------------------------------------
        MOVZ      AR4,AR1               ; [CPU_] |1374| 
$C$DW$573	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$573, DW_AT_low_pc(0x00)
	.dwattr $C$DW$573, DW_AT_name("_eMBWriteRecoder")
	.dwattr $C$DW$573, DW_AT_TI_call

        LCR       #_eMBWriteRecoder     ; [CPU_] |1374| 
        ; call occurs [#_eMBWriteRecoder] ; [] |1374| 
        CMPB      AL,#0                 ; [CPU_] |1374| 
        B         $C$L180,EQ            ; [CPU_] |1374| 
        ; branchcc occurs ; [] |1374| 
        MOV       AL,#-1                ; [CPU_] |1374| 
        B         $C$L181,UNC           ; [CPU_] |1374| 
        ; branch occurs ; [] |1374| 
$C$L180:    
        MOV       AL,AR1                ; [CPU_] |1374| 
$C$L181:    
	.dwpsn	file "F:/iECHO_LASER_cut/MBusEncode.c",line 1375,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$574	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$574, DW_AT_low_pc(0x00)
	.dwattr $C$DW$574, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$569, DW_AT_TI_end_file("F:/iECHO_LASER_cut/MBusEncode.c")
	.dwattr $C$DW$569, DW_AT_TI_end_line(0x55f)
	.dwattr $C$DW$569, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$569

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," Rev:",0
	.align	2
$C$FSL2:	.string	10," Send:",0
	.align	2
$C$FSL3:	.string	"%hX,",0
	.align	2
$C$FSL4:	.string	" MB_R_ERR ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_EnableScicRxTx
	.global	_FlagRepDisp
	.global	_scic_fifo_init
	.global	_ClrLastErr
	.global	_ctrbit
	.global	_IniScicComMode
	.global	_ssprintf
	.global	_CPU_SR_Restore
	.global	_OSTimeDly
	.global	_SendDatasToSCIA_2
	.global	_MBerrShow
	.global	_bEnSV485Com
	.global	_selectIO
	.global	_bManualPannel
	.global	_CPU_SR_Save
	.global	_xMBFetchCHARtoINT
	.global	_xMBFetch4BytesData
	.global	_eMBRTUSend
	.global	_GetLastErr
	.global	_sprintf
	.global	_eMBInit
	.global	_IsThereHead
	.global	_GetSocketheadModel
	.global	_FtoINT
	.global	_xFuncHandlers
	.global	_SpecialPara
	.global	_m_Para
	.global	FS$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x01)
$C$DW$575	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$575, DW_AT_name("MB_ENOERR")
	.dwattr $C$DW$575, DW_AT_const_value(0x00)

$C$DW$576	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$576, DW_AT_name("MB_ILLEGAL_FUNCTION")
	.dwattr $C$DW$576, DW_AT_const_value(0x01)

$C$DW$577	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$577, DW_AT_name("MB_ADDRESS_DEFFERENT")
	.dwattr $C$DW$577, DW_AT_const_value(0x02)

$C$DW$578	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$578, DW_AT_name("MB_CMD_DEFFERENT")
	.dwattr $C$DW$578, DW_AT_const_value(0x03)

$C$DW$579	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$579, DW_AT_name("MB_DATA_TOOLONG")
	.dwattr $C$DW$579, DW_AT_const_value(0x04)

$C$DW$580	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$580, DW_AT_name("MB_DATA_TOOSHORT")
	.dwattr $C$DW$580, DW_AT_const_value(0x05)

$C$DW$581	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$581, DW_AT_name("MB_WRITE_ERR")
	.dwattr $C$DW$581, DW_AT_const_value(0x06)

$C$DW$582	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$582, DW_AT_name("MB_ENOREG")
	.dwattr $C$DW$582, DW_AT_const_value(0x07)

$C$DW$583	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$583, DW_AT_name("MB_EINVAL")
	.dwattr $C$DW$583, DW_AT_const_value(0x08)

$C$DW$584	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$584, DW_AT_name("MB_EPORTERR")
	.dwattr $C$DW$584, DW_AT_const_value(0x09)

$C$DW$585	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$585, DW_AT_name("MB_ENORES")
	.dwattr $C$DW$585, DW_AT_const_value(0x0a)

$C$DW$586	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$586, DW_AT_name("MB_EIO")
	.dwattr $C$DW$586, DW_AT_const_value(0x0b)

$C$DW$587	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$587, DW_AT_name("MB_EILLSTATE")
	.dwattr $C$DW$587, DW_AT_const_value(0x0c)

$C$DW$588	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$588, DW_AT_name("MB_ETIMEDOUT")
	.dwattr $C$DW$588, DW_AT_const_value(0x0d)

$C$DW$589	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$589, DW_AT_name("MB_READTIMEOUT")
	.dwattr $C$DW$589, DW_AT_const_value(0x0e)

$C$DW$590	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$590, DW_AT_name("MB_WAITERR")
	.dwattr $C$DW$590, DW_AT_const_value(0x0f)

$C$DW$591	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$591, DW_AT_name("MB_MOTORNOERR")
	.dwattr $C$DW$591, DW_AT_const_value(0x10)

	.dwendtag $C$DW$T$19

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("eMBErrorCode")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$23, DW_AT_language(DW_LANG_C)
$C$DW$592	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$22)

	.dwendtag $C$DW$T$23

$C$DW$T$24	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$24, DW_AT_address_class(0x20)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("pxMBFunctionHandler")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$54	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x01)
$C$DW$593	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$593, DW_AT_name("MB_RTU")
	.dwattr $C$DW$593, DW_AT_const_value(0x00)

$C$DW$594	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$594, DW_AT_name("MB_ASCII")
	.dwattr $C$DW$594, DW_AT_const_value(0x01)

$C$DW$595	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$595, DW_AT_name("MB_TCP")
	.dwattr $C$DW$595, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$54

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("eMBMode")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)


$C$DW$T$57	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x01)
$C$DW$596	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$596, DW_AT_name("MB_PAR_NONE")
	.dwattr $C$DW$596, DW_AT_const_value(0x00)

$C$DW$597	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$597, DW_AT_name("MB_PAR_ODD")
	.dwattr $C$DW$597, DW_AT_const_value(0x01)

$C$DW$598	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$598, DW_AT_name("MB_PAR_EVEN")
	.dwattr $C$DW$598, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$57

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("eMBParity")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x04)
$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$599, DW_AT_name("pxHandler")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_pxHandler")
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$600, DW_AT_name("pcmdAddr")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_pcmdAddr")
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26

$C$DW$T$110	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$110, DW_AT_name("xMBFunctionHandler")
	.dwattr $C$DW$T$110, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$110, DW_AT_language(DW_LANG_C)


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("_Blade_Info_")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x2c)
$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$601, DW_AT_name("SP_number")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_SP_number")
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$602, DW_AT_name("downDeep2")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_downDeep2")
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$603, DW_AT_name("BladeAngle")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_BladeAngle")
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$604, DW_AT_name("DownSet")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_DownSet")
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$605, DW_AT_name("UpSet")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_UpSet")
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$606, DW_AT_name("UpAngle")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_UpAngle")
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$607, DW_AT_name("CenterOffset")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_CenterOffset")
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$608, DW_AT_name("BladeNum")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_BladeNum")
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$609, DW_AT_name("vel")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$610, DW_AT_name("PenDown_vel")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_PenDown_vel")
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$611, DW_AT_name("PenUp_vel")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_PenUp_vel")
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$612, DW_AT_name("MotionAcc")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_MotionAcc")
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$613, DW_AT_name("PenDownAcc")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_PenDownAcc")
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$614, DW_AT_name("PenDownDepth")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_PenDownDepth")
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$615, DW_AT_name("BeforeDownTime")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_BeforeDownTime")
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$616, DW_AT_name("BeforeUpTime")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_BeforeUpTime")
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$617, DW_AT_name("AfterDownTime")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_AfterDownTime")
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$618, DW_AT_name("AfterUpTime")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_AfterUpTime")
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$619, DW_AT_name("bDir")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_bDir")
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$620, DW_AT_name("Pre_cut")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_Pre_cut")
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$621, DW_AT_name("Post_cut")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_Post_cut")
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$622, DW_AT_name("ChangeAnglePPs")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_ChangeAnglePPs")
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27

$C$DW$T$44	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$44, DW_AT_name("Blade_Info_")
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$44, DW_AT_language(DW_LANG_C)


$C$DW$T$45	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x1e4)
$C$DW$623	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$623, DW_AT_upper_bound(0x0a)

	.dwendtag $C$DW$T$45


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("_Blade_Socket_Info_")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x0c)
$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$624, DW_AT_name("BladeSocketOffsetX")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_BladeSocketOffsetX")
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$625, DW_AT_name("BladeSocketOffsetY")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_BladeSocketOffsetY")
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$626, DW_AT_name("BladeSocketAngle")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_BladeSocketAngle")
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$627, DW_AT_name("Revised")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_Revised")
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$628, DW_AT_name("BladeIndex")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$629, DW_AT_name("CtrModel")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_CtrModel")
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$630, DW_AT_name("SocketbDir")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_SocketbDir")
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29

$C$DW$T$42	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$42, DW_AT_name("Blade_Socket_Info_")
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$42, DW_AT_language(DW_LANG_C)


$C$DW$T$43	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x54)
$C$DW$631	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$631, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$43


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("_CMDCODE_")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x08)
$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$632, DW_AT_name("SlaveMBAddr")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_SlaveMBAddr")
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$633, DW_AT_name("cmd")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$634, DW_AT_name("dataAddr")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$635, DW_AT_name("value")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$636, DW_AT_name("RevDataAddr")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_RevDataAddr")
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("CmdAddr")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)

$C$DW$T$22	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_address_class(0x20)


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("_CutterParaInfo")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x3b8)
$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$637, DW_AT_name("MachinePara")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_MachinePara")
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$638, DW_AT_name("MotionPara")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_MotionPara")
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$639, DW_AT_name("DesignPara")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_DesignPara")
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$640, DW_AT_name("bSacc")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x27c]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$641, DW_AT_name("BladeCNT")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_BladeCNT")
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x27d]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$642, DW_AT_name("MaterialDepth")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_MaterialDepth")
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x27e]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$643, DW_AT_name("JianShuBianjie")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_JianShuBianjie")
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x280]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$644, DW_AT_name("GaoDu")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_GaoDu")
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x282]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$645, DW_AT_name("CurrentSpNum")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_CurrentSpNum")
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x284]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$646, DW_AT_name("CurrentSocket")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_CurrentSocket")
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x285]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$647, DW_AT_name("CurrentBladeIndex")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_CurrentBladeIndex")
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x286]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$648, DW_AT_name("CurrentBladeNum")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_CurrentBladeNum")
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x287]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$649, DW_AT_name("CurrentGrade")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_CurrentGrade")
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x288]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$650, DW_AT_name("bFindXYhome")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_bFindXYhome")
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x289]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$651, DW_AT_name("bFindZhome")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_bFindZhome")
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x28a]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$652, DW_AT_name("bFindUhome")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_bFindUhome")
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x28b]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$653, DW_AT_name("Machine_model")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x28c]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$654, DW_AT_name("BaseZfactor")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_BaseZfactor")
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x28e]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$655, DW_AT_name("ArcAgle")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_ArcAgle")
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x290]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$656, DW_AT_name("FileMaxX")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_FileMaxX")
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x292]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$657, DW_AT_name("FileMaxY")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_FileMaxY")
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x294]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$658, DW_AT_name("FileMinX")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_FileMinX")
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x296]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$659, DW_AT_name("FileMinY")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_FileMinY")
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x298]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$660, DW_AT_name("ExpandPara")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_ExpandPara")
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x29a]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$661, DW_AT_name("SubPenIndex")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_SubPenIndex")
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b2]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$662, DW_AT_name("maxPenDownDepth")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_maxPenDownDepth")
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b3]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41

$C$DW$T$112	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$112, DW_AT_name("CutterParaInfo")
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$112, DW_AT_language(DW_LANG_C)


$C$DW$T$46	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$46, DW_AT_name("_DesignPara")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x246)
$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$663, DW_AT_name("Socket_Info")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_Socket_Info")
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$664, DW_AT_name("Blade_Info")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_Blade_Info")
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$665, DW_AT_name("PlotLen")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_PlotLen")
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x238]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$666, DW_AT_name("PlotWide")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_PlotWide")
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x23a]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$667, DW_AT_name("OrgOffsetX")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_OrgOffsetX")
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x23c]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$668, DW_AT_name("OrgOffsetY")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_OrgOffsetY")
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x23e]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$669, DW_AT_name("CameraHigh")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_CameraHigh")
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x240]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$670, DW_AT_name("FlatUpDownSet")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_FlatUpDownSet")
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x242]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$671, DW_AT_name("bENVMODE")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_bENVMODE")
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x244]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("DESIGNPARA")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("_MachinePara")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x12)
$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$672, DW_AT_name("Mach_Org_X")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_Mach_Org_X")
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$673, DW_AT_name("Mach_Org_Y")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_Mach_Org_Y")
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$674, DW_AT_name("XYfactor")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$675, DW_AT_name("Xfactor")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_Xfactor")
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$676, DW_AT_name("Yfactor")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_Yfactor")
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$677, DW_AT_name("MachineLen")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$678, DW_AT_name("MachineWide")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$679, DW_AT_name("verticalerror")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_verticalerror")
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$680, DW_AT_name("PPT3OffsetX")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_PPT3OffsetX")
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$681, DW_AT_name("PPT3OffsetY")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_PPT3OffsetY")
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47

$C$DW$T$34	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$34, DW_AT_name("MACHINEPARA")
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("_MotionPara")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x24)
$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$682, DW_AT_name("MaxLineVel")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_MaxLineVel")
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$683, DW_AT_name("TransLen")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_TransLen")
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$684, DW_AT_name("TransVel")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_TransVel")
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$685, DW_AT_name("TransT")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_TransT")
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$686, DW_AT_name("MinLineVel")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_MinLineVel")
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$687, DW_AT_name("RotateVel")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_RotateVel")
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$688, DW_AT_name("Cutting_Vel")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_Cutting_Vel")
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$689, DW_AT_name("UnCutting_Vel")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_UnCutting_Vel")
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$690, DW_AT_name("Start_Vel")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_Start_Vel")
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$691, DW_AT_name("End_Vel")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_End_Vel")
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$692, DW_AT_name("Cutting_acc")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_Cutting_acc")
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$693, DW_AT_name("Empting_acc")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_Empting_acc")
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$694, DW_AT_name("racc")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_racc")
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$695, DW_AT_name("racc1")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_racc1")
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$696, DW_AT_name("MaxLineAcc")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_MaxLineAcc")
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$697, DW_AT_name("MaxabsAcc")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_MaxabsAcc")
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$698, DW_AT_name("MaxRotateAcc")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_MaxRotateAcc")
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$699, DW_AT_name("ResetAcc")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_ResetAcc")
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("MOTIONPARA")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)


$C$DW$T$53	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$53, DW_AT_name("_SpecialPara")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x3a)
$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$700, DW_AT_name("Machine_model")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$701, DW_AT_name("Head_model")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_Head_model")
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$702, DW_AT_name("unusebyte")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_unusebyte")
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$703, DW_AT_name("MachineMaxWidth")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_MachineMaxWidth")
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$704, DW_AT_name("MachineMaxLongth")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_MachineMaxLongth")
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$705, DW_AT_name("FunControlWord")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_FunControlWord")
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$706, DW_AT_name("FunControlWord1")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_FunControlWord1")
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$707, DW_AT_name("FunControlWord2")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_FunControlWord2")
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$708, DW_AT_name("XYfactor")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$709, DW_AT_name("version")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_version")
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$710, DW_AT_name("MachineName")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_MachineName")
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$711, DW_AT_name("funcword1")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_funcword1")
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$712, DW_AT_name("funcword2")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_funcword2")
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x2f]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$713, DW_AT_name("funcword3")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_funcword3")
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$714, DW_AT_name("socketmodel")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_socketmodel")
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x31]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$715, DW_AT_name("MachineHeadCnt")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_MachineHeadCnt")
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53

$C$DW$T$114	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$114, DW_AT_name("SPECIALPARA")
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)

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

$C$DW$T$30	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$30, DW_AT_name("UCHAR")
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$30, DW_AT_language(DW_LANG_C)

$C$DW$T$32	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$32, DW_AT_address_class(0x20)


$C$DW$T$137	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$137, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$137, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$137, DW_AT_byte_size(0x12c)
$C$DW$716	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$716, DW_AT_upper_bound(0x12b)

	.dwendtag $C$DW$T$137

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$37	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$37, DW_AT_name("I16")
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$37, DW_AT_language(DW_LANG_C)


$C$DW$T$40	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$40, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x04)
$C$DW$717	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$717, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$40

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$115	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$115, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)

$C$DW$T$116	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$116, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$T$116, DW_AT_language(DW_LANG_C)

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("USHORT")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)


$C$DW$T$28	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x02)
$C$DW$718	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$718, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$28


$C$DW$T$52	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x07)
$C$DW$719	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$719, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$52

$C$DW$T$69	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$69, DW_AT_address_class(0x20)

$C$DW$T$139	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$139, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$139, DW_AT_address_class(0x20)


$C$DW$T$166	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$166, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$166, DW_AT_language(DW_LANG_C)
$C$DW$720	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$166


$C$DW$T$167	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$167, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$167, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$167, DW_AT_byte_size(0x10)
$C$DW$721	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$721, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$167

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("U16")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

$C$DW$T$134	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$134, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$T$134, DW_AT_address_class(0x20)


$C$DW$T$39	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$39, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x118)
$C$DW$722	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$722, DW_AT_upper_bound(0x117)

	.dwendtag $C$DW$T$39

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$38	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$38, DW_AT_name("I32")
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$38, DW_AT_language(DW_LANG_C)

$C$DW$T$84	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$T$84, DW_AT_address_class(0x20)

$C$DW$T$157	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$T$157, DW_AT_address_class(0x20)

$C$DW$T$67	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$67, DW_AT_address_class(0x20)

$C$DW$T$68	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$T$68, DW_AT_address_class(0x20)


$C$DW$T$190	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$190, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$190, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$190, DW_AT_byte_size(0x08)
$C$DW$723	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$723, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$190

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$123	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$123, DW_AT_name("INT32U")
	.dwattr $C$DW$T$123, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$123, DW_AT_language(DW_LANG_C)

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("ULONG")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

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

$C$DW$T$158	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$158, DW_AT_name("F32")
	.dwattr $C$DW$T$158, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$158, DW_AT_language(DW_LANG_C)

$C$DW$T$159	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$159, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$T$159, DW_AT_address_class(0x20)

$C$DW$T$160	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$160, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$T$160, DW_AT_address_class(0x20)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)


$C$DW$T$50	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x0f)
$C$DW$724	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$724, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x11)
$C$DW$725	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$725, DW_AT_upper_bound(0x10)

	.dwendtag $C$DW$T$51

$C$DW$726	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$5)

$C$DW$T$119	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$726)

$C$DW$T$120	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$120, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$T$120, DW_AT_address_class(0x20)

$C$DW$T$141	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$141, DW_AT_address_class(0x20)


$C$DW$T$196	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$196, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$196, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$196, DW_AT_byte_size(0x10)
$C$DW$727	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$727, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$196


$C$DW$T$197	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$197, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$197, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$197, DW_AT_byte_size(0x64)
$C$DW$728	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$728, DW_AT_upper_bound(0x63)

	.dwendtag $C$DW$T$197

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

$C$DW$729	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$729, DW_AT_name("AL")
	.dwattr $C$DW$729, DW_AT_location[DW_OP_reg0]

$C$DW$730	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$730, DW_AT_name("AH")
	.dwattr $C$DW$730, DW_AT_location[DW_OP_reg1]

$C$DW$731	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$731, DW_AT_name("PL")
	.dwattr $C$DW$731, DW_AT_location[DW_OP_reg2]

$C$DW$732	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$732, DW_AT_name("PH")
	.dwattr $C$DW$732, DW_AT_location[DW_OP_reg3]

$C$DW$733	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$733, DW_AT_name("SP")
	.dwattr $C$DW$733, DW_AT_location[DW_OP_reg20]

$C$DW$734	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$734, DW_AT_name("XT")
	.dwattr $C$DW$734, DW_AT_location[DW_OP_reg21]

$C$DW$735	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$735, DW_AT_name("T")
	.dwattr $C$DW$735, DW_AT_location[DW_OP_reg22]

$C$DW$736	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$736, DW_AT_name("ST0")
	.dwattr $C$DW$736, DW_AT_location[DW_OP_reg23]

$C$DW$737	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$737, DW_AT_name("ST1")
	.dwattr $C$DW$737, DW_AT_location[DW_OP_reg24]

$C$DW$738	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$738, DW_AT_name("PC")
	.dwattr $C$DW$738, DW_AT_location[DW_OP_reg25]

$C$DW$739	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$739, DW_AT_name("RPC")
	.dwattr $C$DW$739, DW_AT_location[DW_OP_reg26]

$C$DW$740	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$740, DW_AT_name("FP")
	.dwattr $C$DW$740, DW_AT_location[DW_OP_reg28]

$C$DW$741	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$741, DW_AT_name("DP")
	.dwattr $C$DW$741, DW_AT_location[DW_OP_reg29]

$C$DW$742	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$742, DW_AT_name("SXM")
	.dwattr $C$DW$742, DW_AT_location[DW_OP_reg30]

$C$DW$743	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$743, DW_AT_name("PM")
	.dwattr $C$DW$743, DW_AT_location[DW_OP_reg31]

$C$DW$744	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$744, DW_AT_name("OVM")
	.dwattr $C$DW$744, DW_AT_location[DW_OP_regx 0x20]

$C$DW$745	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$745, DW_AT_name("PAGE0")
	.dwattr $C$DW$745, DW_AT_location[DW_OP_regx 0x21]

$C$DW$746	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$746, DW_AT_name("AMODE")
	.dwattr $C$DW$746, DW_AT_location[DW_OP_regx 0x22]

$C$DW$747	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$747, DW_AT_name("INTM")
	.dwattr $C$DW$747, DW_AT_location[DW_OP_regx 0x23]

$C$DW$748	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$748, DW_AT_name("IFR")
	.dwattr $C$DW$748, DW_AT_location[DW_OP_regx 0x24]

$C$DW$749	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$749, DW_AT_name("IER")
	.dwattr $C$DW$749, DW_AT_location[DW_OP_regx 0x25]

$C$DW$750	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$750, DW_AT_name("V")
	.dwattr $C$DW$750, DW_AT_location[DW_OP_regx 0x26]

$C$DW$751	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$751, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$751, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$752	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$752, DW_AT_name("VOL")
	.dwattr $C$DW$752, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$753	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$753, DW_AT_name("AR0")
	.dwattr $C$DW$753, DW_AT_location[DW_OP_reg4]

$C$DW$754	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$754, DW_AT_name("XAR0")
	.dwattr $C$DW$754, DW_AT_location[DW_OP_reg5]

$C$DW$755	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$755, DW_AT_name("AR1")
	.dwattr $C$DW$755, DW_AT_location[DW_OP_reg6]

$C$DW$756	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$756, DW_AT_name("XAR1")
	.dwattr $C$DW$756, DW_AT_location[DW_OP_reg7]

$C$DW$757	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$757, DW_AT_name("AR2")
	.dwattr $C$DW$757, DW_AT_location[DW_OP_reg8]

$C$DW$758	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$758, DW_AT_name("XAR2")
	.dwattr $C$DW$758, DW_AT_location[DW_OP_reg9]

$C$DW$759	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$759, DW_AT_name("AR3")
	.dwattr $C$DW$759, DW_AT_location[DW_OP_reg10]

$C$DW$760	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$760, DW_AT_name("XAR3")
	.dwattr $C$DW$760, DW_AT_location[DW_OP_reg11]

$C$DW$761	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$761, DW_AT_name("AR4")
	.dwattr $C$DW$761, DW_AT_location[DW_OP_reg12]

$C$DW$762	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$762, DW_AT_name("XAR4")
	.dwattr $C$DW$762, DW_AT_location[DW_OP_reg13]

$C$DW$763	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$763, DW_AT_name("AR5")
	.dwattr $C$DW$763, DW_AT_location[DW_OP_reg14]

$C$DW$764	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$764, DW_AT_name("XAR5")
	.dwattr $C$DW$764, DW_AT_location[DW_OP_reg15]

$C$DW$765	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$765, DW_AT_name("AR6")
	.dwattr $C$DW$765, DW_AT_location[DW_OP_reg16]

$C$DW$766	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$766, DW_AT_name("XAR6")
	.dwattr $C$DW$766, DW_AT_location[DW_OP_reg17]

$C$DW$767	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$767, DW_AT_name("AR7")
	.dwattr $C$DW$767, DW_AT_location[DW_OP_reg18]

$C$DW$768	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$768, DW_AT_name("XAR7")
	.dwattr $C$DW$768, DW_AT_location[DW_OP_reg19]

$C$DW$769	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$769, DW_AT_name("R0HL")
	.dwattr $C$DW$769, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$770	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$770, DW_AT_name("R0H")
	.dwattr $C$DW$770, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$771	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$771, DW_AT_name("R1HL")
	.dwattr $C$DW$771, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$772	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$772, DW_AT_name("R1H")
	.dwattr $C$DW$772, DW_AT_location[DW_OP_regx 0x30]

$C$DW$773	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$773, DW_AT_name("R2HL")
	.dwattr $C$DW$773, DW_AT_location[DW_OP_regx 0x33]

$C$DW$774	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$774, DW_AT_name("R2H")
	.dwattr $C$DW$774, DW_AT_location[DW_OP_regx 0x34]

$C$DW$775	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$775, DW_AT_name("R3HL")
	.dwattr $C$DW$775, DW_AT_location[DW_OP_regx 0x37]

$C$DW$776	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$776, DW_AT_name("R3H")
	.dwattr $C$DW$776, DW_AT_location[DW_OP_regx 0x38]

$C$DW$777	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$777, DW_AT_name("R4HL")
	.dwattr $C$DW$777, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$778	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$778, DW_AT_name("R4H")
	.dwattr $C$DW$778, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$779	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$779, DW_AT_name("R5HL")
	.dwattr $C$DW$779, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$780	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$780, DW_AT_name("R5H")
	.dwattr $C$DW$780, DW_AT_location[DW_OP_regx 0x40]

$C$DW$781	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$781, DW_AT_name("R6HL")
	.dwattr $C$DW$781, DW_AT_location[DW_OP_regx 0x43]

$C$DW$782	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$782, DW_AT_name("R6H")
	.dwattr $C$DW$782, DW_AT_location[DW_OP_regx 0x44]

$C$DW$783	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$783, DW_AT_name("R7HL")
	.dwattr $C$DW$783, DW_AT_location[DW_OP_regx 0x47]

$C$DW$784	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$784, DW_AT_name("R7H")
	.dwattr $C$DW$784, DW_AT_location[DW_OP_regx 0x48]

$C$DW$785	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$785, DW_AT_name("RBL")
	.dwattr $C$DW$785, DW_AT_location[DW_OP_regx 0x49]

$C$DW$786	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$786, DW_AT_name("RB")
	.dwattr $C$DW$786, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$787	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$787, DW_AT_name("STFL")
	.dwattr $C$DW$787, DW_AT_location[DW_OP_regx 0x27]

$C$DW$788	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$788, DW_AT_name("STF")
	.dwattr $C$DW$788, DW_AT_location[DW_OP_regx 0x28]

$C$DW$789	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$789, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$789, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

