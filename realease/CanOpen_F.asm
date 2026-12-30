;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bTxbOv+0,32
	.bits	0,16			; _bTxbOv @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bTxaOv+0,32
	.bits	0,16			; _bTxaOv @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_strb$2+0,32
	.bits	99,16			; _strb$2[0] @ 0
	.bits	97,16			; _strb$2[1] @ 16
	.bits	110,16			; _strb$2[2] @ 32
	.bits	66,16			; _strb$2[3] @ 48
	.bits	95,16			; _strb$2[4] @ 64
	.bits	114,16			; _strb$2[5] @ 80
	.bits	101,16			; _strb$2[6] @ 96
	.bits	99,16			; _strb$2[7] @ 112
	.bits	95,16			; _strb$2[8] @ 128
	.bits	111,16			; _strb$2[9] @ 144
	.bits	118,16			; _strb$2[10] @ 160
	.bits	101,16			; _strb$2[11] @ 176
	.bits	114,16			; _strb$2[12] @ 192
	.bits	32,16			; _strb$2[13] @ 208
	.bits	0,16			; _strb$2[14] @ 224
$C$IR_1:	.set	15

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_2,16
	.field  	_stra$1+0,32
	.bits	99,16			; _stra$1[0] @ 0
	.bits	97,16			; _stra$1[1] @ 16
	.bits	110,16			; _stra$1[2] @ 32
	.bits	65,16			; _stra$1[3] @ 48
	.bits	95,16			; _stra$1[4] @ 64
	.bits	114,16			; _stra$1[5] @ 80
	.bits	101,16			; _stra$1[6] @ 96
	.bits	99,16			; _stra$1[7] @ 112
	.bits	95,16			; _stra$1[8] @ 128
	.bits	111,16			; _stra$1[9] @ 144
	.bits	118,16			; _stra$1[10] @ 160
	.bits	101,16			; _stra$1[11] @ 176
	.bits	114,16			; _stra$1[12] @ 192
	.bits	32,16			; _stra$1[13] @ 208
	.bits	0,16			; _stra$1[14] @ 224
$C$IR_2:	.set	15


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("CAN_Receive")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_CAN_Receive")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$216)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$186)

$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$243)

	.dwendtag $C$DW$1


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("InitializeMessBuf")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_InitializeMessBuf")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
	.dwendtag $C$DW$5


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("timeDispatch")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_timeDispatch")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$10)

$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$6


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("canTxHandler")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_canTxHandler")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("ssprintf")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$229)

$C$DW$13	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$11


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("printf")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$229)

	.dwendtag $C$DW$14


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$225)

	.dwendtag $C$DW$16


$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("canRxDealHandler")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_canRxDealHandler")
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external
$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$18


$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external
$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$240)

	.dwendtag $C$DW$20


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("OSIntExit")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_OSIntExit")
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
	.dwendtag $C$DW$22


$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("OSIntEnter")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_OSIntEnter")
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external
	.dwendtag $C$DW$23


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("ErrorMessage")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_ErrorMessage")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$229)

	.dwendtag $C$DW$24

	.global	_bTxbOv
_bTxbOv:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("bTxbOv")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_bTxbOv")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _bTxbOv]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_external


$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("SetSem_Flg")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_SetSem_Flg")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$257)
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external
$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$248)

	.dwendtag $C$DW$27


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("CanbObjDictIni")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_CanbObjDictIni")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
	.dwendtag $C$DW$29


$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("SetAlarm")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external
$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$116)

$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$13)

$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$223)

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$13)

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$30


$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("DelAlarm")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_DelAlarm")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external
$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)

$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$36

	.global	_bTxaOv
_bTxaOv:	.usect	".ebss",1,1,0
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("bTxaOv")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_bTxaOv")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_addr _bTxaOv]
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$39, DW_AT_external


$C$DW$40	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$40, DW_AT_name("CanaObjDictIni")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_CanaObjDictIni")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external
	.dwendtag $C$DW$40


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
	.dwendtag $C$DW$41

_strb$2:	.usect	".ebss",15,1,0
_stra$1:	.usect	".ebss",15,1,0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$222)
	.dwattr $C$DW$42, DW_AT_declaration
	.dwattr $C$DW$42, DW_AT_external

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("ECanaRegs")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_ECanaRegs")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$43, DW_AT_declaration
	.dwattr $C$DW$43, DW_AT_external

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("ECanbRegs")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_ECanbRegs")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$44, DW_AT_declaration
	.dwattr $C$DW$44, DW_AT_external

$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("ECanaMOTORegs")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_ECanaMOTORegs")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$217)
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external

$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("ECanaLAMRegs")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_ECanaLAMRegs")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$214)
	.dwattr $C$DW$46, DW_AT_declaration
	.dwattr $C$DW$46, DW_AT_external

$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("ECanbMOTORegs")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_ECanbMOTORegs")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$217)
	.dwattr $C$DW$47, DW_AT_declaration
	.dwattr $C$DW$47, DW_AT_external

$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("ECanbLAMRegs")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_ECanbLAMRegs")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$214)
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external

$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("ECanbMboxes")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_ECanbMboxes")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$210)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external

$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("ECanaMboxes")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_ECanaMboxes")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$210)
	.dwattr $C$DW$50, DW_AT_declaration
	.dwattr $C$DW$50, DW_AT_external

	.global	_CanaRxBuf
_CanaRxBuf:	.usect	".ebss",260,1,1
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("CanaRxBuf")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_CanaRxBuf")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_addr _CanaRxBuf]
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$51, DW_AT_external

	.global	_CanbRxBuf
_CanbRxBuf:	.usect	".ebss",260,1,1
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("CanbRxBuf")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_CanbRxBuf")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _CanbRxBuf]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$52, DW_AT_external

	.global	_CanaObjDict_Data
_CanaObjDict_Data:	.usect	"ExpandConstRam",5974,1,1
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("CanaObjDict_Data")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_CanaObjDict_Data")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _CanaObjDict_Data]
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$53, DW_AT_external

	.global	_ObjDict_Data
_ObjDict_Data:	.usect	"ExpandConstRam",5974,1,1
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("ObjDict_Data")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_ObjDict_Data")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_addr _ObjDict_Data]
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$54, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/CanOpen_F.if F:/iECHO_LASER_cut/realease/CanOpen_F.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\533442 
	.sect	".text"
	.clink
	.global	_ClrEcanMSGID

$C$DW$55	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$55, DW_AT_name("ClrEcanMSGID")
	.dwattr $C$DW$55, DW_AT_low_pc(_ClrEcanMSGID)
	.dwattr $C$DW$55, DW_AT_high_pc(0x00)
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_ClrEcanMSGID")
	.dwattr $C$DW$55, DW_AT_external
	.dwattr $C$DW$55, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$55, DW_AT_TI_begin_line(0x3f)
	.dwattr $C$DW$55, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$55, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 64,column 1,is_stmt,address _ClrEcanMSGID,isa 0

	.dwfde $C$DW$CIE, _ClrEcanMSGID
$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_name("bCANa")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  63 | void ClrEcanMSGID(int bCANa)            // 所有邮箱清 地址  0 ,
;     | 在 TS=1 设置前调用                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClrEcanMSGID                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClrEcanMSGID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bCANa
$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("bCANa")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  65 | // 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EA
;     | LLOW 保护                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 66,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | if(bCANa){                                                             
;  67 | // Mailboxs can be written to 16-bits or 32-bits at a time             
;  68 | // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15           
;  69 | ECanaMboxes.MBOX0.MSGID.all = 0x00000000; //                           
;  70 | ECanaMboxes.MBOX1.MSGID.all = 0x00000000; //                           
;  71 | ECanaMboxes.MBOX2.MSGID.all = 0x00000000; //                           
;  72 | ECanaMboxes.MBOX3.MSGID.all = 0x00000000; //                           
;  73 | ECanaMboxes.MBOX4.MSGID.all = 0x00000000; //                           
;  74 | ECanaMboxes.MBOX5.MSGID.all = 0x00000000; //                           
;  75 | ECanaMboxes.MBOX6.MSGID.all = 0x00000000; //                           
;  76 | ECanaMboxes.MBOX7.MSGID.all = 0x00000000; //                           
;  77 | ECanaMboxes.MBOX8.MSGID.all = 0x00000000; //                           
;  78 | ECanaMboxes.MBOX9.MSGID.all = 0x00000000; //                           
;  79 | ECanaMboxes.MBOX10.MSGID.all = 0x00000000; //                          
;  80 | ECanaMboxes.MBOX11.MSGID.all = 0x00000000; //                          
;  81 | ECanaMboxes.MBOX12.MSGID.all = 0x00000000; //                          
;  82 | ECanaMboxes.MBOX13.MSGID.all = 0x00000000; //                          
;  83 | ECanaMboxes.MBOX14.MSGID.all = 0x00000000; //                          
;  84 | ECanaMboxes.MBOX15.MSGID.all = 0x00000000; //                          
;  86 | // Write to the MSGID field of RECEIVE mailboxes MBOX16 - 31           
;  87 | ECanaMboxes.MBOX16.MSGID.all = 0x00000000;                             
;  88 | ECanaMboxes.MBOX17.MSGID.all = 0x00000000;                             
;  89 | ECanaMboxes.MBOX18.MSGID.all = 0x00000000;                             
;  90 | ECanaMboxes.MBOX19.MSGID.all = 0x00000000;                             
;  91 | ECanaMboxes.MBOX20.MSGID.all = 0x00000000;                             
;  92 | ECanaMboxes.MBOX21.MSGID.all = 0x00000000;                             
;  93 | ECanaMboxes.MBOX22.MSGID.all = 0x00000000;                             
;  94 | ECanaMboxes.MBOX23.MSGID.all = 0x00000000;                             
;  95 | ECanaMboxes.MBOX24.MSGID.all = 0x00000000;                             
;  96 | ECanaMboxes.MBOX25.MSGID.all = 0x00000000;                             
;  97 | ECanaMboxes.MBOX26.MSGID.all = 0x00000000;                             
;  98 | ECanaMboxes.MBOX27.MSGID.all = 0x00000000;                             
;  99 | ECanaMboxes.MBOX28.MSGID.all = 0x00000000;                             
; 100 | ECanaMboxes.MBOX29.MSGID.all = 0x00000000;                             
; 101 | ECanaMboxes.MBOX30.MSGID.all = 0x00000000;                             
; 102 | ECanaMboxes.MBOX31.MSGID.all = 0x00000000;                             
; 103 | }else{                                                                 
; 104 | // Mailboxs can be written to 16-bits or 32-bits at a time             
; 105 | // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15           
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |66| 
        B         $C$L1,NEQ             ; [CPU_] |66| 
        ; branchcc occurs ; [] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 106,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | ECanbMboxes.MBOX0.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |106| 
        MOVW      DP,#_ECanbMboxes      ; [CPU_U] 
        MOVL      @_ECanbMboxes,ACC     ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 107,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | ECanbMboxes.MBOX1.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+8,ACC   ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 108,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | ECanbMboxes.MBOX2.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+16,ACC  ; [CPU_] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 109,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | ECanbMboxes.MBOX3.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+24,ACC  ; [CPU_] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 110,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | ECanbMboxes.MBOX4.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+32,ACC  ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 111,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | ECanbMboxes.MBOX5.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+40,ACC  ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 112,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | ECanbMboxes.MBOX6.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+48,ACC  ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 113,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | ECanbMboxes.MBOX7.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+56,ACC  ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 114,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | ECanbMboxes.MBOX8.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbMboxes+64   ; [CPU_U] 
        MOVL      @_ECanbMboxes+64,ACC  ; [CPU_] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 115,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | ECanbMboxes.MBOX9.MSGID.all = 0x00000000; //                           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+72,ACC  ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 116,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | ECanbMboxes.MBOX10.MSGID.all = 0x00000000; //                          
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+80,ACC  ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 117,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | ECanbMboxes.MBOX11.MSGID.all = 0x00000000; //                          
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+88,ACC  ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 118,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | ECanbMboxes.MBOX12.MSGID.all = 0x00000000; //                          
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+96,ACC  ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 119,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | ECanbMboxes.MBOX13.MSGID.all = 0x00000000; //                          
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+104,ACC ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 120,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | ECanbMboxes.MBOX14.MSGID.all = 0x00000000; //                          
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+112,ACC ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 121,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | ECanbMboxes.MBOX15.MSGID.all = 0x00000000; //                          
; 123 | // Write to the MSGID field of RECEIVE mailboxes MBOX16 - 31           
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+120,ACC ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 124,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | ECanbMboxes.MBOX16.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbMboxes+128  ; [CPU_U] 
        MOVL      @_ECanbMboxes+128,ACC ; [CPU_] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 125,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | ECanbMboxes.MBOX17.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+136,ACC ; [CPU_] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 126,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | ECanbMboxes.MBOX18.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+144,ACC ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 127,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | ECanbMboxes.MBOX19.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+152,ACC ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 128,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | ECanbMboxes.MBOX20.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+160,ACC ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 129,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | ECanbMboxes.MBOX21.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+168,ACC ; [CPU_] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 130,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | ECanbMboxes.MBOX22.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+176,ACC ; [CPU_] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 131,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | ECanbMboxes.MBOX23.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+184,ACC ; [CPU_] |131| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 132,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | ECanbMboxes.MBOX24.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbMboxes+192  ; [CPU_U] 
        MOVL      @_ECanbMboxes+192,ACC ; [CPU_] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 133,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | ECanbMboxes.MBOX25.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+200,ACC ; [CPU_] |133| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 134,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | ECanbMboxes.MBOX26.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+208,ACC ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 135,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | ECanbMboxes.MBOX27.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+216,ACC ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 136,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | ECanbMboxes.MBOX28.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+224,ACC ; [CPU_] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 137,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | ECanbMboxes.MBOX29.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+232,ACC ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 138,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | ECanbMboxes.MBOX30.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+240,ACC ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 139,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | ECanbMboxes.MBOX31.MSGID.all = 0x00000000;                             
;----------------------------------------------------------------------
        MOVL      @_ECanbMboxes+248,ACC ; [CPU_] |139| 
        B         $C$L2,UNC             ; [CPU_] |139| 
        ; branch occurs ; [] |139| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 69,column 5,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |69| 
        MOVW      DP,#_ECanaMboxes      ; [CPU_U] 
        MOVL      @_ECanaMboxes,ACC     ; [CPU_] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 70,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+8,ACC   ; [CPU_] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 71,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+16,ACC  ; [CPU_] |71| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 72,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+24,ACC  ; [CPU_] |72| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 73,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+32,ACC  ; [CPU_] |73| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 74,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+40,ACC  ; [CPU_] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 75,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+48,ACC  ; [CPU_] |75| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 76,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+56,ACC  ; [CPU_] |76| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 77,column 5,is_stmt,isa 0
        MOVW      DP,#_ECanaMboxes+64   ; [CPU_U] 
        MOVL      @_ECanaMboxes+64,ACC  ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 78,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+72,ACC  ; [CPU_] |78| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 79,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+80,ACC  ; [CPU_] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 80,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+88,ACC  ; [CPU_] |80| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 81,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+96,ACC  ; [CPU_] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 82,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+104,ACC ; [CPU_] |82| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 83,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+112,ACC ; [CPU_] |83| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 84,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+120,ACC ; [CPU_] |84| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 87,column 5,is_stmt,isa 0
        MOVW      DP,#_ECanaMboxes+128  ; [CPU_U] 
        MOVL      @_ECanaMboxes+128,ACC ; [CPU_] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 88,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+136,ACC ; [CPU_] |88| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 89,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+144,ACC ; [CPU_] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 90,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+152,ACC ; [CPU_] |90| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 91,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+160,ACC ; [CPU_] |91| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 92,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+168,ACC ; [CPU_] |92| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 93,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+176,ACC ; [CPU_] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 94,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+184,ACC ; [CPU_] |94| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 95,column 5,is_stmt,isa 0
        MOVW      DP,#_ECanaMboxes+192  ; [CPU_U] 
        MOVL      @_ECanaMboxes+192,ACC ; [CPU_] |95| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 96,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+200,ACC ; [CPU_] |96| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 97,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+208,ACC ; [CPU_] |97| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 98,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+216,ACC ; [CPU_] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 99,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+224,ACC ; [CPU_] |99| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 100,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+232,ACC ; [CPU_] |100| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 101,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+240,ACC ; [CPU_] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 102,column 5,is_stmt,isa 0
        MOVL      @_ECanaMboxes+248,ACC ; [CPU_] |102| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 142,column 1,is_stmt,isa 0
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$55, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$55, DW_AT_TI_end_line(0x8e)
	.dwattr $C$DW$55, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$55

	.sect	".text"
	.clink
	.global	_SetMOTOTime

$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("SetMOTOTime")
	.dwattr $C$DW$59, DW_AT_low_pc(_SetMOTOTime)
	.dwattr $C$DW$59, DW_AT_high_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_SetMOTOTime")
	.dwattr $C$DW$59, DW_AT_external
	.dwattr $C$DW$59, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$59, DW_AT_TI_begin_line(0x90)
	.dwattr $C$DW$59, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$59, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 145,column 1,is_stmt,address _SetMOTOTime,isa 0

	.dwfde $C$DW$CIE, _SetMOTOTime
$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_name("bCANa")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 144 | void SetMOTOTime(int bCANa) // 初始化超时为最大值             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetMOTOTime                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetMOTOTime:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bCANa
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("bCANa")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 146 | // 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EA
;     | LLOW 保护                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | if(bCANa){                                                             
; 148 |         ECanaMOTORegs.MOTO0 = 0xFFFFFFFF;                              
; 149 |         ECanaMOTORegs.MOTO1 = 0xFFFFFFFF;                              
; 150 |         ECanaMOTORegs.MOTO2 = 0xFFFFFFFF;                              
; 151 |         ECanaMOTORegs.MOTO3 = 0xFFFFFFFF;                              
; 152 |         ECanaMOTORegs.MOTO4 = 0xFFFFFFFF;                              
; 153 |         ECanaMOTORegs.MOTO5 = 0xFFFFFFFF;                              
; 154 |         ECanaMOTORegs.MOTO6 = 0xFFFFFFFF;                              
; 155 |         ECanaMOTORegs.MOTO7 = 0xFFFFFFFF;                              
; 156 |         ECanaMOTORegs.MOTO8 = 0xFFFFFFFF;                              
; 157 |         ECanaMOTORegs.MOTO9 = 0xFFFFFFFF;                              
; 158 |         ECanaMOTORegs.MOTO10 = 0xFFFFFFFF;                             
; 159 |         ECanaMOTORegs.MOTO11 = 0xFFFFFFFF;                             
; 160 |         ECanaMOTORegs.MOTO12 = 0xFFFFFFFF;                             
; 161 |         ECanaMOTORegs.MOTO13 = 0xFFFFFFFF;                             
; 162 |         ECanaMOTORegs.MOTO14 = 0xFFFFFFFF;                             
; 163 |         ECanaMOTORegs.MOTO15 = 0xFFFFFFFF;                             
; 164 |         ECanaMOTORegs.MOTO16 = 0xFFFFFFFF;                             
; 165 |         ECanaMOTORegs.MOTO17 = 0xFFFFFFFF;                             
; 166 |         ECanaMOTORegs.MOTO18 = 0xFFFFFFFF;                             
; 167 |         ECanaMOTORegs.MOTO19 = 0xFFFFFFFF;                             
; 168 |         ECanaMOTORegs.MOTO20 = 0xFFFFFFFF;                             
; 169 |         ECanaMOTORegs.MOTO21 = 0xFFFFFFFF;                             
; 170 |         ECanaMOTORegs.MOTO22 = 0xFFFFFFFF;                             
; 171 |         ECanaMOTORegs.MOTO23 = 0xFFFFFFFF;                             
; 172 |         ECanaMOTORegs.MOTO24 = 0xFFFFFFFF;                             
; 173 |         ECanaMOTORegs.MOTO25 = 0xFFFFFFFF;                             
; 174 |         ECanaMOTORegs.MOTO26 = 0xFFFFFFFF;                             
; 175 |         ECanaMOTORegs.MOTO27 = 0xFFFFFFFF;                             
; 176 |         ECanaMOTORegs.MOTO28 = 0xFFFFFFFF;                             
; 177 |         ECanaMOTORegs.MOTO29 = 0xFFFFFFFF;                             
; 178 |         ECanaMOTORegs.MOTO30 = 0xFFFFFFFF;                             
; 179 |         ECanaMOTORegs.MOTO31 = 0xFFFFFFFF;                             
; 180 | }else{                                                                 
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |147| 
        B         $C$L3,NEQ             ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 181,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | ECanbMOTORegs.MOTO0 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |181| 
        MOVW      DP,#_ECanbMOTORegs    ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |181| 
        MOVL      @_ECanbMOTORegs,ACC   ; [CPU_] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 182,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | ECanbMOTORegs.MOTO1 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |182| 
        SUBB      ACC,#1                ; [CPU_] |182| 
        MOVL      @_ECanbMOTORegs+2,ACC ; [CPU_] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 183,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | ECanbMOTORegs.MOTO2 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |183| 
        SUBB      ACC,#1                ; [CPU_] |183| 
        MOVL      @_ECanbMOTORegs+4,ACC ; [CPU_] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 184,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | ECanbMOTORegs.MOTO3 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |184| 
        SUBB      ACC,#1                ; [CPU_] |184| 
        MOVL      @_ECanbMOTORegs+6,ACC ; [CPU_] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 185,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | ECanbMOTORegs.MOTO4 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |185| 
        SUBB      ACC,#1                ; [CPU_] |185| 
        MOVL      @_ECanbMOTORegs+8,ACC ; [CPU_] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 186,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 186 | ECanbMOTORegs.MOTO5 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |186| 
        SUBB      ACC,#1                ; [CPU_] |186| 
        MOVL      @_ECanbMOTORegs+10,ACC ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 187,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | ECanbMOTORegs.MOTO6 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |187| 
        SUBB      ACC,#1                ; [CPU_] |187| 
        MOVL      @_ECanbMOTORegs+12,ACC ; [CPU_] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 188,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | ECanbMOTORegs.MOTO7 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |188| 
        SUBB      ACC,#1                ; [CPU_] |188| 
        MOVL      @_ECanbMOTORegs+14,ACC ; [CPU_] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 189,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | ECanbMOTORegs.MOTO8 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |189| 
        SUBB      ACC,#1                ; [CPU_] |189| 
        MOVL      @_ECanbMOTORegs+16,ACC ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 190,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | ECanbMOTORegs.MOTO9 = 0xFFFFFFFF;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |190| 
        SUBB      ACC,#1                ; [CPU_] |190| 
        MOVL      @_ECanbMOTORegs+18,ACC ; [CPU_] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 191,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | ECanbMOTORegs.MOTO10 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |191| 
        SUBB      ACC,#1                ; [CPU_] |191| 
        MOVL      @_ECanbMOTORegs+20,ACC ; [CPU_] |191| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 192,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | ECanbMOTORegs.MOTO11 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |192| 
        SUBB      ACC,#1                ; [CPU_] |192| 
        MOVL      @_ECanbMOTORegs+22,ACC ; [CPU_] |192| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 193,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | ECanbMOTORegs.MOTO12 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |193| 
        SUBB      ACC,#1                ; [CPU_] |193| 
        MOVL      @_ECanbMOTORegs+24,ACC ; [CPU_] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 194,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 194 | ECanbMOTORegs.MOTO13 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |194| 
        SUBB      ACC,#1                ; [CPU_] |194| 
        MOVL      @_ECanbMOTORegs+26,ACC ; [CPU_] |194| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 195,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 195 | ECanbMOTORegs.MOTO14 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |195| 
        SUBB      ACC,#1                ; [CPU_] |195| 
        MOVL      @_ECanbMOTORegs+28,ACC ; [CPU_] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 196,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | ECanbMOTORegs.MOTO15 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |196| 
        SUBB      ACC,#1                ; [CPU_] |196| 
        MOVL      @_ECanbMOTORegs+30,ACC ; [CPU_] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 197,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | ECanbMOTORegs.MOTO16 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |197| 
        SUBB      ACC,#1                ; [CPU_] |197| 
        MOVL      @_ECanbMOTORegs+32,ACC ; [CPU_] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 198,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 198 | ECanbMOTORegs.MOTO17 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |198| 
        SUBB      ACC,#1                ; [CPU_] |198| 
        MOVL      @_ECanbMOTORegs+34,ACC ; [CPU_] |198| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 199,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | ECanbMOTORegs.MOTO18 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |199| 
        SUBB      ACC,#1                ; [CPU_] |199| 
        MOVL      @_ECanbMOTORegs+36,ACC ; [CPU_] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 200,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | ECanbMOTORegs.MOTO19 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |200| 
        SUBB      ACC,#1                ; [CPU_] |200| 
        MOVL      @_ECanbMOTORegs+38,ACC ; [CPU_] |200| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 201,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 201 | ECanbMOTORegs.MOTO20 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |201| 
        SUBB      ACC,#1                ; [CPU_] |201| 
        MOVL      @_ECanbMOTORegs+40,ACC ; [CPU_] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 202,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | ECanbMOTORegs.MOTO21 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |202| 
        SUBB      ACC,#1                ; [CPU_] |202| 
        MOVL      @_ECanbMOTORegs+42,ACC ; [CPU_] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 203,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | ECanbMOTORegs.MOTO22 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |203| 
        SUBB      ACC,#1                ; [CPU_] |203| 
        MOVL      @_ECanbMOTORegs+44,ACC ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 204,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | ECanbMOTORegs.MOTO23 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |204| 
        SUBB      ACC,#1                ; [CPU_] |204| 
        MOVL      @_ECanbMOTORegs+46,ACC ; [CPU_] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 205,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 205 | ECanbMOTORegs.MOTO24 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |205| 
        SUBB      ACC,#1                ; [CPU_] |205| 
        MOVL      @_ECanbMOTORegs+48,ACC ; [CPU_] |205| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 206,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 206 | ECanbMOTORegs.MOTO25 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |206| 
        SUBB      ACC,#1                ; [CPU_] |206| 
        MOVL      @_ECanbMOTORegs+50,ACC ; [CPU_] |206| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 207,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | ECanbMOTORegs.MOTO26 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |207| 
        SUBB      ACC,#1                ; [CPU_] |207| 
        MOVL      @_ECanbMOTORegs+52,ACC ; [CPU_] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 208,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | ECanbMOTORegs.MOTO27 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |208| 
        SUBB      ACC,#1                ; [CPU_] |208| 
        MOVL      @_ECanbMOTORegs+54,ACC ; [CPU_] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 209,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | ECanbMOTORegs.MOTO28 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |209| 
        SUBB      ACC,#1                ; [CPU_] |209| 
        MOVL      @_ECanbMOTORegs+56,ACC ; [CPU_] |209| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 210,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | ECanbMOTORegs.MOTO29 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |210| 
        SUBB      ACC,#1                ; [CPU_] |210| 
        MOVL      @_ECanbMOTORegs+58,ACC ; [CPU_] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 211,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 211 | ECanbMOTORegs.MOTO30 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |211| 
        SUBB      ACC,#1                ; [CPU_] |211| 
        MOVL      @_ECanbMOTORegs+60,ACC ; [CPU_] |211| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 212,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | ECanbMOTORegs.MOTO31 = 0xFFFFFFFF;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |212| 
        SUBB      ACC,#1                ; [CPU_] |212| 
        MOVL      @_ECanbMOTORegs+62,ACC ; [CPU_] |212| 
        B         $C$L4,UNC             ; [CPU_] |212| 
        ; branch occurs ; [] |212| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 148,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |148| 
        MOVW      DP,#_ECanaMOTORegs    ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |148| 
        MOVL      @_ECanaMOTORegs,ACC   ; [CPU_] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 149,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |149| 
        SUBB      ACC,#1                ; [CPU_] |149| 
        MOVL      @_ECanaMOTORegs+2,ACC ; [CPU_] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 150,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |150| 
        SUBB      ACC,#1                ; [CPU_] |150| 
        MOVL      @_ECanaMOTORegs+4,ACC ; [CPU_] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 151,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |151| 
        SUBB      ACC,#1                ; [CPU_] |151| 
        MOVL      @_ECanaMOTORegs+6,ACC ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 152,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |152| 
        SUBB      ACC,#1                ; [CPU_] |152| 
        MOVL      @_ECanaMOTORegs+8,ACC ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 153,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |153| 
        SUBB      ACC,#1                ; [CPU_] |153| 
        MOVL      @_ECanaMOTORegs+10,ACC ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 154,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |154| 
        SUBB      ACC,#1                ; [CPU_] |154| 
        MOVL      @_ECanaMOTORegs+12,ACC ; [CPU_] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 155,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |155| 
        SUBB      ACC,#1                ; [CPU_] |155| 
        MOVL      @_ECanaMOTORegs+14,ACC ; [CPU_] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 156,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |156| 
        SUBB      ACC,#1                ; [CPU_] |156| 
        MOVL      @_ECanaMOTORegs+16,ACC ; [CPU_] |156| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 157,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |157| 
        SUBB      ACC,#1                ; [CPU_] |157| 
        MOVL      @_ECanaMOTORegs+18,ACC ; [CPU_] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 158,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |158| 
        SUBB      ACC,#1                ; [CPU_] |158| 
        MOVL      @_ECanaMOTORegs+20,ACC ; [CPU_] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 159,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |159| 
        SUBB      ACC,#1                ; [CPU_] |159| 
        MOVL      @_ECanaMOTORegs+22,ACC ; [CPU_] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 160,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |160| 
        SUBB      ACC,#1                ; [CPU_] |160| 
        MOVL      @_ECanaMOTORegs+24,ACC ; [CPU_] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 161,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |161| 
        SUBB      ACC,#1                ; [CPU_] |161| 
        MOVL      @_ECanaMOTORegs+26,ACC ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 162,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |162| 
        SUBB      ACC,#1                ; [CPU_] |162| 
        MOVL      @_ECanaMOTORegs+28,ACC ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 163,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |163| 
        SUBB      ACC,#1                ; [CPU_] |163| 
        MOVL      @_ECanaMOTORegs+30,ACC ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 164,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |164| 
        SUBB      ACC,#1                ; [CPU_] |164| 
        MOVL      @_ECanaMOTORegs+32,ACC ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 165,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |165| 
        SUBB      ACC,#1                ; [CPU_] |165| 
        MOVL      @_ECanaMOTORegs+34,ACC ; [CPU_] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 166,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |166| 
        SUBB      ACC,#1                ; [CPU_] |166| 
        MOVL      @_ECanaMOTORegs+36,ACC ; [CPU_] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 167,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |167| 
        SUBB      ACC,#1                ; [CPU_] |167| 
        MOVL      @_ECanaMOTORegs+38,ACC ; [CPU_] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 168,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |168| 
        SUBB      ACC,#1                ; [CPU_] |168| 
        MOVL      @_ECanaMOTORegs+40,ACC ; [CPU_] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 169,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |169| 
        SUBB      ACC,#1                ; [CPU_] |169| 
        MOVL      @_ECanaMOTORegs+42,ACC ; [CPU_] |169| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 170,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |170| 
        SUBB      ACC,#1                ; [CPU_] |170| 
        MOVL      @_ECanaMOTORegs+44,ACC ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 171,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |171| 
        SUBB      ACC,#1                ; [CPU_] |171| 
        MOVL      @_ECanaMOTORegs+46,ACC ; [CPU_] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 172,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |172| 
        SUBB      ACC,#1                ; [CPU_] |172| 
        MOVL      @_ECanaMOTORegs+48,ACC ; [CPU_] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 173,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |173| 
        SUBB      ACC,#1                ; [CPU_] |173| 
        MOVL      @_ECanaMOTORegs+50,ACC ; [CPU_] |173| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 174,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |174| 
        SUBB      ACC,#1                ; [CPU_] |174| 
        MOVL      @_ECanaMOTORegs+52,ACC ; [CPU_] |174| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 175,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |175| 
        SUBB      ACC,#1                ; [CPU_] |175| 
        MOVL      @_ECanaMOTORegs+54,ACC ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 176,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |176| 
        SUBB      ACC,#1                ; [CPU_] |176| 
        MOVL      @_ECanaMOTORegs+56,ACC ; [CPU_] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 177,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |177| 
        SUBB      ACC,#1                ; [CPU_] |177| 
        MOVL      @_ECanaMOTORegs+58,ACC ; [CPU_] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 178,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |178| 
        SUBB      ACC,#1                ; [CPU_] |178| 
        MOVL      @_ECanaMOTORegs+60,ACC ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 179,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |179| 
        SUBB      ACC,#1                ; [CPU_] |179| 
        MOVL      @_ECanaMOTORegs+62,ACC ; [CPU_] |179| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 214,column 1,is_stmt,isa 0
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$59, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$59, DW_AT_TI_end_line(0xd6)
	.dwattr $C$DW$59, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$59

	.sect	".text"
	.clink
	.global	_SetEcanMSGID

$C$DW$63	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$63, DW_AT_name("SetEcanMSGID")
	.dwattr $C$DW$63, DW_AT_low_pc(_SetEcanMSGID)
	.dwattr $C$DW$63, DW_AT_high_pc(0x00)
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_SetEcanMSGID")
	.dwattr $C$DW$63, DW_AT_external
	.dwattr $C$DW$63, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$63, DW_AT_TI_begin_line(0xd8)
	.dwattr $C$DW$63, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$63, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 217,column 1,is_stmt,address _SetEcanMSGID,isa 0

	.dwfde $C$DW$CIE, _SetEcanMSGID
$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_name("bCANa")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 216 | void SetEcanMSGID(int bCANa) //NMT,SYN,SDO,LSS 占用 31,30,29,28 邮�
;     | � , 心跳, PDO, 时间戳 等报文 占用 其它邮箱               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetEcanMSGID                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetEcanMSGID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bCANa
$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("bCANa")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 218 | // 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EA
;     | LLOW 保护                                                            
; 219 | #define NMTDATA         0L //网络服务 nmt 网络                   
; 220 | #define SYNDATA         1L //同步 或紧急 报文 ,同步 信号 , �
;     | ��紧急 报文                                                        
; 221 | #define MSTDATA         2L // 时间戳 报文                         
; 222 | #define TPDO1DATA       3L //                                          
; 223 | #define RPDO1DATA       4L //                                          
; 224 | #define TPDO2DATA       5L //                                          
; 225 | #define RPDO2DATA       6L //                                          
; 226 | #define TPDO3DATA       7L //                                          
; 227 | #define RPDO3DATA       8L //                                          
; 228 | #define TPDO7DATA       9L //                                          
; 229 | #define RPDO8DATA       10L //                                         
; 230 | #define SDOTXDATA   11L //1011b SDO 一对一应答                    
; 231 | #define SDORXDATA       12L //1100b                                    
; 232 | #define NOUSEDATA       13L // 未用                                  
; 233 | #define GUARDDATA       14L //1110b  0x0E, 心跳, 节点保护(主机�
;     | ��的 远程), 网络错误 控制 报文                              
; 234 | #define LSSDATA         15L //1111b , LSS LSS 自动节点分配       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | if(bCANa){                                                             
; 236 |         //----cana server, 4 个 接收 功能 固定 位置,  LSS 暂�
;     | �� 不 支持 -------                                                  
; 237 |     ECanaMboxes.MBOX31.MSGID.all = 0xC0000000+(NMTDATA  <<25);  // 网�
;     | ��服务         // IDE(bit31)=1,AME(bit30)=1;.                        
; 238 |     ECanaMboxes.MBOX30.MSGID.all = 0xC0000000+(SYNDATA  <<25);  // 同�
;     | �� 或紧急 报文              // 在接收邮箱中, IDE 无关, 被
;     | 接收写覆盖                                                        
; 239 |     ECanaMboxes.MBOX29.MSGID.all = 0xC0000000+(SDORXDATA<<25);  // SDO
;     | 600 (client use 600 ask, sver rev 600) 一对一应答                 
; 240 |     ECanaMboxes.MBOX28.MSGID.all = 0xC0000000+(SDOTXDATA<<25);  // SDO
;     | 580 (server use 580 answer, client rev 580)                            
; 242 |         //-----心跳, PDO, 时间戳 等报文  接收 块 --------   
; 243 |     ECanaMboxes.MBOX27.MSGID.all = 0xC0000000+(NOUSEDATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 244 |     ECanaMboxes.MBOX26.MSGID.all = 0xC0000000+(GUARDDATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 245 |     ECanaMboxes.MBOX25.MSGID.all = 0xC0000000+(NOUSEDATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 246 |     ECanaMboxes.MBOX24.MSGID.all = 0xC0000000+(MSTDATA  <<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 247 |     ECanaMboxes.MBOX23.MSGID.all = 0xC0000000+(TPDO1DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 248 |     ECanaMboxes.MBOX22.MSGID.all = 0xC0000000+(RPDO1DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 249 |     ECanaMboxes.MBOX21.MSGID.all = 0xC0000000+(TPDO2DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 250 |     ECanaMboxes.MBOX20.MSGID.all = 0xC0000000+(RPDO2DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 251 |     ECanaMboxes.MBOX19.MSGID.all = 0xC0000000+(TPDO3DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 252 |     ECanaMboxes.MBOX18.MSGID.all = 0xC0000000+(RPDO3DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 253 |     ECanaMboxes.MBOX17.MSGID.all = 0xC0000000+(TPDO7DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 254 |     ECanaMboxes.MBOX16.MSGID.all = 0xC0000000+(RPDO8DATA<<25);  // IDE(
;     | bit31)=1,AME(bit30)=1;0xC0000000;                                      
; 255 | }else{                                                                 
; 256 |         //-canb client--- 4 个 接收 功能 固定 位置,  LSS 暂�
;     | � 不 支持 -------                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |235| 
        B         $C$L5,NEQ             ; [CPU_] |235| 
        ; branchcc occurs ; [] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 257,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | ECanbMboxes.MBOX31.MSGID.all = 0xC0000000+(NMTDATA  <<25);  // 网络�
;     | �务         // IDE(bit31)=1,AME(bit30)=1;.                            
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_ECanbMboxes+248  ; [CPU_U] 
        MOV       ACC,#-32768 << 15     ; [CPU_] |257| 
        MOVL      @_ECanbMboxes+248,ACC ; [CPU_] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 258,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | ECanbMboxes.MBOX30.MSGID.all = 0xC0000000+(SYNDATA  <<25);  // 同步 �
;     | ��紧急 报文              // 在接收邮箱中, IDE 无关, 被接�
;     | ��写覆盖                                                            
;----------------------------------------------------------------------
        MOV       ACC,#-31744 << 15     ; [CPU_] |258| 
        MOVL      @_ECanbMboxes+240,ACC ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 259,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | ECanbMboxes.MBOX29.MSGID.all = 0xC0000000+(SDORXDATA<<25);  // SDO 600
;     | (client use 600 ask, sver rev 600) 一对一应答                     
;----------------------------------------------------------------------
        MOV       ACC,#-20480 << 15     ; [CPU_] |259| 
        MOVL      @_ECanbMboxes+232,ACC ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 260,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | ECanbMboxes.MBOX28.MSGID.all = 0xC0000000+(SDOTXDATA<<25);  // SDO 580
;     | (server use 580 answer, client rev 580)                                
; 262 |     //-----心跳, PDO, 时间戳 等报文  接收 块 --------       
;----------------------------------------------------------------------
        MOV       ACC,#-21504 << 15     ; [CPU_] |260| 
        MOVL      @_ECanbMboxes+224,ACC ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 263,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | ECanbMboxes.MBOX27.MSGID.all = 0xC0000000+(NOUSEDATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-19456 << 15     ; [CPU_] |263| 
        MOVL      @_ECanbMboxes+216,ACC ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 264,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | ECanbMboxes.MBOX26.MSGID.all = 0xC0000000+(GUARDDATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-18432 << 15     ; [CPU_] |264| 
        MOVL      @_ECanbMboxes+208,ACC ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 265,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | ECanbMboxes.MBOX25.MSGID.all = 0xC0000000+(NOUSEDATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-19456 << 15     ; [CPU_] |265| 
        MOVL      @_ECanbMboxes+200,ACC ; [CPU_] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 266,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | ECanbMboxes.MBOX24.MSGID.all = 0xC0000000+(MSTDATA  <<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-30720 << 15     ; [CPU_] |266| 
        MOVL      @_ECanbMboxes+192,ACC ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 267,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | ECanbMboxes.MBOX23.MSGID.all = 0xC0000000+(TPDO1DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-29696 << 15     ; [CPU_] |267| 
        MOVW      DP,#_ECanbMboxes+184  ; [CPU_U] 
        MOVL      @_ECanbMboxes+184,ACC ; [CPU_] |267| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 268,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | ECanbMboxes.MBOX22.MSGID.all = 0xC0000000+(RPDO1DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-28672 << 15     ; [CPU_] |268| 
        MOVL      @_ECanbMboxes+176,ACC ; [CPU_] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 269,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | ECanbMboxes.MBOX21.MSGID.all = 0xC0000000+(TPDO2DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-27648 << 15     ; [CPU_] |269| 
        MOVL      @_ECanbMboxes+168,ACC ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 270,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | ECanbMboxes.MBOX20.MSGID.all = 0xC0000000+(RPDO2DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-26624 << 15     ; [CPU_] |270| 
        MOVL      @_ECanbMboxes+160,ACC ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 271,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | ECanbMboxes.MBOX19.MSGID.all = 0xC0000000+(TPDO3DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-25600 << 15     ; [CPU_] |271| 
        MOVL      @_ECanbMboxes+152,ACC ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 272,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | ECanbMboxes.MBOX18.MSGID.all = 0xC0000000+(RPDO3DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-24576 << 15     ; [CPU_] |272| 
        MOVL      @_ECanbMboxes+144,ACC ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 273,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | ECanbMboxes.MBOX17.MSGID.all = 0xC0000000+(TPDO7DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-23552 << 15     ; [CPU_] |273| 
        MOVL      @_ECanbMboxes+136,ACC ; [CPU_] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 274,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | ECanbMboxes.MBOX16.MSGID.all = 0xC0000000+(RPDO8DATA<<25);  // IDE(bit3
;     | 1)=1,AME(bit30)=1;0xC0000000;                                          
;----------------------------------------------------------------------
        MOV       ACC,#-22528 << 15     ; [CPU_] |274| 
        MOVL      @_ECanbMboxes+128,ACC ; [CPU_] |274| 
        B         $C$L6,UNC             ; [CPU_] |274| 
        ; branch occurs ; [] |274| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 237,column 6,is_stmt,isa 0
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_ECanaMboxes+248  ; [CPU_U] 
        MOV       ACC,#-32768 << 15     ; [CPU_] |237| 
        MOVL      @_ECanaMboxes+248,ACC ; [CPU_] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 238,column 6,is_stmt,isa 0
        MOV       ACC,#-31744 << 15     ; [CPU_] |238| 
        MOVL      @_ECanaMboxes+240,ACC ; [CPU_] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 239,column 6,is_stmt,isa 0
        MOV       ACC,#-20480 << 15     ; [CPU_] |239| 
        MOVL      @_ECanaMboxes+232,ACC ; [CPU_] |239| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 240,column 6,is_stmt,isa 0
        MOV       ACC,#-21504 << 15     ; [CPU_] |240| 
        MOVL      @_ECanaMboxes+224,ACC ; [CPU_] |240| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 243,column 6,is_stmt,isa 0
        MOV       ACC,#-19456 << 15     ; [CPU_] |243| 
        MOVL      @_ECanaMboxes+216,ACC ; [CPU_] |243| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 244,column 6,is_stmt,isa 0
        MOV       ACC,#-18432 << 15     ; [CPU_] |244| 
        MOVL      @_ECanaMboxes+208,ACC ; [CPU_] |244| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 245,column 6,is_stmt,isa 0
        MOV       ACC,#-19456 << 15     ; [CPU_] |245| 
        MOVL      @_ECanaMboxes+200,ACC ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 246,column 6,is_stmt,isa 0
        MOV       ACC,#-30720 << 15     ; [CPU_] |246| 
        MOVL      @_ECanaMboxes+192,ACC ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 247,column 6,is_stmt,isa 0
        MOV       ACC,#-29696 << 15     ; [CPU_] |247| 
        MOVW      DP,#_ECanaMboxes+184  ; [CPU_U] 
        MOVL      @_ECanaMboxes+184,ACC ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 248,column 6,is_stmt,isa 0
        MOV       ACC,#-28672 << 15     ; [CPU_] |248| 
        MOVL      @_ECanaMboxes+176,ACC ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 249,column 6,is_stmt,isa 0
        MOV       ACC,#-27648 << 15     ; [CPU_] |249| 
        MOVL      @_ECanaMboxes+168,ACC ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 250,column 6,is_stmt,isa 0
        MOV       ACC,#-26624 << 15     ; [CPU_] |250| 
        MOVL      @_ECanaMboxes+160,ACC ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 251,column 6,is_stmt,isa 0
        MOV       ACC,#-25600 << 15     ; [CPU_] |251| 
        MOVL      @_ECanaMboxes+152,ACC ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 252,column 6,is_stmt,isa 0
        MOV       ACC,#-24576 << 15     ; [CPU_] |252| 
        MOVL      @_ECanaMboxes+144,ACC ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 253,column 6,is_stmt,isa 0
        MOV       ACC,#-23552 << 15     ; [CPU_] |253| 
        MOVL      @_ECanaMboxes+136,ACC ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 254,column 6,is_stmt,isa 0
        MOV       ACC,#-22528 << 15     ; [CPU_] |254| 
        MOVL      @_ECanaMboxes+128,ACC ; [CPU_] |254| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 276,column 1,is_stmt,isa 0
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$63, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$63, DW_AT_TI_end_line(0x114)
	.dwattr $C$DW$63, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$63

	.sect	".text"
	.clink
	.global	_SetCanLAMRegs

$C$DW$67	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$67, DW_AT_name("SetCanLAMRegs")
	.dwattr $C$DW$67, DW_AT_low_pc(_SetCanLAMRegs)
	.dwattr $C$DW$67, DW_AT_high_pc(0x00)
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_SetCanLAMRegs")
	.dwattr $C$DW$67, DW_AT_external
	.dwattr $C$DW$67, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$67, DW_AT_TI_begin_line(0x117)
	.dwattr $C$DW$67, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$67, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 280,column 1,is_stmt,address _SetCanLAMRegs,isa 0

	.dwfde $C$DW$CIE, _SetCanLAMRegs
$C$DW$68	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$68, DW_AT_name("bCANa")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 279 | void SetCanLAMRegs(int bCANa) // 邮箱 31,30,29,28 功能 相同 才�
;     | �收 , 其它 通用                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetCanLAMRegs                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetCanLAMRegs:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bCANa
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("bCANa")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 281,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | if(bCANa){                                                             
; 282 |         //---bit31 --> LAMI 本地屏蔽 --接收 屏蔽 位设置 低6
;     | 位不会,扩展不理会 28~18 --------------------------             
; 283 |         // bit28,27,26,25 设为0,  按 16 个功能码接收 , 功能�
;     | �� 完全 匹配 才接收                                             
; 284 |         ECanaLAMRegs.LAM31.all = 0xE1FFFFFF ;  //功能码 完全 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 285 |         ECanaLAMRegs.LAM30.all = 0xE1FFFFFF ;  //功能码 完全 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 286 |         ECanaLAMRegs.LAM29.all = 0xE1FFFFFF ;  //功能码 完全 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 287 |         ECanaLAMRegs.LAM28.all = 0xE1FFFFFF ;  //功能码 完全  扩�
;     | ��不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽
;     | 扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;                    
; 288 |         //------- 任意 功能都可 -----------                      
; 289 |         ECanaLAMRegs.LAM27.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 290 |         ECanaLAMRegs.LAM26.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 291 |         ECanaLAMRegs.LAM25.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | �, 扩展不理会 1--表示不理会                                  
; 292 |         ECanaLAMRegs.LAM24.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | �,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 
;     | 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;              
; 293 |         ECanaLAMRegs.LAM23.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示不理会                                  
; 294 |         ECanaLAMRegs.LAM22.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示不理会                                  
; 295 |         ECanaLAMRegs.LAM21.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示理会                                     
; 296 |         ECanaLAMRegs.LAM20.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31)
;     |  屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;             
; 297 |         ECanaLAMRegs.LAM19.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示不理会                                  
; 298 |         ECanaLAMRegs.LAM18.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � ,扩展不理会 1--表示不理会                                  
; 299 |         ECanaLAMRegs.LAM17.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | �,扩展不理会 1--表示不理会                                   
; 300 |         ECanaLAMRegs.LAM16.all = 0xFFFFFFFF ;  //功能码 不需 匹�
;     | � 比较(地址) ,扩展不理会 1--表示不理会 接收 任何数, 
;     | LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位
;     |  ;                                                                     
; 301 | }else{                                                                 
; 302 |         //---bit31 --> LAMI 本地屏蔽 --接收 屏蔽 位设置 低6
;     | 位不会,扩展不理会 28~18 --------------------------             
; 303 |         // bit28,27,26,25 设为0,  按 16 个功能码接收 , 功能�
;     | �� 完全 匹配 才接收                                             
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |281| 
        B         $C$L7,NEQ             ; [CPU_] |281| 
        ; branchcc occurs ; [] |281| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 304,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | ECanbLAMRegs.LAM31.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOV       AL,#65535             ; [CPU_] |304| 
        MOV       AH,#57855             ; [CPU_] |304| 
        MOVW      DP,#_ECanbLAMRegs+62  ; [CPU_U] 
        MOVL      @_ECanbLAMRegs+62,ACC ; [CPU_] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 305,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | ECanbLAMRegs.LAM30.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOVL      @_ECanbLAMRegs+60,ACC ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 306,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | ECanbLAMRegs.LAM29.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOVL      @_ECanbLAMRegs+58,ACC ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 307,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | ECanbLAMRegs.LAM28.all = 0xE1FFFFFF ;  //功能码 完全 ヅ�,扩展
;     | 不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽�
;     | �展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;                      
; 308 | //------- 任意 功能都可 -----------                              
;----------------------------------------------------------------------
        MOVL      @_ECanbLAMRegs+56,ACC ; [CPU_] |307| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 309,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | ECanbLAMRegs.LAM27.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |309| 
        SUBB      ACC,#1                ; [CPU_] |309| 
        MOVL      @_ECanbLAMRegs+54,ACC ; [CPU_] |309| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 310,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | ECanbLAMRegs.LAM26.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |310| 
        SUBB      ACC,#1                ; [CPU_] |310| 
        MOVL      @_ECanbLAMRegs+52,ACC ; [CPU_] |310| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 311,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | ECanbLAMRegs.LAM25.all = 0xFFFFFFFF ;  //功能码 不需 匹配, 扩�
;     | �不理会 1--表示不理会                                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |311| 
        SUBB      ACC,#1                ; [CPU_] |311| 
        MOVL      @_ECanbLAMRegs+50,ACC ; [CPU_] |311| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 312,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 312 | ECanbLAMRegs.LAM24.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展
;     | 不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽�
;     | �展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |312| 
        SUBB      ACC,#1                ; [CPU_] |312| 
        MOVL      @_ECanbLAMRegs+48,ACC ; [CPU_] |312| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 313,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 313 | ECanbLAMRegs.LAM23.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩�
;     | �不理会 1--表示不理会                                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |313| 
        SUBB      ACC,#1                ; [CPU_] |313| 
        MOVL      @_ECanbLAMRegs+46,ACC ; [CPU_] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 314,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | ECanbLAMRegs.LAM22.all = 0xFFFFFFFF ;  //       不需 匹配 ,扩展�
;     | �理会 1--表示不理会                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |314| 
        SUBB      ACC,#1                ; [CPU_] |314| 
        MOVL      @_ECanbLAMRegs+44,ACC ; [CPU_] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 315,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | ECanbLAMRegs.LAM21.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩�
;     | �不理会 1--表示理会                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |315| 
        SUBB      ACC,#1                ; [CPU_] |315| 
        MOVL      @_ECanbLAMRegs+42,ACC ; [CPU_] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 316,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | ECanbLAMRegs.LAM20.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩�
;     | �不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽�
;     | ��展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |316| 
        SUBB      ACC,#1                ; [CPU_] |316| 
        MOVL      @_ECanbLAMRegs+40,ACC ; [CPU_] |316| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 317,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | ECanbLAMRegs.LAM19.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩�
;     | �不理会 1--表示不理会                                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |317| 
        SUBB      ACC,#1                ; [CPU_] |317| 
        MOVL      @_ECanbLAMRegs+38,ACC ; [CPU_] |317| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 318,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 318 | ECanbLAMRegs.LAM18.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩�
;     | �不理会 1--表示不理会                                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |318| 
        SUBB      ACC,#1                ; [CPU_] |318| 
        MOVL      @_ECanbLAMRegs+36,ACC ; [CPU_] |318| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 319,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 319 | ECanbLAMRegs.LAM17.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展
;     | 不理会 1--表示不理会                                           
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |319| 
        SUBB      ACC,#1                ; [CPU_] |319| 
        MOVL      @_ECanbLAMRegs+34,ACC ; [CPU_] |319| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 320,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | ECanbLAMRegs.LAM16.all = 0xFFFFFFFF ;  //功能码 不需 匹配 比较
;     | (地址) ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1
;     | (bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |320| 
        SUBB      ACC,#1                ; [CPU_] |320| 
        MOVL      @_ECanbLAMRegs+32,ACC ; [CPU_] |320| 
        B         $C$L8,UNC             ; [CPU_] |320| 
        ; branch occurs ; [] |320| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 284,column 3,is_stmt,isa 0
        MOV       AL,#65535             ; [CPU_] |284| 
        MOV       AH,#57855             ; [CPU_] |284| 
        MOVW      DP,#_ECanaLAMRegs+62  ; [CPU_U] 
        MOVL      @_ECanaLAMRegs+62,ACC ; [CPU_] |284| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 285,column 3,is_stmt,isa 0
        MOVL      @_ECanaLAMRegs+60,ACC ; [CPU_] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 286,column 3,is_stmt,isa 0
        MOVL      @_ECanaLAMRegs+58,ACC ; [CPU_] |286| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 287,column 3,is_stmt,isa 0
        MOVL      @_ECanaLAMRegs+56,ACC ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 289,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |289| 
        SUBB      ACC,#1                ; [CPU_] |289| 
        MOVL      @_ECanaLAMRegs+54,ACC ; [CPU_] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 290,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |290| 
        SUBB      ACC,#1                ; [CPU_] |290| 
        MOVL      @_ECanaLAMRegs+52,ACC ; [CPU_] |290| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 291,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |291| 
        SUBB      ACC,#1                ; [CPU_] |291| 
        MOVL      @_ECanaLAMRegs+50,ACC ; [CPU_] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 292,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |292| 
        SUBB      ACC,#1                ; [CPU_] |292| 
        MOVL      @_ECanaLAMRegs+48,ACC ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 293,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |293| 
        SUBB      ACC,#1                ; [CPU_] |293| 
        MOVL      @_ECanaLAMRegs+46,ACC ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 294,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |294| 
        SUBB      ACC,#1                ; [CPU_] |294| 
        MOVL      @_ECanaLAMRegs+44,ACC ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 295,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |295| 
        SUBB      ACC,#1                ; [CPU_] |295| 
        MOVL      @_ECanaLAMRegs+42,ACC ; [CPU_] |295| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 296,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |296| 
        SUBB      ACC,#1                ; [CPU_] |296| 
        MOVL      @_ECanaLAMRegs+40,ACC ; [CPU_] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 297,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |297| 
        SUBB      ACC,#1                ; [CPU_] |297| 
        MOVL      @_ECanaLAMRegs+38,ACC ; [CPU_] |297| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 298,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |298| 
        SUBB      ACC,#1                ; [CPU_] |298| 
        MOVL      @_ECanaLAMRegs+36,ACC ; [CPU_] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 299,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |299| 
        SUBB      ACC,#1                ; [CPU_] |299| 
        MOVL      @_ECanaLAMRegs+34,ACC ; [CPU_] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 300,column 3,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |300| 
        SUBB      ACC,#1                ; [CPU_] |300| 
        MOVL      @_ECanaLAMRegs+32,ACC ; [CPU_] |300| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 322,column 1,is_stmt,isa 0
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$67, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$67, DW_AT_TI_end_line(0x142)
	.dwattr $C$DW$67, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$67

	.sect	".text"
	.clink
	.global	_ECanComSet

$C$DW$71	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$71, DW_AT_name("ECanComSet")
	.dwattr $C$DW$71, DW_AT_low_pc(_ECanComSet)
	.dwattr $C$DW$71, DW_AT_high_pc(0x00)
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_ECanComSet")
	.dwattr $C$DW$71, DW_AT_external
	.dwattr $C$DW$71, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$71, DW_AT_TI_begin_line(0x146)
	.dwattr $C$DW$71, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$71, DW_AT_TI_max_frame_size(-54)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 327,column 1,is_stmt,address _ECanComSet,isa 0

	.dwfde $C$DW$CIE, _ECanComSet
$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_name("bCana")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 326 | void ECanComSet(int bCana)                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ECanComSet                   FR SIZE:  52           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 52 Auto,  0 SOE     *
;***************************************************************

_ECanComSet:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#52                ; [CPU_U] 
	.dwcfi	cfa_offset, -54
;* AR6   assigned to _bCana
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("bCana")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _pCan
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("pCan")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg12]

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("ECanShadow")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_breg20 -52]

;----------------------------------------------------------------------
; 328 | volatile struct ECAN_REGS *pCan;                                       
; 329 | struct ECAN_REGS ECanShadow;                                           
; 330 | //volatile struct ECAN_MBOXES *pCanBox;                                
; 331 | //volatile struct LAM_REGS  *pCanLAM;                                  
; 332 | //volatile struct MOTO_REGS *pCanMoto;                                 
; 334 | //--- 定指针 -------------                                          
; 335 | if(bCana){                                                             
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |327| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 336,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | pCan    = &ECanaRegs;                                                  
; 337 | }else{                                                                 
; 338 | pCan    = &ECanbRegs;                                                  
; 341 | // 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EA
;     | LLOW 保护                                                            
; 342 | //------ 复位 所有 发送 寄存器 ------                         
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |336| 
        B         $C$L9,EQ              ; [CPU_] |336| 
        ; branchcc occurs ; [] |336| 
        MOVL      XAR4,#_ECanaRegs      ; [CPU_U] |336| 
        B         $C$L10,UNC            ; [CPU_] |336| 
        ; branch occurs ; [] |336| 
$C$L9:    
        MOVL      XAR4,#_ECanbRegs      ; [CPU_U] |336| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 343,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | if(pCan->CANTRS.all != 0x0)     // 有数据 发送                    
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |343| 
        B         $C$L12,EQ             ; [CPU_] |343| 
        ; branchcc occurs ; [] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 345,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | pCan->CANTRR.all = 0xFFFFFFFF;  // 复位 传送寄存器              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |345| 
        SUBB      ACC,#1                ; [CPU_] |345| 
        MOVL      *+XAR4[6],ACC         ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 346,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | ECanShadow.CANTRS.all = pCan->CANTRS.all;                              
; 347 | // 等到 复位 成功                                                
; 348 | do{                                                                    
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |346| 
        MOVL      *-SP[48],ACC          ; [CPU_] |346| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 349,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | ECanShadow.CANTRS.all = pCan->CANTRS.all;                              
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |349| 
        MOVL      *-SP[48],ACC          ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 350,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | }while(ECanShadow.CANTRS.all != 0x0);                                  
; 352 | //------ 禁止所有 邮箱 , 因为需修改 MSGID , 所以要 要禁
;     | 用 才能改 -------------                                            
; 353 | // Mailboxs can be written to 16-bits or 32-bits at a time             
; 354 | // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[48]          ; [CPU_] |350| 
        B         $C$L11,NEQ            ; [CPU_] |350| 
        ; branchcc occurs ; [] |350| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 355,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | pCan->CANME.all = 0;            // 先禁止邮箱                     
; 357 | //  计时器 清 0                                                    
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |355| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 358,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 359,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | pCan->CANTSC = 0x00000000;      // 计数器 清 0 ,  60ms 超时      
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |359| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | EDIS;                                                                  
; 362 | //--------- 所有 邮箱 先 清 0 ----------                         
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 363,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 363 | ClrEcanMSGID(bCana); // 内容先清 0                                 
; 365 | //------ MBOX 设置 超时 功能 -------                             
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
        MOV       AL,AR6                ; [CPU_] 
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_name("_ClrEcanMSGID")
	.dwattr $C$DW$76, DW_AT_TI_call

        LCR       #_ClrEcanMSGID        ; [CPU_] |363| 
        ; call occurs [#_ClrEcanMSGID] ; [] |363| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | SetMOTOTime(bCana); // 初始化 超时值 为最大值                
; 369 | //----- 开启 超时 比较 -------                                   
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
$C$DW$77	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$77, DW_AT_low_pc(0x00)
	.dwattr $C$DW$77, DW_AT_name("_SetMOTOTime")
	.dwattr $C$DW$77, DW_AT_TI_call

        LCR       #_SetMOTOTime         ; [CPU_] |366| 
        ; call occurs [#_SetMOTOTime] ; [] |366| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 370,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | pCan->CANTOC.all = 0x00000000;  // 超时全关, 使用时会设置 0x0
;     | 000FFFF; // 接嵋 超时 比较 全关, 发送 超时 全开          
; 372 | //---AMI(bit31)=1,允许 接收IDE 标志 , 过虑 适用 ---- SCC (sta
;     | nd CAN control) 时使用 , bit31--AMI (接收 屏蔽 标志 扩展位)
;     | ,--                                                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#48              ; [CPU_] |370| 
        MOVB      ACC,#0                ; [CPU_] |370| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 373,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | pCan->CANGAM.all = 0xFFFFFFFF;  // 全可接收                        
; 375 | //------- 设置 邮箱 屏蔽 位 ,31,30,29,28 功能 相同 才接收
;     |  , 其它 通用-------------                                          
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |373| 
        SUBB      ACC,#1                ; [CPU_] |373| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 376,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | SetCanLAMRegs(bCana); //邮箱  31,30,29,28 功能 相同 才接收 , �
;     | ��它 通用                                                           
; 379 | //----box16 不 使 用, 暂时禁止, 有其它用.--设置 接收邮�
;     | �� 屏蔽位-----IDE=1扩展符,AME=1(bit30)屏蔽使能,AAM=0 自动�
;     | �答,bit28=0 标识符(bit28~18) -------                               
; 380 | // NMT,SYN,SDO,LSS 占用 31,30,29,28 邮箱 , 心跳, PDO, 时间戳 �
;     | ��报文 占用 其它邮箱                                           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_SetCanLAMRegs")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_SetCanLAMRegs       ; [CPU_] |376| 
        ; call occurs [#_SetCanLAMRegs] ; [] |376| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 381,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | SetEcanMSGID(bCana);//NMT,SYN,SDO,LSS 占用 31,30,29,28 邮箱 , 心�
;     | �, PDO, 时间戳 等报文 占用 其它邮箱                        
; 384 | //------- 定义 接收 邮箱 16~31 接收 ------------               
; 385 | // Configure Mailboxes 0-15 as Tx, 16-31 as Rx                         
; 386 | // Since this write is to the entire register (instead of a bit        
; 387 | // field) a shadow register is not required.                           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_SetEcanMSGID")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_SetEcanMSGID        ; [CPU_] |381| 
        ; call occurs [#_SetEcanMSGID] ; [] |381| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 388,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | pCan->CANMD.all = 0xFFFF0000; // 0~15 发送, 16~31 接收             
; 390 |     //------ 设置 接收 方向 ----Bit18,19.20,21,22,23,24,25,26,27,
;     | 28,29,30,31 设为 不能写覆盖, 其它 覆盖 -----------------    
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,#-2 << 15         ; [CPU_] |388| 
        MOVL      *+XAR4[2],ACC         ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 391,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | pCan->CANOPC.all = 0xFFFE0000;  //31~18 不能写写覆盖, 16 写覆�
;     | �                                                                      
; 394 | //-----CAN 邮箱 中断 发送 GIF0, 接收 GIF1 ---------32bit 访问
;     | --------                                                               
; 395 | // 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EA
;     | LLOW 保护                                                            
;----------------------------------------------------------------------
        MOVB      XAR0,#40              ; [CPU_] |391| 
        MOV       ACC,#-4 << 15         ; [CPU_] |391| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 396,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 397,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 397 | pCan->CANMIL.all = 0xFFFF0000;          //  发送中断 GIF0(ECANINT0)
;     | , 接收中断 GIF1(ECANINT1)                                          
; 399 | // 0 禁止 邮箱中断, 1 允许 邮箱中断 , bit0 发送中断 , b
;     | it16,bit22 接收中断,                                               
;----------------------------------------------------------------------
        MOVB      XAR0,#38              ; [CPU_] |397| 
        MOV       ACC,#-2 << 15         ; [CPU_] |397| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |397| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 400,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | pCan->CANMIM.all = (1L<<31)|(1L<<30)|(1L<<29)|(1L<<28)|(1L<<22)|(1L<<16
;     | )|(1L<<0);       // 0 做发送,1~15 发送 无中断, EALLOW 保护,  
;     | 邮箱中断  屏蔽 位,   接收 box22,16 可中断,  0x00410001; 发
;     | 送 box0   可 中断      // 开启 发送 邮箱 1 中断 , 接收箱
;     |  16,22 中断                                                          
; 402 | //------CAN 系统 中断---标志 AAIM，WDIM，WUIM，(RMLIM),BOIM，
;     | EPIM，和 WLIM (GIM.14-9) 应一直被设置（启用这些中断）--
;     | ------                                                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#36              ; [CPU_] |400| 
        MOV       AL,#1                 ; [CPU_] |400| 
        MOV       AH,#61505             ; [CPU_] |400| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |400| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 405,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 405 | ECanShadow.CANGIM.all = pCan->CANGIM.all;                              
;----------------------------------------------------------------------
        MOVB      XAR0,#32              ; [CPU_] |405| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |405| 
        MOVL      *-SP[20],ACC          ; [CPU_] |405| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | ECanShadow.CANGIM.bit.MTOM = 1; // 1 启用     // MTOM 邮箱超时中
;     | 断                                                                    
;----------------------------------------------------------------------
        OR        *-SP[19],#0x0002      ; [CPU_] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | ECanShadow.CANGIM.bit.TCOM = 1; // 1 启用     // TCOM 时间计时溢
;     | 出                                                                    
;----------------------------------------------------------------------
        OR        *-SP[19],#0x0001      ; [CPU_] |407| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 408 | ECanShadow.CANGIM.bit.AAIM = 1; // 中止 确认 中断--全局 1      
;----------------------------------------------------------------------
        OR        *-SP[20],#0x4000      ; [CPU_] |408| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | ECanShadow.CANGIM.bit.WDIM = 1; // 拒绝 写入 中断--全局 2      
;----------------------------------------------------------------------
        OR        *-SP[20],#0x2000      ; [CPU_] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | ECanShadow.CANGIM.bit.WUIM = 1; // 唤醒 中断 --全局 3            
;----------------------------------------------------------------------
        OR        *-SP[20],#0x1000      ; [CPU_] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 411,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | ECanShadow.CANGIM.bit.RMLIM = 1;// 帧丢失 中断 (过载 用)--全�
;     | � 4                                                                    
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0800      ; [CPU_] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 412,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 412 | ECanShadow.CANGIM.bit.BOIM = 1; // 总线 关闭 中断 --全局 5     
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0400      ; [CPU_] |412| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 413,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | ECanShadow.CANGIM.bit.EPIM = 1; // 被动 错误 中断 --全局 6     
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0200      ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 414,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | ECanShadow.CANGIM.bit.WLIM = 1; // 警 告 级别 中断 --全局 7 , T
;     | COM 未用8                                                            
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0100      ; [CPU_] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 415,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 415 | ECanShadow.CANGIM.bit.GIL = 0;  // 所有全局中断 影射 到 GIF0�
;     | �,  TCOF, WDIF, WUIF, BOIF, EPIF, RMLIF, AAIF and WLIF  采用 GIF0,全
;     | 局 中断                                                             
;----------------------------------------------------------------------
        AND       *-SP[20],#0xfffb      ; [CPU_] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 416,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | ECanShadow.CANGIM.bit.I1EN = 1; // 允许 GIF1 中断                  
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0002      ; [CPU_] |416| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 417,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | ECanShadow.CANGIM.bit.I0EN = 1; // 允许 GIF0 中断                  
;----------------------------------------------------------------------
        OR        *-SP[20],#0x0001      ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 418,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | pCan->CANGIM.all = ECanShadow.CANGIM.all;                              
;----------------------------------------------------------------------
        MOVB      XAR0,#32              ; [CPU_] |418| 
        MOVL      ACC,*-SP[20]          ; [CPU_] |418| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 419,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | EDIS;                                                                  
; 420 | // Enable all Mailboxes */                                             
; 421 | // Since this write is to the entire register (instead of a bit        
; 422 | // field) a shadow register is not required.                           
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 423,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 423 | pCan->CANME.all = 0xFFFF0FFF;       // 12,13,14,15 邮箱未用, 其中
;     |  10,11 开通但 使用, 可用作 接收 // 允许 所有邮箱 收发
;----------------------------------------------------------------------
        MOV       AL,#4095              ; [CPU_] |423| 
        MOV       AH,#65535             ; [CPU_] |423| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |423| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 424,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        SUBB      SP,#52                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$71, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$71, DW_AT_TI_end_line(0x1a8)
	.dwattr $C$DW$71, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$71

	.sect	".text"
	.clink
	.global	_InitialCanCom

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("InitialCanCom")
	.dwattr $C$DW$81, DW_AT_low_pc(_InitialCanCom)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_InitialCanCom")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0x1bd)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 446,column 1,is_stmt,address _InitialCanCom,isa 0

	.dwfde $C$DW$CIE, _InitialCanCom
;----------------------------------------------------------------------
; 445 | void InitialCanCom(void)        // 初始 CANA,CANB 的通信字典.硬
;     | 件设置,cana,canb 消息指向                                       
; 447 | CPU_SR_ALLOC();                                                        
; 449 | //------ 设置 CANA, CANB 邮箱 的收发,除 box16 所有 邮箱 已
;     | 开启  --------------                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitialCanCom                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitialCanCom:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 450,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | CanaObjDictIni(); //CanaObjDict_Data                                   
;----------------------------------------------------------------------
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_name("_CanaObjDictIni")
	.dwattr $C$DW$82, DW_AT_TI_call

        LCR       #_CanaObjDictIni      ; [CPU_] |450| 
        ; call occurs [#_CanaObjDictIni] ; [] |450| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 451,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 451 | CanbObjDictIni(); //ObjDict_Data                                       
;----------------------------------------------------------------------
$C$DW$83	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$83, DW_AT_low_pc(0x00)
	.dwattr $C$DW$83, DW_AT_name("_CanbObjDictIni")
	.dwattr $C$DW$83, DW_AT_TI_call

        LCR       #_CanbObjDictIni      ; [CPU_] |451| 
        ; call occurs [#_CanbObjDictIni] ; [] |451| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 452,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | CanaObjDict_Data.canHandle = (CAN_PORT)CANA;    // 1 指定 CAN 通道 
;----------------------------------------------------------------------
        MOVW      DP,#_CanaObjDict_Data+5921 ; [CPU_U] 
        MOVB      @_CanaObjDict_Data+5921,#1,UNC ; [CPU_] |452| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 453,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 453 | ObjDict_Data.canHandle = (CAN_PORT)CANB;                // 0 指定 CAN
;     |  通道                                                                
;----------------------------------------------------------------------
        MOVW      DP,#_ObjDict_Data+5921 ; [CPU_U] 
        MOV       @_ObjDict_Data+5921,#0 ; [CPU_] |453| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 454,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | ECanComSet(CANA);       // 初始化 CANA        // ObjDict_Data       
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |454| 
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_name("_ECanComSet")
	.dwattr $C$DW$84, DW_AT_TI_call

        LCR       #_ECanComSet          ; [CPU_] |454| 
        ; call occurs [#_ECanComSet] ; [] |454| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 455,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 455 | ECanComSet(CANB);       // 初始化 CANB                              
; 457 | //---- 初始化 接收 缓存 messBuf--------                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |455| 
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_name("_ECanComSet")
	.dwattr $C$DW$85, DW_AT_TI_call

        LCR       #_ECanComSet          ; [CPU_] |455| 
        ; call occurs [#_ECanComSet] ; [] |455| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | InitializeMessBuf(); // cana, canb 消息队列 清 0 , 指向 初始�
;     | �                                                                      
; 461 | //-------- 开中断 --------------                                    
;----------------------------------------------------------------------
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_name("_InitializeMessBuf")
	.dwattr $C$DW$86, DW_AT_TI_call

        LCR       #_InitializeMessBuf   ; [CPU_] |458| 
        ; call occurs [#_InitializeMessBuf] ; [] |458| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$87, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |462| 
        ; call occurs [#_CPU_SR_Save] ; [] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | PieCtrlRegs.PIEIER9.bit.INTx5 = 1;      // CANA INT0                   
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+18   ; [CPU_U] 
        OR        @_PieCtrlRegs+18,#0x0010 ; [CPU_] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 464,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | PieCtrlRegs.PIEIER9.bit.INTx6 = 1;      // CANA INT1                   
;----------------------------------------------------------------------
        OR        @_PieCtrlRegs+18,#0x0020 ; [CPU_] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 465,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 465 | PieCtrlRegs.PIEIER9.bit.INTx7 = 1;      // CANB INT0                   
;----------------------------------------------------------------------
        OR        @_PieCtrlRegs+18,#0x0040 ; [CPU_] |465| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 466,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | PieCtrlRegs.PIEIER9.bit.INTx8 = 1;      // CANB INT1                   
;----------------------------------------------------------------------
        OR        @_PieCtrlRegs+18,#0x0080 ; [CPU_] |466| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 467,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 467 | EnableInterrupt;                // 开中断                           
;----------------------------------------------------------------------
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$88, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |467| 
        ; call occurs [#_CPU_SR_Restore] ; [] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 470,column 1,is_stmt,isa 0
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0x1d6)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

	.sect	".text"
	.clink
	.global	_FetchCanData

$C$DW$90	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$90, DW_AT_name("FetchCanData")
	.dwattr $C$DW$90, DW_AT_low_pc(_FetchCanData)
	.dwattr $C$DW$90, DW_AT_high_pc(0x00)
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_FetchCanData")
	.dwattr $C$DW$90, DW_AT_external
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$90, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$90, DW_AT_TI_begin_line(0x1fa)
	.dwattr $C$DW$90, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$90, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 507,column 1,is_stmt,address _FetchCanData,isa 0

	.dwfde $C$DW$CIE, _FetchCanData
$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("strb")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_strb$2")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$285)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_addr _strb$2]

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("stra")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_stra$1")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$285)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_addr _stra$1]

$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("bCANa")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 506 | int  FetchCanData(int bCANa)    //   volatile struct ECAN_MBOXES *pCanB
;     | ox, box31~17 的读取, 从 CAN 中取数 , 返回 bit32 质�        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FetchCanData                 FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  2 Auto, 10 SOE     *
;***************************************************************

_FetchCanData:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AL    assigned to _bCANa
$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("bCANa")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_bCANa")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg0]

;* AR4   assigned to _pCan
$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("pCan")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg12]

;* AR2   assigned to _pCanBox
$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("pCanBox")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_pCanBox")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$211)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _pRevBuf
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("pRevBuf")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_pRevBuf")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg12]

;* AR1   assigned to _i
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("i")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _pStr
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("pStr")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$243)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg10]

$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("RMPShadow")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_RMPShadow")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 508 | volatile struct ECAN_REGS *pCan;                                       
; 509 | volatile struct ECAN_MBOXES *pCanBox;                                  
; 510 | union CANRMP_REG  RMPShadow;                                           
; 511 | CanRxBuf_t  *pRevBuf;                                                  
; 512 | int i;                                                                 
; 513 | static char stra[] = "canA_rec_over ";                                 
; 514 | static char strb[] = "canB_rec_over ";                                 
; 515 | char *pStr;                                                            
; 517 | //-------------------------------                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 518,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | if(bCANa)                                                              
; 520 |         pCan            = &ECanaRegs;                                  
; 521 |         pCanBox         = &ECanaMboxes;                                
; 522 |         pRevBuf         = &CanaRxBuf; pStr = stra;                     
; 524 | else                                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |518| 
        B         $C$L13,NEQ            ; [CPU_] |518| 
        ; branchcc occurs ; [] |518| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 526,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 526 | pCan            = &ECanbRegs;                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbRegs      ; [CPU_U] |526| 
        MOV32     R5H,XAR4              ; [CPU_] |526| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 527,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 527 | pCanBox         = &ECanbMboxes;                                        
;----------------------------------------------------------------------
        MOVL      XAR2,#_ECanbMboxes    ; [CPU_U] |527| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 528,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 528 | pRevBuf         = &CanbRxBuf; pStr = strb;                             
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanbRxBuf      ; [CPU_U] |528| 
        MOV32     R4H,XAR4              ; [CPU_] |528| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 528,column 26,is_stmt,isa 0
        MOVL      XAR3,#_strb$2         ; [CPU_U] |528| 
        B         $C$L14,UNC            ; [CPU_] |528| 
        ; branch occurs ; [] |528| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 520,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaRegs      ; [CPU_U] |520| 
        MOV32     R5H,XAR4              ; [CPU_] |520| 
        NOP       ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 521,column 5,is_stmt,isa 0
        MOVL      XAR2,#_ECanaMboxes    ; [CPU_U] |521| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 522,column 3,is_stmt,isa 0
        MOVL      XAR4,#_CanaRxBuf      ; [CPU_U] |522| 
        MOV32     R4H,XAR4              ; [CPU_] |522| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 522,column 26,is_stmt,isa 0
        MOVL      XAR3,#_stra$1         ; [CPU_U] |522| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 530,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | RMPShadow.all = pCan->CANRMP.all;                                      
; 532 | //----------最高位 bit31, 最先读 清空, 防止顺序不对 -----
;     | -------------                                                          
;----------------------------------------------------------------------
        MOV32     XAR4,R5H              ; [CPU_] |530| 
        MOVB      XAR0,#12              ; [CPU_] |530| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |530| 
        MOVL      *-SP[4],ACC           ; [CPU_] |530| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 533,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 533 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |533| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 534,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 534 | if(RMPShadow.bit.RMP27)  //31,30,29,28 非PDO, PDO 在 27 以下       
;----------------------------------------------------------------------
        TBIT      *-SP[3],#11           ; [CPU_] |534| 
        B         $C$L15,NTC            ; [CPU_] |534| 
        ; branchcc occurs ; [] |534| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 535,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 535 | { CAN_Receive(&pCanBox->MBOX27,pRevBuf,pStr); i++; pCan->CANRMP.all = 0
;     | x08000000;  }            // 邮箱 31                                  
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |535| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |535| 
        MOV32     XAR5,R4H              ; [CPU_] |535| 
        ADDB      ACC,#216              ; [CPU_] |535| 
        MOVL      XAR4,ACC              ; [CPU_] |535| 
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$101, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |535| 
        ; call occurs [#_CAN_Receive] ; [] |535| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 535,column 48,is_stmt,isa 0
;----------------------------------------------------------------------
; 537 | //------ 其它 位 -----------                                        
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |535| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 535,column 53,is_stmt,isa 0
        MOV32     XAR4,R5H              ; [CPU_] |535| 
        MOVB      XAR0,#12              ; [CPU_] |535| 
        MOV       ACC,#4096 << 15       ; [CPU_] |535| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |535| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 538,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 538 | RMPShadow.all = (pCan->CANRMP.all & 0xF7FFFFFF); // bit27 清 0        
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |538| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |538| 
        AND       AH,#63487             ; [CPU_] |538| 
        MOVL      *-SP[4],ACC           ; [CPU_] |538| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 539,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | if(!RMPShadow.all)      return i;       // 无其它位 则返回 i    
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |539| 
        B         $C$L31,EQ             ; [CPU_] |539| 
        ; branchcc occurs ; [] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 539,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | //------ 31,30,29,28  检测 NMT,SYN,SDO,LSS ----------                
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 542,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | if(RMPShadow.bit.RMP31)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#15           ; [CPU_] |542| 
        B         $C$L16,NTC            ; [CPU_] |542| 
        ; branchcc occurs ; [] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 543,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | {CAN_Receive(&pCanBox->MBOX31,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |543| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |543| 
        MOV32     XAR5,R4H              ; [CPU_] |543| 
        ADDB      ACC,#248              ; [CPU_] |543| 
        MOVL      XAR4,ACC              ; [CPU_] |543| 
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$102, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |543| 
        ; call occurs [#_CAN_Receive] ; [] |543| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 543,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |543| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 544,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | if(RMPShadow.bit.RMP30)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#14           ; [CPU_] |544| 
        B         $C$L17,NTC            ; [CPU_] |544| 
        ; branchcc occurs ; [] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 545,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | {CAN_Receive(&pCanBox->MBOX30,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |545| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |545| 
        MOV32     XAR5,R4H              ; [CPU_] |545| 
        ADDB      ACC,#240              ; [CPU_] |545| 
        MOVL      XAR4,ACC              ; [CPU_] |545| 
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$103, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |545| 
        ; call occurs [#_CAN_Receive] ; [] |545| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 545,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |545| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 546,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | if(RMPShadow.bit.RMP29)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#13           ; [CPU_] |546| 
        B         $C$L18,NTC            ; [CPU_] |546| 
        ; branchcc occurs ; [] |546| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 547,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 547 | {CAN_Receive(&pCanBox->MBOX29,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |547| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |547| 
        MOV32     XAR5,R4H              ; [CPU_] |547| 
        ADDB      ACC,#232              ; [CPU_] |547| 
        MOVL      XAR4,ACC              ; [CPU_] |547| 
$C$DW$104	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$104, DW_AT_low_pc(0x00)
	.dwattr $C$DW$104, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$104, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |547| 
        ; call occurs [#_CAN_Receive] ; [] |547| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 547,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |547| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 548,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 548 | if(RMPShadow.bit.RMP28)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#12           ; [CPU_] |548| 
        B         $C$L19,NTC            ; [CPU_] |548| 
        ; branchcc occurs ; [] |548| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 549,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 549 | {CAN_Receive(&pCanBox->MBOX28,pRevBuf,pStr); i++; }
;     |  // 邮箱                                                             
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |549| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |549| 
        MOV32     XAR5,R4H              ; [CPU_] |549| 
        ADDB      ACC,#224              ; [CPU_] |549| 
        MOVL      XAR4,ACC              ; [CPU_] |549| 
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$105, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |549| 
        ; call occurs [#_CAN_Receive] ; [] |549| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 549,column 47,is_stmt,isa 0
;----------------------------------------------------------------------
; 551 | //if(RMPShadow.bit.RMP27)                                              
; 552 | //{CAN_Receive(&pCanBox->MBOX27,pRevBuf,pStr); i++;  }          // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |549| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 553,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 553 | if(RMPShadow.bit.RMP26)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#10           ; [CPU_] |553| 
        B         $C$L20,NTC            ; [CPU_] |553| 
        ; branchcc occurs ; [] |553| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 554,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 554 | {CAN_Receive(&pCanBox->MBOX26,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |554| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |554| 
        MOV32     XAR5,R4H              ; [CPU_] |554| 
        ADDB      ACC,#208              ; [CPU_] |554| 
        MOVL      XAR4,ACC              ; [CPU_] |554| 
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$106, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |554| 
        ; call occurs [#_CAN_Receive] ; [] |554| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 554,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |554| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 555,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 555 | if(RMPShadow.bit.RMP25)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#9            ; [CPU_] |555| 
        B         $C$L21,NTC            ; [CPU_] |555| 
        ; branchcc occurs ; [] |555| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 556,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 556 | {CAN_Receive(&pCanBox->MBOX25,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |556| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |556| 
        MOV32     XAR5,R4H              ; [CPU_] |556| 
        ADDB      ACC,#200              ; [CPU_] |556| 
        MOVL      XAR4,ACC              ; [CPU_] |556| 
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$107, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |556| 
        ; call occurs [#_CAN_Receive] ; [] |556| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 556,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |556| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 557,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 557 | if(RMPShadow.bit.RMP24)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#8            ; [CPU_] |557| 
        B         $C$L22,NTC            ; [CPU_] |557| 
        ; branchcc occurs ; [] |557| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 558,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 558 | {CAN_Receive(&pCanBox->MBOX24,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |558| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |558| 
        MOV32     XAR5,R4H              ; [CPU_] |558| 
        ADDB      ACC,#192              ; [CPU_] |558| 
        MOVL      XAR4,ACC              ; [CPU_] |558| 
$C$DW$108	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$108, DW_AT_low_pc(0x00)
	.dwattr $C$DW$108, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$108, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |558| 
        ; call occurs [#_CAN_Receive] ; [] |558| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 558,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |558| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 559,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 559 | if(RMPShadow.bit.RMP23)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |559| 
        B         $C$L23,NTC            ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 560,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 560 | {CAN_Receive(&pCanBox->MBOX23,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |560| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |560| 
        MOV32     XAR5,R4H              ; [CPU_] |560| 
        ADDB      ACC,#184              ; [CPU_] |560| 
        MOVL      XAR4,ACC              ; [CPU_] |560| 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |560| 
        ; call occurs [#_CAN_Receive] ; [] |560| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 560,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |560| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 561,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 561 | if(RMPShadow.bit.RMP22)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#6            ; [CPU_] |561| 
        B         $C$L24,NTC            ; [CPU_] |561| 
        ; branchcc occurs ; [] |561| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 562,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 562 | {CAN_Receive(&pCanBox->MBOX22,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |562| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |562| 
        MOV32     XAR5,R4H              ; [CPU_] |562| 
        ADDB      ACC,#176              ; [CPU_] |562| 
        MOVL      XAR4,ACC              ; [CPU_] |562| 
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$110, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |562| 
        ; call occurs [#_CAN_Receive] ; [] |562| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 562,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |562| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 563,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 563 | if(RMPShadow.bit.RMP21)         // 21 有中断                        
;----------------------------------------------------------------------
        TBIT      *-SP[3],#5            ; [CPU_] |563| 
        B         $C$L25,NTC            ; [CPU_] |563| 
        ; branchcc occurs ; [] |563| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 564,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 564 | {CAN_Receive(&pCanBox->MBOX21,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |564| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |564| 
        MOV32     XAR5,R4H              ; [CPU_] |564| 
        ADDB      ACC,#168              ; [CPU_] |564| 
        MOVL      XAR4,ACC              ; [CPU_] |564| 
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$111, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |564| 
        ; call occurs [#_CAN_Receive] ; [] |564| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 564,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |564| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 565,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 565 | if(RMPShadow.bit.RMP20)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#4            ; [CPU_] |565| 
        B         $C$L26,NTC            ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 566,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | {CAN_Receive(&pCanBox->MBOX20,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |566| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |566| 
        MOV32     XAR5,R4H              ; [CPU_] |566| 
        ADDB      ACC,#160              ; [CPU_] |566| 
        MOVL      XAR4,ACC              ; [CPU_] |566| 
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$112, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |566| 
        ; call occurs [#_CAN_Receive] ; [] |566| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 566,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |566| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 567,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 567 | if(RMPShadow.bit.RMP19)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#3            ; [CPU_] |567| 
        B         $C$L27,NTC            ; [CPU_] |567| 
        ; branchcc occurs ; [] |567| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 568,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | {CAN_Receive(&pCanBox->MBOX19,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |568| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |568| 
        MOV32     XAR5,R4H              ; [CPU_] |568| 
        ADDB      ACC,#152              ; [CPU_] |568| 
        MOVL      XAR4,ACC              ; [CPU_] |568| 
$C$DW$113	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$113, DW_AT_low_pc(0x00)
	.dwattr $C$DW$113, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$113, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |568| 
        ; call occurs [#_CAN_Receive] ; [] |568| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 568,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |568| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 569,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | if(RMPShadow.bit.RMP18)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#2            ; [CPU_] |569| 
        B         $C$L28,NTC            ; [CPU_] |569| 
        ; branchcc occurs ; [] |569| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 570,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | {CAN_Receive(&pCanBox->MBOX18,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |570| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |570| 
        MOV32     XAR5,R4H              ; [CPU_] |570| 
        ADDB      ACC,#144              ; [CPU_] |570| 
        MOVL      XAR4,ACC              ; [CPU_] |570| 
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$114, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |570| 
        ; call occurs [#_CAN_Receive] ; [] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 570,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |570| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | if(RMPShadow.bit.RMP17)                                                
;----------------------------------------------------------------------
        TBIT      *-SP[3],#1            ; [CPU_] |571| 
        B         $C$L29,NTC            ; [CPU_] |571| 
        ; branchcc occurs ; [] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 572,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | {CAN_Receive(&pCanBox->MBOX17,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |572| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |572| 
        MOV32     XAR5,R4H              ; [CPU_] |572| 
        ADDB      ACC,#136              ; [CPU_] |572| 
        MOVL      XAR4,ACC              ; [CPU_] |572| 
$C$DW$115	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$115, DW_AT_low_pc(0x00)
	.dwattr $C$DW$115, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$115, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |572| 
        ; call occurs [#_CAN_Receive] ; [] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 572,column 47,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |572| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 573,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | if(RMPShadow.bit.RMP16) // 有中断                                   
;----------------------------------------------------------------------
        TBIT      *-SP[3],#0            ; [CPU_] |573| 
        B         $C$L30,NTC            ; [CPU_] |573| 
        ; branchcc occurs ; [] |573| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 574,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | {CAN_Receive(&pCanBox->MBOX16,pRevBuf,pStr); i++;  }            // 邮�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |574| 
        MOVL      *-SP[2],XAR3          ; [CPU_] |574| 
        MOV32     XAR5,R4H              ; [CPU_] |574| 
        ADDB      ACC,#128              ; [CPU_] |574| 
        MOVL      XAR4,ACC              ; [CPU_] |574| 
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_name("_CAN_Receive")
	.dwattr $C$DW$116, DW_AT_TI_call

        LCR       #_CAN_Receive         ; [CPU_] |574| 
        ; call occurs [#_CAN_Receive] ; [] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 574,column 47,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | //------ 清除 RMP -----------                                        
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |574| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 576,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | pCan->CANRMP.all = RMPShadow.all;  // 注 RMP27 已屏蔽, 不影响 27
;     |  的重新接收                                                       
;----------------------------------------------------------------------
        MOV32     XAR4,R5H              ; [CPU_] |576| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |576| 
        MOVB      XAR0,#12              ; [CPU_] |576| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 577,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | return i;                                                              
;----------------------------------------------------------------------
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 578,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] |577| 
	.dwcfi	cfa_offset, -12
        MOV       AL,AR1                ; [CPU_] |577| 
        MOV32     R5H,*--SP             ; [CPU_] |577| 
        MOV32     R4H,*--SP             ; [CPU_] |577| 
        MOVL      XAR3,*--SP            ; [CPU_] |577| 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] |577| 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] |577| 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$90, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$90, DW_AT_TI_end_line(0x242)
	.dwattr $C$DW$90, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$90

	.sect	".text"
	.clink
	.global	_canRxHandler

$C$DW$118	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$118, DW_AT_name("canRxHandler")
	.dwattr $C$DW$118, DW_AT_low_pc(_canRxHandler)
	.dwattr $C$DW$118, DW_AT_high_pc(0x00)
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_canRxHandler")
	.dwattr $C$DW$118, DW_AT_external
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$118, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$118, DW_AT_TI_begin_line(0x244)
	.dwattr $C$DW$118, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$118, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 581,column 1,is_stmt,address _canRxHandler,isa 0

	.dwfde $C$DW$CIE, _canRxHandler
$C$DW$119	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$119, DW_AT_name("bCana")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 580 | int canRxHandler(int bCana)  //FetchCanRevData Only use in interrupt; �
;     | �� 能 中断 调用 , 中断必须 OSIntEnter 否则出错            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canRxHandler                 FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  4 SOE     *
;***************************************************************

_canRxHandler:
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
;* AR1   assigned to _bCana
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("bCana")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _i
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("i")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg8]

;* AL    assigned to _err
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("err")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_err")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$256)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg0]

$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("RMPShadow")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_RMPShadow")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 582 | int i;                                                                 
; 583 | union CANRMP_REG  RMPShadow;                                           
; 586 | if(bCana)                                                              
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |581| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 587,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | RMPShadow.all   = ECanaRegs.CANRMP.all;                                
; 588 | else                                                                   
; 589 | RMPShadow.all   = ECanbRegs.CANRMP.all;                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |587| 
        B         $C$L32,EQ             ; [CPU_] |587| 
        ; branchcc occurs ; [] |587| 
        MOVW      DP,#_ECanaRegs+12     ; [CPU_U] 
        MOVL      ACC,@_ECanaRegs+12    ; [CPU_] |587| 
        B         $C$L33,UNC            ; [CPU_] |587| 
        ; branch occurs ; [] |587| 
$C$L32:    
        MOVW      DP,#_ECanbRegs+12     ; [CPU_U] 
        MOVL      ACC,@_ECanbRegs+12    ; [CPU_] |587| 
$C$L33:    
        MOVL      *-SP[2],ACC           ; [CPU_] |587| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 591,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 591 | if(!RMPShadow.all)      return 0;                                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] |591| 
        B         $C$L34,NEQ            ; [CPU_] |591| 
        ; branchcc occurs ; [] |591| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 591,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | i = 0;                                                                 
; 594 | // 接收数据 22 中断 , NMT,SYN,SDO,LSS 点用 31,30,29,28 , 27 为
;     |  PDO,                                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |591| 
        B         $C$L39,UNC            ; [CPU_] |591| 
        ; branch occurs ; [] |591| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 596,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 596 | i = FetchCanData(bCana);        // 取数 , 在读取时 接收的数�
;     | � 留到 下一次 取数                                              
; 597 | if(i)   // i 不为 0                                                  
; 599 |         CPU_INT08U err;                                                
; 600 |         if(bCana)       // cana                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_name("_FetchCanData")
	.dwattr $C$DW$124, DW_AT_TI_call

        LCR       #_FetchCanData        ; [CPU_] |596| 
        ; call occurs [#_FetchCanData] ; [] |596| 
        MOVZ      AR2,AL                ; [CPU_] |596| 
        CMPB      AL,#0                 ; [CPU_] |596| 
        B         $C$L38,EQ             ; [CPU_] |596| 
        ; branchcc occurs ; [] |596| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 601,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 601 | err = SetSem_Flg(0x01); //Sem_Flg 0x0001, OSFlagPost( Sem_Flg, (OS_FLAG
;     | S)0x01, OS_FLAG_SET,  &err ); //bit0, CANa 接收 触发               
; 602 | else            // canb                                                
; 603 | err = SetSem_Flg(0x10); //Sem_Flg 0x0010, OSFlagPost( Sem_Flg, (OS_FLAG
;     | S)0x10, OS_FLAG_SET,  &err ); //bit4, CANb 接收 触发               
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L35,EQ             ; [CPU_] |601| 
        ; branchcc occurs ; [] |601| 
        MOVB      ACC,#1                ; [CPU_] |601| 
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |601| 
        ; call occurs [#_SetSem_Flg] ; [] |601| 
        B         $C$L36,UNC            ; [CPU_] |601| 
        ; branch occurs ; [] |601| 
$C$L35:    
        MOVB      ACC,#16               ; [CPU_] |601| 
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$126, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |601| 
        ; call occurs [#_SetSem_Flg] ; [] |601| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 604,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | if(err != OS_ERR_NONE)                                                 
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |604| 
        B         $C$L38,EQ             ; [CPU_] |604| 
        ; branchcc occurs ; [] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 606,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 606 | if(bCana) ErrorMessage("\n CANa_REV ");  // 应急发 送, 无完整性
;     |  限止                                                                
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L37,NEQ            ; [CPU_] |606| 
        ; branchcc occurs ; [] |606| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 607,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 607 | else      ErrorMessage("\n CANb_REV ");                                
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |607| 
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |607| 
        ; call occurs [#_ErrorMessage] ; [] |607| 
        B         $C$L38,UNC            ; [CPU_] |607| 
        ; branch occurs ; [] |607| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 606,column 15,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |606| 
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |606| 
        ; call occurs [#_ErrorMessage] ; [] |606| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 611,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 612,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$118, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$118, DW_AT_TI_end_line(0x264)
	.dwattr $C$DW$118, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$118

	.sect	".text"
	.clink
	.global	_repeatSetTxOVTime

$C$DW$130	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$130, DW_AT_name("repeatSetTxOVTime")
	.dwattr $C$DW$130, DW_AT_low_pc(_repeatSetTxOVTime)
	.dwattr $C$DW$130, DW_AT_high_pc(0x00)
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_repeatSetTxOVTime")
	.dwattr $C$DW$130, DW_AT_external
	.dwattr $C$DW$130, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$130, DW_AT_TI_begin_line(0x268)
	.dwattr $C$DW$130, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$130, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 617,column 1,is_stmt,address _repeatSetTxOVTime,isa 0

	.dwfde $C$DW$CIE, _repeatSetTxOVTime
$C$DW$131	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$131, DW_AT_name("bCana")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg12]

$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_name("data")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$248)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg0]

$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_name("timeUs")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_timeUs")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$248)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_breg20 -6]

;----------------------------------------------------------------------
; 616 | void repeatSetTxOVTime(int bCana,U32 data,U32 timeUs) // 重设发送�
;     | �时值 , 0.1s 后报警                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _repeatSetTxOVTime            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_repeatSetTxOVTime:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AL    assigned to _bCana
$C$DW$134	.dwtag  DW_TAG_variable
	.dwattr $C$DW$134, DW_AT_name("bCana")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _data
$C$DW$135	.dwtag  DW_TAG_variable
	.dwattr $C$DW$135, DW_AT_name("data")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$248)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg16]

;* PL    assigned to _timeUs
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("timeUs")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_timeUs")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$248)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg2]

;* AR5   assigned to _pCan
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("pCan")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg14]

;* AR4   assigned to _pMoto
$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("pMoto")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_pMoto")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$218)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 618 | volatile struct ECAN_REGS *pCan;                                       
; 619 | volatile struct MOTO_REGS *pMoto;                                      
;----------------------------------------------------------------------
        MOVL      XAR6,ACC              ; [CPU_] |617| 
        MOV       AL,AR4                ; [CPU_] |617| 
        MOVL      P,*-SP[6]             ; [CPU_] |617| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 620,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 620 | if(bCana)                                                              
; 622 |         pCan    = &ECanaRegs;                                          
; 623 |         pMoto   = &ECanaMOTORegs;                                      
; 625 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L40,NEQ            ; [CPU_] |620| 
        ; branchcc occurs ; [] |620| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 627,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 627 | pCan    = &ECanbRegs;                                                  
;----------------------------------------------------------------------
        MOVL      XAR5,#_ECanbRegs      ; [CPU_U] |627| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 628,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | pMoto   = &ECanbMOTORegs;                                              
; 630 | //--- 发送只用了 10 个 邮, 10,11 开通 但未用, 12,13,14,15
;     | 未开通--                                                            
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbMOTORegs  ; [CPU_U] |628| 
        B         $C$L41,UNC            ; [CPU_] |628| 
        ; branch occurs ; [] |628| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 622,column 3,is_stmt,isa 0
        MOVL      XAR5,#_ECanaRegs      ; [CPU_U] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 623,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaMOTORegs  ; [CPU_U] |623| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 631,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | if((data &(1L<<0)))     // bit0 超时                                 
;----------------------------------------------------------------------
        MOVZ      AR7,AR6               ; [CPU_] 
        TBIT      AR7,#0                ; [CPU_] |631| 
        B         $C$L42,NTC            ; [CPU_] |631| 
        ; branchcc occurs ; [] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 632,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | pMoto->MOTO0 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |632| 
        MOVL      ACC,P                 ; [CPU_] |632| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |632| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |632| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 633,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 633 | if((data &(1L<<1)))     // bit1 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#1                 ; [CPU_] |633| 
        B         $C$L43,NTC            ; [CPU_] |633| 
        ; branchcc occurs ; [] |633| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 634,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | pMoto->MOTO1 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |634| 
        MOVL      ACC,P                 ; [CPU_] |634| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |634| 
        MOVL      *+XAR4[2],ACC         ; [CPU_] |634| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 635,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 635 | if((data &(1L<<2)))     // bit2 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#2                 ; [CPU_] |635| 
        B         $C$L44,NTC            ; [CPU_] |635| 
        ; branchcc occurs ; [] |635| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 636,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | pMoto->MOTO2 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |636| 
        MOVL      ACC,P                 ; [CPU_] |636| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |636| 
        MOVL      *+XAR4[4],ACC         ; [CPU_] |636| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 637,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | if((data &(1L<<3)))     // bit3 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#3                 ; [CPU_] |637| 
        B         $C$L45,NTC            ; [CPU_] |637| 
        ; branchcc occurs ; [] |637| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 638,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 638 | pMoto->MOTO3 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |638| 
        MOVL      ACC,P                 ; [CPU_] |638| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |638| 
        MOVL      *+XAR4[6],ACC         ; [CPU_] |638| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 639,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 639 | if((data &(1L<<4)))     // bit4 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#4                 ; [CPU_] |639| 
        B         $C$L46,NTC            ; [CPU_] |639| 
        ; branchcc occurs ; [] |639| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 640,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 640 | pMoto->MOTO4 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |640| 
        MOVL      ACC,P                 ; [CPU_] |640| 
        MOVB      XAR1,#8               ; [CPU_] |640| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |640| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |640| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 641,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 641 | if((data &(1L<<5)))     // bit5 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#5                 ; [CPU_] |641| 
        B         $C$L47,NTC            ; [CPU_] |641| 
        ; branchcc occurs ; [] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 642,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 642 | pMoto->MOTO5 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |642| 
        MOVL      ACC,P                 ; [CPU_] |642| 
        MOVB      XAR1,#10              ; [CPU_] |642| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |642| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |642| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 643,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | if((data &(1L<<6)))     // bit6 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#6                 ; [CPU_] |643| 
        B         $C$L48,NTC            ; [CPU_] |643| 
        ; branchcc occurs ; [] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 644,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 644 | pMoto->MOTO6 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |644| 
        MOVL      ACC,P                 ; [CPU_] |644| 
        MOVB      XAR1,#12              ; [CPU_] |644| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |644| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |644| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 645,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 645 | if((data &(1L<<7)))     // bit7 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#7                 ; [CPU_] |645| 
        B         $C$L49,NTC            ; [CPU_] |645| 
        ; branchcc occurs ; [] |645| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 646,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | pMoto->MOTO7 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |646| 
        MOVL      ACC,P                 ; [CPU_] |646| 
        MOVB      XAR1,#14              ; [CPU_] |646| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |646| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |646| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 647,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | if((data &(1L<<8)))     // bit8 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#8                 ; [CPU_] |647| 
        B         $C$L50,NTC            ; [CPU_] |647| 
        ; branchcc occurs ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 648,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 648 | pMoto->MOTO8 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |648| 
        MOVL      ACC,P                 ; [CPU_] |648| 
        MOVB      XAR1,#16              ; [CPU_] |648| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |648| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |648| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 649,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 649 | if((data &(1L<<9)))     // bit9 超时                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        TBIT      AL,#9                 ; [CPU_] |649| 
        B         $C$L51,NTC            ; [CPU_] |649| 
        ; branchcc occurs ; [] |649| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 650,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 650 | pMoto->MOTO9 = pCan->CANTSC + timeUs;   // 0.1s 后再检测           
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |650| 
        MOVL      ACC,P                 ; [CPU_] |650| 
        MOVB      XAR1,#18              ; [CPU_] |650| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |650| 
        MOVL      *+XAR4[AR1],ACC       ; [CPU_] |650| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 651,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$130, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$130, DW_AT_TI_end_line(0x28b)
	.dwattr $C$DW$130, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$130

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_ECanaINT0_Isr

$C$DW$140	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$140, DW_AT_name("ECanaINT0_Isr")
	.dwattr $C$DW$140, DW_AT_low_pc(_ECanaINT0_Isr)
	.dwattr $C$DW$140, DW_AT_high_pc(0x00)
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_ECanaINT0_Isr")
	.dwattr $C$DW$140, DW_AT_external
	.dwattr $C$DW$140, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$140, DW_AT_TI_begin_line(0x28e)
	.dwattr $C$DW$140, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$140, DW_AT_TI_interrupt
	.dwattr $C$DW$140, DW_AT_TI_max_frame_size(-80)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 655,column 1,is_stmt,address _ECanaINT0_Isr,isa 0

	.dwfde $C$DW$CIE, _ECanaINT0_Isr
;----------------------------------------------------------------------
; 654 | interrupt void ECanaINT0_Isr(void)  // CANA 发送 + 系统 中断 eCAN
;     | -A , 采用 10ms MBox0 固定超时                                    
; 656 | //CPU_INT32U  vector;                                                  
; 657 | CPU_SR_ALLOC();                                                        
; 658 |     int boxno;                                                         
; 659 |     long data;                                                         
; 660 |     volatile struct ECAN_REGS ECanShadow;                              
; 661 |     CPU_INT08U err;                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ECanaINT0_Isr                FR SIZE:  78           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 52 Auto, 24 SOE     *
;***************************************************************

_ECanaINT0_Isr:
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
        ADDB      SP,#54                ; [CPU_U] 
	.dwcfi	cfa_offset, -80
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
;* AR1   assigned to _cpu_sr
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("cpu_sr")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _boxno
$C$DW$142	.dwtag  DW_TAG_variable
	.dwattr $C$DW$142, DW_AT_name("boxno")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_boxno")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg0]

;* PL    assigned to _data
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("data")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg2]

$C$DW$144	.dwtag  DW_TAG_variable
	.dwattr $C$DW$144, DW_AT_name("ECanShadow")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_breg20 -54]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 663,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 663 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |663| 
        ; call occurs [#_CPU_SR_Save] ; [] |663| 
        MOVZ      AR1,AL                ; [CPU_] |663| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 664,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 664 | OSIntEnter();                                       /* 中断 嵌套 �
;     | �数 */                                                                
;----------------------------------------------------------------------
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |664| 
        ; call occurs [#_OSIntEnter] ; [] |664| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 665,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |665| 
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |665| 
        ; call occurs [#_CPU_SR_Restore] ; [] |665| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 666,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 666 | BSP_IntEn(BSP_INT_ID_INT9);                                            
; 667 | // 1. 出错 需 清除 , 否则 总线错误 导致 通信 中断, 无
;     | 法再 联                                                             
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |666| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |666| 
        ; call occurs [#_BSP_IntEn] ; [] |666| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 669,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 669 | ECanShadow.CANGIF0.all = ECanaRegs.CANGIF0.all;                        
; 670 | if(ECanShadow.CANGIF0.all == 0L)                                       
; 672 |         //GIF0Int_Cnt++;                                               
;----------------------------------------------------------------------
        MOVW      DP,#_ECanaRegs+30     ; [CPU_U] 
        MOVL      ACC,@_ECanaRegs+30    ; [CPU_] |669| 
        MOVL      *-SP[24],ACC          ; [CPU_] |669| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 673,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 673 | goto GIF0OUT;                                                          
; 675 | //bASend = 0;                                                          
; 676 | // TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除          
; 677 | // MOTOF(邮箱起时),TCOF(时间戳 计时器 溢出),GMIF (邮箱),A
;     | AIF, WDIF (写拒绝), WUIF (唤醒)                                   
; 678 | // RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[24]          ; [CPU_] |673| 
        B         $C$L63,EQ             ; [CPU_] |673| 
        ; branchcc occurs ; [] |673| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 679,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 679 | if(ECanShadow.CANGIF0.bit.GMIF0)      // BOX0, BOX16 发送完成时会
;     | 产生中断, 其它邮箱无发送中断, 发送 中断 ,             
; 681 |       boxno = ECanShadow.CANGIF0.bit.MIV0;                             
; 682 |       data = ECanaRegs.CANTA.all;     // 取已发送标志            
; 683 |       ECanaRegs.CANTA.all = data;     // 清除 , 为下一次发送准
;     | 备                                                                    
; 684 |       bTxaOv = 0;                                                      
; 685 |       if(boxno <= 9)  // 0~9 普通 发送                             
; 686 |               canTxHandler(CANa); // 只使用 0~9 mailbox             
; 687 |       else    //10~15 其它专用 发送, 未使用 , 将来扩展用 
; 689 |               #warn "10~15 其它 发送, 未使用"                   
;----------------------------------------------------------------------
        TBIT      *-SP[24],#15          ; [CPU_] |679| 
        B         $C$L62,TC             ; [CPU_] |679| 
        ; branchcc occurs ; [] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 692,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | else if(ECanShadow.CANGIF0.bit.MTOF0) // 发送超 时 , 由 MIL 配到
;     |  INT0 中                                                              
; 694 |       data = (ECanaRegs.CANTOS.all & 0x0FF); // 取 低 16 位 , 发送
;     | 位                                                                    
; 695 |       repeatSetTxOVTime(CANa,data,100000L);  //重设发送超时值 ,
;     | 0.1s 后报警                                                         
; 696 |       ECanaRegs.CANTOS.all = data;    // 写 1 清除 超时 标志    
; 697 |       //---- 重新设置 发送超时 , 清除时间, 重设时间 ---
;     | -----                                                                  
; 698 |       err = SetSem_Flg(0x08); //Sem_Flg 0x0008, OSFlagPost( Sem_Flg, (O
;     | S_FLAGS)0x08, OS_FLAG_SET,  &err ); // 转  发送超时 主程序段  
; 699 |       if(err != OS_ERR_NONE)                                           
; 701 |               //const char *ps = Get_OSErrorStr(err);                  
; 702 |               ErrorMessage(" canA_TX_OV ");  // 应急发 送, 无完�
;     | �性 限止                                                            
; 703 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[23],#1           ; [CPU_] |692| 
        B         $C$L61,TC             ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 706,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 706 | else if(ECanShadow.CANGIF0.bit.TCOF0) // 计时溢出  TCOF 写 1 清 0
;     |  ,计时器最高位溢出                                             
; 708 |       //  计时器 MSB 清 0 , 需 整理 alarm 的计时             
; 709 |       EALLOW;  // 计数器 清 0 ,  60ms 超时                       
; 710 |       ECanShadow.CANMC.all = ECanaRegs.CANMC.all;                      
; 711 |       ECanShadow.CANMC.bit.TCC = 1;   //CANTSC msb 清 0               
; 712 |       ECanaRegs.CANMC.all = ECanShadow.CANMC.all;                      
; 713 |       EDIS;                                                            
; 714 |       ECanaRegs.CANGIF0.all = (1L<<16); // 清除 TCOF                 
; 715 |       //------ 处理 发送 超时 时间 ----------                  
; 716 |       data = ECanaRegs.CANTRS.all;                                     
; 717 |       repeatSetTxOVTime(CANa,data,0x80000000L);  // 清除最高位    
; 719 |       //------------------------------------------------               
; 720 |       err = SetSem_Flg(0x02); //Sem_Flg 0x0002 ,OSFlagPost( Sem_Flg, (O
;     | S_FLAGS)0x02, OS_FLAG_SET,  &err ); //bit1, CANa TC 溢出 触发      
; 721 |       if(err != OS_ERR_NONE)                                           
; 723 |               //const char *ps = Get_OSErrorStr(err);                  
; 724 |               ErrorMessage("\n canA_TC_OV");  // 应急发 送, 无完�
;     | ��性 限止                                                           
; 725 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[23],#0           ; [CPU_] |706| 
        B         $C$L60,TC             ; [CPU_] |706| 
        ; branchcc occurs ; [] |706| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 729,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 729 | else if(ECanShadow.CANGIF0.bit.AAIF0) // 由 GIL 定, 信息传输被�
;     | �,  Abort-acknowledge interrupt                                        
; 731 |       //boxno = ECanShadow.CANGIF0.bit.MIV0;                           
; 732 |       //data = (1L<<boxno);                                            
; 733 |       data = ECanaRegs.CANAA.all;                                      
; 734 |       ECanaRegs.CANAA.all = data;     //  写 1 清除 传送中断 标
;     | 志                                                                    
;----------------------------------------------------------------------
        TBIT      *-SP[24],#14          ; [CPU_] |729| 
        B         $C$L59,TC             ; [CPU_] |729| 
        ; branchcc occurs ; [] |729| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 737,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | else if(ECanShadow.CANGIF0.bit.RMLIF0)        // 由 GIL 定,  丢失�
;     | �帧 ,Receive-message-lost                                             
; 739 |       //boxno = ECanShadow.CANGIF0.bit.MIV0;                           
; 740 |       //data = (1L<<boxno);                                            
; 741 |       data = ECanaRegs.CANRMP.all;                                     
; 742 |       ECanaRegs.CANRMP.all = data;    // 写 1 清 除  RMLIF          
; 743 |       ECanaRegs.CANGIF0.all = (1L<<11);       // 清 bit11             
; 745 | else  // 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写�
;     | �绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式)
;     | ,WLIF (8警告级别)                                                  
; 746 | {     // FE 格式错误,BE 位错误,SA1 停在显性 ,CRCE,SE 填充�
;     | ��误, ACKE 确认错误,BO,EP 错误被动,                           
; 747 |   // EC 出错达 96,SMA 等待 确认, CCE , PDA  断电 ,RM,TM       
; 748 |       // TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除    
;----------------------------------------------------------------------
        TBIT      *-SP[24],#11          ; [CPU_] |737| 
        B         $C$L58,TC             ; [CPU_] |737| 
        ; branchcc occurs ; [] |737| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 749,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 749 | data = 0;                                                              
;----------------------------------------------------------------------
        MOV       P,#0                  ; [CPU_] |749| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 750,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 750 | if(ECanShadow.CANGIF0.bit.TCOF0)        {       data |= (1L<<16);} //
;     | TCOF 写 1 清 0 ,计时器最高位溢出                             
;----------------------------------------------------------------------
        TBIT      *-SP[23],#0           ; [CPU_] |750| 
        B         $C$L52,NTC            ; [CPU_] |750| 
        ; branchcc occurs ; [] |750| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 750,column 37,is_stmt,isa 0
        OR        PH,#1                 ; [CPU_] |750| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 751,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 751 | if(ECanShadow.CANGIF0.bit.WDIF0)        {       data |= (1L<<13);}
;     |  // WDIF 写 1 清 0 , 拒绝 写                                      
;----------------------------------------------------------------------
        TBIT      *-SP[24],#13          ; [CPU_] |751| 
        B         $C$L53,NTC            ; [CPU_] |751| 
        ; branchcc occurs ; [] |751| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 751,column 37,is_stmt,isa 0
        OR        PL,#8192              ; [CPU_] |751| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 752,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 752 | if(ECanShadow.CANGIF0.bit.WUIF0)        {       data |= (1L<<12);}
;     |  // WUIF 写 1 清 0 , 唤醒                                          
;----------------------------------------------------------------------
        TBIT      *-SP[24],#12          ; [CPU_] |752| 
        B         $C$L54,NTC            ; [CPU_] |752| 
        ; branchcc occurs ; [] |752| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 752,column 37,is_stmt,isa 0
        OR        PL,#4096              ; [CPU_] |752| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 753,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 753 | if(ECanShadow.CANGIF0.bit.BOIF0)        {       data |= (1L<<10);}
;     |  // BOIF 写 1 清 0 ,    总线关闭 中断 CCE=1                    
;----------------------------------------------------------------------
        TBIT      *-SP[24],#10          ; [CPU_] |753| 
        B         $C$L55,NTC            ; [CPU_] |753| 
        ; branchcc occurs ; [] |753| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 753,column 37,is_stmt,isa 0
        OR        PL,#1024              ; [CPU_] |753| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 754,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 754 | if(ECanShadow.CANGIF0.bit.EPIF0)        {       data |= (1L<<9);}
;     |  // EPIF 写 1 清 0 , 错误被动模式                              
;----------------------------------------------------------------------
        TBIT      *-SP[24],#9           ; [CPU_] |754| 
        B         $C$L56,NTC            ; [CPU_] |754| 
        ; branchcc occurs ; [] |754| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 754,column 37,is_stmt,isa 0
        OR        PL,#512               ; [CPU_] |754| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 755,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 755 | if(ECanShadow.CANGIF0.bit.WLIF0)        {       data |= (1L<<8);}
;     |  // WLIF 写 1 清 0 , 警告                                          
;----------------------------------------------------------------------
        TBIT      *-SP[24],#8           ; [CPU_] |755| 
        B         $C$L57,NTC            ; [CPU_] |755| 
        ; branchcc occurs ; [] |755| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 755,column 37,is_stmt,isa 0
        OR        PL,#256               ; [CPU_] |755| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 756,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 756 | ECanaRegs.CANGIF0.all = data;           // 写 1 清除                
; 759 | GIF0OUT:                                                               
; 760 | // To receive more interrupts from this PIE group, acknowledge this int
;     | errupt                                                                 
;----------------------------------------------------------------------
        MOVL      @_ECanaRegs+30,P      ; [CPU_] |756| 
        B         $C$L63,UNC            ; [CPU_] |756| 
        ; branch occurs ; [] |756| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 741,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+12      ; [CPU_] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 742,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+12,P      ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 743,column 2,is_stmt,isa 0
        MOVL      XAR4,#2048            ; [CPU_U] |743| 
        MOVL      @_ECanaRegs+30,XAR4   ; [CPU_] |743| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 744,column 3,is_stmt,isa 0
        B         $C$L63,UNC            ; [CPU_] |744| 
        ; branch occurs ; [] |744| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 733,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+10      ; [CPU_] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 734,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+10,P      ; [CPU_] |734| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 736,column 3,is_stmt,isa 0
        B         $C$L63,UNC            ; [CPU_] |736| 
        ; branch occurs ; [] |736| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 709,column 2,is_stmt,isa 0
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 710,column 2,is_stmt,isa 0
        MOVL      ACC,@_ECanaRegs+20    ; [CPU_] |710| 
        MOVL      *-SP[34],ACC          ; [CPU_] |710| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 711,column 2,is_stmt,isa 0
        OR        *-SP[34],#0x4000      ; [CPU_] |711| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 712,column 2,is_stmt,isa 0
        MOVL      ACC,*-SP[34]          ; [CPU_] |712| 
        MOVL      @_ECanaRegs+20,ACC    ; [CPU_] |712| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 713,column 2,is_stmt,isa 0
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 714,column 4,is_stmt,isa 0
        MOVL      XAR4,#65536           ; [CPU_U] |714| 
        MOVL      @_ECanaRegs+30,XAR4   ; [CPU_] |714| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 716,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+4       ; [CPU_] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 717,column 2,is_stmt,isa 0
        MOV       AL,#0                 ; [CPU_] |717| 
        MOV       AH,#32768             ; [CPU_] |717| 
        SPM       #0                    ; [CPU_] 
        MOVL      *-SP[2],ACC           ; [CPU_] |717| 
        MOVB      XAR4,#1               ; [CPU_] |717| 
        MOVL      ACC,P                 ; [CPU_] |717| 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_repeatSetTxOVTime")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_repeatSetTxOVTime   ; [CPU_] |717| 
        ; call occurs [#_repeatSetTxOVTime] ; [] |717| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 720,column 2,is_stmt,isa 0
        MOVB      ACC,#2                ; [CPU_] |720| 
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$150, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |720| 
        ; call occurs [#_SetSem_Flg] ; [] |720| 
        CMPB      AL,#0                 ; [CPU_] |720| 
        B         $C$L63,EQ             ; [CPU_] |720| 
        ; branchcc occurs ; [] |720| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 724,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |724| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |724| 
        ; call occurs [#_ErrorMessage] ; [] |724| 
        B         $C$L63,UNC            ; [CPU_] |724| 
        ; branch occurs ; [] |724| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 694,column 2,is_stmt,isa 0
        MOVL      ACC,@_ECanaRegs+50    ; [CPU_] |694| 
        MOVB      AH,#0                 ; [CPU_] |694| 
        ANDB      AL,#0xff              ; [CPU_] |694| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 695,column 2,is_stmt,isa 0
        MOVL      XAR4,#100000          ; [CPU_U] |695| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |695| 
        MOVL      XT,ACC                ; [CPU_] 
        MOVB      XAR4,#1               ; [CPU_] |695| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_repeatSetTxOVTime")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_repeatSetTxOVTime   ; [CPU_] |695| 
        ; call occurs [#_repeatSetTxOVTime] ; [] |695| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 696,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+50,XT     ; [CPU_] |696| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 698,column 2,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |698| 
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |698| 
        ; call occurs [#_SetSem_Flg] ; [] |698| 
        CMPB      AL,#0                 ; [CPU_] |698| 
        B         $C$L63,EQ             ; [CPU_] |698| 
        ; branchcc occurs ; [] |698| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 702,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |702| 
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |702| 
        ; call occurs [#_ErrorMessage] ; [] |702| 
        B         $C$L63,UNC            ; [CPU_] |702| 
        ; branch occurs ; [] |702| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 681,column 2,is_stmt,isa 0
        AND       AL,*-SP[24],#0x001f   ; [CPU_] |681| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 682,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+8       ; [CPU_] |682| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 683,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+8,P       ; [CPU_] |683| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 684,column 2,is_stmt,isa 0
        MOVW      DP,#_bTxaOv           ; [CPU_U] 
        MOV       @_bTxaOv,#0           ; [CPU_] |684| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 685,column 2,is_stmt,isa 0
        CMPB      AL,#10                ; [CPU_] |685| 
        B         $C$L63,GEQ            ; [CPU_] |685| 
        ; branchcc occurs ; [] |685| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 686,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |686| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_canTxHandler")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_canTxHandler        ; [CPU_] |686| 
        ; call occurs [#_canTxHandler] ; [] |686| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 761,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 761 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;                                
; 762 |       //----- 重开组中断, 防 本组 中断丢失 --------        
; 763 |   //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /*
;     |  Get Vector Table Address. Mask LSB                   */               
; 764 |   //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get
;     | Byte offset from start of table.                 */                    
; 765 |   //vector >>= 1;                /* 取中断 ID */                /* G
;     | et interrupt source ID.                              */                
; 766 |   //BSP_IntAck((CPU_DATA)vector);              /* PIEACK 写1 清除, �
;     | ��� IER 组中断(1~12),非 PIE 中断 则 直接 返回 */          
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |761| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 768,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 768 | OSIntExit();        /* 中断后任务切换, 任务运行后才有效,
;     |  */                                                                    
;----------------------------------------------------------------------
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |768| 
        ; call occurs [#_OSIntExit] ; [] |768| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 771,column 1,is_stmt,isa 0
        SUBB      SP,#54                ; [CPU_U] 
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
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$140, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$140, DW_AT_TI_end_line(0x303)
	.dwattr $C$DW$140, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$140

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_ECanaINT1_Isr

$C$DW$158	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$158, DW_AT_name("ECanaINT1_Isr")
	.dwattr $C$DW$158, DW_AT_low_pc(_ECanaINT1_Isr)
	.dwattr $C$DW$158, DW_AT_high_pc(0x00)
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_ECanaINT1_Isr")
	.dwattr $C$DW$158, DW_AT_external
	.dwattr $C$DW$158, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$158, DW_AT_TI_begin_line(0x307)
	.dwattr $C$DW$158, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$158, DW_AT_TI_interrupt
	.dwattr $C$DW$158, DW_AT_TI_max_frame_size(-78)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 776,column 1,is_stmt,address _ECanaINT1_Isr,isa 0

	.dwfde $C$DW$CIE, _ECanaINT1_Isr
;----------------------------------------------------------------------
; 775 | interrupt void ECanaINT1_Isr(void)  // Cana 接收 中断 ,  CANA 邮�
;     | � 中断 eCAN-A                                                        
; 777 | CPU_SR_ALLOC();                                                        
; 778 | int boxno;                                                             
; 779 | long data;                                                             
; 780 | //volatile struct ECAN_REGS *pCan;                                     
; 781 | CPU_INT08U err;                                                        
; 782 | volatile struct ECAN_REGS ECanShadow;                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ECanaINT1_Isr                FR SIZE:  76           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 52 Auto, 24 SOE     *
;***************************************************************

_ECanaINT1_Isr:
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
        ADDB      SP,#52                ; [CPU_U] 
	.dwcfi	cfa_offset, -78
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
;* AR1   assigned to _cpu_sr
$C$DW$159	.dwtag  DW_TAG_variable
	.dwattr $C$DW$159, DW_AT_name("cpu_sr")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg6]

;* T     assigned to _boxno
$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("boxno")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_boxno")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg22]

;* PL    assigned to _data
$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("data")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg2]

$C$DW$162	.dwtag  DW_TAG_variable
	.dwattr $C$DW$162, DW_AT_name("ECanShadow")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_breg20 -52]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 785,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 785 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |785| 
        ; call occurs [#_CPU_SR_Save] ; [] |785| 
        MOVZ      AR1,AL                ; [CPU_] |785| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 786,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 786 | OSIntEnter();                                       /* 中断 嵌套 �
;     | �数 */                                                                
;----------------------------------------------------------------------
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |786| 
        ; call occurs [#_OSIntEnter] ; [] |786| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 787,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 787 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |787| 
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |787| 
        ; call occurs [#_CPU_SR_Restore] ; [] |787| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 788,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 788 | BSP_IntEn(BSP_INT_ID_INT9);                                            
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |788| 
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |788| 
        ; call occurs [#_BSP_IntEn] ; [] |788| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 790,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 790 | ECanShadow.CANGIF1.all  = ECanaRegs.CANGIF1.all;                       
; 791 | //pCanBox     = &ECanaMboxes;                                          
; 792 | //bASend = 0;                                                          
; 794 | // MOTOF(邮箱起时),TCOF(时间戳溢出),GMIF (邮箱),AAIF, WDIF (
;     | 写拒绝), WUIF (唤醒)                                              
; 795 | // RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
;----------------------------------------------------------------------
        MOVW      DP,#_ECanaRegs+34     ; [CPU_U] 
        MOVL      ACC,@_ECanaRegs+34    ; [CPU_] |790| 
        MOVL      *-SP[18],ACC          ; [CPU_] |790| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 796,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 796 | if(ECanShadow.CANGIF1.bit.GMIF1)      //  接收 中断                
; 798 |       boxno = ECanShadow.CANGIF1.bit.MIV1;                             
; 799 |       data = (1L<<boxno);                                              
; 800 |       if(boxno <= 15) ECanaRegs.CANTA.all     = data; // 写 1 清除 �
;     | ��送 中断标志                                                     
; 801 |       else            // 接收                                        
; 803 |               canRxHandler(CANA);     // 取数据                     
;----------------------------------------------------------------------
        TBIT      *-SP[18],#15          ; [CPU_] |796| 
        B         $C$L73,TC             ; [CPU_] |796| 
        ; branchcc occurs ; [] |796| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 806,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 806 | else if(ECanShadow.CANGIF1.bit.MTOF1) // 接收超时  , 被 MIL 配到
;     |  INT1 中                                                              
; 808 |       //boxno = ECanShadow.CANGIF1.bit.MIV1;                           
; 809 |       //data = ECanaRegs.CANTOS.all;  //(1L<<boxno);                   
; 810 |       //if(data != (1L<<16))  // box16 超时溢出                    
; 811 |       //ECanaRegs.CANTOS.all = data;          // 写 1 清时间 溢出
;     | 标志                                                                 
; 812 |       data = ECanaRegs.CANTOC.all;                                     
; 813 |       data &= ~(1L<<16);      // 清 bit16                             
; 814 |       ECanaRegs.CANTOC.all = data;    // 清 TOC16, 同时 自动 清�
;     | � TOS16                                                                
; 815 |       err = SetSem_Flg(0x04); //Sem_Flg 0x0004 OSFlagPost( Sem_Flg, (OS
;     | _FLAGS)0x04, OS_FLAG_SET,  &err ); //bit2, CANa MTOF 溢出 触发     
; 816 |       if(err != OS_ERR_NONE)                                           
; 818 |               //const char *ps = Get_OSErrorStr(err);                  
; 819 |               ErrorMessage("\n canA_MT_OV");  // 应急发 送, 无完�
;     | ��性 限止                                                           
; 820 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[17],#1           ; [CPU_] |806| 
        B         $C$L72,TC             ; [CPU_] |806| 
        ; branchcc occurs ; [] |806| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 823,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 823 | else if(ECanShadow.CANGIF1.bit.AAIF1) // 信息中断, 由 GIL 定到 I
;     | NT0 中, 到此 有错误                                              
; 825 |       //boxno = ECanShadow.CANGIF1.bit.MIV1;                           
; 826 |       //data = (1L<<boxno);                                            
; 827 |       data = ECanaRegs.CANAA.all;                                      
; 828 |       ECanaRegs.CANAA.all = data;     //  写 1 清除 传送中断 标
;     | 志                                                                    
;----------------------------------------------------------------------
        TBIT      *-SP[18],#14          ; [CPU_] |823| 
        B         $C$L71,TC             ; [CPU_] |823| 
        ; branchcc occurs ; [] |823| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 830,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 830 | else if(ECanShadow.CANGIF1.bit.RMLIF1)        // 丢失数据 , 由 GIL
;     |  定到 INT0 中, 到此 有错误                                     
; 832 |       //boxno = ECanShadow.CANGIF1.bit.MIV1;                           
; 833 |       //data = (1L<<boxno);                                            
; 834 |       data = ECanaRegs.CANRMP.all;                                     
; 835 |       ECanaRegs.CANRMP.all = data;    // 写 1 清 除  RMLIF          
; 836 |       ECanaRegs.CANGIF1.all = (1L<<11);       // 清  bit11            
; 838 | else  // 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写�
;     | �绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式)
;     | ,WLIF (8警告级别)                                                  
; 839 | {      //程序 到 此 出 错 , 因为配置到 canINT0 中          
; 840 |       // TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除    
;----------------------------------------------------------------------
        TBIT      *-SP[18],#11          ; [CPU_] |830| 
        B         $C$L70,TC             ; [CPU_] |830| 
        ; branchcc occurs ; [] |830| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 841,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 841 | data = 0;                                                              
;----------------------------------------------------------------------
        MOV       P,#0                  ; [CPU_] |841| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 842,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 842 | if(ECanShadow.CANGIF1.bit.TCOF1)        {       data |= (1L<<16);} //
;     | TCOF 写 1 清 0 ,计时器最高位溢出                             
;----------------------------------------------------------------------
        TBIT      *-SP[17],#0           ; [CPU_] |842| 
        B         $C$L64,NTC            ; [CPU_] |842| 
        ; branchcc occurs ; [] |842| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 842,column 37,is_stmt,isa 0
        OR        PH,#1                 ; [CPU_] |842| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 843,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 843 | if(ECanShadow.CANGIF1.bit.WDIF1)        {       data |= (1L<<13);}
;     |  // WDIF 写 1 清 0 , 拒绝 写                                      
;----------------------------------------------------------------------
        TBIT      *-SP[18],#13          ; [CPU_] |843| 
        B         $C$L65,NTC            ; [CPU_] |843| 
        ; branchcc occurs ; [] |843| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 843,column 37,is_stmt,isa 0
        OR        PL,#8192              ; [CPU_] |843| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 844,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 844 | if(ECanShadow.CANGIF1.bit.WUIF1)        {       data |= (1L<<12);}
;     |  // WUIF 写 1 清 0 , 唤醒                                          
;----------------------------------------------------------------------
        TBIT      *-SP[18],#12          ; [CPU_] |844| 
        B         $C$L66,NTC            ; [CPU_] |844| 
        ; branchcc occurs ; [] |844| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 844,column 37,is_stmt,isa 0
        OR        PL,#4096              ; [CPU_] |844| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 845,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 845 | if(ECanShadow.CANGIF1.bit.BOIF1)        {       data |= (1L<<10);}
;     |  // BOIF 写 1 清 0 ,    总线关闭 中断 CCE=1                    
;----------------------------------------------------------------------
        TBIT      *-SP[18],#10          ; [CPU_] |845| 
        B         $C$L67,NTC            ; [CPU_] |845| 
        ; branchcc occurs ; [] |845| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 845,column 37,is_stmt,isa 0
        OR        PL,#1024              ; [CPU_] |845| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 846,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 846 | if(ECanShadow.CANGIF1.bit.EPIF1)        {       data |= (1L<<9);}
;     |  // EPIF 写 1 清 0 , 错误被动模式                              
;----------------------------------------------------------------------
        TBIT      *-SP[18],#9           ; [CPU_] |846| 
        B         $C$L68,NTC            ; [CPU_] |846| 
        ; branchcc occurs ; [] |846| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 846,column 37,is_stmt,isa 0
        OR        PL,#512               ; [CPU_] |846| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 847,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 847 | if(ECanShadow.CANGIF1.bit.WLIF1)        {       data |= (1L<<8);}
;     |  // WLIF 写 1 清 0 , 警告                                          
;----------------------------------------------------------------------
        TBIT      *-SP[18],#8           ; [CPU_] |847| 
        B         $C$L69,NTC            ; [CPU_] |847| 
        ; branchcc occurs ; [] |847| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 847,column 37,is_stmt,isa 0
        OR        PL,#256               ; [CPU_] |847| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 848,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 848 | ECanaRegs.CANGIF0.all = data;           // 写 1 清除                
; 852 | // To receive more interrupts from this PIE group, acknowledge this int
;     | errupt                                                                 
;----------------------------------------------------------------------
        MOVL      @_ECanaRegs+30,P      ; [CPU_] |848| 
        B         $C$L75,UNC            ; [CPU_] |848| 
        ; branch occurs ; [] |848| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 834,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+12      ; [CPU_] |834| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 835,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+12,P      ; [CPU_] |835| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 836,column 2,is_stmt,isa 0
        MOVL      XAR4,#2048            ; [CPU_U] |836| 
        MOVL      @_ECanaRegs+34,XAR4   ; [CPU_] |836| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 837,column 3,is_stmt,isa 0
        B         $C$L75,UNC            ; [CPU_] |837| 
        ; branch occurs ; [] |837| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 827,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+10      ; [CPU_] |827| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 828,column 2,is_stmt,isa 0
        MOVL      @_ECanaRegs+10,P      ; [CPU_] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 829,column 3,is_stmt,isa 0
        B         $C$L75,UNC            ; [CPU_] |829| 
        ; branch occurs ; [] |829| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 812,column 2,is_stmt,isa 0
        MOVL      P,@_ECanaRegs+48      ; [CPU_] |812| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 814,column 2,is_stmt,isa 0
        AND       PH,#65534             ; [CPU_] |814| 
        MOVL      @_ECanaRegs+48,P      ; [CPU_] |814| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 815,column 2,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |815| 
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$167, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |815| 
        ; call occurs [#_SetSem_Flg] ; [] |815| 
        CMPB      AL,#0                 ; [CPU_] |815| 
        B         $C$L75,EQ             ; [CPU_] |815| 
        ; branchcc occurs ; [] |815| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 819,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |819| 
$C$DW$168	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$168, DW_AT_low_pc(0x00)
	.dwattr $C$DW$168, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$168, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |819| 
        ; call occurs [#_ErrorMessage] ; [] |819| 
        B         $C$L75,UNC            ; [CPU_] |819| 
        ; branch occurs ; [] |819| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 798,column 2,is_stmt,isa 0
        AND       AL,*-SP[18],#0x001f   ; [CPU_] |798| 
        MOV       T,AL                  ; [CPU_] |798| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 799,column 2,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |799| 
        LSLL      ACC,T                 ; [CPU_] |799| 
        MOVL      P,ACC                 ; [CPU_] |799| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 800,column 2,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#16                ; [CPU_] |800| 
        B         $C$L74,LT             ; [CPU_] |800| 
        ; branchcc occurs ; [] |800| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 803,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |803| 
$C$DW$169	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$169, DW_AT_low_pc(0x00)
	.dwattr $C$DW$169, DW_AT_name("_canRxHandler")
	.dwattr $C$DW$169, DW_AT_TI_call

        LCR       #_canRxHandler        ; [CPU_] |803| 
        ; call occurs [#_canRxHandler] ; [] |803| 
        B         $C$L75,UNC            ; [CPU_] |803| 
        ; branch occurs ; [] |803| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 800,column 18,is_stmt,isa 0
        MOVL      @_ECanaRegs+8,P       ; [CPU_] |800| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 853,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 853 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;                                
; 854 |       //----- 重开组中断, 防 本组 中断丢失 --------        
; 855 |   //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /*
;     |  Get Vector Table Address. Mask LSB                   */               
; 856 |   //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get
;     | Byte offset from start of table.                 */                    
; 857 |   //vector >>= 1;                /* 取中断 ID */                /* G
;     | et interrupt source ID.                              */                
; 858 |   //BSP_IntAck((CPU_DATA)vector);              /* PIEACK 写1 清除, �
;     | ��启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */          
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 860,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 860 | OSIntExit();        /* 中断后任务切换, 任务运行后才有效,
;     |  */                                                                    
;----------------------------------------------------------------------
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |860| 
        ; call occurs [#_OSIntExit] ; [] |860| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 862,column 1,is_stmt,isa 0
        SUBB      SP,#52                ; [CPU_U] 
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
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$158, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$158, DW_AT_TI_end_line(0x35e)
	.dwattr $C$DW$158, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$158

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_ECanbINT0_Isr

$C$DW$172	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$172, DW_AT_name("ECanbINT0_Isr")
	.dwattr $C$DW$172, DW_AT_low_pc(_ECanbINT0_Isr)
	.dwattr $C$DW$172, DW_AT_high_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_ECanbINT0_Isr")
	.dwattr $C$DW$172, DW_AT_external
	.dwattr $C$DW$172, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$172, DW_AT_TI_begin_line(0x361)
	.dwattr $C$DW$172, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$172, DW_AT_TI_interrupt
	.dwattr $C$DW$172, DW_AT_TI_max_frame_size(-80)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 866,column 1,is_stmt,address _ECanbINT0_Isr,isa 0

	.dwfde $C$DW$CIE, _ECanbINT0_Isr
;----------------------------------------------------------------------
; 865 | interrupt void ECanbINT0_Isr(void)  // eCAN-B 发送+ 系统 中断 , �
;     | ��错专用                                                            
; 867 | CPU_SR_ALLOC();                                                        
; 868 | int boxno;                                                             
; 869 | long data;                                                             
; 870 | //volatile struct ECAN_REGS *pCan;                                     
; 871 | //volatile struct ECAN_REGS CanRegShadow;                              
; 872 | CPU_INT08U err;                                                        
; 873 | struct ECAN_REGS ECanShadow;                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ECanbINT0_Isr                FR SIZE:  78           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 52 Auto, 24 SOE     *
;***************************************************************

_ECanbINT0_Isr:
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
        ADDB      SP,#54                ; [CPU_U] 
	.dwcfi	cfa_offset, -80
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
;* AR1   assigned to _cpu_sr
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("cpu_sr")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _boxno
$C$DW$174	.dwtag  DW_TAG_variable
	.dwattr $C$DW$174, DW_AT_name("boxno")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_boxno")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg0]

;* PL    assigned to _data
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("data")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg2]

$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("ECanShadow")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_breg20 -54]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 880,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 880 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |880| 
        ; call occurs [#_CPU_SR_Save] ; [] |880| 
        MOVZ      AR1,AL                ; [CPU_] |880| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 881,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 881 | OSIntEnter();                                       /* 中断 嵌套 �
;     | �数 */                                                                
;----------------------------------------------------------------------
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |881| 
        ; call occurs [#_OSIntEnter] ; [] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 882,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 882 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |882| 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |882| 
        ; call occurs [#_CPU_SR_Restore] ; [] |882| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 883,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 883 | BSP_IntEn(BSP_INT_ID_INT9);                                            
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |883| 
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |883| 
        ; call occurs [#_BSP_IntEn] ; [] |883| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 885,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 885 | ECanShadow.CANGIF0.all = ECanbRegs.CANGIF0.all;                        
; 886 | //bBSend = 0;                                                          
; 887 | // MOTOF(邮箱起时),TCOF(时间戳 计时器 溢出),GMIF (邮箱),A
;     | AIF, WDIF (写拒绝), WUIF (唤醒)                                   
; 888 | // RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbRegs+30     ; [CPU_U] 
        MOVL      ACC,@_ECanbRegs+30    ; [CPU_] |885| 
        MOVL      *-SP[24],ACC          ; [CPU_] |885| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 889,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 889 | if(ECanShadow.CANGIF0.bit.GMIF0)      //  发送 中断 , 在此 则出
;     | 错 ,除 GMIF 外 , 其它全是 全局中断                          
; 891 |       boxno = ECanShadow.CANGIF0.bit.MIV0;                             
; 892 |       data = ECanbRegs.CANTA.all;     // 取已发送标志            
; 893 |       ECanbRegs.CANTA.all = data;     // 清除 , 为下一次发送准
;     | 备                                                                    
; 894 |       bTxbOv = 0;     // 超时清 0                                   
; 895 |       if(boxno <= 9)  // 0~9 普通 发送                             
; 896 |               canTxHandler(CANb); // 只使用 0~9 mailbox             
; 897 |       else    //10~15 其它专用 发送, 未使用 , 将来扩展用 
; 899 |               #warn "10~15 其它 发送, 未使用"                   
;----------------------------------------------------------------------
        TBIT      *-SP[24],#15          ; [CPU_] |889| 
        B         $C$L86,TC             ; [CPU_] |889| 
        ; branchcc occurs ; [] |889| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 902,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 902 | else if(ECanShadow.CANGIF0.bit.MTOF0) // 发送 超时                 
; 904 |       data = ECanbRegs.CANTOS.all;                                     
; 905 |       repeatSetTxOVTime(CANb,data,100000L);  //重设发送超时值 ,
;     | 0.1s 后报警                                                         
; 907 |       ECanbRegs.CANTOS.all = data;    // 写 1 清除 超时 标志    
; 908 |       err = SetSem_Flg(0x80 );        //Sem_Flg 0x0080 OSFlagPost( Sem_
;     | Flg, (OS_FLAGS)0x80, OS_FLAG_SET,  &err ); //bit3,  发送超时       
; 909 |       if(err != OS_ERR_NONE)                                           
; 911 |               //const char *ps = Get_OSErrorStr(err);                  
; 912 |               ErrorMessage("\n canB_TX_OV ");  // 应急发 送, 无完
;     | 整性 限止                                                          
; 913 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[23],#1           ; [CPU_] |902| 
        B         $C$L85,TC             ; [CPU_] |902| 
        ; branchcc occurs ; [] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 917,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 917 | else if(ECanShadow.CANGIF0.bit.TCOF0) // 计时溢出  TCOF 写 1 清 0
;     |  ,计时器最高位溢出                                             
; 919 |       //  计时器 MSB 清 0 , 需 整理 alarm 的计时             
; 920 |       EALLOW;  // 计数器 清 0 ,  60ms 超时                       
; 921 |       ECanShadow.CANMC.all = ECanbRegs.CANMC.all;                      
; 922 |       ECanShadow.CANMC.bit.TCC = 1;   // msb 清 0                     
; 923 |       ECanbRegs.CANMC.all = ECanShadow.CANMC.all;                      
; 924 |       EDIS;                                                            
; 925 |       ECanbRegs.CANGIF0.all = (1L<<16); // 清除 TCOF                 
; 926 |       //------ 处理 发送 超时 时间 ----------                  
; 927 |       data = ECanbRegs.CANTRS.all;                                     
; 928 |       repeatSetTxOVTime(CANb,data,0x80000000L);  // 清除最高位    
; 930 |       //------------------------------------------------               
; 931 |       err = SetSem_Flg(0x20); //Sem_Flg 0x0020 OSFlagPost( Sem_Flg, (OS
;     | _FLAGS)0x20, OS_FLAG_SET,  &err ); //bit5, CANb TC 溢出 触发       
; 932 |       if(err != OS_ERR_NONE)                                           
; 934 |               //const char *ps = Get_OSErrorStr(err);                  
; 935 |               ErrorMessage("\n canB_TC_OV");  // 应急发 送, 无完�
;     | ��性 限止                                                           
; 936 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[23],#0           ; [CPU_] |917| 
        B         $C$L84,TC             ; [CPU_] |917| 
        ; branchcc occurs ; [] |917| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 939,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 939 | else if(ECanShadow.CANGIF0.bit.AAIF0) // 信息传输被中断, GIL 定
;     | , Abort-acknowledge interrupt                                          
; 941 |       //boxno = ECanShadow.CANGIF0.bit.MIV0;                           
; 942 |       //data = (1L<<boxno);                                            
; 943 |       data = ECanbRegs.CANAA.all;                                      
; 944 |       ECanbRegs.CANAA.all = data;                     //  写 1 清除
;     | 传送中断 标志                                                    
;----------------------------------------------------------------------
        TBIT      *-SP[24],#14          ; [CPU_] |939| 
        B         $C$L83,TC             ; [CPU_] |939| 
        ; branchcc occurs ; [] |939| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 946,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 946 | else if(ECanShadow.CANGIF0.bit.RMLIF0)        // 丢失数据 , GIL 定
;     | , Receive-message-lost                                                 
; 948 |       //boxno = ECanShadow.CANGIF0.bit.MIV0;                           
; 949 |       //data = (1L<<boxno);                                            
; 950 |       data = ECanbRegs.CANRMP.all;                                     
; 951 |       ECanbRegs.CANRMP.all = data;    // 写 1 清 除  RMLIF          
; 952 |       ECanbRegs.CANGIF0.all = (1L<<11);       // 清  (bit11)          
; 954 | else  // 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写�
;     | �绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式)
;     | ,WLIF (8警告级别)                                                  
;----------------------------------------------------------------------
        TBIT      *-SP[24],#11          ; [CPU_] |946| 
        B         $C$L82,TC             ; [CPU_] |946| 
        ; branchcc occurs ; [] |946| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 956,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 956 | data = 0L;                                                             
;----------------------------------------------------------------------
        MOV       P,#0                  ; [CPU_] |956| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 957,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 957 | if(ECanShadow.CANGIF0.bit.TCOF0)        {       data |= (1L<<16);} // �
;     | ��时器最高位溢出                                                
;----------------------------------------------------------------------
        TBIT      *-SP[23],#0           ; [CPU_] |957| 
        B         $C$L76,NTC            ; [CPU_] |957| 
        ; branchcc occurs ; [] |957| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 957,column 37,is_stmt,isa 0
        OR        PH,#1                 ; [CPU_] |957| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 958,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 958 | if(ECanShadow.CANGIF0.bit.WDIF0)        {       data |= (1L<<13);}
;     |  // 拒绝 写                                                         
;----------------------------------------------------------------------
        TBIT      *-SP[24],#13          ; [CPU_] |958| 
        B         $C$L77,NTC            ; [CPU_] |958| 
        ; branchcc occurs ; [] |958| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 958,column 37,is_stmt,isa 0
        OR        PL,#8192              ; [CPU_] |958| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 959,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 959 | if(ECanShadow.CANGIF0.bit.WUIF0)        {       data |= (1L<<12);}
;     |  // 唤醒                                                             
;----------------------------------------------------------------------
        TBIT      *-SP[24],#12          ; [CPU_] |959| 
        B         $C$L78,NTC            ; [CPU_] |959| 
        ; branchcc occurs ; [] |959| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 959,column 37,is_stmt,isa 0
        OR        PL,#4096              ; [CPU_] |959| 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 960,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 960 | if(ECanShadow.CANGIF0.bit.BOIF0)        {       data |= (1L<<10);}
;     |  // 总线关闭                                                       
;----------------------------------------------------------------------
        TBIT      *-SP[24],#10          ; [CPU_] |960| 
        B         $C$L79,NTC            ; [CPU_] |960| 
        ; branchcc occurs ; [] |960| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 960,column 37,is_stmt,isa 0
        OR        PL,#1024              ; [CPU_] |960| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 961,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 961 | if(ECanShadow.CANGIF0.bit.EPIF0)        {       data |= (1L<<9);}
;     |  // 错误被动模式                                                 
;----------------------------------------------------------------------
        TBIT      *-SP[24],#9           ; [CPU_] |961| 
        B         $C$L80,NTC            ; [CPU_] |961| 
        ; branchcc occurs ; [] |961| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 961,column 37,is_stmt,isa 0
        OR        PL,#512               ; [CPU_] |961| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 962,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 962 | if(ECanShadow.CANGIF0.bit.WLIF0)        {       data |= (1L<<8);}
;     |  // 警告                                                             
;----------------------------------------------------------------------
        TBIT      *-SP[24],#8           ; [CPU_] |962| 
        B         $C$L81,NTC            ; [CPU_] |962| 
        ; branchcc occurs ; [] |962| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 962,column 37,is_stmt,isa 0
        OR        PL,#256               ; [CPU_] |962| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 963,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 963 | ECanbRegs.CANGIF0.all = data;           // 写 1 清除                
; 966 | // To receive more interrupts from this PIE group, acknowledge this int
;     | errupt                                                                 
;----------------------------------------------------------------------
        MOVL      @_ECanbRegs+30,P      ; [CPU_] |963| 
        B         $C$L87,UNC            ; [CPU_] |963| 
        ; branch occurs ; [] |963| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 950,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+12      ; [CPU_] |950| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 951,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+12,P      ; [CPU_] |951| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 952,column 2,is_stmt,isa 0
        MOVL      XAR4,#2048            ; [CPU_U] |952| 
        MOVL      @_ECanbRegs+30,XAR4   ; [CPU_] |952| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 953,column 3,is_stmt,isa 0
        B         $C$L87,UNC            ; [CPU_] |953| 
        ; branch occurs ; [] |953| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 943,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+10      ; [CPU_] |943| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 944,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+10,P      ; [CPU_] |944| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 945,column 3,is_stmt,isa 0
        B         $C$L87,UNC            ; [CPU_] |945| 
        ; branch occurs ; [] |945| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 920,column 2,is_stmt,isa 0
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 921,column 2,is_stmt,isa 0
        MOVL      ACC,@_ECanbRegs+20    ; [CPU_] |921| 
        MOVL      *-SP[34],ACC          ; [CPU_] |921| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 922,column 2,is_stmt,isa 0
        OR        *-SP[34],#0x4000      ; [CPU_] |922| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 923,column 2,is_stmt,isa 0
        MOVL      ACC,*-SP[34]          ; [CPU_] |923| 
        MOVL      @_ECanbRegs+20,ACC    ; [CPU_] |923| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 924,column 2,is_stmt,isa 0
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 925,column 4,is_stmt,isa 0
        MOVL      XAR4,#65536           ; [CPU_U] |925| 
        MOVL      @_ECanbRegs+30,XAR4   ; [CPU_] |925| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 927,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+4       ; [CPU_] |927| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 928,column 2,is_stmt,isa 0
        MOV       AL,#0                 ; [CPU_] |928| 
        MOV       AH,#32768             ; [CPU_] |928| 
        SPM       #0                    ; [CPU_] 
        MOVL      *-SP[2],ACC           ; [CPU_] |928| 
        MOVB      XAR4,#0               ; [CPU_] |928| 
        MOVL      ACC,P                 ; [CPU_] |928| 
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_name("_repeatSetTxOVTime")
	.dwattr $C$DW$181, DW_AT_TI_call

        LCR       #_repeatSetTxOVTime   ; [CPU_] |928| 
        ; call occurs [#_repeatSetTxOVTime] ; [] |928| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 931,column 2,is_stmt,isa 0
        MOVB      ACC,#32               ; [CPU_] |931| 
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$182, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |931| 
        ; call occurs [#_SetSem_Flg] ; [] |931| 
        CMPB      AL,#0                 ; [CPU_] |931| 
        B         $C$L87,EQ             ; [CPU_] |931| 
        ; branchcc occurs ; [] |931| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 935,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL6         ; [CPU_U] |935| 
$C$DW$183	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$183, DW_AT_low_pc(0x00)
	.dwattr $C$DW$183, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$183, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |935| 
        ; call occurs [#_ErrorMessage] ; [] |935| 
        B         $C$L87,UNC            ; [CPU_] |935| 
        ; branch occurs ; [] |935| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 904,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+50      ; [CPU_] |904| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 905,column 2,is_stmt,isa 0
        MOVL      XAR4,#100000          ; [CPU_U] |905| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |905| 
        MOVL      XT,P                  ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] 
        MOVB      XAR4,#0               ; [CPU_] |905| 
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_repeatSetTxOVTime")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_repeatSetTxOVTime   ; [CPU_] |905| 
        ; call occurs [#_repeatSetTxOVTime] ; [] |905| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 907,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+50,XT     ; [CPU_] |907| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 908,column 2,is_stmt,isa 0
        MOVB      ACC,#128              ; [CPU_] |908| 
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |908| 
        ; call occurs [#_SetSem_Flg] ; [] |908| 
        CMPB      AL,#0                 ; [CPU_] |908| 
        B         $C$L87,EQ             ; [CPU_] |908| 
        ; branchcc occurs ; [] |908| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 912,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL7         ; [CPU_U] |912| 
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |912| 
        ; call occurs [#_ErrorMessage] ; [] |912| 
        B         $C$L87,UNC            ; [CPU_] |912| 
        ; branch occurs ; [] |912| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 891,column 2,is_stmt,isa 0
        AND       AL,*-SP[24],#0x001f   ; [CPU_] |891| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 892,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+8       ; [CPU_] |892| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 893,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+8,P       ; [CPU_] |893| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 894,column 2,is_stmt,isa 0
        MOVW      DP,#_bTxbOv           ; [CPU_U] 
        MOV       @_bTxbOv,#0           ; [CPU_] |894| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 895,column 2,is_stmt,isa 0
        CMPB      AL,#10                ; [CPU_] |895| 
        B         $C$L87,GEQ            ; [CPU_] |895| 
        ; branchcc occurs ; [] |895| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 896,column 3,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |896| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_canTxHandler")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_canTxHandler        ; [CPU_] |896| 
        ; call occurs [#_canTxHandler] ; [] |896| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 967,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 967 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;                                
; 968 |       //----- 重开组中断, 防 本组 中断丢失 --------        
; 969 |   //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /*
;     |  Get Vector Table Address. Mask LSB                   */               
; 970 |   //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get
;     | Byte offset from start of table.                 */                    
; 971 |   //vector >>= 1;                /* 取中断 ID */                /* G
;     | et interrupt source ID.                              */                
; 972 |   //BSP_IntAck((CPU_DATA)vector);              /* PIEACK 写1 清除, �
;     | ��启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */          
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |967| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 974,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 974 | OSIntExit();        /* 中断后任务切换, 任务运行后才有效,
;     |  */                                                                    
;----------------------------------------------------------------------
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |974| 
        ; call occurs [#_OSIntExit] ; [] |974| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 976,column 1,is_stmt,isa 0
        SUBB      SP,#54                ; [CPU_U] 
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
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$172, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$172, DW_AT_TI_end_line(0x3d0)
	.dwattr $C$DW$172, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$172

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_ECanbINT1_Isr

$C$DW$190	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$190, DW_AT_name("ECanbINT1_Isr")
	.dwattr $C$DW$190, DW_AT_low_pc(_ECanbINT1_Isr)
	.dwattr $C$DW$190, DW_AT_high_pc(0x00)
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_ECanbINT1_Isr")
	.dwattr $C$DW$190, DW_AT_external
	.dwattr $C$DW$190, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$190, DW_AT_TI_begin_line(0x3d3)
	.dwattr $C$DW$190, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$190, DW_AT_TI_interrupt
	.dwattr $C$DW$190, DW_AT_TI_max_frame_size(-78)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 980,column 1,is_stmt,address _ECanbINT1_Isr,isa 0

	.dwfde $C$DW$CIE, _ECanbINT1_Isr
;----------------------------------------------------------------------
; 979 | interrupt void ECanbINT1_Isr(void)  // Canb 接收 中断 , eCAN-B 邮�
;     | ��中 断                                                              
; 981 | CPU_SR_ALLOC();                                                        
; 982 | int boxno;                                                             
; 983 | long data;                                                             
; 984 | CPU_INT08U err;                                                        
; 985 | struct ECAN_REGS ECanShadow;                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ECanbINT1_Isr                FR SIZE:  76           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 52 Auto, 24 SOE     *
;***************************************************************

_ECanbINT1_Isr:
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
        ADDB      SP,#52                ; [CPU_U] 
	.dwcfi	cfa_offset, -78
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
;* AR1   assigned to _cpu_sr
$C$DW$191	.dwtag  DW_TAG_variable
	.dwattr $C$DW$191, DW_AT_name("cpu_sr")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg6]

;* T     assigned to _boxno
$C$DW$192	.dwtag  DW_TAG_variable
	.dwattr $C$DW$192, DW_AT_name("boxno")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_boxno")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg22]

;* PL    assigned to _data
$C$DW$193	.dwtag  DW_TAG_variable
	.dwattr $C$DW$193, DW_AT_name("data")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg2]

$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("ECanShadow")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_breg20 -52]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 989,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 989 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |989| 
        ; call occurs [#_CPU_SR_Save] ; [] |989| 
        MOVZ      AR1,AL                ; [CPU_] |989| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 990,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 990 | OSIntEnter();                                       /* 中断 短� �
;     | �数 */                                                                
;----------------------------------------------------------------------
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$196, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |990| 
        ; call occurs [#_OSIntEnter] ; [] |990| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 991,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 991 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |991| 
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$197, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |991| 
        ; call occurs [#_CPU_SR_Restore] ; [] |991| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 992,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 992 | BSP_IntEn(BSP_INT_ID_INT9);                                            
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |992| 
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$198, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |992| 
        ; call occurs [#_BSP_IntEn] ; [] |992| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 994,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 994 | ECanShadow.CANGIF1.all = ECanbRegs.CANGIF1.all;                        
; 997 | //bBSend = 0;                                                          
; 998 | // MOTOF(邮箱起时),TCOF(时间戳溢出),GMIF (邮箱),AAIF, WDIF (
;     | 写拒绝), WUIF (唤醒)                                              
; 999 | // RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbRegs+34     ; [CPU_U] 
        MOVL      ACC,@_ECanbRegs+34    ; [CPU_] |994| 
        MOVL      *-SP[18],ACC          ; [CPU_] |994| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1000,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1000 | if(ECanShadow.CANGIF1.bit.GMIF1)      // 邮箱 接收 中断          
; 1002 |       boxno = ECanShadow.CANGIF1.bit.MIV1;                             
; 1003 |       data = (1L<<boxno);                                              
; 1004 |       if(boxno <= 15) ECanbRegs.CANTA.all     = data; // 写 1 清除 �
;     | ��送 中断标志                                                     
; 1005 |       else            // 接收                                        
; 1007 |               canRxHandler(CANB);     // 取数据                     
;----------------------------------------------------------------------
        TBIT      *-SP[18],#15          ; [CPU_] |1000| 
        B         $C$L97,TC             ; [CPU_] |1000| 
        ; branchcc occurs ; [] |1000| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1010,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1010 | else if(ECanShadow.CANGIF1.bit.MTOF1) // 接收 超时 , 被 MIL 配到
;     |  INT1 中                                                              
; 1012 |       data = ECanbRegs.CANTOC.all;                                     
; 1013 |       data &= ~(1L<<16);      // 清 bit16                             
; 1014 |       ECanbRegs.CANTOC.all = data;    // 清 TOC16, 同时 会 自动 �
;     | ��除 TOS16                                                            
; 1015 |       err = SetSem_Flg(0x40); //Sem_Flg 0x0040 OSFlagPost( Sem_Flg, (OS
;     | _FLAGS)0x40, OS_FLAG_SET,  &err ); //bit6, CANb MTOF 溢出 触发     
; 1016 |       if(err != OS_ERR_NONE)                                           
; 1018 |               //const char *ps = Get_OSErrorStr(err);                  
; 1019 |               ErrorMessage("\n canB_MT_OV ");  // 应急发 送, 无完
;     | 整性 限止                                                          
; 1020 |               //ErrorMessage(ps);  // 应急发 送, 无完整性 限�
;     | �                                                                      
;----------------------------------------------------------------------
        TBIT      *-SP[17],#1           ; [CPU_] |1010| 
        B         $C$L96,TC             ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1023,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1023 | else if(ECanShadow.CANGIF1.bit.AAIF1) // 中止确认 ,不会在此出�
;     | ��, 因为 由 GIL 定到 INT0                                         
; 1025 |       //boxno = ECanShadow.CANGIF1.bit.MIV1;                           
; 1026 |       //data = (1L<<boxno);                                            
; 1027 |       data = ECanbRegs.CANAA.all;                                      
; 1028 |       ECanbRegs.CANAA.all = data;     //  写 1 清除 中止 中断 �
;     | �志                                                                   
;----------------------------------------------------------------------
        TBIT      *-SP[18],#14          ; [CPU_] |1023| 
        B         $C$L95,TC             ; [CPU_] |1023| 
        ; branchcc occurs ; [] |1023| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1030,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1030 | else if(ECanShadow.CANGIF1.bit.RMLIF1)        // 丢失数据 ,不会�
;     | �此出现, 因为 由 GIL 定到 INT0                                 
; 1032 |       //boxno = ECanShadow.CANGIF1.bit.MIV1;                           
; 1033 |       //data = (1L<<boxno);                                            
; 1034 |       data = ECanbRegs.CANRMP.all;                                     
; 1035 |       ECanbRegs.CANRMP.all = data;    // 写 1 清 除  RMLIF          
; 1036 |       ECanbRegs.CANGIF1.all = (1L<<11);       // 清  (bit11) // 清   
; 1038 | else  // 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写�
;     | �绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被模式),WL
;     | IF (8警告级别)                                                     
; 1039 | {      //程序 到 此 出 错 , 因为配置到 canINT0 中          
; 1040 |       // TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除    
;----------------------------------------------------------------------
        TBIT      *-SP[18],#11          ; [CPU_] |1030| 
        B         $C$L94,TC             ; [CPU_] |1030| 
        ; branchcc occurs ; [] |1030| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1041,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1041 | data = 0;                                                              
;----------------------------------------------------------------------
        MOV       P,#0                  ; [CPU_] |1041| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1042,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1042 | if(ECanShadow.CANGIF1.bit.TCOF1)        {       data |= (1L<<16);} //
;     | TCOF 写 1 清 0 ,计时器最高位溢出                             
;----------------------------------------------------------------------
        TBIT      *-SP[17],#0           ; [CPU_] |1042| 
        B         $C$L88,NTC            ; [CPU_] |1042| 
        ; branchcc occurs ; [] |1042| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1042,column 37,is_stmt,isa 0
        OR        PH,#1                 ; [CPU_] |1042| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1043,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1043 | if(ECanShadow.CANGIF1.bit.WDIF1)        {       data |= (1L<<13);}
;     |  // WDIF 写 1 清 0 , 拒绝 写                                      
;----------------------------------------------------------------------
        TBIT      *-SP[18],#13          ; [CPU_] |1043| 
        B         $C$L89,NTC            ; [CPU_] |1043| 
        ; branchcc occurs ; [] |1043| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1043,column 37,is_stmt,isa 0
        OR        PL,#8192              ; [CPU_] |1043| 
$C$L89:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1044,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1044 | if(ECanShadow.CANGIF1.bit.WUIF1)        {       data |= (1L<<12);}
;     |  // WUIF 写 1 清 0 , 唤醒                                          
;----------------------------------------------------------------------
        TBIT      *-SP[18],#12          ; [CPU_] |1044| 
        B         $C$L90,NTC            ; [CPU_] |1044| 
        ; branchcc occurs ; [] |1044| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1044,column 37,is_stmt,isa 0
        OR        PL,#4096              ; [CPU_] |1044| 
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1045,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1045 | if(ECanShadow.CANGIF1.bit.BOIF1)        {       data |= (1L<<10);}
;     |  // BOIF 写 1 清 0 ,    总线关闭 中断 CCE=1                    
;----------------------------------------------------------------------
        TBIT      *-SP[18],#10          ; [CPU_] |1045| 
        B         $C$L91,NTC            ; [CPU_] |1045| 
        ; branchcc occurs ; [] |1045| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1045,column 37,is_stmt,isa 0
        OR        PL,#1024              ; [CPU_] |1045| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1046,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1046 | if(ECanShadow.CANGIF1.bit.EPIF1)        {       data |= (1L<<9);}
;     |  // EPIF 写 1 清 0 , 错误被动模式                              
;----------------------------------------------------------------------
        TBIT      *-SP[18],#9           ; [CPU_] |1046| 
        B         $C$L92,NTC            ; [CPU_] |1046| 
        ; branchcc occurs ; [] |1046| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1046,column 37,is_stmt,isa 0
        OR        PL,#512               ; [CPU_] |1046| 
$C$L92:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1047,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1047 | if(ECanShadow.CANGIF1.bit.WLIF1)        {       data |= (1L<<8);}
;     |  // WLIF 写 1 清 0 , 警告                                          
;----------------------------------------------------------------------
        TBIT      *-SP[18],#8           ; [CPU_] |1047| 
        B         $C$L93,NTC            ; [CPU_] |1047| 
        ; branchcc occurs ; [] |1047| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1047,column 37,is_stmt,isa 0
        OR        PL,#256               ; [CPU_] |1047| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1048,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1048 | ECanbRegs.CANGIF1.all = data;           // 写 1 清除                
; 1051 | // To receive more interrupts from this PIE group, acknowledge this int
;     | errupt                                                                 
;----------------------------------------------------------------------
        MOVL      @_ECanbRegs+34,P      ; [CPU_] |1048| 
        B         $C$L99,UNC            ; [CPU_] |1048| 
        ; branch occurs ; [] |1048| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1034,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+12      ; [CPU_] |1034| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1035,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+12,P      ; [CPU_] |1035| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1036,column 2,is_stmt,isa 0
        MOVL      XAR4,#2048            ; [CPU_U] |1036| 
        MOVL      @_ECanbRegs+34,XAR4   ; [CPU_] |1036| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1037,column 3,is_stmt,isa 0
        B         $C$L99,UNC            ; [CPU_] |1037| 
        ; branch occurs ; [] |1037| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1027,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+10      ; [CPU_] |1027| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1028,column 2,is_stmt,isa 0
        MOVL      @_ECanbRegs+10,P      ; [CPU_] |1028| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1029,column 3,is_stmt,isa 0
        B         $C$L99,UNC            ; [CPU_] |1029| 
        ; branch occurs ; [] |1029| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1012,column 2,is_stmt,isa 0
        MOVL      P,@_ECanbRegs+48      ; [CPU_] |1012| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1014,column 2,is_stmt,isa 0
        AND       PH,#65534             ; [CPU_] |1014| 
        MOVL      @_ECanbRegs+48,P      ; [CPU_] |1014| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1015,column 2,is_stmt,isa 0
        MOVB      ACC,#64               ; [CPU_] |1015| 
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |1015| 
        ; call occurs [#_SetSem_Flg] ; [] |1015| 
        CMPB      AL,#0                 ; [CPU_] |1015| 
        B         $C$L99,EQ             ; [CPU_] |1015| 
        ; branchcc occurs ; [] |1015| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1019,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL8         ; [CPU_U] |1019| 
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |1019| 
        ; call occurs [#_ErrorMessage] ; [] |1019| 
        B         $C$L99,UNC            ; [CPU_] |1019| 
        ; branch occurs ; [] |1019| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1002,column 2,is_stmt,isa 0
        AND       AL,*-SP[18],#0x001f   ; [CPU_] |1002| 
        MOV       T,AL                  ; [CPU_] |1002| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1003,column 2,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1003| 
        LSLL      ACC,T                 ; [CPU_] |1003| 
        MOVL      P,ACC                 ; [CPU_] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1004,column 2,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#16                ; [CPU_] |1004| 
        B         $C$L98,LT             ; [CPU_] |1004| 
        ; branchcc occurs ; [] |1004| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1007,column 3,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1007| 
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_canRxHandler")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_canRxHandler        ; [CPU_] |1007| 
        ; call occurs [#_canRxHandler] ; [] |1007| 
        B         $C$L99,UNC            ; [CPU_] |1007| 
        ; branch occurs ; [] |1007| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1004,column 18,is_stmt,isa 0
        MOVL      @_ECanbRegs+8,P       ; [CPU_] |1004| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1052,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1052 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;                                
; 1053 |       //----- 重开组中断, 防 本组 中断丢失 --------        
; 1054 |   //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /*
;     |  Get Vector Table Address. Mask LSB                   */               
; 1055 |   //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get
;     | Byte offset from start of table.                 */                    
; 1056 |   //vector >>= 1;                /* 取中断 ID */                /* G
;     | et interrupt source ID.                              */                
; 1057 |   //BSP_IntAck((CPU_DATA)vector);              /* PIEACK 写1 清除, �
;     | ��启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */          
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |1052| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1059,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1059 | OSIntExit();        /* 中断后任务切换, 任务运行后才有效,
;     |  */                                                                    
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |1059| 
        ; call occurs [#_OSIntExit] ; [] |1059| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1061,column 1,is_stmt,isa 0
        SUBB      SP,#52                ; [CPU_U] 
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
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$190, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$190, DW_AT_TI_end_line(0x425)
	.dwattr $C$DW$190, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$190

	.sect	".text"
	.clink
	.global	_ClrTxOvFlag

$C$DW$204	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$204, DW_AT_name("ClrTxOvFlag")
	.dwattr $C$DW$204, DW_AT_low_pc(_ClrTxOvFlag)
	.dwattr $C$DW$204, DW_AT_high_pc(0x00)
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_ClrTxOvFlag")
	.dwattr $C$DW$204, DW_AT_external
	.dwattr $C$DW$204, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$204, DW_AT_TI_begin_line(0x426)
	.dwattr $C$DW$204, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$204, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1063,column 1,is_stmt,address _ClrTxOvFlag,isa 0

	.dwfde $C$DW$CIE, _ClrTxOvFlag
$C$DW$205	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$205, DW_AT_name("d")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg12]

$C$DW$206	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$206, DW_AT_name("id")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$248)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1062 | void ClrTxOvFlag(CO_Data * d,U32 id)    // 清除 发送 超时        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClrTxOvFlag                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_ClrTxOvFlag:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _d
$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("d")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _cpu_sr
$C$DW$208	.dwtag  DW_TAG_variable
	.dwattr $C$DW$208, DW_AT_name("cpu_sr")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$225)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 1064 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |1063| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1066,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1066 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1066| 
        ; call occurs [#_CPU_SR_Save] ; [] |1066| 
        MOVZ      AR6,AL                ; [CPU_] |1066| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1067,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1067 | if(d->canHandle)        // cana                                        
; 1068 |         bTxaOv = 0;                                                    
; 1069 | else                                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |1067| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1067| 
        MOVL      XAR4,ACC              ; [CPU_] |1067| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1067| 
        B         $C$L100,NEQ           ; [CPU_] |1067| 
        ; branchcc occurs ; [] |1067| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1070,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1070 | bTxbOv = 0;                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_bTxbOv           ; [CPU_U] 
        MOV       @_bTxbOv,#0           ; [CPU_] |1070| 
        B         $C$L101,UNC           ; [CPU_] |1070| 
        ; branch occurs ; [] |1070| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1068,column 3,is_stmt,isa 0
        MOVW      DP,#_bTxaOv           ; [CPU_U] 
        MOV       @_bTxaOv,#0           ; [CPU_] |1068| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1071,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1071 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |1071| 
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1071| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1071| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1072,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$204, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$204, DW_AT_TI_end_line(0x430)
	.dwattr $C$DW$204, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$204

	.sect	".text"
	.clink
	.global	_App_CanOPenRep

$C$DW$212	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$212, DW_AT_name("App_CanOPenRep")
	.dwattr $C$DW$212, DW_AT_low_pc(_App_CanOPenRep)
	.dwattr $C$DW$212, DW_AT_high_pc(0x00)
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_App_CanOPenRep")
	.dwattr $C$DW$212, DW_AT_external
	.dwattr $C$DW$212, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$212, DW_AT_TI_begin_line(0x434)
	.dwattr $C$DW$212, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$212, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1077,column 1,is_stmt,address _App_CanOPenRep,isa 0

	.dwfde $C$DW$CIE, _App_CanOPenRep
$C$DW$213	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$213, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$254)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1076 | void App_CanOPenRep(OS_FLAGS Flags_rdy)  // 接收 与超时 处理 线
;     | 程,   5 级                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _App_CanOPenRep               FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_App_CanOPenRep:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR1   assigned to _Flags_rdy
$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$254)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 1078 | //---- CANa 数据处理 ,bit0--------------                           
; 1079 | //i = Flags_rdy&0x01;                                                  
;----------------------------------------------------------------------
        MOVL      XAR1,ACC              ; [CPU_] |1077| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1080,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1080 | if(Flags_rdy&0x01)      //Sem_Flg bit0 CANa 接收 处理              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |1080| 
        TBIT      AL,#0                 ; [CPU_] |1080| 
        B         $C$L102,NTC           ; [CPU_] |1080| 
        ; branchcc occurs ; [] |1080| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1082,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1082 | canRxDealHandler(CANa); // can 接收数据 处理                     
; 1084 | //---- CANa TCS   溢出 或超 4ms  bit1 --------------               
; 1085 | //i = Flags_rdy&0x02;                                                  
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1082| 
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_canRxDealHandler")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_canRxDealHandler    ; [CPU_] |1082| 
        ; call occurs [#_canRxDealHandler] ; [] |1082| 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1086,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1086 | if(Flags_rdy&0x02)      //Sem_Flg bit1 CANa TC 溢出                  
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#1                 ; [CPU_] |1086| 
        B         $C$L103,NTC           ; [CPU_] |1086| 
        ; branchcc occurs ; [] |1086| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1088,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1088 | timeDispatch(CANa,1);   // CANa 暂无 代码                          
; 1091 | //---- CANa MTO   溢出 或超 4ms  bit2 --------------               
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1088| 
        MOVB      AH,#1                 ; [CPU_] |1088| 
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_name("_timeDispatch")
	.dwattr $C$DW$216, DW_AT_TI_call

        LCR       #_timeDispatch        ; [CPU_] |1088| 
        ; call occurs [#_timeDispatch] ; [] |1088| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1092,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1092 | if(Flags_rdy&0x04)      //Sem_Flg bit2 CANa 超时, 不需要修改时�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#2                 ; [CPU_] |1092| 
        B         $C$L104,NTC           ; [CPU_] |1092| 
        ; branchcc occurs ; [] |1092| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1094,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1094 | timeDispatch(CANa,0);   // CANa 暂无 代码                          
; 1097 | //---- CANa TX OV   溢出  bit3 --------------                        
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1094| 
        MOVB      AH,#0                 ; [CPU_] |1094| 
$C$DW$217	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$217, DW_AT_low_pc(0x00)
	.dwattr $C$DW$217, DW_AT_name("_timeDispatch")
	.dwattr $C$DW$217, DW_AT_TI_call

        LCR       #_timeDispatch        ; [CPU_] |1094| 
        ; call occurs [#_timeDispatch] ; [] |1094| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1098,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1098 | if(Flags_rdy&0x08)      //Sem_Flg bit3 CANa TX OV , 清除, 超超时 �
;     | ��间                                                                  
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#3                 ; [CPU_] |1098| 
        B         $C$L106,NTC           ; [CPU_] |1098| 
        ; branchcc occurs ; [] |1098| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1100,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1100 | if(!bTxaOv)                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_bTxaOv           ; [CPU_U] 
        MOV       AL,@_bTxaOv           ; [CPU_] |1100| 
        B         $C$L105,NEQ           ; [CPU_] |1100| 
        ; branchcc occurs ; [] |1100| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1101,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1101 | printf("\n Err:canA_Tx_OV "); // 显示                                
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |1101| 
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_printf")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1101| 
        ; call occurs [#_printf] ; [] |1101| 
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1102,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1102 | bTxaOv = 1;  // 设 清除 发送 超时标志 的时间               
;----------------------------------------------------------------------
        MOVW      DP,#_bTxaOv           ; [CPU_U] 
        MOVB      @_bTxaOv,#1,UNC       ; [CPU_] |1102| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1103,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1103 | CanaObjDict_Data.sendTimer = DelAlarm(CanaObjDict_Data.sendTimer,CANa);
;----------------------------------------------------------------------
        MOVW      DP,#_CanaObjDict_Data+10 ; [CPU_U] 
        MOVB      AH,#1                 ; [CPU_] |1103| 
        MOV       AL,@_CanaObjDict_Data+10 ; [CPU_] |1103| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1103| 
        ; call occurs [#_DelAlarm] ; [] |1103| 
        MOVW      DP,#_CanaObjDict_Data+10 ; [CPU_U] 
        MOV       @_CanaObjDict_Data+10,AL ; [CPU_] |1103| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1104,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1104 | CanaObjDict_Data.sendTimer = SetAlarm(&CanaObjDict_Data,0,&ClrTxOvFlag,
;     | 200000L,0); // 设 200ms 后清除 发送 超时标志                 
; 1107 | //---- CANb 数据处理, bit4 --------------                          
; 1108 | //i = Flags_rdy&0x10;                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#200000          ; [CPU_U] |1104| 
        MOVB      ACC,#0                ; [CPU_] |1104| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1104| 
        MOVL      XAR5,#_ClrTxOvFlag    ; [CPU_U] |1104| 
        MOVL      XAR4,#_CanaObjDict_Data ; [CPU_U] |1104| 
        MOVL      *-SP[4],ACC           ; [CPU_] |1104| 
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1104| 
        ; call occurs [#_SetAlarm] ; [] |1104| 
        MOVW      DP,#_CanaObjDict_Data+10 ; [CPU_U] 
        MOV       @_CanaObjDict_Data+10,AL ; [CPU_] |1104| 
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1109,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1109 | if(Flags_rdy&0x10)      //Sem_Flg bit4, CANb 接收 处理             
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#4                 ; [CPU_] |1109| 
        B         $C$L107,NTC           ; [CPU_] |1109| 
        ; branchcc occurs ; [] |1109| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1111,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1111 | canRxDealHandler(CANb); // can 接收数据 处理                     
; 1114 | //---- CANb TCS   溢出 或超 4ms bit5 --------------                
; 1115 | //i = Flags_rdy&0x20;                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1111| 
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_canRxDealHandler")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_canRxDealHandler    ; [CPU_] |1111| 
        ; call occurs [#_canRxDealHandler] ; [] |1111| 
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1116,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1116 | if(Flags_rdy&0x20)      //Sem_Flg bit5, CANb TC 溢出, 修改时间   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#5                 ; [CPU_] |1116| 
        B         $C$L108,NTC           ; [CPU_] |1116| 
        ; branchcc occurs ; [] |1116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1118,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1118 | timeDispatch(CANb,1);   // CANa 暂无 代码                          
; 1120 | //---- CANb MTO   溢出 或超 4ms  bit6 --------------               
; 1121 | //i = Flags_rdy&0x40;                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1118| 
        MOVB      AH,#1                 ; [CPU_] |1118| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_timeDispatch")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_timeDispatch        ; [CPU_] |1118| 
        ; call occurs [#_timeDispatch] ; [] |1118| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1122,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1122 | if(Flags_rdy&0x40)      //Sem_Flg bit6, CANb 超时, 不需要修改时
;     | 间                                                                    
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#6                 ; [CPU_] |1122| 
        B         $C$L109,NTC           ; [CPU_] |1122| 
        ; branchcc occurs ; [] |1122| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1124,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1124 | timeDispatch(CANb,0);   // CANa 暂无 代码                          
; 1126 | //---- CANb TX OV   溢出  bit7 --------------                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1124| 
        MOVB      AH,#0                 ; [CPU_] |1124| 
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_timeDispatch")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_timeDispatch        ; [CPU_] |1124| 
        ; call occurs [#_timeDispatch] ; [] |1124| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1127,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1127 | if(Flags_rdy&0x80)      //Sem_Flg bit7 CANb TX OV                      
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        TBIT      AL,#7                 ; [CPU_] |1127| 
        B         $C$L111,NTC           ; [CPU_] |1127| 
        ; branchcc occurs ; [] |1127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1129,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1129 | if(!bTxbOv)                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_bTxbOv           ; [CPU_U] 
        MOV       AL,@_bTxbOv           ; [CPU_] |1129| 
        B         $C$L110,NEQ           ; [CPU_] |1129| 
        ; branchcc occurs ; [] |1129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1130,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1130 | ssprintf("\n Err:canB_Tx_OV "); // 显示                              
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |1130| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1130| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_ssprintf")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1130| 
        ; call occurs [#_ssprintf] ; [] |1130| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1131,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1131 | bTxbOv = 1;  // 设 清除 发送 超时标志 的时间               
;----------------------------------------------------------------------
        MOVW      DP,#_bTxbOv           ; [CPU_U] 
        MOVB      @_bTxbOv,#1,UNC       ; [CPU_] |1131| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1132,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1132 | ObjDict_Data.sendTimer = DelAlarm(ObjDict_Data.sendTimer,CANb);        
;----------------------------------------------------------------------
        MOVW      DP,#_ObjDict_Data+10  ; [CPU_U] 
        MOVB      AH,#0                 ; [CPU_] |1132| 
        MOV       AL,@_ObjDict_Data+10  ; [CPU_] |1132| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1132| 
        ; call occurs [#_DelAlarm] ; [] |1132| 
        MOVW      DP,#_ObjDict_Data+10  ; [CPU_U] 
        MOV       @_ObjDict_Data+10,AL  ; [CPU_] |1132| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1133,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1133 | ObjDict_Data.sendTimer = SetAlarm(&ObjDict_Data,0,&ClrTxOvFlag,200000L,
;     | 0); // 设 200ms 后清除 发送 超时标志                         
;----------------------------------------------------------------------
        MOVL      XAR4,#200000          ; [CPU_U] |1133| 
        MOVB      ACC,#0                ; [CPU_] |1133| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1133| 
        MOVL      XAR5,#_ClrTxOvFlag    ; [CPU_U] |1133| 
        MOVL      XAR4,#_ObjDict_Data   ; [CPU_U] |1133| 
        MOVL      *-SP[4],ACC           ; [CPU_] |1133| 
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1133| 
        ; call occurs [#_SetAlarm] ; [] |1133| 
        MOVW      DP,#_ObjDict_Data+10  ; [CPU_U] 
        MOV       @_ObjDict_Data+10,AL  ; [CPU_] |1133| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c",line 1137,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$212, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c")
	.dwattr $C$DW$212, DW_AT_TI_end_line(0x471)
	.dwattr $C$DW$212, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$212

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," CANb_REV ",0
	.align	2
$C$FSL2:	.string	10," CANa_REV ",0
	.align	2
$C$FSL3:	.string	10," canA_TC_OV",0
	.align	2
$C$FSL4:	.string	" canA_TX_OV ",0
	.align	2
$C$FSL5:	.string	10," canA_MT_OV",0
	.align	2
$C$FSL6:	.string	10," canB_TC_OV",0
	.align	2
$C$FSL7:	.string	10," canB_TX_OV ",0
	.align	2
$C$FSL8:	.string	10," canB_MT_OV ",0
	.align	2
$C$FSL9:	.string	10," Err:canA_Tx_OV ",0
	.align	2
$C$FSL10:	.string	10," Err:canB_Tx_OV ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_CAN_Receive
	.global	_InitializeMessBuf
	.global	_timeDispatch
	.global	_canTxHandler
	.global	_ssprintf
	.global	_printf
	.global	_CPU_SR_Restore
	.global	_canRxDealHandler
	.global	_BSP_IntEn
	.global	_OSIntExit
	.global	_OSIntEnter
	.global	_ErrorMessage
	.global	_SetSem_Flg
	.global	_CanbObjDictIni
	.global	_SetAlarm
	.global	_DelAlarm
	.global	_CanaObjDictIni
	.global	_CPU_SR_Save
	.global	_PieCtrlRegs
	.global	_ECanaRegs
	.global	_ECanbRegs
	.global	_ECanaMOTORegs
	.global	_ECanaLAMRegs
	.global	_ECanbMOTORegs
	.global	_ECanbLAMRegs
	.global	_ECanbMboxes
	.global	_ECanaMboxes

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$177	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$177, DW_AT_byte_size(0x01)
$C$DW$228	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$228, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$228, DW_AT_const_value(0x00)

$C$DW$229	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$229, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$229, DW_AT_const_value(0x01)

$C$DW$230	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$230, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$230, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$177

$C$DW$T$178	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$178, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$178, DW_AT_type(*$C$DW$T$177)
	.dwattr $C$DW$T$178, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$231, DW_AT_name("cob_id")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$232, DW_AT_name("rtr")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$233, DW_AT_name("len")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_name("data")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$174	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$174, DW_AT_name("Message")
	.dwattr $C$DW$T$174, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$174, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$235, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$236, DW_AT_name("csSDO")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$237, DW_AT_name("csEmergency")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$238, DW_AT_name("csSYNC")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$239, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$240, DW_AT_name("csPDO")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$241, DW_AT_name("csLSS")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$133	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$133, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$133, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$133, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$242, DW_AT_name("errCode")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$243, DW_AT_name("errRegMask")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$244, DW_AT_name("active")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$168	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$168, DW_AT_name("s_errors")
	.dwattr $C$DW$T$168, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$168, DW_AT_language(DW_LANG_C)


$C$DW$T$169	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$169, DW_AT_type(*$C$DW$T$168)
	.dwattr $C$DW$T$169, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$169, DW_AT_byte_size(0x18)
$C$DW$245	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$245, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$169


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x10)
$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$246, DW_AT_name("StdId")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_StdId")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$247, DW_AT_name("ExtId")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_ExtId")
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$248, DW_AT_name("IDE")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_IDE")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$249, DW_AT_name("RTR")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_RTR")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$250, DW_AT_name("DLC")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_DLC")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$251, DW_AT_name("Data")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_Data")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("CanRxMsg")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$26	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x100)
$C$DW$252	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$252, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$26

$C$DW$T$27	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$27, DW_AT_address_class(0x20)


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x104)
$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$253, DW_AT_name("Buf")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_Buf")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$254, DW_AT_name("readp")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_readp")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x100]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$255, DW_AT_name("writep")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_writep")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x102]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$T$185	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$185, DW_AT_name("CanRxBuf_t")
	.dwattr $C$DW$T$185, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$185, DW_AT_language(DW_LANG_C)

$C$DW$T$186	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$186, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$T$186, DW_AT_address_class(0x20)


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("CANAA_BITS")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x02)
$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$256, DW_AT_name("AA0")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_AA0")
	.dwattr $C$DW$256, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$256, DW_AT_bit_size(0x01)
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$257, DW_AT_name("AA1")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_AA1")
	.dwattr $C$DW$257, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$257, DW_AT_bit_size(0x01)
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$258, DW_AT_name("AA2")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_AA2")
	.dwattr $C$DW$258, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$258, DW_AT_bit_size(0x01)
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$259, DW_AT_name("AA3")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_AA3")
	.dwattr $C$DW$259, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$259, DW_AT_bit_size(0x01)
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$260, DW_AT_name("AA4")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_AA4")
	.dwattr $C$DW$260, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$260, DW_AT_bit_size(0x01)
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$261, DW_AT_name("AA5")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_AA5")
	.dwattr $C$DW$261, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$261, DW_AT_bit_size(0x01)
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$262, DW_AT_name("AA6")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_AA6")
	.dwattr $C$DW$262, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$262, DW_AT_bit_size(0x01)
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$263, DW_AT_name("AA7")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_AA7")
	.dwattr $C$DW$263, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$263, DW_AT_bit_size(0x01)
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$264, DW_AT_name("AA8")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_AA8")
	.dwattr $C$DW$264, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$264, DW_AT_bit_size(0x01)
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$265, DW_AT_name("AA9")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_AA9")
	.dwattr $C$DW$265, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$265, DW_AT_bit_size(0x01)
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$266, DW_AT_name("AA10")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_AA10")
	.dwattr $C$DW$266, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$266, DW_AT_bit_size(0x01)
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$267, DW_AT_name("AA11")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_AA11")
	.dwattr $C$DW$267, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$267, DW_AT_bit_size(0x01)
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$268, DW_AT_name("AA12")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_AA12")
	.dwattr $C$DW$268, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$268, DW_AT_bit_size(0x01)
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$269, DW_AT_name("AA13")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_AA13")
	.dwattr $C$DW$269, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$269, DW_AT_bit_size(0x01)
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$270, DW_AT_name("AA14")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_AA14")
	.dwattr $C$DW$270, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$270, DW_AT_bit_size(0x01)
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$271, DW_AT_name("AA15")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_AA15")
	.dwattr $C$DW$271, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$271, DW_AT_bit_size(0x01)
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$272, DW_AT_name("AA16")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_AA16")
	.dwattr $C$DW$272, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$272, DW_AT_bit_size(0x01)
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$273, DW_AT_name("AA17")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_AA17")
	.dwattr $C$DW$273, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$273, DW_AT_bit_size(0x01)
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$274, DW_AT_name("AA18")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_AA18")
	.dwattr $C$DW$274, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$274, DW_AT_bit_size(0x01)
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$275, DW_AT_name("AA19")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_AA19")
	.dwattr $C$DW$275, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$275, DW_AT_bit_size(0x01)
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$276	.dwtag  DW_TAG_member
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$276, DW_AT_name("AA20")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_AA20")
	.dwattr $C$DW$276, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$276, DW_AT_bit_size(0x01)
	.dwattr $C$DW$276, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$276, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$277, DW_AT_name("AA21")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_AA21")
	.dwattr $C$DW$277, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$277, DW_AT_bit_size(0x01)
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$278, DW_AT_name("AA22")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_AA22")
	.dwattr $C$DW$278, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$278, DW_AT_bit_size(0x01)
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$279, DW_AT_name("AA23")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_AA23")
	.dwattr $C$DW$279, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$279, DW_AT_bit_size(0x01)
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$280	.dwtag  DW_TAG_member
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$280, DW_AT_name("AA24")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_AA24")
	.dwattr $C$DW$280, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$280, DW_AT_bit_size(0x01)
	.dwattr $C$DW$280, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$280, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$281, DW_AT_name("AA25")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_AA25")
	.dwattr $C$DW$281, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$281, DW_AT_bit_size(0x01)
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$282, DW_AT_name("AA26")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_AA26")
	.dwattr $C$DW$282, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$282, DW_AT_bit_size(0x01)
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$283, DW_AT_name("AA27")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_AA27")
	.dwattr $C$DW$283, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$283, DW_AT_bit_size(0x01)
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$284, DW_AT_name("AA28")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_AA28")
	.dwattr $C$DW$284, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$284, DW_AT_bit_size(0x01)
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$285, DW_AT_name("AA29")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_AA29")
	.dwattr $C$DW$285, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$285, DW_AT_bit_size(0x01)
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$286, DW_AT_name("AA30")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_AA30")
	.dwattr $C$DW$286, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$286, DW_AT_bit_size(0x01)
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$287, DW_AT_name("AA31")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_AA31")
	.dwattr $C$DW$287, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$287, DW_AT_bit_size(0x01)
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("CANAA_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x02)
$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$288, DW_AT_name("all")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$289, DW_AT_name("bit")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("CANBTC_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x02)
$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$290, DW_AT_name("TSEG2REG")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_TSEG2REG")
	.dwattr $C$DW$290, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$290, DW_AT_bit_size(0x03)
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$291, DW_AT_name("TSEG1REG")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_TSEG1REG")
	.dwattr $C$DW$291, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$291, DW_AT_bit_size(0x04)
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$292, DW_AT_name("SAM")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_SAM")
	.dwattr $C$DW$292, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$292, DW_AT_bit_size(0x01)
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$293, DW_AT_name("SJWREG")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_SJWREG")
	.dwattr $C$DW$293, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$293, DW_AT_bit_size(0x02)
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$294, DW_AT_name("rsvd1")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$294, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$294, DW_AT_bit_size(0x06)
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$295, DW_AT_name("BRPREG")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_BRPREG")
	.dwattr $C$DW$295, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$295, DW_AT_bit_size(0x08)
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$296, DW_AT_name("rsvd2")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$296, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$296, DW_AT_bit_size(0x08)
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("CANBTC_REG")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x02)
$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$297, DW_AT_name("all")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$298, DW_AT_name("bit")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("CANES_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x02)
$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$299, DW_AT_name("TM")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_TM")
	.dwattr $C$DW$299, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$299, DW_AT_bit_size(0x01)
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$300, DW_AT_name("RM")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_RM")
	.dwattr $C$DW$300, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$300, DW_AT_bit_size(0x01)
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$301, DW_AT_name("rsvd1")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$301, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$301, DW_AT_bit_size(0x01)
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$302, DW_AT_name("PDA")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_PDA")
	.dwattr $C$DW$302, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$302, DW_AT_bit_size(0x01)
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$303, DW_AT_name("CCE")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_CCE")
	.dwattr $C$DW$303, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$303, DW_AT_bit_size(0x01)
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$304, DW_AT_name("SMA")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_SMA")
	.dwattr $C$DW$304, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$304, DW_AT_bit_size(0x01)
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$305, DW_AT_name("rsvd2")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$305, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$305, DW_AT_bit_size(0x0a)
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$306, DW_AT_name("EW")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_EW")
	.dwattr $C$DW$306, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$306, DW_AT_bit_size(0x01)
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$307, DW_AT_name("EP")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_EP")
	.dwattr $C$DW$307, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$307, DW_AT_bit_size(0x01)
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$308, DW_AT_name("BO")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_BO")
	.dwattr $C$DW$308, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$308, DW_AT_bit_size(0x01)
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$309, DW_AT_name("ACKE")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_ACKE")
	.dwattr $C$DW$309, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$309, DW_AT_bit_size(0x01)
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$310, DW_AT_name("SE")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_SE")
	.dwattr $C$DW$310, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$310, DW_AT_bit_size(0x01)
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$311, DW_AT_name("CRCE")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_CRCE")
	.dwattr $C$DW$311, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$311, DW_AT_bit_size(0x01)
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$312, DW_AT_name("SA1")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_SA1")
	.dwattr $C$DW$312, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$312, DW_AT_bit_size(0x01)
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$313, DW_AT_name("BE")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_BE")
	.dwattr $C$DW$313, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$313, DW_AT_bit_size(0x01)
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$314, DW_AT_name("FE")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_FE")
	.dwattr $C$DW$314, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$314, DW_AT_bit_size(0x01)
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$315, DW_AT_name("rsvd3")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$315, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$315, DW_AT_bit_size(0x07)
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("CANES_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x02)
$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$316, DW_AT_name("all")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$317, DW_AT_name("bit")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("CANGAM_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x02)
$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$318, DW_AT_name("GAM150")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_GAM150")
	.dwattr $C$DW$318, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$318, DW_AT_bit_size(0x10)
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$319, DW_AT_name("GAM2816")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_GAM2816")
	.dwattr $C$DW$319, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$319, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$320, DW_AT_name("rsvd")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$320, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$320, DW_AT_bit_size(0x02)
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$321, DW_AT_name("AMI")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_AMI")
	.dwattr $C$DW$321, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$321, DW_AT_bit_size(0x01)
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("CANGAM_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x02)
$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$322, DW_AT_name("all")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$323, DW_AT_name("bit")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("CANGIF0_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x02)
$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$324, DW_AT_name("MIV0")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_MIV0")
	.dwattr $C$DW$324, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$324, DW_AT_bit_size(0x05)
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$325, DW_AT_name("rsvd1")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$325, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$325, DW_AT_bit_size(0x03)
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$326, DW_AT_name("WLIF0")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_WLIF0")
	.dwattr $C$DW$326, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$326, DW_AT_bit_size(0x01)
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$327, DW_AT_name("EPIF0")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_EPIF0")
	.dwattr $C$DW$327, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$327, DW_AT_bit_size(0x01)
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$328, DW_AT_name("BOIF0")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_BOIF0")
	.dwattr $C$DW$328, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$328, DW_AT_bit_size(0x01)
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$329, DW_AT_name("RMLIF0")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_RMLIF0")
	.dwattr $C$DW$329, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$329, DW_AT_bit_size(0x01)
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$330, DW_AT_name("WUIF0")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_WUIF0")
	.dwattr $C$DW$330, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$330, DW_AT_bit_size(0x01)
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$331, DW_AT_name("WDIF0")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_WDIF0")
	.dwattr $C$DW$331, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$331, DW_AT_bit_size(0x01)
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$332, DW_AT_name("AAIF0")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_AAIF0")
	.dwattr $C$DW$332, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$332, DW_AT_bit_size(0x01)
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$333, DW_AT_name("GMIF0")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_GMIF0")
	.dwattr $C$DW$333, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$333, DW_AT_bit_size(0x01)
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$334, DW_AT_name("TCOF0")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_TCOF0")
	.dwattr $C$DW$334, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$334, DW_AT_bit_size(0x01)
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$335, DW_AT_name("MTOF0")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_MTOF0")
	.dwattr $C$DW$335, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$335, DW_AT_bit_size(0x01)
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$336, DW_AT_name("rsvd2")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$336, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$336, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("CANGIF0_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x02)
$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$337, DW_AT_name("all")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$338, DW_AT_name("bit")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("CANGIF1_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x02)
$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$339, DW_AT_name("MIV1")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_MIV1")
	.dwattr $C$DW$339, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$339, DW_AT_bit_size(0x05)
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$340, DW_AT_name("rsvd1")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$340, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$340, DW_AT_bit_size(0x03)
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$341, DW_AT_name("WLIF1")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_WLIF1")
	.dwattr $C$DW$341, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$341, DW_AT_bit_size(0x01)
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$342, DW_AT_name("EPIF1")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_EPIF1")
	.dwattr $C$DW$342, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$342, DW_AT_bit_size(0x01)
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$343, DW_AT_name("BOIF1")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_BOIF1")
	.dwattr $C$DW$343, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$343, DW_AT_bit_size(0x01)
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$344, DW_AT_name("RMLIF1")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_RMLIF1")
	.dwattr $C$DW$344, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$344, DW_AT_bit_size(0x01)
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$345, DW_AT_name("WUIF1")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_WUIF1")
	.dwattr $C$DW$345, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$345, DW_AT_bit_size(0x01)
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$346, DW_AT_name("WDIF1")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_WDIF1")
	.dwattr $C$DW$346, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$346, DW_AT_bit_size(0x01)
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$347, DW_AT_name("AAIF1")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_AAIF1")
	.dwattr $C$DW$347, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$347, DW_AT_bit_size(0x01)
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$348, DW_AT_name("GMIF1")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_GMIF1")
	.dwattr $C$DW$348, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$348, DW_AT_bit_size(0x01)
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$349, DW_AT_name("TCOF1")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_TCOF1")
	.dwattr $C$DW$349, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$349, DW_AT_bit_size(0x01)
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$350, DW_AT_name("MTOF1")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_MTOF1")
	.dwattr $C$DW$350, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$350, DW_AT_bit_size(0x01)
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$351, DW_AT_name("rsvd2")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$351, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$351, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("CANGIF1_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x02)
$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$352, DW_AT_name("all")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$353, DW_AT_name("bit")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("CANGIM_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x02)
$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$354, DW_AT_name("I0EN")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_I0EN")
	.dwattr $C$DW$354, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$354, DW_AT_bit_size(0x01)
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$355, DW_AT_name("I1EN")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_I1EN")
	.dwattr $C$DW$355, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$355, DW_AT_bit_size(0x01)
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$356, DW_AT_name("GIL")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_GIL")
	.dwattr $C$DW$356, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$356, DW_AT_bit_size(0x01)
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$357, DW_AT_name("rsvd1")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$357, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$357, DW_AT_bit_size(0x05)
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$358, DW_AT_name("WLIM")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_WLIM")
	.dwattr $C$DW$358, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$358, DW_AT_bit_size(0x01)
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$359, DW_AT_name("EPIM")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_EPIM")
	.dwattr $C$DW$359, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$359, DW_AT_bit_size(0x01)
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$360, DW_AT_name("BOIM")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_BOIM")
	.dwattr $C$DW$360, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$360, DW_AT_bit_size(0x01)
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$361, DW_AT_name("RMLIM")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_RMLIM")
	.dwattr $C$DW$361, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$361, DW_AT_bit_size(0x01)
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$362, DW_AT_name("WUIM")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_WUIM")
	.dwattr $C$DW$362, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$362, DW_AT_bit_size(0x01)
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$363, DW_AT_name("WDIM")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_WDIM")
	.dwattr $C$DW$363, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$363, DW_AT_bit_size(0x01)
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$364, DW_AT_name("AAIM")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_AAIM")
	.dwattr $C$DW$364, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$364, DW_AT_bit_size(0x01)
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$365, DW_AT_name("rsvd2")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$365, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$365, DW_AT_bit_size(0x01)
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$366, DW_AT_name("TCOM")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_TCOM")
	.dwattr $C$DW$366, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$366, DW_AT_bit_size(0x01)
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$367, DW_AT_name("MTOM")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_MTOM")
	.dwattr $C$DW$367, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$367, DW_AT_bit_size(0x01)
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$368, DW_AT_name("rsvd3")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$368, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$368, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("CANGIM_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x02)
$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$369, DW_AT_name("all")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$370, DW_AT_name("bit")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("CANLAM_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x02)
$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$371, DW_AT_name("LAM_L")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_LAM_L")
	.dwattr $C$DW$371, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$371, DW_AT_bit_size(0x10)
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$372, DW_AT_name("LAM_H")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_LAM_H")
	.dwattr $C$DW$372, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$372, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$373, DW_AT_name("rsvd1")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$373, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$373, DW_AT_bit_size(0x02)
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$374, DW_AT_name("LAMI")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_LAMI")
	.dwattr $C$DW$374, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$374, DW_AT_bit_size(0x01)
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("CANLAM_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x02)
$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$375, DW_AT_name("all")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$376, DW_AT_name("bit")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("CANMC_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$377, DW_AT_name("MBNR")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_MBNR")
	.dwattr $C$DW$377, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$377, DW_AT_bit_size(0x05)
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$378, DW_AT_name("SRES")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_SRES")
	.dwattr $C$DW$378, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$378, DW_AT_bit_size(0x01)
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$379, DW_AT_name("STM")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_STM")
	.dwattr $C$DW$379, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$379, DW_AT_bit_size(0x01)
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$380, DW_AT_name("ABO")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_ABO")
	.dwattr $C$DW$380, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$380, DW_AT_bit_size(0x01)
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$381, DW_AT_name("CDR")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_CDR")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$381, DW_AT_bit_size(0x01)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$382, DW_AT_name("WUBA")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_WUBA")
	.dwattr $C$DW$382, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$382, DW_AT_bit_size(0x01)
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$383, DW_AT_name("DBO")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_DBO")
	.dwattr $C$DW$383, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$383, DW_AT_bit_size(0x01)
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$384, DW_AT_name("PDR")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_PDR")
	.dwattr $C$DW$384, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$384, DW_AT_bit_size(0x01)
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$385, DW_AT_name("CCR")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_CCR")
	.dwattr $C$DW$385, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$385, DW_AT_bit_size(0x01)
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$386, DW_AT_name("SCB")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_SCB")
	.dwattr $C$DW$386, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$386, DW_AT_bit_size(0x01)
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$387, DW_AT_name("TCC")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_TCC")
	.dwattr $C$DW$387, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$387, DW_AT_bit_size(0x01)
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$388, DW_AT_name("MBCC")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_MBCC")
	.dwattr $C$DW$388, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$388, DW_AT_bit_size(0x01)
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$389, DW_AT_name("SUSP")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_SUSP")
	.dwattr $C$DW$389, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$389, DW_AT_bit_size(0x01)
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$390, DW_AT_name("rsvd")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$390, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$390, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("CANMC_REG")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x02)
$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$391, DW_AT_name("all")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$392, DW_AT_name("bit")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("CANMDH_BYTES")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x02)
$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$393, DW_AT_name("BYTE7")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_BYTE7")
	.dwattr $C$DW$393, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$393, DW_AT_bit_size(0x08)
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$394, DW_AT_name("BYTE6")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_BYTE6")
	.dwattr $C$DW$394, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$394, DW_AT_bit_size(0x08)
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$395, DW_AT_name("BYTE5")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_BYTE5")
	.dwattr $C$DW$395, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$395, DW_AT_bit_size(0x08)
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$396, DW_AT_name("BYTE4")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_BYTE4")
	.dwattr $C$DW$396, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$396, DW_AT_bit_size(0x08)
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("CANMDH_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x02)
$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$397, DW_AT_name("all")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$398, DW_AT_name("word")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$399, DW_AT_name("byte")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_byte")
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("CANMDH_WORDS")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x02)
$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$400, DW_AT_name("LOW_WORD")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_LOW_WORD")
	.dwattr $C$DW$400, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$400, DW_AT_bit_size(0x10)
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$401, DW_AT_name("HI_WORD")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_HI_WORD")
	.dwattr $C$DW$401, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$401, DW_AT_bit_size(0x10)
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("CANMDL_BYTES")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x02)
$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$402, DW_AT_name("BYTE3")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_BYTE3")
	.dwattr $C$DW$402, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$402, DW_AT_bit_size(0x08)
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$403, DW_AT_name("BYTE2")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_BYTE2")
	.dwattr $C$DW$403, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$403, DW_AT_bit_size(0x08)
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$404, DW_AT_name("BYTE1")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_BYTE1")
	.dwattr $C$DW$404, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$404, DW_AT_bit_size(0x08)
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$405, DW_AT_name("BYTE0")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_BYTE0")
	.dwattr $C$DW$405, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$405, DW_AT_bit_size(0x08)
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$53, DW_AT_name("CANMDL_REG")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x02)
$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$406, DW_AT_name("all")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$407, DW_AT_name("word")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$408, DW_AT_name("byte")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_byte")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("CANMDL_WORDS")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x02)
$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$409, DW_AT_name("LOW_WORD")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_LOW_WORD")
	.dwattr $C$DW$409, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$409, DW_AT_bit_size(0x10)
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$410, DW_AT_name("HI_WORD")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_HI_WORD")
	.dwattr $C$DW$410, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$410, DW_AT_bit_size(0x10)
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$55	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$55, DW_AT_name("CANMD_BITS")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x02)
$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$411, DW_AT_name("MD0")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_MD0")
	.dwattr $C$DW$411, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$411, DW_AT_bit_size(0x01)
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$412, DW_AT_name("MD1")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_MD1")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$413, DW_AT_name("MD2")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_MD2")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$414, DW_AT_name("MD3")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_MD3")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$414, DW_AT_bit_size(0x01)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$415, DW_AT_name("MD4")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_MD4")
	.dwattr $C$DW$415, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$415, DW_AT_bit_size(0x01)
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$416, DW_AT_name("MD5")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_MD5")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$416, DW_AT_bit_size(0x01)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$417, DW_AT_name("MD6")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_MD6")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$418, DW_AT_name("MD7")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_MD7")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$419, DW_AT_name("MD8")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_MD8")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$420, DW_AT_name("MD9")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_MD9")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$420, DW_AT_bit_size(0x01)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$421, DW_AT_name("MD10")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_MD10")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$421, DW_AT_bit_size(0x01)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$422, DW_AT_name("MD11")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_MD11")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$422, DW_AT_bit_size(0x01)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$423, DW_AT_name("MD12")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_MD12")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$424, DW_AT_name("MD13")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_MD13")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$425, DW_AT_name("MD14")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_MD14")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$426, DW_AT_name("MD15")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_MD15")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$426, DW_AT_bit_size(0x01)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$427, DW_AT_name("MD16")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_MD16")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$427, DW_AT_bit_size(0x01)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$428, DW_AT_name("MD17")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_MD17")
	.dwattr $C$DW$428, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$428, DW_AT_bit_size(0x01)
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$429, DW_AT_name("MD18")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_MD18")
	.dwattr $C$DW$429, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$429, DW_AT_bit_size(0x01)
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$430, DW_AT_name("MD19")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_MD19")
	.dwattr $C$DW$430, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$430, DW_AT_bit_size(0x01)
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$431, DW_AT_name("MD20")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_MD20")
	.dwattr $C$DW$431, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$431, DW_AT_bit_size(0x01)
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$432, DW_AT_name("MD21")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_MD21")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$432, DW_AT_bit_size(0x01)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$433, DW_AT_name("MD22")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_MD22")
	.dwattr $C$DW$433, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$433, DW_AT_bit_size(0x01)
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$434, DW_AT_name("MD23")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_MD23")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$434, DW_AT_bit_size(0x01)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$435, DW_AT_name("MD24")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_MD24")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$435, DW_AT_bit_size(0x01)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$436, DW_AT_name("MD25")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_MD25")
	.dwattr $C$DW$436, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$436, DW_AT_bit_size(0x01)
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$437, DW_AT_name("MD26")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_MD26")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$437, DW_AT_bit_size(0x01)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$438, DW_AT_name("MD27")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_MD27")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$438, DW_AT_bit_size(0x01)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$439, DW_AT_name("MD28")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_MD28")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$439, DW_AT_bit_size(0x01)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$440, DW_AT_name("MD29")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_MD29")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$440, DW_AT_bit_size(0x01)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$441, DW_AT_name("MD30")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_MD30")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$441, DW_AT_bit_size(0x01)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$442, DW_AT_name("MD31")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_MD31")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$442, DW_AT_bit_size(0x01)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55


$C$DW$T$56	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$56, DW_AT_name("CANMD_REG")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x02)
$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$443, DW_AT_name("all")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$444, DW_AT_name("bit")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$57	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$57, DW_AT_name("CANME_BITS")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x02)
$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$445, DW_AT_name("ME0")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_ME0")
	.dwattr $C$DW$445, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$445, DW_AT_bit_size(0x01)
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$446, DW_AT_name("ME1")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_ME1")
	.dwattr $C$DW$446, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$446, DW_AT_bit_size(0x01)
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$447, DW_AT_name("ME2")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_ME2")
	.dwattr $C$DW$447, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$447, DW_AT_bit_size(0x01)
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$448, DW_AT_name("ME3")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_ME3")
	.dwattr $C$DW$448, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$448, DW_AT_bit_size(0x01)
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$449, DW_AT_name("ME4")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_ME4")
	.dwattr $C$DW$449, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$449, DW_AT_bit_size(0x01)
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$450, DW_AT_name("ME5")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_ME5")
	.dwattr $C$DW$450, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$450, DW_AT_bit_size(0x01)
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$451, DW_AT_name("ME6")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_ME6")
	.dwattr $C$DW$451, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$451, DW_AT_bit_size(0x01)
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$452, DW_AT_name("ME7")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_ME7")
	.dwattr $C$DW$452, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$452, DW_AT_bit_size(0x01)
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$453, DW_AT_name("ME8")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_ME8")
	.dwattr $C$DW$453, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$453, DW_AT_bit_size(0x01)
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$454, DW_AT_name("ME9")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_ME9")
	.dwattr $C$DW$454, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$454, DW_AT_bit_size(0x01)
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$455, DW_AT_name("ME10")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_ME10")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$455, DW_AT_bit_size(0x01)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$456, DW_AT_name("ME11")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_ME11")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$456, DW_AT_bit_size(0x01)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$457, DW_AT_name("ME12")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_ME12")
	.dwattr $C$DW$457, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$457, DW_AT_bit_size(0x01)
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$458, DW_AT_name("ME13")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_ME13")
	.dwattr $C$DW$458, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$458, DW_AT_bit_size(0x01)
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$459, DW_AT_name("ME14")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_ME14")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$459, DW_AT_bit_size(0x01)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$460, DW_AT_name("ME15")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_ME15")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$461, DW_AT_name("ME16")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_ME16")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$462, DW_AT_name("ME17")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_ME17")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$462, DW_AT_bit_size(0x01)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$463, DW_AT_name("ME18")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_ME18")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$463, DW_AT_bit_size(0x01)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$464, DW_AT_name("ME19")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_ME19")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$464, DW_AT_bit_size(0x01)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$465, DW_AT_name("ME20")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_ME20")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$465, DW_AT_bit_size(0x01)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$466, DW_AT_name("ME21")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_ME21")
	.dwattr $C$DW$466, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$466, DW_AT_bit_size(0x01)
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$467, DW_AT_name("ME22")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_ME22")
	.dwattr $C$DW$467, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$467, DW_AT_bit_size(0x01)
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$468, DW_AT_name("ME23")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_ME23")
	.dwattr $C$DW$468, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$468, DW_AT_bit_size(0x01)
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$469, DW_AT_name("ME24")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_ME24")
	.dwattr $C$DW$469, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$469, DW_AT_bit_size(0x01)
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$470, DW_AT_name("ME25")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_ME25")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$470, DW_AT_bit_size(0x01)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$471, DW_AT_name("ME26")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_ME26")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$471, DW_AT_bit_size(0x01)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$472, DW_AT_name("ME27")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_ME27")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$473, DW_AT_name("ME28")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_ME28")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$473, DW_AT_bit_size(0x01)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$474, DW_AT_name("ME29")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_ME29")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$474, DW_AT_bit_size(0x01)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$475, DW_AT_name("ME30")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_ME30")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$476, DW_AT_name("ME31")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_ME31")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$476, DW_AT_bit_size(0x01)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$58, DW_AT_name("CANME_REG")
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x02)
$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$477, DW_AT_name("all")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$478, DW_AT_name("bit")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$59, DW_AT_name("CANMIL_BITS")
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x02)
$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$479, DW_AT_name("MIL0")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_MIL0")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$480, DW_AT_name("MIL1")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_MIL1")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$480, DW_AT_bit_size(0x01)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$481, DW_AT_name("MIL2")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_MIL2")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$481, DW_AT_bit_size(0x01)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$482, DW_AT_name("MIL3")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_MIL3")
	.dwattr $C$DW$482, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$482, DW_AT_bit_size(0x01)
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$483, DW_AT_name("MIL4")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_MIL4")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$483, DW_AT_bit_size(0x01)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$484, DW_AT_name("MIL5")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_MIL5")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$484, DW_AT_bit_size(0x01)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$485, DW_AT_name("MIL6")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_MIL6")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$485, DW_AT_bit_size(0x01)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$486, DW_AT_name("MIL7")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_MIL7")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$486, DW_AT_bit_size(0x01)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$487, DW_AT_name("MIL8")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_MIL8")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$487, DW_AT_bit_size(0x01)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$488, DW_AT_name("MIL9")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_MIL9")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$488, DW_AT_bit_size(0x01)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$489, DW_AT_name("MIL10")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_MIL10")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$490, DW_AT_name("MIL11")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_MIL11")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$491, DW_AT_name("MIL12")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_MIL12")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$491, DW_AT_bit_size(0x01)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$492, DW_AT_name("MIL13")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_MIL13")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$493, DW_AT_name("MIL14")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_MIL14")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$494, DW_AT_name("MIL15")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_MIL15")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$494, DW_AT_bit_size(0x01)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$495, DW_AT_name("MIL16")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_MIL16")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$495, DW_AT_bit_size(0x01)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$496, DW_AT_name("MIL17")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_MIL17")
	.dwattr $C$DW$496, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$496, DW_AT_bit_size(0x01)
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$497, DW_AT_name("MIL18")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_MIL18")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$497, DW_AT_bit_size(0x01)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$498, DW_AT_name("MIL19")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_MIL19")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$499, DW_AT_name("MIL20")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_MIL20")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$500, DW_AT_name("MIL21")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_MIL21")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$501, DW_AT_name("MIL22")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_MIL22")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$502, DW_AT_name("MIL23")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_MIL23")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$503, DW_AT_name("MIL24")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_MIL24")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$504, DW_AT_name("MIL25")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_MIL25")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$505, DW_AT_name("MIL26")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_MIL26")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$506, DW_AT_name("MIL27")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_MIL27")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$507, DW_AT_name("MIL28")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_MIL28")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$508, DW_AT_name("MIL29")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_MIL29")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$508, DW_AT_bit_size(0x01)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$509, DW_AT_name("MIL30")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_MIL30")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$510, DW_AT_name("MIL31")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_MIL31")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$60, DW_AT_name("CANMIL_REG")
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x02)
$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$511, DW_AT_name("all")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$512, DW_AT_name("bit")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$60


$C$DW$T$61	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$61, DW_AT_name("CANMIM_BITS")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x02)
$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$513, DW_AT_name("MIM0")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_MIM0")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$513, DW_AT_bit_size(0x01)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$514, DW_AT_name("MIM1")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_MIM1")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$515, DW_AT_name("MIM2")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_MIM2")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$516, DW_AT_name("MIM3")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_MIM3")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$517, DW_AT_name("MIM4")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_MIM4")
	.dwattr $C$DW$517, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$517, DW_AT_bit_size(0x01)
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$518, DW_AT_name("MIM5")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_MIM5")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$518, DW_AT_bit_size(0x01)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$519, DW_AT_name("MIM6")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_MIM6")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$520, DW_AT_name("MIM7")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_MIM7")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$521, DW_AT_name("MIM8")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_MIM8")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$522, DW_AT_name("MIM9")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_MIM9")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$523, DW_AT_name("MIM10")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_MIM10")
	.dwattr $C$DW$523, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$523, DW_AT_bit_size(0x01)
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$524, DW_AT_name("MIM11")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_MIM11")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$524, DW_AT_bit_size(0x01)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$525, DW_AT_name("MIM12")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_MIM12")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$526, DW_AT_name("MIM13")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_MIM13")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$527, DW_AT_name("MIM14")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_MIM14")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$527, DW_AT_bit_size(0x01)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$528, DW_AT_name("MIM15")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_MIM15")
	.dwattr $C$DW$528, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$528, DW_AT_bit_size(0x01)
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$529, DW_AT_name("MIM16")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_MIM16")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$530, DW_AT_name("MIM17")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_MIM17")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$530, DW_AT_bit_size(0x01)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$531, DW_AT_name("MIM18")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_MIM18")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$531, DW_AT_bit_size(0x01)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$532, DW_AT_name("MIM19")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_MIM19")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$533, DW_AT_name("MIM20")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_MIM20")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$534, DW_AT_name("MIM21")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_MIM21")
	.dwattr $C$DW$534, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$534, DW_AT_bit_size(0x01)
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$535, DW_AT_name("MIM22")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_MIM22")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$535, DW_AT_bit_size(0x01)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$536, DW_AT_name("MIM23")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_MIM23")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$537, DW_AT_name("MIM24")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_MIM24")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$538, DW_AT_name("MIM25")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_MIM25")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$539, DW_AT_name("MIM26")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_MIM26")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$540, DW_AT_name("MIM27")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_MIM27")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$541, DW_AT_name("MIM28")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_MIM28")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$541, DW_AT_bit_size(0x01)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$542, DW_AT_name("MIM29")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_MIM29")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$542, DW_AT_bit_size(0x01)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$543, DW_AT_name("MIM30")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_MIM30")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$543, DW_AT_bit_size(0x01)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$544, DW_AT_name("MIM31")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_MIM31")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61


$C$DW$T$62	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$62, DW_AT_name("CANMIM_REG")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x02)
$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$545, DW_AT_name("all")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$546, DW_AT_name("bit")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62


$C$DW$T$63	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$63, DW_AT_name("CANMSGCTRL_BITS")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x02)
$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$547, DW_AT_name("DLC")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_DLC")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$547, DW_AT_bit_size(0x04)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$548, DW_AT_name("RTR")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_RTR")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$549, DW_AT_name("rsvd1")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$549, DW_AT_bit_size(0x03)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$550, DW_AT_name("TPL")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_TPL")
	.dwattr $C$DW$550, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$550, DW_AT_bit_size(0x05)
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$551, DW_AT_name("rsvd2")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$551, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$551, DW_AT_bit_size(0x03)
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$552, DW_AT_name("rsvd3")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$552, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$552, DW_AT_bit_size(0x10)
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$64, DW_AT_name("CANMSGCTRL_REG")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x02)
$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$553, DW_AT_name("all")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$554, DW_AT_name("bit")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$65	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$65, DW_AT_name("CANMSGID_BITS")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x02)
$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$555, DW_AT_name("EXTMSGID_L")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_EXTMSGID_L")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$555, DW_AT_bit_size(0x10)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$556, DW_AT_name("EXTMSGID_H")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_EXTMSGID_H")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$556, DW_AT_bit_size(0x02)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$557, DW_AT_name("STDMSGID")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_STDMSGID")
	.dwattr $C$DW$557, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$557, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$558, DW_AT_name("AAM")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_AAM")
	.dwattr $C$DW$558, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$558, DW_AT_bit_size(0x01)
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$559, DW_AT_name("AME")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_AME")
	.dwattr $C$DW$559, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$559, DW_AT_bit_size(0x01)
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$560, DW_AT_name("IDE")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_IDE")
	.dwattr $C$DW$560, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$560, DW_AT_bit_size(0x01)
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$66, DW_AT_name("CANMSGID_REG")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x02)
$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$561, DW_AT_name("all")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$562, DW_AT_name("bit")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$67, DW_AT_name("CANOPC_BITS")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x02)
$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$563, DW_AT_name("OPC0")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_OPC0")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$563, DW_AT_bit_size(0x01)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$564, DW_AT_name("OPC1")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_OPC1")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$565, DW_AT_name("OPC2")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_OPC2")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$566, DW_AT_name("OPC3")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_OPC3")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$567, DW_AT_name("OPC4")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_OPC4")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$567, DW_AT_bit_size(0x01)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$568, DW_AT_name("OPC5")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_OPC5")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$568, DW_AT_bit_size(0x01)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$569, DW_AT_name("OPC6")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_OPC6")
	.dwattr $C$DW$569, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$569, DW_AT_bit_size(0x01)
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$570, DW_AT_name("OPC7")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_OPC7")
	.dwattr $C$DW$570, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$570, DW_AT_bit_size(0x01)
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$571, DW_AT_name("OPC8")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_OPC8")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$571, DW_AT_bit_size(0x01)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$572, DW_AT_name("OPC9")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_OPC9")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$572, DW_AT_bit_size(0x01)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$573, DW_AT_name("OPC10")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_OPC10")
	.dwattr $C$DW$573, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$573, DW_AT_bit_size(0x01)
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$574, DW_AT_name("OPC11")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_OPC11")
	.dwattr $C$DW$574, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$574, DW_AT_bit_size(0x01)
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$575, DW_AT_name("OPC12")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_OPC12")
	.dwattr $C$DW$575, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$575, DW_AT_bit_size(0x01)
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$576, DW_AT_name("OPC13")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_OPC13")
	.dwattr $C$DW$576, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$576, DW_AT_bit_size(0x01)
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$577, DW_AT_name("OPC14")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_OPC14")
	.dwattr $C$DW$577, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$577, DW_AT_bit_size(0x01)
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$578, DW_AT_name("OPC15")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_OPC15")
	.dwattr $C$DW$578, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$578, DW_AT_bit_size(0x01)
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$579, DW_AT_name("OPC16")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_OPC16")
	.dwattr $C$DW$579, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$579, DW_AT_bit_size(0x01)
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$580, DW_AT_name("OPC17")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_OPC17")
	.dwattr $C$DW$580, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$580, DW_AT_bit_size(0x01)
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$581, DW_AT_name("OPC18")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_OPC18")
	.dwattr $C$DW$581, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$581, DW_AT_bit_size(0x01)
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$582, DW_AT_name("OPC19")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_OPC19")
	.dwattr $C$DW$582, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$582, DW_AT_bit_size(0x01)
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$583, DW_AT_name("OPC20")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_OPC20")
	.dwattr $C$DW$583, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$583, DW_AT_bit_size(0x01)
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$584, DW_AT_name("OPC21")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_OPC21")
	.dwattr $C$DW$584, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$584, DW_AT_bit_size(0x01)
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$585, DW_AT_name("OPC22")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_OPC22")
	.dwattr $C$DW$585, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$585, DW_AT_bit_size(0x01)
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$586, DW_AT_name("OPC23")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_OPC23")
	.dwattr $C$DW$586, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$586, DW_AT_bit_size(0x01)
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$587, DW_AT_name("OPC24")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_OPC24")
	.dwattr $C$DW$587, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$587, DW_AT_bit_size(0x01)
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$588, DW_AT_name("OPC25")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_OPC25")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$588, DW_AT_bit_size(0x01)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$589, DW_AT_name("OPC26")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_OPC26")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$589, DW_AT_bit_size(0x01)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$590, DW_AT_name("OPC27")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_OPC27")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$590, DW_AT_bit_size(0x01)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$591, DW_AT_name("OPC28")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_OPC28")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$591, DW_AT_bit_size(0x01)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$592, DW_AT_name("OPC29")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_OPC29")
	.dwattr $C$DW$592, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$592, DW_AT_bit_size(0x01)
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$593, DW_AT_name("OPC30")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_OPC30")
	.dwattr $C$DW$593, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$593, DW_AT_bit_size(0x01)
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$594, DW_AT_name("OPC31")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_OPC31")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$594, DW_AT_bit_size(0x01)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$68, DW_AT_name("CANOPC_REG")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x02)
$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$595, DW_AT_name("all")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$596, DW_AT_name("bit")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("CANREC_BITS")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x02)
$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$597, DW_AT_name("REC")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_REC")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$597, DW_AT_bit_size(0x08)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$598, DW_AT_name("rsvd1")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$598, DW_AT_bit_size(0x08)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$599, DW_AT_name("rsvd2")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$599, DW_AT_bit_size(0x10)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69


$C$DW$T$70	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$70, DW_AT_name("CANREC_REG")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x02)
$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$600, DW_AT_name("all")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$601, DW_AT_name("bit")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("CANRFP_BITS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x02)
$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$602, DW_AT_name("RFP0")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_RFP0")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$603, DW_AT_name("RFP1")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_RFP1")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$604, DW_AT_name("RFP2")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_RFP2")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$605, DW_AT_name("RFP3")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_RFP3")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$606, DW_AT_name("RFP4")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_RFP4")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$607, DW_AT_name("RFP5")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_RFP5")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$607, DW_AT_bit_size(0x01)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$608, DW_AT_name("RFP6")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_RFP6")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$608, DW_AT_bit_size(0x01)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$609, DW_AT_name("RFP7")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_RFP7")
	.dwattr $C$DW$609, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$609, DW_AT_bit_size(0x01)
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$610, DW_AT_name("RFP8")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_RFP8")
	.dwattr $C$DW$610, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$610, DW_AT_bit_size(0x01)
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$611, DW_AT_name("RFP9")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_RFP9")
	.dwattr $C$DW$611, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$611, DW_AT_bit_size(0x01)
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$612, DW_AT_name("RFP10")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_RFP10")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$612, DW_AT_bit_size(0x01)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$613, DW_AT_name("RFP11")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_RFP11")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$613, DW_AT_bit_size(0x01)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$614, DW_AT_name("RFP12")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_RFP12")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$614, DW_AT_bit_size(0x01)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$615, DW_AT_name("RFP13")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_RFP13")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$615, DW_AT_bit_size(0x01)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$616, DW_AT_name("RFP14")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_RFP14")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$616, DW_AT_bit_size(0x01)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$617, DW_AT_name("RFP15")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_RFP15")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$617, DW_AT_bit_size(0x01)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$618, DW_AT_name("RFP16")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_RFP16")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$618, DW_AT_bit_size(0x01)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$619, DW_AT_name("RFP17")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_RFP17")
	.dwattr $C$DW$619, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$619, DW_AT_bit_size(0x01)
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$620, DW_AT_name("RFP18")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_RFP18")
	.dwattr $C$DW$620, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$620, DW_AT_bit_size(0x01)
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$621, DW_AT_name("RFP19")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_RFP19")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$621, DW_AT_bit_size(0x01)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$622, DW_AT_name("RFP20")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_RFP20")
	.dwattr $C$DW$622, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$622, DW_AT_bit_size(0x01)
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$623, DW_AT_name("RFP21")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_RFP21")
	.dwattr $C$DW$623, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$623, DW_AT_bit_size(0x01)
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$624, DW_AT_name("RFP22")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_RFP22")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$624, DW_AT_bit_size(0x01)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$625, DW_AT_name("RFP23")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_RFP23")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$625, DW_AT_bit_size(0x01)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$626, DW_AT_name("RFP24")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_RFP24")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$626, DW_AT_bit_size(0x01)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$627, DW_AT_name("RFP25")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_RFP25")
	.dwattr $C$DW$627, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$627, DW_AT_bit_size(0x01)
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$628, DW_AT_name("RFP26")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_RFP26")
	.dwattr $C$DW$628, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$628, DW_AT_bit_size(0x01)
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$629, DW_AT_name("RFP27")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_RFP27")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$629, DW_AT_bit_size(0x01)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$630, DW_AT_name("RFP28")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_RFP28")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$630, DW_AT_bit_size(0x01)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$631, DW_AT_name("RFP29")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_RFP29")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$631, DW_AT_bit_size(0x01)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$632, DW_AT_name("RFP30")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_RFP30")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$632, DW_AT_bit_size(0x01)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$633, DW_AT_name("RFP31")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_RFP31")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$633, DW_AT_bit_size(0x01)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$72, DW_AT_name("CANRFP_REG")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x02)
$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$634, DW_AT_name("all")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$635, DW_AT_name("bit")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$73, DW_AT_name("CANRIOC_BITS")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x02)
$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$636, DW_AT_name("rsvd1")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$636, DW_AT_bit_size(0x03)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$637, DW_AT_name("RXFUNC")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_RXFUNC")
	.dwattr $C$DW$637, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$637, DW_AT_bit_size(0x01)
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$638, DW_AT_name("rsvd2")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$638, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$638, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$639, DW_AT_name("rsvd3")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$639, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$639, DW_AT_bit_size(0x10)
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$74, DW_AT_name("CANRIOC_REG")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x02)
$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$640, DW_AT_name("all")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$641, DW_AT_name("bit")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74


$C$DW$T$75	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$75, DW_AT_name("CANRML_BITS")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x02)
$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$642, DW_AT_name("RML0")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_RML0")
	.dwattr $C$DW$642, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$642, DW_AT_bit_size(0x01)
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$643, DW_AT_name("RML1")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_RML1")
	.dwattr $C$DW$643, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$643, DW_AT_bit_size(0x01)
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$644, DW_AT_name("RML2")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_RML2")
	.dwattr $C$DW$644, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$644, DW_AT_bit_size(0x01)
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$645, DW_AT_name("RML3")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_RML3")
	.dwattr $C$DW$645, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$645, DW_AT_bit_size(0x01)
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$646, DW_AT_name("RML4")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_RML4")
	.dwattr $C$DW$646, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$646, DW_AT_bit_size(0x01)
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$647, DW_AT_name("RML5")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_RML5")
	.dwattr $C$DW$647, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$647, DW_AT_bit_size(0x01)
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$648, DW_AT_name("RML6")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_RML6")
	.dwattr $C$DW$648, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$648, DW_AT_bit_size(0x01)
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$649, DW_AT_name("RML7")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_RML7")
	.dwattr $C$DW$649, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$649, DW_AT_bit_size(0x01)
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$650, DW_AT_name("RML8")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_RML8")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$651, DW_AT_name("RML9")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_RML9")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$651, DW_AT_bit_size(0x01)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$652, DW_AT_name("RML10")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_RML10")
	.dwattr $C$DW$652, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$652, DW_AT_bit_size(0x01)
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$653, DW_AT_name("RML11")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_RML11")
	.dwattr $C$DW$653, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$653, DW_AT_bit_size(0x01)
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$654, DW_AT_name("RML12")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_RML12")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$655, DW_AT_name("RML13")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_RML13")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$656, DW_AT_name("RML14")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_RML14")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$657, DW_AT_name("RML15")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_RML15")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$658, DW_AT_name("RML16")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_RML16")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$659, DW_AT_name("RML17")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_RML17")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$660, DW_AT_name("RML18")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_RML18")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$661, DW_AT_name("RML19")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_RML19")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$662, DW_AT_name("RML20")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_RML20")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$663, DW_AT_name("RML21")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_RML21")
	.dwattr $C$DW$663, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$663, DW_AT_bit_size(0x01)
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$664, DW_AT_name("RML22")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_RML22")
	.dwattr $C$DW$664, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$664, DW_AT_bit_size(0x01)
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$665, DW_AT_name("RML23")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_RML23")
	.dwattr $C$DW$665, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$665, DW_AT_bit_size(0x01)
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$666, DW_AT_name("RML24")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_RML24")
	.dwattr $C$DW$666, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$666, DW_AT_bit_size(0x01)
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$667, DW_AT_name("RML25")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_RML25")
	.dwattr $C$DW$667, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$667, DW_AT_bit_size(0x01)
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$668, DW_AT_name("RML26")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_RML26")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$668, DW_AT_bit_size(0x01)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$669, DW_AT_name("RML27")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_RML27")
	.dwattr $C$DW$669, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$669, DW_AT_bit_size(0x01)
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$670, DW_AT_name("RML28")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_RML28")
	.dwattr $C$DW$670, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$670, DW_AT_bit_size(0x01)
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$671, DW_AT_name("RML29")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_RML29")
	.dwattr $C$DW$671, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$671, DW_AT_bit_size(0x01)
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$672, DW_AT_name("RML30")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_RML30")
	.dwattr $C$DW$672, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$672, DW_AT_bit_size(0x01)
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$673, DW_AT_name("RML31")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_RML31")
	.dwattr $C$DW$673, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$673, DW_AT_bit_size(0x01)
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75


$C$DW$T$76	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$76, DW_AT_name("CANRML_REG")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x02)
$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$674, DW_AT_name("all")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$675, DW_AT_name("bit")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76


$C$DW$T$77	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$77, DW_AT_name("CANRMP_BITS")
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x02)
$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$676, DW_AT_name("RMP0")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_RMP0")
	.dwattr $C$DW$676, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$676, DW_AT_bit_size(0x01)
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$677, DW_AT_name("RMP1")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_RMP1")
	.dwattr $C$DW$677, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$677, DW_AT_bit_size(0x01)
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$678, DW_AT_name("RMP2")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_RMP2")
	.dwattr $C$DW$678, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$678, DW_AT_bit_size(0x01)
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$679, DW_AT_name("RMP3")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_RMP3")
	.dwattr $C$DW$679, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$679, DW_AT_bit_size(0x01)
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$680, DW_AT_name("RMP4")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_RMP4")
	.dwattr $C$DW$680, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$680, DW_AT_bit_size(0x01)
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$681, DW_AT_name("RMP5")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_RMP5")
	.dwattr $C$DW$681, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$681, DW_AT_bit_size(0x01)
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$682, DW_AT_name("RMP6")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_RMP6")
	.dwattr $C$DW$682, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$682, DW_AT_bit_size(0x01)
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$683, DW_AT_name("RMP7")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_RMP7")
	.dwattr $C$DW$683, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$683, DW_AT_bit_size(0x01)
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$684, DW_AT_name("RMP8")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_RMP8")
	.dwattr $C$DW$684, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$684, DW_AT_bit_size(0x01)
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$685, DW_AT_name("RMP9")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_RMP9")
	.dwattr $C$DW$685, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$685, DW_AT_bit_size(0x01)
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$686, DW_AT_name("RMP10")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_RMP10")
	.dwattr $C$DW$686, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$686, DW_AT_bit_size(0x01)
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$687, DW_AT_name("RMP11")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_RMP11")
	.dwattr $C$DW$687, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$687, DW_AT_bit_size(0x01)
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$688, DW_AT_name("RMP12")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_RMP12")
	.dwattr $C$DW$688, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$688, DW_AT_bit_size(0x01)
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$689, DW_AT_name("RMP13")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_RMP13")
	.dwattr $C$DW$689, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$689, DW_AT_bit_size(0x01)
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$690, DW_AT_name("RMP14")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_RMP14")
	.dwattr $C$DW$690, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$690, DW_AT_bit_size(0x01)
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$691, DW_AT_name("RMP15")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_RMP15")
	.dwattr $C$DW$691, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$691, DW_AT_bit_size(0x01)
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$692, DW_AT_name("RMP16")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_RMP16")
	.dwattr $C$DW$692, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$692, DW_AT_bit_size(0x01)
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$693, DW_AT_name("RMP17")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_RMP17")
	.dwattr $C$DW$693, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$693, DW_AT_bit_size(0x01)
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$694, DW_AT_name("RMP18")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_RMP18")
	.dwattr $C$DW$694, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$694, DW_AT_bit_size(0x01)
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$695, DW_AT_name("RMP19")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_RMP19")
	.dwattr $C$DW$695, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$695, DW_AT_bit_size(0x01)
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$696, DW_AT_name("RMP20")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_RMP20")
	.dwattr $C$DW$696, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$696, DW_AT_bit_size(0x01)
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$697, DW_AT_name("RMP21")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_RMP21")
	.dwattr $C$DW$697, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$697, DW_AT_bit_size(0x01)
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$698, DW_AT_name("RMP22")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_RMP22")
	.dwattr $C$DW$698, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$698, DW_AT_bit_size(0x01)
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$699, DW_AT_name("RMP23")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_RMP23")
	.dwattr $C$DW$699, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$699, DW_AT_bit_size(0x01)
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$700, DW_AT_name("RMP24")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_RMP24")
	.dwattr $C$DW$700, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$700, DW_AT_bit_size(0x01)
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$701, DW_AT_name("RMP25")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_RMP25")
	.dwattr $C$DW$701, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$701, DW_AT_bit_size(0x01)
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$702, DW_AT_name("RMP26")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_RMP26")
	.dwattr $C$DW$702, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$702, DW_AT_bit_size(0x01)
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$703, DW_AT_name("RMP27")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_RMP27")
	.dwattr $C$DW$703, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$703, DW_AT_bit_size(0x01)
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$704, DW_AT_name("RMP28")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_RMP28")
	.dwattr $C$DW$704, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$704, DW_AT_bit_size(0x01)
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$705, DW_AT_name("RMP29")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_RMP29")
	.dwattr $C$DW$705, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$705, DW_AT_bit_size(0x01)
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$706, DW_AT_name("RMP30")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_RMP30")
	.dwattr $C$DW$706, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$706, DW_AT_bit_size(0x01)
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$707, DW_AT_name("RMP31")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_RMP31")
	.dwattr $C$DW$707, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$707, DW_AT_bit_size(0x01)
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$77


$C$DW$T$78	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$78, DW_AT_name("CANRMP_REG")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x02)
$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$708, DW_AT_name("all")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$709, DW_AT_name("bit")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78


$C$DW$T$79	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$79, DW_AT_name("CANTA_BITS")
	.dwattr $C$DW$T$79, DW_AT_byte_size(0x02)
$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$710, DW_AT_name("TA0")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_TA0")
	.dwattr $C$DW$710, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$710, DW_AT_bit_size(0x01)
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$711, DW_AT_name("TA1")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_TA1")
	.dwattr $C$DW$711, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$711, DW_AT_bit_size(0x01)
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$712, DW_AT_name("TA2")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_TA2")
	.dwattr $C$DW$712, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$712, DW_AT_bit_size(0x01)
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$713, DW_AT_name("TA3")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_TA3")
	.dwattr $C$DW$713, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$713, DW_AT_bit_size(0x01)
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$714, DW_AT_name("TA4")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_TA4")
	.dwattr $C$DW$714, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$714, DW_AT_bit_size(0x01)
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$715, DW_AT_name("TA5")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_TA5")
	.dwattr $C$DW$715, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$715, DW_AT_bit_size(0x01)
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$716, DW_AT_name("TA6")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_TA6")
	.dwattr $C$DW$716, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$716, DW_AT_bit_size(0x01)
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$717, DW_AT_name("TA7")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_TA7")
	.dwattr $C$DW$717, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$717, DW_AT_bit_size(0x01)
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$718, DW_AT_name("TA8")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_TA8")
	.dwattr $C$DW$718, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$718, DW_AT_bit_size(0x01)
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$719, DW_AT_name("TA9")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_TA9")
	.dwattr $C$DW$719, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$719, DW_AT_bit_size(0x01)
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$720, DW_AT_name("TA10")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_TA10")
	.dwattr $C$DW$720, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$720, DW_AT_bit_size(0x01)
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$721, DW_AT_name("TA11")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_TA11")
	.dwattr $C$DW$721, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$721, DW_AT_bit_size(0x01)
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$722	.dwtag  DW_TAG_member
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$722, DW_AT_name("TA12")
	.dwattr $C$DW$722, DW_AT_TI_symbol_name("_TA12")
	.dwattr $C$DW$722, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$722, DW_AT_bit_size(0x01)
	.dwattr $C$DW$722, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$722, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$723, DW_AT_name("TA13")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_TA13")
	.dwattr $C$DW$723, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$723, DW_AT_bit_size(0x01)
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$724	.dwtag  DW_TAG_member
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$724, DW_AT_name("TA14")
	.dwattr $C$DW$724, DW_AT_TI_symbol_name("_TA14")
	.dwattr $C$DW$724, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$724, DW_AT_bit_size(0x01)
	.dwattr $C$DW$724, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$724, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$725, DW_AT_name("TA15")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_TA15")
	.dwattr $C$DW$725, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$725, DW_AT_bit_size(0x01)
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$726, DW_AT_name("TA16")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_TA16")
	.dwattr $C$DW$726, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$726, DW_AT_bit_size(0x01)
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$727, DW_AT_name("TA17")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_TA17")
	.dwattr $C$DW$727, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$727, DW_AT_bit_size(0x01)
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$728, DW_AT_name("TA18")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_TA18")
	.dwattr $C$DW$728, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$728, DW_AT_bit_size(0x01)
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$729, DW_AT_name("TA19")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_TA19")
	.dwattr $C$DW$729, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$729, DW_AT_bit_size(0x01)
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$730	.dwtag  DW_TAG_member
	.dwattr $C$DW$730, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$730, DW_AT_name("TA20")
	.dwattr $C$DW$730, DW_AT_TI_symbol_name("_TA20")
	.dwattr $C$DW$730, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$730, DW_AT_bit_size(0x01)
	.dwattr $C$DW$730, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$730, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$731, DW_AT_name("TA21")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_TA21")
	.dwattr $C$DW$731, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$731, DW_AT_bit_size(0x01)
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$732, DW_AT_name("TA22")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_TA22")
	.dwattr $C$DW$732, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$732, DW_AT_bit_size(0x01)
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$733, DW_AT_name("TA23")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_TA23")
	.dwattr $C$DW$733, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$733, DW_AT_bit_size(0x01)
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$734, DW_AT_name("TA24")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_TA24")
	.dwattr $C$DW$734, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$734, DW_AT_bit_size(0x01)
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$735, DW_AT_name("TA25")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_TA25")
	.dwattr $C$DW$735, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$735, DW_AT_bit_size(0x01)
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$736, DW_AT_name("TA26")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_TA26")
	.dwattr $C$DW$736, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$736, DW_AT_bit_size(0x01)
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$737, DW_AT_name("TA27")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_TA27")
	.dwattr $C$DW$737, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$737, DW_AT_bit_size(0x01)
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$738, DW_AT_name("TA28")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_TA28")
	.dwattr $C$DW$738, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$738, DW_AT_bit_size(0x01)
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$739, DW_AT_name("TA29")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_TA29")
	.dwattr $C$DW$739, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$739, DW_AT_bit_size(0x01)
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$740, DW_AT_name("TA30")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_TA30")
	.dwattr $C$DW$740, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$740, DW_AT_bit_size(0x01)
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$741, DW_AT_name("TA31")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_TA31")
	.dwattr $C$DW$741, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$741, DW_AT_bit_size(0x01)
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$79


$C$DW$T$80	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$80, DW_AT_name("CANTA_REG")
	.dwattr $C$DW$T$80, DW_AT_byte_size(0x02)
$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$742, DW_AT_name("all")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$743, DW_AT_name("bit")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$80


$C$DW$T$81	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$81, DW_AT_name("CANTEC_BITS")
	.dwattr $C$DW$T$81, DW_AT_byte_size(0x02)
$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$744, DW_AT_name("TEC")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_TEC")
	.dwattr $C$DW$744, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$744, DW_AT_bit_size(0x08)
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$745, DW_AT_name("rsvd1")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$745, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$745, DW_AT_bit_size(0x08)
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$746, DW_AT_name("rsvd2")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$746, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$746, DW_AT_bit_size(0x10)
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$81


$C$DW$T$82	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$82, DW_AT_name("CANTEC_REG")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x02)
$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$747, DW_AT_name("all")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$748, DW_AT_name("bit")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82


$C$DW$T$83	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$83, DW_AT_name("CANTIOC_BITS")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x02)
$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$749, DW_AT_name("rsvd1")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$749, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$749, DW_AT_bit_size(0x03)
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$750, DW_AT_name("TXFUNC")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_TXFUNC")
	.dwattr $C$DW$750, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$750, DW_AT_bit_size(0x01)
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$751, DW_AT_name("rsvd2")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$751, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$751, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$752, DW_AT_name("rsvd3")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$752, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$752, DW_AT_bit_size(0x10)
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$84, DW_AT_name("CANTIOC_REG")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x02)
$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$753, DW_AT_name("all")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$754, DW_AT_name("bit")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$85, DW_AT_name("CANTOC_BITS")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x02)
$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$755, DW_AT_name("TOC0")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_TOC0")
	.dwattr $C$DW$755, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$755, DW_AT_bit_size(0x01)
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$756, DW_AT_name("TOC1")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_TOC1")
	.dwattr $C$DW$756, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$756, DW_AT_bit_size(0x01)
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$757, DW_AT_name("TOC2")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_TOC2")
	.dwattr $C$DW$757, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$757, DW_AT_bit_size(0x01)
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$758, DW_AT_name("TOC3")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_TOC3")
	.dwattr $C$DW$758, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$758, DW_AT_bit_size(0x01)
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$759, DW_AT_name("TOC4")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_TOC4")
	.dwattr $C$DW$759, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$759, DW_AT_bit_size(0x01)
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$760, DW_AT_name("TOC5")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_TOC5")
	.dwattr $C$DW$760, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$760, DW_AT_bit_size(0x01)
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$761, DW_AT_name("TOC6")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_TOC6")
	.dwattr $C$DW$761, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$761, DW_AT_bit_size(0x01)
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$762, DW_AT_name("TOC7")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_TOC7")
	.dwattr $C$DW$762, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$762, DW_AT_bit_size(0x01)
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$763, DW_AT_name("TOC8")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_TOC8")
	.dwattr $C$DW$763, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$763, DW_AT_bit_size(0x01)
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$764, DW_AT_name("TOC9")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_TOC9")
	.dwattr $C$DW$764, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$764, DW_AT_bit_size(0x01)
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$765, DW_AT_name("TOC10")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_TOC10")
	.dwattr $C$DW$765, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$765, DW_AT_bit_size(0x01)
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$766, DW_AT_name("TOC11")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_TOC11")
	.dwattr $C$DW$766, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$766, DW_AT_bit_size(0x01)
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$767, DW_AT_name("TOC12")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_TOC12")
	.dwattr $C$DW$767, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$767, DW_AT_bit_size(0x01)
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$768, DW_AT_name("TOC13")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_TOC13")
	.dwattr $C$DW$768, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$768, DW_AT_bit_size(0x01)
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$769, DW_AT_name("TOC14")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_TOC14")
	.dwattr $C$DW$769, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$769, DW_AT_bit_size(0x01)
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$770, DW_AT_name("TOC15")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_TOC15")
	.dwattr $C$DW$770, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$770, DW_AT_bit_size(0x01)
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$771, DW_AT_name("TOC16")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_TOC16")
	.dwattr $C$DW$771, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$771, DW_AT_bit_size(0x01)
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$772, DW_AT_name("TOC17")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_TOC17")
	.dwattr $C$DW$772, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$772, DW_AT_bit_size(0x01)
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$773, DW_AT_name("TOC18")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_TOC18")
	.dwattr $C$DW$773, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$773, DW_AT_bit_size(0x01)
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$774, DW_AT_name("TOC19")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_TOC19")
	.dwattr $C$DW$774, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$774, DW_AT_bit_size(0x01)
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$775, DW_AT_name("TOC20")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_TOC20")
	.dwattr $C$DW$775, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$775, DW_AT_bit_size(0x01)
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$776, DW_AT_name("TOC21")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_TOC21")
	.dwattr $C$DW$776, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$776, DW_AT_bit_size(0x01)
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$777, DW_AT_name("TOC22")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_TOC22")
	.dwattr $C$DW$777, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$777, DW_AT_bit_size(0x01)
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$778, DW_AT_name("TOC23")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_TOC23")
	.dwattr $C$DW$778, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$778, DW_AT_bit_size(0x01)
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$779, DW_AT_name("TOC24")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_TOC24")
	.dwattr $C$DW$779, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$779, DW_AT_bit_size(0x01)
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$780, DW_AT_name("TOC25")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_TOC25")
	.dwattr $C$DW$780, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$780, DW_AT_bit_size(0x01)
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$781, DW_AT_name("TOC26")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_TOC26")
	.dwattr $C$DW$781, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$781, DW_AT_bit_size(0x01)
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$782, DW_AT_name("TOC27")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_TOC27")
	.dwattr $C$DW$782, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$782, DW_AT_bit_size(0x01)
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$783, DW_AT_name("TOC28")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_TOC28")
	.dwattr $C$DW$783, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$783, DW_AT_bit_size(0x01)
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$784, DW_AT_name("TOC29")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_TOC29")
	.dwattr $C$DW$784, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$784, DW_AT_bit_size(0x01)
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$785, DW_AT_name("TOC30")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_TOC30")
	.dwattr $C$DW$785, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$785, DW_AT_bit_size(0x01)
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$786, DW_AT_name("TOC31")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_TOC31")
	.dwattr $C$DW$786, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$786, DW_AT_bit_size(0x01)
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$86, DW_AT_name("CANTOC_REG")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x02)
$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$787, DW_AT_name("all")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$788, DW_AT_name("bit")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86


$C$DW$T$87	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$87, DW_AT_name("CANTOS_BITS")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x02)
$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$789, DW_AT_name("TOS0")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_TOS0")
	.dwattr $C$DW$789, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$789, DW_AT_bit_size(0x01)
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$790, DW_AT_name("TOS1")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_TOS1")
	.dwattr $C$DW$790, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$790, DW_AT_bit_size(0x01)
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$791, DW_AT_name("TOS2")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_TOS2")
	.dwattr $C$DW$791, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$791, DW_AT_bit_size(0x01)
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$792, DW_AT_name("TOS3")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_TOS3")
	.dwattr $C$DW$792, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$792, DW_AT_bit_size(0x01)
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$793, DW_AT_name("TOS4")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_TOS4")
	.dwattr $C$DW$793, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$793, DW_AT_bit_size(0x01)
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$794, DW_AT_name("TOS5")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_TOS5")
	.dwattr $C$DW$794, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$794, DW_AT_bit_size(0x01)
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$795, DW_AT_name("TOS6")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_TOS6")
	.dwattr $C$DW$795, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$795, DW_AT_bit_size(0x01)
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$796, DW_AT_name("TOS7")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_TOS7")
	.dwattr $C$DW$796, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$796, DW_AT_bit_size(0x01)
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$797, DW_AT_name("TOS8")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_TOS8")
	.dwattr $C$DW$797, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$797, DW_AT_bit_size(0x01)
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$798, DW_AT_name("TOS9")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_TOS9")
	.dwattr $C$DW$798, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$798, DW_AT_bit_size(0x01)
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$799, DW_AT_name("TOS10")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_TOS10")
	.dwattr $C$DW$799, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$799, DW_AT_bit_size(0x01)
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$800, DW_AT_name("TOS11")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_TOS11")
	.dwattr $C$DW$800, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$800, DW_AT_bit_size(0x01)
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$801, DW_AT_name("TOS12")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_TOS12")
	.dwattr $C$DW$801, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$801, DW_AT_bit_size(0x01)
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$802, DW_AT_name("TOS13")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_TOS13")
	.dwattr $C$DW$802, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$802, DW_AT_bit_size(0x01)
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$803, DW_AT_name("TOS14")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_TOS14")
	.dwattr $C$DW$803, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$803, DW_AT_bit_size(0x01)
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$804, DW_AT_name("TOS15")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_TOS15")
	.dwattr $C$DW$804, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$804, DW_AT_bit_size(0x01)
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$805, DW_AT_name("TOS16")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_TOS16")
	.dwattr $C$DW$805, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$805, DW_AT_bit_size(0x01)
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$806, DW_AT_name("TOS17")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_TOS17")
	.dwattr $C$DW$806, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$806, DW_AT_bit_size(0x01)
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$807, DW_AT_name("TOS18")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_TOS18")
	.dwattr $C$DW$807, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$807, DW_AT_bit_size(0x01)
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$808, DW_AT_name("TOS19")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_TOS19")
	.dwattr $C$DW$808, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$808, DW_AT_bit_size(0x01)
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$809, DW_AT_name("TOS20")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_TOS20")
	.dwattr $C$DW$809, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$809, DW_AT_bit_size(0x01)
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$810, DW_AT_name("TOS21")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_TOS21")
	.dwattr $C$DW$810, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$810, DW_AT_bit_size(0x01)
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$811, DW_AT_name("TOS22")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_TOS22")
	.dwattr $C$DW$811, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$811, DW_AT_bit_size(0x01)
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$812, DW_AT_name("TOS23")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_TOS23")
	.dwattr $C$DW$812, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$812, DW_AT_bit_size(0x01)
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$813, DW_AT_name("TOS24")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_TOS24")
	.dwattr $C$DW$813, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$813, DW_AT_bit_size(0x01)
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$814, DW_AT_name("TOS25")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_TOS25")
	.dwattr $C$DW$814, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$814, DW_AT_bit_size(0x01)
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$815, DW_AT_name("TOS26")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_TOS26")
	.dwattr $C$DW$815, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$815, DW_AT_bit_size(0x01)
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$816, DW_AT_name("TOS27")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_TOS27")
	.dwattr $C$DW$816, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$816, DW_AT_bit_size(0x01)
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$817, DW_AT_name("TOS28")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_TOS28")
	.dwattr $C$DW$817, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$817, DW_AT_bit_size(0x01)
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$818, DW_AT_name("TOS29")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_TOS29")
	.dwattr $C$DW$818, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$818, DW_AT_bit_size(0x01)
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$819, DW_AT_name("TOS30")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_TOS30")
	.dwattr $C$DW$819, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$819, DW_AT_bit_size(0x01)
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$820, DW_AT_name("TOS31")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_TOS31")
	.dwattr $C$DW$820, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$820, DW_AT_bit_size(0x01)
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$88, DW_AT_name("CANTOS_REG")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x02)
$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$821, DW_AT_name("all")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$822, DW_AT_name("bit")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$89, DW_AT_name("CANTRR_BITS")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x02)
$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$823, DW_AT_name("TRR0")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_TRR0")
	.dwattr $C$DW$823, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$823, DW_AT_bit_size(0x01)
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$824, DW_AT_name("TRR1")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_TRR1")
	.dwattr $C$DW$824, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$824, DW_AT_bit_size(0x01)
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$825, DW_AT_name("TRR2")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_TRR2")
	.dwattr $C$DW$825, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$825, DW_AT_bit_size(0x01)
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$826, DW_AT_name("TRR3")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_TRR3")
	.dwattr $C$DW$826, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$826, DW_AT_bit_size(0x01)
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$827, DW_AT_name("TRR4")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_TRR4")
	.dwattr $C$DW$827, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$827, DW_AT_bit_size(0x01)
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$828	.dwtag  DW_TAG_member
	.dwattr $C$DW$828, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$828, DW_AT_name("TRR5")
	.dwattr $C$DW$828, DW_AT_TI_symbol_name("_TRR5")
	.dwattr $C$DW$828, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$828, DW_AT_bit_size(0x01)
	.dwattr $C$DW$828, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$828, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$829, DW_AT_name("TRR6")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_TRR6")
	.dwattr $C$DW$829, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$829, DW_AT_bit_size(0x01)
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$830, DW_AT_name("TRR7")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_TRR7")
	.dwattr $C$DW$830, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$830, DW_AT_bit_size(0x01)
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$831, DW_AT_name("TRR8")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_TRR8")
	.dwattr $C$DW$831, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$831, DW_AT_bit_size(0x01)
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$832	.dwtag  DW_TAG_member
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$832, DW_AT_name("TRR9")
	.dwattr $C$DW$832, DW_AT_TI_symbol_name("_TRR9")
	.dwattr $C$DW$832, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$832, DW_AT_bit_size(0x01)
	.dwattr $C$DW$832, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$832, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$833	.dwtag  DW_TAG_member
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$833, DW_AT_name("TRR10")
	.dwattr $C$DW$833, DW_AT_TI_symbol_name("_TRR10")
	.dwattr $C$DW$833, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$833, DW_AT_bit_size(0x01)
	.dwattr $C$DW$833, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$833, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$834	.dwtag  DW_TAG_member
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$834, DW_AT_name("TRR11")
	.dwattr $C$DW$834, DW_AT_TI_symbol_name("_TRR11")
	.dwattr $C$DW$834, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$834, DW_AT_bit_size(0x01)
	.dwattr $C$DW$834, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$834, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$835	.dwtag  DW_TAG_member
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$835, DW_AT_name("TRR12")
	.dwattr $C$DW$835, DW_AT_TI_symbol_name("_TRR12")
	.dwattr $C$DW$835, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$835, DW_AT_bit_size(0x01)
	.dwattr $C$DW$835, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$835, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$836, DW_AT_name("TRR13")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_TRR13")
	.dwattr $C$DW$836, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$836, DW_AT_bit_size(0x01)
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$837, DW_AT_name("TRR14")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_TRR14")
	.dwattr $C$DW$837, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$837, DW_AT_bit_size(0x01)
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$838, DW_AT_name("TRR15")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_TRR15")
	.dwattr $C$DW$838, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$838, DW_AT_bit_size(0x01)
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$839, DW_AT_name("TRR16")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_TRR16")
	.dwattr $C$DW$839, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$839, DW_AT_bit_size(0x01)
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$840	.dwtag  DW_TAG_member
	.dwattr $C$DW$840, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$840, DW_AT_name("TRR17")
	.dwattr $C$DW$840, DW_AT_TI_symbol_name("_TRR17")
	.dwattr $C$DW$840, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$840, DW_AT_bit_size(0x01)
	.dwattr $C$DW$840, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$840, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$841	.dwtag  DW_TAG_member
	.dwattr $C$DW$841, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$841, DW_AT_name("TRR18")
	.dwattr $C$DW$841, DW_AT_TI_symbol_name("_TRR18")
	.dwattr $C$DW$841, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$841, DW_AT_bit_size(0x01)
	.dwattr $C$DW$841, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$841, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$842	.dwtag  DW_TAG_member
	.dwattr $C$DW$842, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$842, DW_AT_name("TRR19")
	.dwattr $C$DW$842, DW_AT_TI_symbol_name("_TRR19")
	.dwattr $C$DW$842, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$842, DW_AT_bit_size(0x01)
	.dwattr $C$DW$842, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$842, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$843	.dwtag  DW_TAG_member
	.dwattr $C$DW$843, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$843, DW_AT_name("TRR20")
	.dwattr $C$DW$843, DW_AT_TI_symbol_name("_TRR20")
	.dwattr $C$DW$843, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$843, DW_AT_bit_size(0x01)
	.dwattr $C$DW$843, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$843, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$844	.dwtag  DW_TAG_member
	.dwattr $C$DW$844, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$844, DW_AT_name("TRR21")
	.dwattr $C$DW$844, DW_AT_TI_symbol_name("_TRR21")
	.dwattr $C$DW$844, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$844, DW_AT_bit_size(0x01)
	.dwattr $C$DW$844, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$844, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$845	.dwtag  DW_TAG_member
	.dwattr $C$DW$845, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$845, DW_AT_name("TRR22")
	.dwattr $C$DW$845, DW_AT_TI_symbol_name("_TRR22")
	.dwattr $C$DW$845, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$845, DW_AT_bit_size(0x01)
	.dwattr $C$DW$845, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$845, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$846	.dwtag  DW_TAG_member
	.dwattr $C$DW$846, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$846, DW_AT_name("TRR23")
	.dwattr $C$DW$846, DW_AT_TI_symbol_name("_TRR23")
	.dwattr $C$DW$846, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$846, DW_AT_bit_size(0x01)
	.dwattr $C$DW$846, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$846, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$847	.dwtag  DW_TAG_member
	.dwattr $C$DW$847, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$847, DW_AT_name("TRR24")
	.dwattr $C$DW$847, DW_AT_TI_symbol_name("_TRR24")
	.dwattr $C$DW$847, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$847, DW_AT_bit_size(0x01)
	.dwattr $C$DW$847, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$847, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$848	.dwtag  DW_TAG_member
	.dwattr $C$DW$848, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$848, DW_AT_name("TRR25")
	.dwattr $C$DW$848, DW_AT_TI_symbol_name("_TRR25")
	.dwattr $C$DW$848, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$848, DW_AT_bit_size(0x01)
	.dwattr $C$DW$848, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$848, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$849	.dwtag  DW_TAG_member
	.dwattr $C$DW$849, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$849, DW_AT_name("TRR26")
	.dwattr $C$DW$849, DW_AT_TI_symbol_name("_TRR26")
	.dwattr $C$DW$849, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$849, DW_AT_bit_size(0x01)
	.dwattr $C$DW$849, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$849, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$850	.dwtag  DW_TAG_member
	.dwattr $C$DW$850, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$850, DW_AT_name("TRR27")
	.dwattr $C$DW$850, DW_AT_TI_symbol_name("_TRR27")
	.dwattr $C$DW$850, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$850, DW_AT_bit_size(0x01)
	.dwattr $C$DW$850, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$850, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$851	.dwtag  DW_TAG_member
	.dwattr $C$DW$851, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$851, DW_AT_name("TRR28")
	.dwattr $C$DW$851, DW_AT_TI_symbol_name("_TRR28")
	.dwattr $C$DW$851, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$851, DW_AT_bit_size(0x01)
	.dwattr $C$DW$851, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$851, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$852	.dwtag  DW_TAG_member
	.dwattr $C$DW$852, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$852, DW_AT_name("TRR29")
	.dwattr $C$DW$852, DW_AT_TI_symbol_name("_TRR29")
	.dwattr $C$DW$852, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$852, DW_AT_bit_size(0x01)
	.dwattr $C$DW$852, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$852, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$853	.dwtag  DW_TAG_member
	.dwattr $C$DW$853, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$853, DW_AT_name("TRR30")
	.dwattr $C$DW$853, DW_AT_TI_symbol_name("_TRR30")
	.dwattr $C$DW$853, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$853, DW_AT_bit_size(0x01)
	.dwattr $C$DW$853, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$853, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$854	.dwtag  DW_TAG_member
	.dwattr $C$DW$854, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$854, DW_AT_name("TRR31")
	.dwattr $C$DW$854, DW_AT_TI_symbol_name("_TRR31")
	.dwattr $C$DW$854, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$854, DW_AT_bit_size(0x01)
	.dwattr $C$DW$854, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$854, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$90, DW_AT_name("CANTRR_REG")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x02)
$C$DW$855	.dwtag  DW_TAG_member
	.dwattr $C$DW$855, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$855, DW_AT_name("all")
	.dwattr $C$DW$855, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$855, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$855, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$856	.dwtag  DW_TAG_member
	.dwattr $C$DW$856, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$856, DW_AT_name("bit")
	.dwattr $C$DW$856, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$856, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$856, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$91, DW_AT_name("CANTRS_BITS")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x02)
$C$DW$857	.dwtag  DW_TAG_member
	.dwattr $C$DW$857, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$857, DW_AT_name("TRS0")
	.dwattr $C$DW$857, DW_AT_TI_symbol_name("_TRS0")
	.dwattr $C$DW$857, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$857, DW_AT_bit_size(0x01)
	.dwattr $C$DW$857, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$857, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$858	.dwtag  DW_TAG_member
	.dwattr $C$DW$858, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$858, DW_AT_name("TRS1")
	.dwattr $C$DW$858, DW_AT_TI_symbol_name("_TRS1")
	.dwattr $C$DW$858, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$858, DW_AT_bit_size(0x01)
	.dwattr $C$DW$858, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$858, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$859	.dwtag  DW_TAG_member
	.dwattr $C$DW$859, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$859, DW_AT_name("TRS2")
	.dwattr $C$DW$859, DW_AT_TI_symbol_name("_TRS2")
	.dwattr $C$DW$859, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$859, DW_AT_bit_size(0x01)
	.dwattr $C$DW$859, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$859, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$860	.dwtag  DW_TAG_member
	.dwattr $C$DW$860, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$860, DW_AT_name("TRS3")
	.dwattr $C$DW$860, DW_AT_TI_symbol_name("_TRS3")
	.dwattr $C$DW$860, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$860, DW_AT_bit_size(0x01)
	.dwattr $C$DW$860, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$860, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$861	.dwtag  DW_TAG_member
	.dwattr $C$DW$861, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$861, DW_AT_name("TRS4")
	.dwattr $C$DW$861, DW_AT_TI_symbol_name("_TRS4")
	.dwattr $C$DW$861, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$861, DW_AT_bit_size(0x01)
	.dwattr $C$DW$861, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$861, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$862	.dwtag  DW_TAG_member
	.dwattr $C$DW$862, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$862, DW_AT_name("TRS5")
	.dwattr $C$DW$862, DW_AT_TI_symbol_name("_TRS5")
	.dwattr $C$DW$862, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$862, DW_AT_bit_size(0x01)
	.dwattr $C$DW$862, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$862, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$863	.dwtag  DW_TAG_member
	.dwattr $C$DW$863, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$863, DW_AT_name("TRS6")
	.dwattr $C$DW$863, DW_AT_TI_symbol_name("_TRS6")
	.dwattr $C$DW$863, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$863, DW_AT_bit_size(0x01)
	.dwattr $C$DW$863, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$863, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$864	.dwtag  DW_TAG_member
	.dwattr $C$DW$864, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$864, DW_AT_name("TRS7")
	.dwattr $C$DW$864, DW_AT_TI_symbol_name("_TRS7")
	.dwattr $C$DW$864, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$864, DW_AT_bit_size(0x01)
	.dwattr $C$DW$864, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$864, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$865	.dwtag  DW_TAG_member
	.dwattr $C$DW$865, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$865, DW_AT_name("TRS8")
	.dwattr $C$DW$865, DW_AT_TI_symbol_name("_TRS8")
	.dwattr $C$DW$865, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$865, DW_AT_bit_size(0x01)
	.dwattr $C$DW$865, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$865, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$866	.dwtag  DW_TAG_member
	.dwattr $C$DW$866, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$866, DW_AT_name("TRS9")
	.dwattr $C$DW$866, DW_AT_TI_symbol_name("_TRS9")
	.dwattr $C$DW$866, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$866, DW_AT_bit_size(0x01)
	.dwattr $C$DW$866, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$866, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$867	.dwtag  DW_TAG_member
	.dwattr $C$DW$867, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$867, DW_AT_name("TRS10")
	.dwattr $C$DW$867, DW_AT_TI_symbol_name("_TRS10")
	.dwattr $C$DW$867, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$867, DW_AT_bit_size(0x01)
	.dwattr $C$DW$867, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$867, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$868	.dwtag  DW_TAG_member
	.dwattr $C$DW$868, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$868, DW_AT_name("TRS11")
	.dwattr $C$DW$868, DW_AT_TI_symbol_name("_TRS11")
	.dwattr $C$DW$868, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$868, DW_AT_bit_size(0x01)
	.dwattr $C$DW$868, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$868, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$869	.dwtag  DW_TAG_member
	.dwattr $C$DW$869, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$869, DW_AT_name("TRS12")
	.dwattr $C$DW$869, DW_AT_TI_symbol_name("_TRS12")
	.dwattr $C$DW$869, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$869, DW_AT_bit_size(0x01)
	.dwattr $C$DW$869, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$869, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$870	.dwtag  DW_TAG_member
	.dwattr $C$DW$870, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$870, DW_AT_name("TRS13")
	.dwattr $C$DW$870, DW_AT_TI_symbol_name("_TRS13")
	.dwattr $C$DW$870, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$870, DW_AT_bit_size(0x01)
	.dwattr $C$DW$870, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$870, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$871	.dwtag  DW_TAG_member
	.dwattr $C$DW$871, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$871, DW_AT_name("TRS14")
	.dwattr $C$DW$871, DW_AT_TI_symbol_name("_TRS14")
	.dwattr $C$DW$871, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$871, DW_AT_bit_size(0x01)
	.dwattr $C$DW$871, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$871, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$872	.dwtag  DW_TAG_member
	.dwattr $C$DW$872, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$872, DW_AT_name("TRS15")
	.dwattr $C$DW$872, DW_AT_TI_symbol_name("_TRS15")
	.dwattr $C$DW$872, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$872, DW_AT_bit_size(0x01)
	.dwattr $C$DW$872, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$872, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$873	.dwtag  DW_TAG_member
	.dwattr $C$DW$873, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$873, DW_AT_name("TRS16")
	.dwattr $C$DW$873, DW_AT_TI_symbol_name("_TRS16")
	.dwattr $C$DW$873, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$873, DW_AT_bit_size(0x01)
	.dwattr $C$DW$873, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$873, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$874	.dwtag  DW_TAG_member
	.dwattr $C$DW$874, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$874, DW_AT_name("TRS17")
	.dwattr $C$DW$874, DW_AT_TI_symbol_name("_TRS17")
	.dwattr $C$DW$874, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$874, DW_AT_bit_size(0x01)
	.dwattr $C$DW$874, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$874, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$875	.dwtag  DW_TAG_member
	.dwattr $C$DW$875, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$875, DW_AT_name("TRS18")
	.dwattr $C$DW$875, DW_AT_TI_symbol_name("_TRS18")
	.dwattr $C$DW$875, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$875, DW_AT_bit_size(0x01)
	.dwattr $C$DW$875, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$875, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$876	.dwtag  DW_TAG_member
	.dwattr $C$DW$876, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$876, DW_AT_name("TRS19")
	.dwattr $C$DW$876, DW_AT_TI_symbol_name("_TRS19")
	.dwattr $C$DW$876, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$876, DW_AT_bit_size(0x01)
	.dwattr $C$DW$876, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$876, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$877	.dwtag  DW_TAG_member
	.dwattr $C$DW$877, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$877, DW_AT_name("TRS20")
	.dwattr $C$DW$877, DW_AT_TI_symbol_name("_TRS20")
	.dwattr $C$DW$877, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$877, DW_AT_bit_size(0x01)
	.dwattr $C$DW$877, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$877, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$878	.dwtag  DW_TAG_member
	.dwattr $C$DW$878, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$878, DW_AT_name("TRS21")
	.dwattr $C$DW$878, DW_AT_TI_symbol_name("_TRS21")
	.dwattr $C$DW$878, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$878, DW_AT_bit_size(0x01)
	.dwattr $C$DW$878, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$878, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$879	.dwtag  DW_TAG_member
	.dwattr $C$DW$879, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$879, DW_AT_name("TRS22")
	.dwattr $C$DW$879, DW_AT_TI_symbol_name("_TRS22")
	.dwattr $C$DW$879, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$879, DW_AT_bit_size(0x01)
	.dwattr $C$DW$879, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$879, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$880	.dwtag  DW_TAG_member
	.dwattr $C$DW$880, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$880, DW_AT_name("TRS23")
	.dwattr $C$DW$880, DW_AT_TI_symbol_name("_TRS23")
	.dwattr $C$DW$880, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$880, DW_AT_bit_size(0x01)
	.dwattr $C$DW$880, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$880, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$881	.dwtag  DW_TAG_member
	.dwattr $C$DW$881, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$881, DW_AT_name("TRS24")
	.dwattr $C$DW$881, DW_AT_TI_symbol_name("_TRS24")
	.dwattr $C$DW$881, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$881, DW_AT_bit_size(0x01)
	.dwattr $C$DW$881, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$881, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$882	.dwtag  DW_TAG_member
	.dwattr $C$DW$882, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$882, DW_AT_name("TRS25")
	.dwattr $C$DW$882, DW_AT_TI_symbol_name("_TRS25")
	.dwattr $C$DW$882, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$882, DW_AT_bit_size(0x01)
	.dwattr $C$DW$882, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$882, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$883	.dwtag  DW_TAG_member
	.dwattr $C$DW$883, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$883, DW_AT_name("TRS26")
	.dwattr $C$DW$883, DW_AT_TI_symbol_name("_TRS26")
	.dwattr $C$DW$883, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$883, DW_AT_bit_size(0x01)
	.dwattr $C$DW$883, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$883, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$884	.dwtag  DW_TAG_member
	.dwattr $C$DW$884, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$884, DW_AT_name("TRS27")
	.dwattr $C$DW$884, DW_AT_TI_symbol_name("_TRS27")
	.dwattr $C$DW$884, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$884, DW_AT_bit_size(0x01)
	.dwattr $C$DW$884, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$884, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$885	.dwtag  DW_TAG_member
	.dwattr $C$DW$885, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$885, DW_AT_name("TRS28")
	.dwattr $C$DW$885, DW_AT_TI_symbol_name("_TRS28")
	.dwattr $C$DW$885, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$885, DW_AT_bit_size(0x01)
	.dwattr $C$DW$885, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$885, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$886	.dwtag  DW_TAG_member
	.dwattr $C$DW$886, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$886, DW_AT_name("TRS29")
	.dwattr $C$DW$886, DW_AT_TI_symbol_name("_TRS29")
	.dwattr $C$DW$886, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$886, DW_AT_bit_size(0x01)
	.dwattr $C$DW$886, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$886, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$887	.dwtag  DW_TAG_member
	.dwattr $C$DW$887, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$887, DW_AT_name("TRS30")
	.dwattr $C$DW$887, DW_AT_TI_symbol_name("_TRS30")
	.dwattr $C$DW$887, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$887, DW_AT_bit_size(0x01)
	.dwattr $C$DW$887, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$887, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$888	.dwtag  DW_TAG_member
	.dwattr $C$DW$888, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$888, DW_AT_name("TRS31")
	.dwattr $C$DW$888, DW_AT_TI_symbol_name("_TRS31")
	.dwattr $C$DW$888, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$888, DW_AT_bit_size(0x01)
	.dwattr $C$DW$888, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$888, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$92, DW_AT_name("CANTRS_REG")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x02)
$C$DW$889	.dwtag  DW_TAG_member
	.dwattr $C$DW$889, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$889, DW_AT_name("all")
	.dwattr $C$DW$889, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$889, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$889, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$890	.dwtag  DW_TAG_member
	.dwattr $C$DW$890, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$890, DW_AT_name("bit")
	.dwattr $C$DW$890, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$890, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$890, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$93, DW_AT_name("ECAN_MBOXES")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x100)
$C$DW$891	.dwtag  DW_TAG_member
	.dwattr $C$DW$891, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$891, DW_AT_name("MBOX0")
	.dwattr $C$DW$891, DW_AT_TI_symbol_name("_MBOX0")
	.dwattr $C$DW$891, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$891, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$892	.dwtag  DW_TAG_member
	.dwattr $C$DW$892, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$892, DW_AT_name("MBOX1")
	.dwattr $C$DW$892, DW_AT_TI_symbol_name("_MBOX1")
	.dwattr $C$DW$892, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$892, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$893	.dwtag  DW_TAG_member
	.dwattr $C$DW$893, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$893, DW_AT_name("MBOX2")
	.dwattr $C$DW$893, DW_AT_TI_symbol_name("_MBOX2")
	.dwattr $C$DW$893, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$893, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$894	.dwtag  DW_TAG_member
	.dwattr $C$DW$894, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$894, DW_AT_name("MBOX3")
	.dwattr $C$DW$894, DW_AT_TI_symbol_name("_MBOX3")
	.dwattr $C$DW$894, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$894, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$895	.dwtag  DW_TAG_member
	.dwattr $C$DW$895, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$895, DW_AT_name("MBOX4")
	.dwattr $C$DW$895, DW_AT_TI_symbol_name("_MBOX4")
	.dwattr $C$DW$895, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$895, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$896	.dwtag  DW_TAG_member
	.dwattr $C$DW$896, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$896, DW_AT_name("MBOX5")
	.dwattr $C$DW$896, DW_AT_TI_symbol_name("_MBOX5")
	.dwattr $C$DW$896, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$896, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$897	.dwtag  DW_TAG_member
	.dwattr $C$DW$897, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$897, DW_AT_name("MBOX6")
	.dwattr $C$DW$897, DW_AT_TI_symbol_name("_MBOX6")
	.dwattr $C$DW$897, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$897, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$898	.dwtag  DW_TAG_member
	.dwattr $C$DW$898, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$898, DW_AT_name("MBOX7")
	.dwattr $C$DW$898, DW_AT_TI_symbol_name("_MBOX7")
	.dwattr $C$DW$898, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$898, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$899	.dwtag  DW_TAG_member
	.dwattr $C$DW$899, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$899, DW_AT_name("MBOX8")
	.dwattr $C$DW$899, DW_AT_TI_symbol_name("_MBOX8")
	.dwattr $C$DW$899, DW_AT_data_member_location[DW_OP_plus_uconst 0x40]
	.dwattr $C$DW$899, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$900	.dwtag  DW_TAG_member
	.dwattr $C$DW$900, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$900, DW_AT_name("MBOX9")
	.dwattr $C$DW$900, DW_AT_TI_symbol_name("_MBOX9")
	.dwattr $C$DW$900, DW_AT_data_member_location[DW_OP_plus_uconst 0x48]
	.dwattr $C$DW$900, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$901	.dwtag  DW_TAG_member
	.dwattr $C$DW$901, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$901, DW_AT_name("MBOX10")
	.dwattr $C$DW$901, DW_AT_TI_symbol_name("_MBOX10")
	.dwattr $C$DW$901, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$901, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$902	.dwtag  DW_TAG_member
	.dwattr $C$DW$902, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$902, DW_AT_name("MBOX11")
	.dwattr $C$DW$902, DW_AT_TI_symbol_name("_MBOX11")
	.dwattr $C$DW$902, DW_AT_data_member_location[DW_OP_plus_uconst 0x58]
	.dwattr $C$DW$902, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$903	.dwtag  DW_TAG_member
	.dwattr $C$DW$903, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$903, DW_AT_name("MBOX12")
	.dwattr $C$DW$903, DW_AT_TI_symbol_name("_MBOX12")
	.dwattr $C$DW$903, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$903, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$904	.dwtag  DW_TAG_member
	.dwattr $C$DW$904, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$904, DW_AT_name("MBOX13")
	.dwattr $C$DW$904, DW_AT_TI_symbol_name("_MBOX13")
	.dwattr $C$DW$904, DW_AT_data_member_location[DW_OP_plus_uconst 0x68]
	.dwattr $C$DW$904, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$905	.dwtag  DW_TAG_member
	.dwattr $C$DW$905, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$905, DW_AT_name("MBOX14")
	.dwattr $C$DW$905, DW_AT_TI_symbol_name("_MBOX14")
	.dwattr $C$DW$905, DW_AT_data_member_location[DW_OP_plus_uconst 0x70]
	.dwattr $C$DW$905, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$906	.dwtag  DW_TAG_member
	.dwattr $C$DW$906, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$906, DW_AT_name("MBOX15")
	.dwattr $C$DW$906, DW_AT_TI_symbol_name("_MBOX15")
	.dwattr $C$DW$906, DW_AT_data_member_location[DW_OP_plus_uconst 0x78]
	.dwattr $C$DW$906, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$907	.dwtag  DW_TAG_member
	.dwattr $C$DW$907, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$907, DW_AT_name("MBOX16")
	.dwattr $C$DW$907, DW_AT_TI_symbol_name("_MBOX16")
	.dwattr $C$DW$907, DW_AT_data_member_location[DW_OP_plus_uconst 0x80]
	.dwattr $C$DW$907, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$908	.dwtag  DW_TAG_member
	.dwattr $C$DW$908, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$908, DW_AT_name("MBOX17")
	.dwattr $C$DW$908, DW_AT_TI_symbol_name("_MBOX17")
	.dwattr $C$DW$908, DW_AT_data_member_location[DW_OP_plus_uconst 0x88]
	.dwattr $C$DW$908, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$909	.dwtag  DW_TAG_member
	.dwattr $C$DW$909, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$909, DW_AT_name("MBOX18")
	.dwattr $C$DW$909, DW_AT_TI_symbol_name("_MBOX18")
	.dwattr $C$DW$909, DW_AT_data_member_location[DW_OP_plus_uconst 0x90]
	.dwattr $C$DW$909, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$910	.dwtag  DW_TAG_member
	.dwattr $C$DW$910, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$910, DW_AT_name("MBOX19")
	.dwattr $C$DW$910, DW_AT_TI_symbol_name("_MBOX19")
	.dwattr $C$DW$910, DW_AT_data_member_location[DW_OP_plus_uconst 0x98]
	.dwattr $C$DW$910, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$911	.dwtag  DW_TAG_member
	.dwattr $C$DW$911, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$911, DW_AT_name("MBOX20")
	.dwattr $C$DW$911, DW_AT_TI_symbol_name("_MBOX20")
	.dwattr $C$DW$911, DW_AT_data_member_location[DW_OP_plus_uconst 0xa0]
	.dwattr $C$DW$911, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$912	.dwtag  DW_TAG_member
	.dwattr $C$DW$912, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$912, DW_AT_name("MBOX21")
	.dwattr $C$DW$912, DW_AT_TI_symbol_name("_MBOX21")
	.dwattr $C$DW$912, DW_AT_data_member_location[DW_OP_plus_uconst 0xa8]
	.dwattr $C$DW$912, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$913	.dwtag  DW_TAG_member
	.dwattr $C$DW$913, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$913, DW_AT_name("MBOX22")
	.dwattr $C$DW$913, DW_AT_TI_symbol_name("_MBOX22")
	.dwattr $C$DW$913, DW_AT_data_member_location[DW_OP_plus_uconst 0xb0]
	.dwattr $C$DW$913, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$914	.dwtag  DW_TAG_member
	.dwattr $C$DW$914, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$914, DW_AT_name("MBOX23")
	.dwattr $C$DW$914, DW_AT_TI_symbol_name("_MBOX23")
	.dwattr $C$DW$914, DW_AT_data_member_location[DW_OP_plus_uconst 0xb8]
	.dwattr $C$DW$914, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$915	.dwtag  DW_TAG_member
	.dwattr $C$DW$915, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$915, DW_AT_name("MBOX24")
	.dwattr $C$DW$915, DW_AT_TI_symbol_name("_MBOX24")
	.dwattr $C$DW$915, DW_AT_data_member_location[DW_OP_plus_uconst 0xc0]
	.dwattr $C$DW$915, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$916	.dwtag  DW_TAG_member
	.dwattr $C$DW$916, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$916, DW_AT_name("MBOX25")
	.dwattr $C$DW$916, DW_AT_TI_symbol_name("_MBOX25")
	.dwattr $C$DW$916, DW_AT_data_member_location[DW_OP_plus_uconst 0xc8]
	.dwattr $C$DW$916, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$917	.dwtag  DW_TAG_member
	.dwattr $C$DW$917, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$917, DW_AT_name("MBOX26")
	.dwattr $C$DW$917, DW_AT_TI_symbol_name("_MBOX26")
	.dwattr $C$DW$917, DW_AT_data_member_location[DW_OP_plus_uconst 0xd0]
	.dwattr $C$DW$917, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$918	.dwtag  DW_TAG_member
	.dwattr $C$DW$918, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$918, DW_AT_name("MBOX27")
	.dwattr $C$DW$918, DW_AT_TI_symbol_name("_MBOX27")
	.dwattr $C$DW$918, DW_AT_data_member_location[DW_OP_plus_uconst 0xd8]
	.dwattr $C$DW$918, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$919	.dwtag  DW_TAG_member
	.dwattr $C$DW$919, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$919, DW_AT_name("MBOX28")
	.dwattr $C$DW$919, DW_AT_TI_symbol_name("_MBOX28")
	.dwattr $C$DW$919, DW_AT_data_member_location[DW_OP_plus_uconst 0xe0]
	.dwattr $C$DW$919, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$920	.dwtag  DW_TAG_member
	.dwattr $C$DW$920, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$920, DW_AT_name("MBOX29")
	.dwattr $C$DW$920, DW_AT_TI_symbol_name("_MBOX29")
	.dwattr $C$DW$920, DW_AT_data_member_location[DW_OP_plus_uconst 0xe8]
	.dwattr $C$DW$920, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$921	.dwtag  DW_TAG_member
	.dwattr $C$DW$921, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$921, DW_AT_name("MBOX30")
	.dwattr $C$DW$921, DW_AT_TI_symbol_name("_MBOX30")
	.dwattr $C$DW$921, DW_AT_data_member_location[DW_OP_plus_uconst 0xf0]
	.dwattr $C$DW$921, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$922	.dwtag  DW_TAG_member
	.dwattr $C$DW$922, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$922, DW_AT_name("MBOX31")
	.dwattr $C$DW$922, DW_AT_TI_symbol_name("_MBOX31")
	.dwattr $C$DW$922, DW_AT_data_member_location[DW_OP_plus_uconst 0xf8]
	.dwattr $C$DW$922, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93

$C$DW$923	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$923, DW_AT_type(*$C$DW$T$93)

$C$DW$T$210	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$210, DW_AT_type(*$C$DW$923)

$C$DW$T$211	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$211, DW_AT_type(*$C$DW$T$210)
	.dwattr $C$DW$T$211, DW_AT_address_class(0x20)


$C$DW$T$94	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$94, DW_AT_name("ECAN_REGS")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x34)
$C$DW$924	.dwtag  DW_TAG_member
	.dwattr $C$DW$924, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$924, DW_AT_name("CANME")
	.dwattr $C$DW$924, DW_AT_TI_symbol_name("_CANME")
	.dwattr $C$DW$924, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$924, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$925	.dwtag  DW_TAG_member
	.dwattr $C$DW$925, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$925, DW_AT_name("CANMD")
	.dwattr $C$DW$925, DW_AT_TI_symbol_name("_CANMD")
	.dwattr $C$DW$925, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$925, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$926	.dwtag  DW_TAG_member
	.dwattr $C$DW$926, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$926, DW_AT_name("CANTRS")
	.dwattr $C$DW$926, DW_AT_TI_symbol_name("_CANTRS")
	.dwattr $C$DW$926, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$926, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$927	.dwtag  DW_TAG_member
	.dwattr $C$DW$927, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$927, DW_AT_name("CANTRR")
	.dwattr $C$DW$927, DW_AT_TI_symbol_name("_CANTRR")
	.dwattr $C$DW$927, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$927, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$928	.dwtag  DW_TAG_member
	.dwattr $C$DW$928, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$928, DW_AT_name("CANTA")
	.dwattr $C$DW$928, DW_AT_TI_symbol_name("_CANTA")
	.dwattr $C$DW$928, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$928, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$929	.dwtag  DW_TAG_member
	.dwattr $C$DW$929, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$929, DW_AT_name("CANAA")
	.dwattr $C$DW$929, DW_AT_TI_symbol_name("_CANAA")
	.dwattr $C$DW$929, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$929, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$930	.dwtag  DW_TAG_member
	.dwattr $C$DW$930, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$930, DW_AT_name("CANRMP")
	.dwattr $C$DW$930, DW_AT_TI_symbol_name("_CANRMP")
	.dwattr $C$DW$930, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$930, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$931	.dwtag  DW_TAG_member
	.dwattr $C$DW$931, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$931, DW_AT_name("CANRML")
	.dwattr $C$DW$931, DW_AT_TI_symbol_name("_CANRML")
	.dwattr $C$DW$931, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$931, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$932	.dwtag  DW_TAG_member
	.dwattr $C$DW$932, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$932, DW_AT_name("CANRFP")
	.dwattr $C$DW$932, DW_AT_TI_symbol_name("_CANRFP")
	.dwattr $C$DW$932, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$932, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$933	.dwtag  DW_TAG_member
	.dwattr $C$DW$933, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$933, DW_AT_name("CANGAM")
	.dwattr $C$DW$933, DW_AT_TI_symbol_name("_CANGAM")
	.dwattr $C$DW$933, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$933, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$934	.dwtag  DW_TAG_member
	.dwattr $C$DW$934, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$934, DW_AT_name("CANMC")
	.dwattr $C$DW$934, DW_AT_TI_symbol_name("_CANMC")
	.dwattr $C$DW$934, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$934, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$935	.dwtag  DW_TAG_member
	.dwattr $C$DW$935, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$935, DW_AT_name("CANBTC")
	.dwattr $C$DW$935, DW_AT_TI_symbol_name("_CANBTC")
	.dwattr $C$DW$935, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$935, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$936	.dwtag  DW_TAG_member
	.dwattr $C$DW$936, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$936, DW_AT_name("CANES")
	.dwattr $C$DW$936, DW_AT_TI_symbol_name("_CANES")
	.dwattr $C$DW$936, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$936, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$937	.dwtag  DW_TAG_member
	.dwattr $C$DW$937, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$937, DW_AT_name("CANTEC")
	.dwattr $C$DW$937, DW_AT_TI_symbol_name("_CANTEC")
	.dwattr $C$DW$937, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$937, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$938	.dwtag  DW_TAG_member
	.dwattr $C$DW$938, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$938, DW_AT_name("CANREC")
	.dwattr $C$DW$938, DW_AT_TI_symbol_name("_CANREC")
	.dwattr $C$DW$938, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$938, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$939	.dwtag  DW_TAG_member
	.dwattr $C$DW$939, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$939, DW_AT_name("CANGIF0")
	.dwattr $C$DW$939, DW_AT_TI_symbol_name("_CANGIF0")
	.dwattr $C$DW$939, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$939, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$940	.dwtag  DW_TAG_member
	.dwattr $C$DW$940, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$940, DW_AT_name("CANGIM")
	.dwattr $C$DW$940, DW_AT_TI_symbol_name("_CANGIM")
	.dwattr $C$DW$940, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$940, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$941	.dwtag  DW_TAG_member
	.dwattr $C$DW$941, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$941, DW_AT_name("CANGIF1")
	.dwattr $C$DW$941, DW_AT_TI_symbol_name("_CANGIF1")
	.dwattr $C$DW$941, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$941, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$942	.dwtag  DW_TAG_member
	.dwattr $C$DW$942, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$942, DW_AT_name("CANMIM")
	.dwattr $C$DW$942, DW_AT_TI_symbol_name("_CANMIM")
	.dwattr $C$DW$942, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$942, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$943	.dwtag  DW_TAG_member
	.dwattr $C$DW$943, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$943, DW_AT_name("CANMIL")
	.dwattr $C$DW$943, DW_AT_TI_symbol_name("_CANMIL")
	.dwattr $C$DW$943, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$943, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$944	.dwtag  DW_TAG_member
	.dwattr $C$DW$944, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$944, DW_AT_name("CANOPC")
	.dwattr $C$DW$944, DW_AT_TI_symbol_name("_CANOPC")
	.dwattr $C$DW$944, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$944, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$945	.dwtag  DW_TAG_member
	.dwattr $C$DW$945, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$945, DW_AT_name("CANTIOC")
	.dwattr $C$DW$945, DW_AT_TI_symbol_name("_CANTIOC")
	.dwattr $C$DW$945, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$945, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$946	.dwtag  DW_TAG_member
	.dwattr $C$DW$946, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$946, DW_AT_name("CANRIOC")
	.dwattr $C$DW$946, DW_AT_TI_symbol_name("_CANRIOC")
	.dwattr $C$DW$946, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$946, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$947	.dwtag  DW_TAG_member
	.dwattr $C$DW$947, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$947, DW_AT_name("CANTSC")
	.dwattr $C$DW$947, DW_AT_TI_symbol_name("_CANTSC")
	.dwattr $C$DW$947, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$947, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$948	.dwtag  DW_TAG_member
	.dwattr $C$DW$948, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$948, DW_AT_name("CANTOC")
	.dwattr $C$DW$948, DW_AT_TI_symbol_name("_CANTOC")
	.dwattr $C$DW$948, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$948, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$949	.dwtag  DW_TAG_member
	.dwattr $C$DW$949, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$949, DW_AT_name("CANTOS")
	.dwattr $C$DW$949, DW_AT_TI_symbol_name("_CANTOS")
	.dwattr $C$DW$949, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$949, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94

$C$DW$950	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$950, DW_AT_type(*$C$DW$T$94)

$C$DW$T$212	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$212, DW_AT_type(*$C$DW$950)

$C$DW$T$213	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$213, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$T$213, DW_AT_address_class(0x20)


$C$DW$T$95	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$95, DW_AT_name("LAM_REGS")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x40)
$C$DW$951	.dwtag  DW_TAG_member
	.dwattr $C$DW$951, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$951, DW_AT_name("LAM0")
	.dwattr $C$DW$951, DW_AT_TI_symbol_name("_LAM0")
	.dwattr $C$DW$951, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$951, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$952	.dwtag  DW_TAG_member
	.dwattr $C$DW$952, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$952, DW_AT_name("LAM1")
	.dwattr $C$DW$952, DW_AT_TI_symbol_name("_LAM1")
	.dwattr $C$DW$952, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$952, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$953	.dwtag  DW_TAG_member
	.dwattr $C$DW$953, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$953, DW_AT_name("LAM2")
	.dwattr $C$DW$953, DW_AT_TI_symbol_name("_LAM2")
	.dwattr $C$DW$953, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$953, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$954	.dwtag  DW_TAG_member
	.dwattr $C$DW$954, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$954, DW_AT_name("LAM3")
	.dwattr $C$DW$954, DW_AT_TI_symbol_name("_LAM3")
	.dwattr $C$DW$954, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$954, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$955	.dwtag  DW_TAG_member
	.dwattr $C$DW$955, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$955, DW_AT_name("LAM4")
	.dwattr $C$DW$955, DW_AT_TI_symbol_name("_LAM4")
	.dwattr $C$DW$955, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$955, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$956	.dwtag  DW_TAG_member
	.dwattr $C$DW$956, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$956, DW_AT_name("LAM5")
	.dwattr $C$DW$956, DW_AT_TI_symbol_name("_LAM5")
	.dwattr $C$DW$956, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$956, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$957	.dwtag  DW_TAG_member
	.dwattr $C$DW$957, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$957, DW_AT_name("LAM6")
	.dwattr $C$DW$957, DW_AT_TI_symbol_name("_LAM6")
	.dwattr $C$DW$957, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$957, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$958	.dwtag  DW_TAG_member
	.dwattr $C$DW$958, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$958, DW_AT_name("LAM7")
	.dwattr $C$DW$958, DW_AT_TI_symbol_name("_LAM7")
	.dwattr $C$DW$958, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$958, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$959	.dwtag  DW_TAG_member
	.dwattr $C$DW$959, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$959, DW_AT_name("LAM8")
	.dwattr $C$DW$959, DW_AT_TI_symbol_name("_LAM8")
	.dwattr $C$DW$959, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$959, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$960	.dwtag  DW_TAG_member
	.dwattr $C$DW$960, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$960, DW_AT_name("LAM9")
	.dwattr $C$DW$960, DW_AT_TI_symbol_name("_LAM9")
	.dwattr $C$DW$960, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$960, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$961	.dwtag  DW_TAG_member
	.dwattr $C$DW$961, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$961, DW_AT_name("LAM10")
	.dwattr $C$DW$961, DW_AT_TI_symbol_name("_LAM10")
	.dwattr $C$DW$961, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$961, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$962	.dwtag  DW_TAG_member
	.dwattr $C$DW$962, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$962, DW_AT_name("LAM11")
	.dwattr $C$DW$962, DW_AT_TI_symbol_name("_LAM11")
	.dwattr $C$DW$962, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$962, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$963	.dwtag  DW_TAG_member
	.dwattr $C$DW$963, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$963, DW_AT_name("LAM12")
	.dwattr $C$DW$963, DW_AT_TI_symbol_name("_LAM12")
	.dwattr $C$DW$963, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$963, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$964	.dwtag  DW_TAG_member
	.dwattr $C$DW$964, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$964, DW_AT_name("LAM13")
	.dwattr $C$DW$964, DW_AT_TI_symbol_name("_LAM13")
	.dwattr $C$DW$964, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$964, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$965	.dwtag  DW_TAG_member
	.dwattr $C$DW$965, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$965, DW_AT_name("LAM14")
	.dwattr $C$DW$965, DW_AT_TI_symbol_name("_LAM14")
	.dwattr $C$DW$965, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$965, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$966	.dwtag  DW_TAG_member
	.dwattr $C$DW$966, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$966, DW_AT_name("LAM15")
	.dwattr $C$DW$966, DW_AT_TI_symbol_name("_LAM15")
	.dwattr $C$DW$966, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$966, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$967	.dwtag  DW_TAG_member
	.dwattr $C$DW$967, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$967, DW_AT_name("LAM16")
	.dwattr $C$DW$967, DW_AT_TI_symbol_name("_LAM16")
	.dwattr $C$DW$967, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$967, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$968	.dwtag  DW_TAG_member
	.dwattr $C$DW$968, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$968, DW_AT_name("LAM17")
	.dwattr $C$DW$968, DW_AT_TI_symbol_name("_LAM17")
	.dwattr $C$DW$968, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$968, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$969	.dwtag  DW_TAG_member
	.dwattr $C$DW$969, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$969, DW_AT_name("LAM18")
	.dwattr $C$DW$969, DW_AT_TI_symbol_name("_LAM18")
	.dwattr $C$DW$969, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$969, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$970	.dwtag  DW_TAG_member
	.dwattr $C$DW$970, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$970, DW_AT_name("LAM19")
	.dwattr $C$DW$970, DW_AT_TI_symbol_name("_LAM19")
	.dwattr $C$DW$970, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$970, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$971	.dwtag  DW_TAG_member
	.dwattr $C$DW$971, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$971, DW_AT_name("LAM20")
	.dwattr $C$DW$971, DW_AT_TI_symbol_name("_LAM20")
	.dwattr $C$DW$971, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$971, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$972	.dwtag  DW_TAG_member
	.dwattr $C$DW$972, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$972, DW_AT_name("LAM21")
	.dwattr $C$DW$972, DW_AT_TI_symbol_name("_LAM21")
	.dwattr $C$DW$972, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$972, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$973	.dwtag  DW_TAG_member
	.dwattr $C$DW$973, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$973, DW_AT_name("LAM22")
	.dwattr $C$DW$973, DW_AT_TI_symbol_name("_LAM22")
	.dwattr $C$DW$973, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$973, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$974	.dwtag  DW_TAG_member
	.dwattr $C$DW$974, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$974, DW_AT_name("LAM23")
	.dwattr $C$DW$974, DW_AT_TI_symbol_name("_LAM23")
	.dwattr $C$DW$974, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$974, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$975	.dwtag  DW_TAG_member
	.dwattr $C$DW$975, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$975, DW_AT_name("LAM24")
	.dwattr $C$DW$975, DW_AT_TI_symbol_name("_LAM24")
	.dwattr $C$DW$975, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$975, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$976	.dwtag  DW_TAG_member
	.dwattr $C$DW$976, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$976, DW_AT_name("LAM25")
	.dwattr $C$DW$976, DW_AT_TI_symbol_name("_LAM25")
	.dwattr $C$DW$976, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$976, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$977	.dwtag  DW_TAG_member
	.dwattr $C$DW$977, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$977, DW_AT_name("LAM26")
	.dwattr $C$DW$977, DW_AT_TI_symbol_name("_LAM26")
	.dwattr $C$DW$977, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$977, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$978	.dwtag  DW_TAG_member
	.dwattr $C$DW$978, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$978, DW_AT_name("LAM27")
	.dwattr $C$DW$978, DW_AT_TI_symbol_name("_LAM27")
	.dwattr $C$DW$978, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$978, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$979	.dwtag  DW_TAG_member
	.dwattr $C$DW$979, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$979, DW_AT_name("LAM28")
	.dwattr $C$DW$979, DW_AT_TI_symbol_name("_LAM28")
	.dwattr $C$DW$979, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$979, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$980	.dwtag  DW_TAG_member
	.dwattr $C$DW$980, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$980, DW_AT_name("LAM29")
	.dwattr $C$DW$980, DW_AT_TI_symbol_name("_LAM29")
	.dwattr $C$DW$980, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$980, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$981	.dwtag  DW_TAG_member
	.dwattr $C$DW$981, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$981, DW_AT_name("LAM30")
	.dwattr $C$DW$981, DW_AT_TI_symbol_name("_LAM30")
	.dwattr $C$DW$981, DW_AT_data_member_location[DW_OP_plus_uconst 0x3c]
	.dwattr $C$DW$981, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$982	.dwtag  DW_TAG_member
	.dwattr $C$DW$982, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$982, DW_AT_name("LAM31")
	.dwattr $C$DW$982, DW_AT_TI_symbol_name("_LAM31")
	.dwattr $C$DW$982, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$982, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95

$C$DW$983	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$983, DW_AT_type(*$C$DW$T$95)

$C$DW$T$214	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$214, DW_AT_type(*$C$DW$983)


$C$DW$T$96	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$96, DW_AT_name("MBOX")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x08)
$C$DW$984	.dwtag  DW_TAG_member
	.dwattr $C$DW$984, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$984, DW_AT_name("MSGID")
	.dwattr $C$DW$984, DW_AT_TI_symbol_name("_MSGID")
	.dwattr $C$DW$984, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$984, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$985	.dwtag  DW_TAG_member
	.dwattr $C$DW$985, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$985, DW_AT_name("MSGCTRL")
	.dwattr $C$DW$985, DW_AT_TI_symbol_name("_MSGCTRL")
	.dwattr $C$DW$985, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$985, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$986	.dwtag  DW_TAG_member
	.dwattr $C$DW$986, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$986, DW_AT_name("MDL")
	.dwattr $C$DW$986, DW_AT_TI_symbol_name("_MDL")
	.dwattr $C$DW$986, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$986, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$987	.dwtag  DW_TAG_member
	.dwattr $C$DW$987, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$987, DW_AT_name("MDH")
	.dwattr $C$DW$987, DW_AT_TI_symbol_name("_MDH")
	.dwattr $C$DW$987, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$987, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96

$C$DW$988	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$988, DW_AT_type(*$C$DW$T$96)

$C$DW$T$215	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$215, DW_AT_type(*$C$DW$988)

$C$DW$T$216	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$216, DW_AT_type(*$C$DW$T$215)
	.dwattr $C$DW$T$216, DW_AT_address_class(0x20)


$C$DW$T$97	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$97, DW_AT_name("MOTO_REGS")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x40)
$C$DW$989	.dwtag  DW_TAG_member
	.dwattr $C$DW$989, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$989, DW_AT_name("MOTO0")
	.dwattr $C$DW$989, DW_AT_TI_symbol_name("_MOTO0")
	.dwattr $C$DW$989, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$989, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$990	.dwtag  DW_TAG_member
	.dwattr $C$DW$990, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$990, DW_AT_name("MOTO1")
	.dwattr $C$DW$990, DW_AT_TI_symbol_name("_MOTO1")
	.dwattr $C$DW$990, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$990, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$991	.dwtag  DW_TAG_member
	.dwattr $C$DW$991, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$991, DW_AT_name("MOTO2")
	.dwattr $C$DW$991, DW_AT_TI_symbol_name("_MOTO2")
	.dwattr $C$DW$991, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$991, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$992	.dwtag  DW_TAG_member
	.dwattr $C$DW$992, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$992, DW_AT_name("MOTO3")
	.dwattr $C$DW$992, DW_AT_TI_symbol_name("_MOTO3")
	.dwattr $C$DW$992, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$992, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$993	.dwtag  DW_TAG_member
	.dwattr $C$DW$993, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$993, DW_AT_name("MOTO4")
	.dwattr $C$DW$993, DW_AT_TI_symbol_name("_MOTO4")
	.dwattr $C$DW$993, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$993, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$994	.dwtag  DW_TAG_member
	.dwattr $C$DW$994, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$994, DW_AT_name("MOTO5")
	.dwattr $C$DW$994, DW_AT_TI_symbol_name("_MOTO5")
	.dwattr $C$DW$994, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$994, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$995	.dwtag  DW_TAG_member
	.dwattr $C$DW$995, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$995, DW_AT_name("MOTO6")
	.dwattr $C$DW$995, DW_AT_TI_symbol_name("_MOTO6")
	.dwattr $C$DW$995, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$995, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$996	.dwtag  DW_TAG_member
	.dwattr $C$DW$996, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$996, DW_AT_name("MOTO7")
	.dwattr $C$DW$996, DW_AT_TI_symbol_name("_MOTO7")
	.dwattr $C$DW$996, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$996, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$997	.dwtag  DW_TAG_member
	.dwattr $C$DW$997, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$997, DW_AT_name("MOTO8")
	.dwattr $C$DW$997, DW_AT_TI_symbol_name("_MOTO8")
	.dwattr $C$DW$997, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$997, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$998	.dwtag  DW_TAG_member
	.dwattr $C$DW$998, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$998, DW_AT_name("MOTO9")
	.dwattr $C$DW$998, DW_AT_TI_symbol_name("_MOTO9")
	.dwattr $C$DW$998, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$998, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$999	.dwtag  DW_TAG_member
	.dwattr $C$DW$999, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$999, DW_AT_name("MOTO10")
	.dwattr $C$DW$999, DW_AT_TI_symbol_name("_MOTO10")
	.dwattr $C$DW$999, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$999, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1000	.dwtag  DW_TAG_member
	.dwattr $C$DW$1000, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1000, DW_AT_name("MOTO11")
	.dwattr $C$DW$1000, DW_AT_TI_symbol_name("_MOTO11")
	.dwattr $C$DW$1000, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1000, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1001	.dwtag  DW_TAG_member
	.dwattr $C$DW$1001, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1001, DW_AT_name("MOTO12")
	.dwattr $C$DW$1001, DW_AT_TI_symbol_name("_MOTO12")
	.dwattr $C$DW$1001, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$1001, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1002	.dwtag  DW_TAG_member
	.dwattr $C$DW$1002, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1002, DW_AT_name("MOTO13")
	.dwattr $C$DW$1002, DW_AT_TI_symbol_name("_MOTO13")
	.dwattr $C$DW$1002, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$1002, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1003	.dwtag  DW_TAG_member
	.dwattr $C$DW$1003, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1003, DW_AT_name("MOTO14")
	.dwattr $C$DW$1003, DW_AT_TI_symbol_name("_MOTO14")
	.dwattr $C$DW$1003, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$1003, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1004	.dwtag  DW_TAG_member
	.dwattr $C$DW$1004, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1004, DW_AT_name("MOTO15")
	.dwattr $C$DW$1004, DW_AT_TI_symbol_name("_MOTO15")
	.dwattr $C$DW$1004, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$1004, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1005	.dwtag  DW_TAG_member
	.dwattr $C$DW$1005, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1005, DW_AT_name("MOTO16")
	.dwattr $C$DW$1005, DW_AT_TI_symbol_name("_MOTO16")
	.dwattr $C$DW$1005, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$1005, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1006	.dwtag  DW_TAG_member
	.dwattr $C$DW$1006, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1006, DW_AT_name("MOTO17")
	.dwattr $C$DW$1006, DW_AT_TI_symbol_name("_MOTO17")
	.dwattr $C$DW$1006, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$1006, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1007	.dwtag  DW_TAG_member
	.dwattr $C$DW$1007, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1007, DW_AT_name("MOTO18")
	.dwattr $C$DW$1007, DW_AT_TI_symbol_name("_MOTO18")
	.dwattr $C$DW$1007, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$1007, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1008	.dwtag  DW_TAG_member
	.dwattr $C$DW$1008, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1008, DW_AT_name("MOTO19")
	.dwattr $C$DW$1008, DW_AT_TI_symbol_name("_MOTO19")
	.dwattr $C$DW$1008, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$1008, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1009	.dwtag  DW_TAG_member
	.dwattr $C$DW$1009, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1009, DW_AT_name("MOTO20")
	.dwattr $C$DW$1009, DW_AT_TI_symbol_name("_MOTO20")
	.dwattr $C$DW$1009, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$1009, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1010	.dwtag  DW_TAG_member
	.dwattr $C$DW$1010, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1010, DW_AT_name("MOTO21")
	.dwattr $C$DW$1010, DW_AT_TI_symbol_name("_MOTO21")
	.dwattr $C$DW$1010, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$1010, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1011	.dwtag  DW_TAG_member
	.dwattr $C$DW$1011, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1011, DW_AT_name("MOTO22")
	.dwattr $C$DW$1011, DW_AT_TI_symbol_name("_MOTO22")
	.dwattr $C$DW$1011, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$1011, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1012	.dwtag  DW_TAG_member
	.dwattr $C$DW$1012, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1012, DW_AT_name("MOTO23")
	.dwattr $C$DW$1012, DW_AT_TI_symbol_name("_MOTO23")
	.dwattr $C$DW$1012, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$1012, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1013	.dwtag  DW_TAG_member
	.dwattr $C$DW$1013, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1013, DW_AT_name("MOTO24")
	.dwattr $C$DW$1013, DW_AT_TI_symbol_name("_MOTO24")
	.dwattr $C$DW$1013, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$1013, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1014	.dwtag  DW_TAG_member
	.dwattr $C$DW$1014, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1014, DW_AT_name("MOTO25")
	.dwattr $C$DW$1014, DW_AT_TI_symbol_name("_MOTO25")
	.dwattr $C$DW$1014, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$1014, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1015	.dwtag  DW_TAG_member
	.dwattr $C$DW$1015, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1015, DW_AT_name("MOTO26")
	.dwattr $C$DW$1015, DW_AT_TI_symbol_name("_MOTO26")
	.dwattr $C$DW$1015, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$1015, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1016	.dwtag  DW_TAG_member
	.dwattr $C$DW$1016, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1016, DW_AT_name("MOTO27")
	.dwattr $C$DW$1016, DW_AT_TI_symbol_name("_MOTO27")
	.dwattr $C$DW$1016, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$1016, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1017	.dwtag  DW_TAG_member
	.dwattr $C$DW$1017, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1017, DW_AT_name("MOTO28")
	.dwattr $C$DW$1017, DW_AT_TI_symbol_name("_MOTO28")
	.dwattr $C$DW$1017, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$1017, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1018	.dwtag  DW_TAG_member
	.dwattr $C$DW$1018, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1018, DW_AT_name("MOTO29")
	.dwattr $C$DW$1018, DW_AT_TI_symbol_name("_MOTO29")
	.dwattr $C$DW$1018, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$1018, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1019	.dwtag  DW_TAG_member
	.dwattr $C$DW$1019, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1019, DW_AT_name("MOTO30")
	.dwattr $C$DW$1019, DW_AT_TI_symbol_name("_MOTO30")
	.dwattr $C$DW$1019, DW_AT_data_member_location[DW_OP_plus_uconst 0x3c]
	.dwattr $C$DW$1019, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1020	.dwtag  DW_TAG_member
	.dwattr $C$DW$1020, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$1020, DW_AT_name("MOTO31")
	.dwattr $C$DW$1020, DW_AT_TI_symbol_name("_MOTO31")
	.dwattr $C$DW$1020, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$1020, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$1021	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1021, DW_AT_type(*$C$DW$T$97)

$C$DW$T$217	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$217, DW_AT_type(*$C$DW$1021)

$C$DW$T$218	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$218, DW_AT_type(*$C$DW$T$217)
	.dwattr $C$DW$T$218, DW_AT_address_class(0x20)


$C$DW$T$98	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$98, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x01)
$C$DW$1022	.dwtag  DW_TAG_member
	.dwattr $C$DW$1022, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1022, DW_AT_name("ACK1")
	.dwattr $C$DW$1022, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$1022, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$1022, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1022, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1022, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1023	.dwtag  DW_TAG_member
	.dwattr $C$DW$1023, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1023, DW_AT_name("ACK2")
	.dwattr $C$DW$1023, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$1023, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$1023, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1023, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1023, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1024	.dwtag  DW_TAG_member
	.dwattr $C$DW$1024, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1024, DW_AT_name("ACK3")
	.dwattr $C$DW$1024, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$1024, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$1024, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1024, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1024, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1025	.dwtag  DW_TAG_member
	.dwattr $C$DW$1025, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1025, DW_AT_name("ACK4")
	.dwattr $C$DW$1025, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$1025, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$1025, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1025, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1025, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1026	.dwtag  DW_TAG_member
	.dwattr $C$DW$1026, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1026, DW_AT_name("ACK5")
	.dwattr $C$DW$1026, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$1026, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$1026, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1026, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1026, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1027	.dwtag  DW_TAG_member
	.dwattr $C$DW$1027, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1027, DW_AT_name("ACK6")
	.dwattr $C$DW$1027, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$1027, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$1027, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1027, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1027, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1028	.dwtag  DW_TAG_member
	.dwattr $C$DW$1028, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1028, DW_AT_name("ACK7")
	.dwattr $C$DW$1028, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$1028, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$1028, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1028, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1028, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1029	.dwtag  DW_TAG_member
	.dwattr $C$DW$1029, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1029, DW_AT_name("ACK8")
	.dwattr $C$DW$1029, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$1029, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$1029, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1029, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1029, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1030	.dwtag  DW_TAG_member
	.dwattr $C$DW$1030, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1030, DW_AT_name("ACK9")
	.dwattr $C$DW$1030, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$1030, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$1030, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1030, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1030, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1031	.dwtag  DW_TAG_member
	.dwattr $C$DW$1031, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1031, DW_AT_name("ACK10")
	.dwattr $C$DW$1031, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$1031, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$1031, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1031, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1031, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1032	.dwtag  DW_TAG_member
	.dwattr $C$DW$1032, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1032, DW_AT_name("ACK11")
	.dwattr $C$DW$1032, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$1032, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$1032, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1032, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1032, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1033	.dwtag  DW_TAG_member
	.dwattr $C$DW$1033, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1033, DW_AT_name("ACK12")
	.dwattr $C$DW$1033, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$1033, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$1033, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1033, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1033, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1034	.dwtag  DW_TAG_member
	.dwattr $C$DW$1034, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1034, DW_AT_name("rsvd")
	.dwattr $C$DW$1034, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$1034, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$1034, DW_AT_bit_size(0x04)
	.dwattr $C$DW$1034, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1034, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98


$C$DW$T$99	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$99, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x01)
$C$DW$1035	.dwtag  DW_TAG_member
	.dwattr $C$DW$1035, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1035, DW_AT_name("all")
	.dwattr $C$DW$1035, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1035, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1035, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1036	.dwtag  DW_TAG_member
	.dwattr $C$DW$1036, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$1036, DW_AT_name("bit")
	.dwattr $C$DW$1036, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1036, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1036, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x01)
$C$DW$1037	.dwtag  DW_TAG_member
	.dwattr $C$DW$1037, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1037, DW_AT_name("ENPIE")
	.dwattr $C$DW$1037, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$1037, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$1037, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1037, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1037, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1038	.dwtag  DW_TAG_member
	.dwattr $C$DW$1038, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1038, DW_AT_name("PIEVECT")
	.dwattr $C$DW$1038, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$1038, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$1038, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$1038, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1038, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$101, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x01)
$C$DW$1039	.dwtag  DW_TAG_member
	.dwattr $C$DW$1039, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1039, DW_AT_name("all")
	.dwattr $C$DW$1039, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1039, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1039, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1040	.dwtag  DW_TAG_member
	.dwattr $C$DW$1040, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1040, DW_AT_name("bit")
	.dwattr $C$DW$1040, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1040, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1040, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x01)
$C$DW$1041	.dwtag  DW_TAG_member
	.dwattr $C$DW$1041, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1041, DW_AT_name("INTx1")
	.dwattr $C$DW$1041, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$1041, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$1041, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1041, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1041, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1042	.dwtag  DW_TAG_member
	.dwattr $C$DW$1042, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1042, DW_AT_name("INTx2")
	.dwattr $C$DW$1042, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$1042, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$1042, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1042, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1042, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1043	.dwtag  DW_TAG_member
	.dwattr $C$DW$1043, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1043, DW_AT_name("INTx3")
	.dwattr $C$DW$1043, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$1043, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$1043, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1043, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1043, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1044	.dwtag  DW_TAG_member
	.dwattr $C$DW$1044, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1044, DW_AT_name("INTx4")
	.dwattr $C$DW$1044, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$1044, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$1044, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1044, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1044, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1045	.dwtag  DW_TAG_member
	.dwattr $C$DW$1045, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1045, DW_AT_name("INTx5")
	.dwattr $C$DW$1045, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$1045, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$1045, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1045, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1045, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1046	.dwtag  DW_TAG_member
	.dwattr $C$DW$1046, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1046, DW_AT_name("INTx6")
	.dwattr $C$DW$1046, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$1046, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$1046, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1046, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1046, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1047	.dwtag  DW_TAG_member
	.dwattr $C$DW$1047, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1047, DW_AT_name("INTx7")
	.dwattr $C$DW$1047, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$1047, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$1047, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1047, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1047, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1048	.dwtag  DW_TAG_member
	.dwattr $C$DW$1048, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1048, DW_AT_name("INTx8")
	.dwattr $C$DW$1048, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$1048, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$1048, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1048, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1048, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1049	.dwtag  DW_TAG_member
	.dwattr $C$DW$1049, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1049, DW_AT_name("rsvd")
	.dwattr $C$DW$1049, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$1049, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$1049, DW_AT_bit_size(0x08)
	.dwattr $C$DW$1049, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1049, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102


$C$DW$T$103	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$103, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$1050	.dwtag  DW_TAG_member
	.dwattr $C$DW$1050, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1050, DW_AT_name("all")
	.dwattr $C$DW$1050, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1050, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1050, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1051	.dwtag  DW_TAG_member
	.dwattr $C$DW$1051, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$1051, DW_AT_name("bit")
	.dwattr $C$DW$1051, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1051, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1051, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103


$C$DW$T$104	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$104, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$104, DW_AT_byte_size(0x01)
$C$DW$1052	.dwtag  DW_TAG_member
	.dwattr $C$DW$1052, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1052, DW_AT_name("INTx1")
	.dwattr $C$DW$1052, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$1052, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$1052, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1052, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1052, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1053	.dwtag  DW_TAG_member
	.dwattr $C$DW$1053, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1053, DW_AT_name("INTx2")
	.dwattr $C$DW$1053, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$1053, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$1053, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1053, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1053, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1054	.dwtag  DW_TAG_member
	.dwattr $C$DW$1054, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1054, DW_AT_name("INTx3")
	.dwattr $C$DW$1054, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$1054, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$1054, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1054, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1054, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1055	.dwtag  DW_TAG_member
	.dwattr $C$DW$1055, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1055, DW_AT_name("INTx4")
	.dwattr $C$DW$1055, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$1055, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$1055, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1055, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1055, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1056	.dwtag  DW_TAG_member
	.dwattr $C$DW$1056, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1056, DW_AT_name("INTx5")
	.dwattr $C$DW$1056, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$1056, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$1056, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1056, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1056, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1057	.dwtag  DW_TAG_member
	.dwattr $C$DW$1057, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1057, DW_AT_name("INTx6")
	.dwattr $C$DW$1057, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$1057, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$1057, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1057, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1057, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1058	.dwtag  DW_TAG_member
	.dwattr $C$DW$1058, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1058, DW_AT_name("INTx7")
	.dwattr $C$DW$1058, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$1058, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$1058, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1058, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1058, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1059	.dwtag  DW_TAG_member
	.dwattr $C$DW$1059, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1059, DW_AT_name("INTx8")
	.dwattr $C$DW$1059, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$1059, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$1059, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1059, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1059, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1060	.dwtag  DW_TAG_member
	.dwattr $C$DW$1060, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1060, DW_AT_name("rsvd")
	.dwattr $C$DW$1060, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$1060, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$1060, DW_AT_bit_size(0x08)
	.dwattr $C$DW$1060, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1060, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$104


$C$DW$T$105	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$105, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$105, DW_AT_byte_size(0x01)
$C$DW$1061	.dwtag  DW_TAG_member
	.dwattr $C$DW$1061, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1061, DW_AT_name("all")
	.dwattr $C$DW$1061, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1061, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1061, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1062	.dwtag  DW_TAG_member
	.dwattr $C$DW$1062, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$1062, DW_AT_name("bit")
	.dwattr $C$DW$1062, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1062, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1062, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$105


$C$DW$T$106	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$106, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x1a)
$C$DW$1063	.dwtag  DW_TAG_member
	.dwattr $C$DW$1063, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$1063, DW_AT_name("PIECTRL")
	.dwattr $C$DW$1063, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$1063, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1063, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1064	.dwtag  DW_TAG_member
	.dwattr $C$DW$1064, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$1064, DW_AT_name("PIEACK")
	.dwattr $C$DW$1064, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$1064, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1064, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1065	.dwtag  DW_TAG_member
	.dwattr $C$DW$1065, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1065, DW_AT_name("PIEIER1")
	.dwattr $C$DW$1065, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$1065, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1065, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1066	.dwtag  DW_TAG_member
	.dwattr $C$DW$1066, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1066, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$1066, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$1066, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1066, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1067	.dwtag  DW_TAG_member
	.dwattr $C$DW$1067, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1067, DW_AT_name("PIEIER2")
	.dwattr $C$DW$1067, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$1067, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1067, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1068	.dwtag  DW_TAG_member
	.dwattr $C$DW$1068, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1068, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$1068, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$1068, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$1068, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1069	.dwtag  DW_TAG_member
	.dwattr $C$DW$1069, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1069, DW_AT_name("PIEIER3")
	.dwattr $C$DW$1069, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$1069, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1069, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1070	.dwtag  DW_TAG_member
	.dwattr $C$DW$1070, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1070, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$1070, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$1070, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$1070, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1071	.dwtag  DW_TAG_member
	.dwattr $C$DW$1071, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1071, DW_AT_name("PIEIER4")
	.dwattr $C$DW$1071, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$1071, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1071, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1072	.dwtag  DW_TAG_member
	.dwattr $C$DW$1072, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1072, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$1072, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$1072, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$1072, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1073	.dwtag  DW_TAG_member
	.dwattr $C$DW$1073, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1073, DW_AT_name("PIEIER5")
	.dwattr $C$DW$1073, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$1073, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1073, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1074	.dwtag  DW_TAG_member
	.dwattr $C$DW$1074, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1074, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$1074, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$1074, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$1074, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1075	.dwtag  DW_TAG_member
	.dwattr $C$DW$1075, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1075, DW_AT_name("PIEIER6")
	.dwattr $C$DW$1075, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$1075, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1075, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1076	.dwtag  DW_TAG_member
	.dwattr $C$DW$1076, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1076, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$1076, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$1076, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$1076, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1077	.dwtag  DW_TAG_member
	.dwattr $C$DW$1077, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1077, DW_AT_name("PIEIER7")
	.dwattr $C$DW$1077, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$1077, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1077, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1078	.dwtag  DW_TAG_member
	.dwattr $C$DW$1078, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1078, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$1078, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$1078, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$1078, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1079	.dwtag  DW_TAG_member
	.dwattr $C$DW$1079, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1079, DW_AT_name("PIEIER8")
	.dwattr $C$DW$1079, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$1079, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1079, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1080	.dwtag  DW_TAG_member
	.dwattr $C$DW$1080, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1080, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$1080, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$1080, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$1080, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1081	.dwtag  DW_TAG_member
	.dwattr $C$DW$1081, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1081, DW_AT_name("PIEIER9")
	.dwattr $C$DW$1081, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$1081, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$1081, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1082	.dwtag  DW_TAG_member
	.dwattr $C$DW$1082, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1082, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$1082, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$1082, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$1082, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1083	.dwtag  DW_TAG_member
	.dwattr $C$DW$1083, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1083, DW_AT_name("PIEIER10")
	.dwattr $C$DW$1083, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$1083, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$1083, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1084	.dwtag  DW_TAG_member
	.dwattr $C$DW$1084, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1084, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$1084, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$1084, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$1084, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1085	.dwtag  DW_TAG_member
	.dwattr $C$DW$1085, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1085, DW_AT_name("PIEIER11")
	.dwattr $C$DW$1085, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$1085, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1085, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1086	.dwtag  DW_TAG_member
	.dwattr $C$DW$1086, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1086, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$1086, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$1086, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$1086, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1087	.dwtag  DW_TAG_member
	.dwattr $C$DW$1087, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1087, DW_AT_name("PIEIER12")
	.dwattr $C$DW$1087, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$1087, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$1087, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1088	.dwtag  DW_TAG_member
	.dwattr $C$DW$1088, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1088, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$1088, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$1088, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$1088, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$106

$C$DW$1089	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1089, DW_AT_type(*$C$DW$T$106)

$C$DW$T$222	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$222, DW_AT_type(*$C$DW$1089)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$117	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$117, DW_AT_language(DW_LANG_C)
$C$DW$1090	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1090, DW_AT_type(*$C$DW$T$116)

$C$DW$1091	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1091, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$117

$C$DW$T$118	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$T$117)
	.dwattr $C$DW$T$118, DW_AT_address_class(0x20)

$C$DW$T$223	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$223, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$223, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$T$223, DW_AT_language(DW_LANG_C)


$C$DW$T$134	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$134, DW_AT_language(DW_LANG_C)
$C$DW$1092	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1092, DW_AT_type(*$C$DW$T$116)

	.dwendtag $C$DW$T$134

$C$DW$T$135	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$135, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$T$135, DW_AT_address_class(0x20)

$C$DW$T$136	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$136, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$136, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$136, DW_AT_language(DW_LANG_C)

$C$DW$T$138	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$138, DW_AT_name("operational_t")
	.dwattr $C$DW$T$138, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$138, DW_AT_language(DW_LANG_C)

$C$DW$T$149	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$149, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$149, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$149, DW_AT_language(DW_LANG_C)

$C$DW$T$148	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$148, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$148, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$148, DW_AT_language(DW_LANG_C)

$C$DW$T$137	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$137, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$137, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$137, DW_AT_language(DW_LANG_C)

$C$DW$T$139	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$139, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$139, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$139, DW_AT_language(DW_LANG_C)


$C$DW$T$142	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$142, DW_AT_language(DW_LANG_C)
$C$DW$1093	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1093, DW_AT_type(*$C$DW$T$116)

$C$DW$1094	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1094, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$142

$C$DW$T$143	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$143, DW_AT_type(*$C$DW$T$142)
	.dwattr $C$DW$T$143, DW_AT_address_class(0x20)

$C$DW$T$179	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$179, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$179, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$T$179, DW_AT_language(DW_LANG_C)

$C$DW$T$144	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$144, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$144, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$T$144, DW_AT_language(DW_LANG_C)

$C$DW$T$147	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$147, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$147, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$T$147, DW_AT_language(DW_LANG_C)

$C$DW$T$150	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$150, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$150, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$T$150, DW_AT_language(DW_LANG_C)


$C$DW$T$151	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$151, DW_AT_language(DW_LANG_C)
$C$DW$1095	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1095, DW_AT_type(*$C$DW$T$116)

$C$DW$1096	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1096, DW_AT_type(*$C$DW$T$6)

$C$DW$1097	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1097, DW_AT_type(*$C$DW$T$132)

	.dwendtag $C$DW$T$151

$C$DW$T$152	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$152, DW_AT_type(*$C$DW$T$151)
	.dwattr $C$DW$T$152, DW_AT_address_class(0x20)

$C$DW$T$153	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$153, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$153, DW_AT_type(*$C$DW$T$152)
	.dwattr $C$DW$T$153, DW_AT_language(DW_LANG_C)


$C$DW$T$163	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$163, DW_AT_language(DW_LANG_C)
$C$DW$1098	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1098, DW_AT_type(*$C$DW$T$116)

$C$DW$1099	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1099, DW_AT_type(*$C$DW$T$11)

$C$DW$1100	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1100, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$163

$C$DW$T$164	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$164, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$164, DW_AT_address_class(0x20)

$C$DW$T$165	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$165, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$165, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$T$165, DW_AT_language(DW_LANG_C)


$C$DW$T$170	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$170, DW_AT_language(DW_LANG_C)
$C$DW$1101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1101, DW_AT_type(*$C$DW$T$116)

$C$DW$1102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1102, DW_AT_type(*$C$DW$T$6)

$C$DW$1103	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1103, DW_AT_type(*$C$DW$T$11)

$C$DW$1104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1104, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$170

$C$DW$T$171	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$171, DW_AT_type(*$C$DW$T$170)
	.dwattr $C$DW$T$171, DW_AT_address_class(0x20)

$C$DW$T$172	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$172, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$172, DW_AT_type(*$C$DW$T$171)
	.dwattr $C$DW$T$172, DW_AT_language(DW_LANG_C)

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

$C$DW$T$256	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$256, DW_AT_name("CPU_INT08U")
	.dwattr $C$DW$T$256, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$256, DW_AT_language(DW_LANG_C)

$C$DW$T$257	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$257, DW_AT_name("INT8U")
	.dwattr $C$DW$T$257, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$257, DW_AT_language(DW_LANG_C)


$C$DW$T$19	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x08)
$C$DW$1105	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1105, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$108	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$108, DW_AT_address_class(0x20)

$C$DW$1106	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1106, DW_AT_type(*$C$DW$T$6)

$C$DW$T$124	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$124, DW_AT_type(*$C$DW$1106)

$C$DW$T$125	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$125, DW_AT_type(*$C$DW$T$124)
	.dwattr $C$DW$T$125, DW_AT_address_class(0x20)


$C$DW$T$146	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$146, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$146, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$146, DW_AT_byte_size(0x80)
$C$DW$1107	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1107, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$146


$C$DW$T$176	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$176, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$176, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$176, DW_AT_byte_size(0x200)
$C$DW$1108	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1108, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$176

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

$C$DW$T$224	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$224, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$224, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$224, DW_AT_language(DW_LANG_C)

$C$DW$T$240	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$240, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$240, DW_AT_type(*$C$DW$T$224)
	.dwattr $C$DW$T$240, DW_AT_language(DW_LANG_C)

$C$DW$T$225	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$225, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$225, DW_AT_type(*$C$DW$T$224)
	.dwattr $C$DW$T$225, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$114	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$114, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$154	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$154, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$154, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$154, DW_AT_language(DW_LANG_C)

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("Uint16")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)

$C$DW$1109	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1109, DW_AT_type(*$C$DW$T$11)

$C$DW$T$122	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$122, DW_AT_type(*$C$DW$1109)

$C$DW$T$123	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$123, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$T$123, DW_AT_address_class(0x20)

$C$DW$T$141	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$141, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$253	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$253, DW_AT_name("INT32U")
	.dwattr $C$DW$T$253, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$253, DW_AT_language(DW_LANG_C)

$C$DW$T$254	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$254, DW_AT_name("OS_FLAGS")
	.dwattr $C$DW$T$254, DW_AT_type(*$C$DW$T$253)
	.dwattr $C$DW$T$254, DW_AT_language(DW_LANG_C)

$C$DW$T$248	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$248, DW_AT_name("U32")
	.dwattr $C$DW$T$248, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$248, DW_AT_language(DW_LANG_C)

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("Uint32")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)


$C$DW$T$126	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$126, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$126, DW_AT_language(DW_LANG_C)
$C$DW$1110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1110, DW_AT_type(*$C$DW$T$6)

$C$DW$1111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1111, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$126

$C$DW$T$127	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$127, DW_AT_type(*$C$DW$T$126)
	.dwattr $C$DW$T$127, DW_AT_address_class(0x20)

$C$DW$T$128	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$128, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$128, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$128, DW_AT_language(DW_LANG_C)

$C$DW$T$140	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$140, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$140, DW_AT_address_class(0x20)


$C$DW$T$155	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$155, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$155, DW_AT_language(DW_LANG_C)
$C$DW$1112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1112, DW_AT_type(*$C$DW$T$116)

$C$DW$1113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1113, DW_AT_type(*$C$DW$T$111)

$C$DW$1114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1114, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$155

$C$DW$T$156	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$156, DW_AT_type(*$C$DW$T$155)
	.dwattr $C$DW$T$156, DW_AT_address_class(0x20)

$C$DW$T$157	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$157, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$T$156)
	.dwattr $C$DW$T$157, DW_AT_language(DW_LANG_C)

$C$DW$T$158	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$158, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$T$158, DW_AT_address_class(0x20)

$C$DW$T$159	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$159, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$T$159, DW_AT_address_class(0x20)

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

$C$DW$1115	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1115, DW_AT_type(*$C$DW$T$5)

$C$DW$T$228	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$228, DW_AT_type(*$C$DW$1115)

$C$DW$T$229	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$229, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$T$229, DW_AT_address_class(0x20)

$C$DW$T$243	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$243, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$243, DW_AT_address_class(0x20)


$C$DW$T$285	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$285, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$285, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$285, DW_AT_byte_size(0x0f)
$C$DW$1116	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1116, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$285


$C$DW$T$166	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$166, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$166, DW_AT_byte_size(0x01)
$C$DW$1117	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1117, DW_AT_name("Error_free")
	.dwattr $C$DW$1117, DW_AT_const_value(0x00)

$C$DW$1118	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1118, DW_AT_name("Error_occurred")
	.dwattr $C$DW$1118, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$166

$C$DW$T$167	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$167, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$167, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$T$167, DW_AT_language(DW_LANG_C)


$C$DW$T$131	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$131, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$131, DW_AT_byte_size(0x01)
$C$DW$1119	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1119, DW_AT_name("Initialisation")
	.dwattr $C$DW$1119, DW_AT_const_value(0x00)

$C$DW$1120	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1120, DW_AT_name("Disconnected")
	.dwattr $C$DW$1120, DW_AT_const_value(0x01)

$C$DW$1121	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1121, DW_AT_name("Connecting")
	.dwattr $C$DW$1121, DW_AT_const_value(0x02)

$C$DW$1122	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1122, DW_AT_name("Preparing")
	.dwattr $C$DW$1122, DW_AT_const_value(0x02)

$C$DW$1123	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1123, DW_AT_name("Stopped")
	.dwattr $C$DW$1123, DW_AT_const_value(0x04)

$C$DW$1124	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1124, DW_AT_name("Operational")
	.dwattr $C$DW$1124, DW_AT_const_value(0x05)

$C$DW$1125	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1125, DW_AT_name("Pre_operational")
	.dwattr $C$DW$1125, DW_AT_const_value(0x7f)

$C$DW$1126	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1126, DW_AT_name("Unknown_state")
	.dwattr $C$DW$1126, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$131

$C$DW$T$132	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$132, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$T$132, DW_AT_language(DW_LANG_C)


$C$DW$T$145	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$145, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$T$145, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$145, DW_AT_byte_size(0x80)
$C$DW$1127	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1127, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$145


$C$DW$T$107	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$107, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$107, DW_AT_byte_size(0x06)
$C$DW$1128	.dwtag  DW_TAG_member
	.dwattr $C$DW$1128, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1128, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$1128, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$1128, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1129	.dwtag  DW_TAG_member
	.dwattr $C$DW$1129, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1129, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$1129, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$1129, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1130	.dwtag  DW_TAG_member
	.dwattr $C$DW$1130, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1130, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$1130, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$1130, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1131	.dwtag  DW_TAG_member
	.dwattr $C$DW$1131, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1131, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$1131, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$1131, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1132	.dwtag  DW_TAG_member
	.dwattr $C$DW$1132, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1132, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$1132, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$1132, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1133	.dwtag  DW_TAG_member
	.dwattr $C$DW$1133, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1133, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$1133, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$1133, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$1133, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$107

$C$DW$T$119	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$119, DW_AT_name("quick_index")
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$T$119, DW_AT_language(DW_LANG_C)

$C$DW$1134	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1134, DW_AT_type(*$C$DW$T$119)

$C$DW$T$120	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$120, DW_AT_type(*$C$DW$1134)

$C$DW$T$121	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$121, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$T$121, DW_AT_address_class(0x20)


$C$DW$T$173	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$173, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$173, DW_AT_byte_size(0x1756)
$C$DW$1135	.dwtag  DW_TAG_member
	.dwattr $C$DW$1135, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1135, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$1135, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$1135, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1136	.dwtag  DW_TAG_member
	.dwattr $C$DW$1136, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$1136, DW_AT_name("objdict")
	.dwattr $C$DW$1136, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$1136, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1137	.dwtag  DW_TAG_member
	.dwattr $C$DW$1137, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$1137, DW_AT_name("PDO_status")
	.dwattr $C$DW$1137, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$1137, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1138	.dwtag  DW_TAG_member
	.dwattr $C$DW$1138, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$1138, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$1138, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$1138, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1139	.dwtag  DW_TAG_member
	.dwattr $C$DW$1139, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$1139, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$1139, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$1139, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1140	.dwtag  DW_TAG_member
	.dwattr $C$DW$1140, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1140, DW_AT_name("sendTimer")
	.dwattr $C$DW$1140, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$1140, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1141	.dwtag  DW_TAG_member
	.dwattr $C$DW$1141, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$1141, DW_AT_name("firstIndex")
	.dwattr $C$DW$1141, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$1141, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1142	.dwtag  DW_TAG_member
	.dwattr $C$DW$1142, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$1142, DW_AT_name("lastIndex")
	.dwattr $C$DW$1142, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$1142, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1143	.dwtag  DW_TAG_member
	.dwattr $C$DW$1143, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$1143, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$1143, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$1143, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1144	.dwtag  DW_TAG_member
	.dwattr $C$DW$1144, DW_AT_type(*$C$DW$T$125)
	.dwattr $C$DW$1144, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$1144, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$1144, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$1144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1145	.dwtag  DW_TAG_member
	.dwattr $C$DW$1145, DW_AT_type(*$C$DW$T$128)
	.dwattr $C$DW$1145, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$1145, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$1145, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$1145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1146	.dwtag  DW_TAG_member
	.dwattr $C$DW$1146, DW_AT_type(*$C$DW$T$130)
	.dwattr $C$DW$1146, DW_AT_name("transfers")
	.dwattr $C$DW$1146, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$1146, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1147	.dwtag  DW_TAG_member
	.dwattr $C$DW$1147, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1147, DW_AT_name("nodeState")
	.dwattr $C$DW$1147, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$1147, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$1147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1148	.dwtag  DW_TAG_member
	.dwattr $C$DW$1148, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$1148, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$1148, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$1148, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$1148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1149	.dwtag  DW_TAG_member
	.dwattr $C$DW$1149, DW_AT_type(*$C$DW$T$136)
	.dwattr $C$DW$1149, DW_AT_name("initialisation")
	.dwattr $C$DW$1149, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$1149, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$1149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1150	.dwtag  DW_TAG_member
	.dwattr $C$DW$1150, DW_AT_type(*$C$DW$T$137)
	.dwattr $C$DW$1150, DW_AT_name("preOperational")
	.dwattr $C$DW$1150, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$1150, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$1150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1151	.dwtag  DW_TAG_member
	.dwattr $C$DW$1151, DW_AT_type(*$C$DW$T$138)
	.dwattr $C$DW$1151, DW_AT_name("operational")
	.dwattr $C$DW$1151, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$1151, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$1151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1152	.dwtag  DW_TAG_member
	.dwattr $C$DW$1152, DW_AT_type(*$C$DW$T$139)
	.dwattr $C$DW$1152, DW_AT_name("stopped")
	.dwattr $C$DW$1152, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$1152, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$1152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1153	.dwtag  DW_TAG_member
	.dwattr $C$DW$1153, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$1153, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$1153, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$1153, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$1153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1154	.dwtag  DW_TAG_member
	.dwattr $C$DW$1154, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$1154, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$1154, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$1154, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$1154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1155	.dwtag  DW_TAG_member
	.dwattr $C$DW$1155, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1155, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$1155, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$1155, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$1155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1156	.dwtag  DW_TAG_member
	.dwattr $C$DW$1156, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1156, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$1156, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$1156, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$1156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1157	.dwtag  DW_TAG_member
	.dwattr $C$DW$1157, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$1157, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$1157, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$1157, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$1157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1158	.dwtag  DW_TAG_member
	.dwattr $C$DW$1158, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$1158, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$1158, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$1158, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$1158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1159	.dwtag  DW_TAG_member
	.dwattr $C$DW$1159, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1159, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$1159, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$1159, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$1159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1160	.dwtag  DW_TAG_member
	.dwattr $C$DW$1160, DW_AT_type(*$C$DW$T$144)
	.dwattr $C$DW$1160, DW_AT_name("heartbeatError")
	.dwattr $C$DW$1160, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$1160, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$1160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1161	.dwtag  DW_TAG_member
	.dwattr $C$DW$1161, DW_AT_type(*$C$DW$T$145)
	.dwattr $C$DW$1161, DW_AT_name("NMTable")
	.dwattr $C$DW$1161, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$1161, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$1161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1162	.dwtag  DW_TAG_member
	.dwattr $C$DW$1162, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$1162, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$1162, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$1162, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$1162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1163	.dwtag  DW_TAG_member
	.dwattr $C$DW$1163, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1163, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$1163, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$1163, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$1163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1164	.dwtag  DW_TAG_member
	.dwattr $C$DW$1164, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1164, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$1164, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$1164, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$1164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1165	.dwtag  DW_TAG_member
	.dwattr $C$DW$1165, DW_AT_type(*$C$DW$T$147)
	.dwattr $C$DW$1165, DW_AT_name("nodeguardError")
	.dwattr $C$DW$1165, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$1165, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$1165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1166	.dwtag  DW_TAG_member
	.dwattr $C$DW$1166, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$1166, DW_AT_name("GuardTime")
	.dwattr $C$DW$1166, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$1166, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$1166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1167	.dwtag  DW_TAG_member
	.dwattr $C$DW$1167, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1167, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$1167, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$1167, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$1167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1168	.dwtag  DW_TAG_member
	.dwattr $C$DW$1168, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$1168, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$1168, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$1168, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$1168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1169	.dwtag  DW_TAG_member
	.dwattr $C$DW$1169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1169, DW_AT_name("syncTimer")
	.dwattr $C$DW$1169, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$1169, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$1169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1170	.dwtag  DW_TAG_member
	.dwattr $C$DW$1170, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1170, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$1170, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$1170, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$1170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1171	.dwtag  DW_TAG_member
	.dwattr $C$DW$1171, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1171, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$1171, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$1171, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$1171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1172	.dwtag  DW_TAG_member
	.dwattr $C$DW$1172, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$1172, DW_AT_name("post_sync")
	.dwattr $C$DW$1172, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$1172, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$1172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1173	.dwtag  DW_TAG_member
	.dwattr $C$DW$1173, DW_AT_type(*$C$DW$T$149)
	.dwattr $C$DW$1173, DW_AT_name("post_TPDO")
	.dwattr $C$DW$1173, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$1173, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$1173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1174	.dwtag  DW_TAG_member
	.dwattr $C$DW$1174, DW_AT_type(*$C$DW$T$150)
	.dwattr $C$DW$1174, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$1174, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$1174, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$1174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1175	.dwtag  DW_TAG_member
	.dwattr $C$DW$1175, DW_AT_type(*$C$DW$T$153)
	.dwattr $C$DW$1175, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$1175, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$1175, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$1175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1176	.dwtag  DW_TAG_member
	.dwattr $C$DW$1176, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1176, DW_AT_name("toggle")
	.dwattr $C$DW$1176, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$1176, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$1176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1177	.dwtag  DW_TAG_member
	.dwattr $C$DW$1177, DW_AT_type(*$C$DW$T$154)
	.dwattr $C$DW$1177, DW_AT_name("canHandle")
	.dwattr $C$DW$1177, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$1177, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$1177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1178	.dwtag  DW_TAG_member
	.dwattr $C$DW$1178, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$1178, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$1178, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$1178, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$1178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1179	.dwtag  DW_TAG_member
	.dwattr $C$DW$1179, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$1179, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$1179, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$1179, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$1179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1180	.dwtag  DW_TAG_member
	.dwattr $C$DW$1180, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$1180, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$1180, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$1180, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$1180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1181	.dwtag  DW_TAG_member
	.dwattr $C$DW$1181, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1181, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$1181, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$1181, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$1181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1182	.dwtag  DW_TAG_member
	.dwattr $C$DW$1182, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1182, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$1182, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$1182, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$1182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1183	.dwtag  DW_TAG_member
	.dwattr $C$DW$1183, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1183, DW_AT_name("dcf_status")
	.dwattr $C$DW$1183, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$1183, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$1183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1184	.dwtag  DW_TAG_member
	.dwattr $C$DW$1184, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1184, DW_AT_name("dcf_size")
	.dwattr $C$DW$1184, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$1184, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$1184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1185	.dwtag  DW_TAG_member
	.dwattr $C$DW$1185, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1185, DW_AT_name("dcf_data")
	.dwattr $C$DW$1185, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$1185, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$1185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1186	.dwtag  DW_TAG_member
	.dwattr $C$DW$1186, DW_AT_type(*$C$DW$T$167)
	.dwattr $C$DW$1186, DW_AT_name("error_state")
	.dwattr $C$DW$1186, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$1186, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$1186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1187	.dwtag  DW_TAG_member
	.dwattr $C$DW$1187, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1187, DW_AT_name("error_history_size")
	.dwattr $C$DW$1187, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$1187, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$1187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1188	.dwtag  DW_TAG_member
	.dwattr $C$DW$1188, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1188, DW_AT_name("error_number")
	.dwattr $C$DW$1188, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$1188, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$1188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1189	.dwtag  DW_TAG_member
	.dwattr $C$DW$1189, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1189, DW_AT_name("error_first_element")
	.dwattr $C$DW$1189, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$1189, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$1189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1190	.dwtag  DW_TAG_member
	.dwattr $C$DW$1190, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1190, DW_AT_name("error_register")
	.dwattr $C$DW$1190, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$1190, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$1190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1191	.dwtag  DW_TAG_member
	.dwattr $C$DW$1191, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1191, DW_AT_name("error_cobid")
	.dwattr $C$DW$1191, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$1191, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$1191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1192	.dwtag  DW_TAG_member
	.dwattr $C$DW$1192, DW_AT_type(*$C$DW$T$169)
	.dwattr $C$DW$1192, DW_AT_name("error_data")
	.dwattr $C$DW$1192, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$1192, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$1192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1193	.dwtag  DW_TAG_member
	.dwattr $C$DW$1193, DW_AT_type(*$C$DW$T$172)
	.dwattr $C$DW$1193, DW_AT_name("post_emcy")
	.dwattr $C$DW$1193, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$1193, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$1193, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$173

$C$DW$T$115	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$115, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$173)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)

$C$DW$T$116	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$T$116, DW_AT_address_class(0x20)


$C$DW$T$175	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$175, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$175, DW_AT_byte_size(0x0e)
$C$DW$1194	.dwtag  DW_TAG_member
	.dwattr $C$DW$1194, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1194, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$1194, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$1194, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1195	.dwtag  DW_TAG_member
	.dwattr $C$DW$1195, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1195, DW_AT_name("event_timer")
	.dwattr $C$DW$1195, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$1195, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1196	.dwtag  DW_TAG_member
	.dwattr $C$DW$1196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1196, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$1196, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$1196, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1197	.dwtag  DW_TAG_member
	.dwattr $C$DW$1197, DW_AT_type(*$C$DW$T$174)
	.dwattr $C$DW$1197, DW_AT_name("last_message")
	.dwattr $C$DW$1197, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$1197, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1197, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$175

$C$DW$T$112	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$112, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$175)
	.dwattr $C$DW$T$112, DW_AT_language(DW_LANG_C)

$C$DW$T$113	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$T$113, DW_AT_address_class(0x20)


$C$DW$T$180	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$180, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$180, DW_AT_byte_size(0x222)
$C$DW$1198	.dwtag  DW_TAG_member
	.dwattr $C$DW$1198, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1198, DW_AT_name("CliServNbr")
	.dwattr $C$DW$1198, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$1198, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1199	.dwtag  DW_TAG_member
	.dwattr $C$DW$1199, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1199, DW_AT_name("whoami")
	.dwattr $C$DW$1199, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$1199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1200	.dwtag  DW_TAG_member
	.dwattr $C$DW$1200, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1200, DW_AT_name("state")
	.dwattr $C$DW$1200, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$1200, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1201	.dwtag  DW_TAG_member
	.dwattr $C$DW$1201, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1201, DW_AT_name("toggle")
	.dwattr $C$DW$1201, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$1201, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1202	.dwtag  DW_TAG_member
	.dwattr $C$DW$1202, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1202, DW_AT_name("abortCode")
	.dwattr $C$DW$1202, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$1202, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1203	.dwtag  DW_TAG_member
	.dwattr $C$DW$1203, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1203, DW_AT_name("index")
	.dwattr $C$DW$1203, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$1203, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1204	.dwtag  DW_TAG_member
	.dwattr $C$DW$1204, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1204, DW_AT_name("subIndex")
	.dwattr $C$DW$1204, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$1204, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$1204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1205	.dwtag  DW_TAG_member
	.dwattr $C$DW$1205, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1205, DW_AT_name("count")
	.dwattr $C$DW$1205, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$1205, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1206	.dwtag  DW_TAG_member
	.dwattr $C$DW$1206, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1206, DW_AT_name("offset")
	.dwattr $C$DW$1206, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$1206, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1207	.dwtag  DW_TAG_member
	.dwattr $C$DW$1207, DW_AT_type(*$C$DW$T$176)
	.dwattr $C$DW$1207, DW_AT_name("data")
	.dwattr $C$DW$1207, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$1207, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1208	.dwtag  DW_TAG_member
	.dwattr $C$DW$1208, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1208, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$1208, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$1208, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$1208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1209	.dwtag  DW_TAG_member
	.dwattr $C$DW$1209, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1209, DW_AT_name("blksize")
	.dwattr $C$DW$1209, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$1209, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$1209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1210	.dwtag  DW_TAG_member
	.dwattr $C$DW$1210, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1210, DW_AT_name("ackseq")
	.dwattr $C$DW$1210, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$1210, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$1210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1211	.dwtag  DW_TAG_member
	.dwattr $C$DW$1211, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1211, DW_AT_name("objsize")
	.dwattr $C$DW$1211, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$1211, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$1211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1212	.dwtag  DW_TAG_member
	.dwattr $C$DW$1212, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1212, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$1212, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$1212, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$1212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1213	.dwtag  DW_TAG_member
	.dwattr $C$DW$1213, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1213, DW_AT_name("seqno")
	.dwattr $C$DW$1213, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$1213, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$1213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1214	.dwtag  DW_TAG_member
	.dwattr $C$DW$1214, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1214, DW_AT_name("endfield")
	.dwattr $C$DW$1214, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$1214, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$1214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1215	.dwtag  DW_TAG_member
	.dwattr $C$DW$1215, DW_AT_type(*$C$DW$T$178)
	.dwattr $C$DW$1215, DW_AT_name("rxstep")
	.dwattr $C$DW$1215, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$1215, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$1215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1216	.dwtag  DW_TAG_member
	.dwattr $C$DW$1216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$1216, DW_AT_name("tmpData")
	.dwattr $C$DW$1216, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$1216, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$1216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1217	.dwtag  DW_TAG_member
	.dwattr $C$DW$1217, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1217, DW_AT_name("dataType")
	.dwattr $C$DW$1217, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$1217, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$1217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1218	.dwtag  DW_TAG_member
	.dwattr $C$DW$1218, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1218, DW_AT_name("timer")
	.dwattr $C$DW$1218, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$1218, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$1218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1219	.dwtag  DW_TAG_member
	.dwattr $C$DW$1219, DW_AT_type(*$C$DW$T$179)
	.dwattr $C$DW$1219, DW_AT_name("Callback")
	.dwattr $C$DW$1219, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$1219, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$1219, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$180

$C$DW$T$129	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$129, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$129, DW_AT_type(*$C$DW$T$180)
	.dwattr $C$DW$T$129, DW_AT_language(DW_LANG_C)


$C$DW$T$130	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$130, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$130, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$130, DW_AT_byte_size(0x1554)
$C$DW$1220	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1220, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$130


$C$DW$T$183	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$183, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$183, DW_AT_byte_size(0x04)
$C$DW$1221	.dwtag  DW_TAG_member
	.dwattr $C$DW$1221, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$1221, DW_AT_name("pSubindex")
	.dwattr $C$DW$1221, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$1221, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1222	.dwtag  DW_TAG_member
	.dwattr $C$DW$1222, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1222, DW_AT_name("bSubCount")
	.dwattr $C$DW$1222, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$1222, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1223	.dwtag  DW_TAG_member
	.dwattr $C$DW$1223, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1223, DW_AT_name("index")
	.dwattr $C$DW$1223, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$1223, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1223, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$183

$C$DW$T$109	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$109, DW_AT_name("indextable")
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$T$109, DW_AT_language(DW_LANG_C)

$C$DW$1224	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1224, DW_AT_type(*$C$DW$T$109)

$C$DW$T$110	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$110, DW_AT_type(*$C$DW$1224)

$C$DW$T$111	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$111, DW_AT_address_class(0x20)


$C$DW$T$160	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$160, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$T$160, DW_AT_language(DW_LANG_C)
$C$DW$1225	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1225, DW_AT_type(*$C$DW$T$11)

$C$DW$1226	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1226, DW_AT_type(*$C$DW$T$140)

$C$DW$1227	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1227, DW_AT_type(*$C$DW$T$159)

	.dwendtag $C$DW$T$160

$C$DW$T$161	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$161, DW_AT_type(*$C$DW$T$160)
	.dwattr $C$DW$T$161, DW_AT_address_class(0x20)

$C$DW$T$162	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$162, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$162, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$T$162, DW_AT_language(DW_LANG_C)


$C$DW$T$184	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$184, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$184, DW_AT_byte_size(0x06)
$C$DW$1228	.dwtag  DW_TAG_member
	.dwattr $C$DW$1228, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1228, DW_AT_name("bAccessType")
	.dwattr $C$DW$1228, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$1228, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1229	.dwtag  DW_TAG_member
	.dwattr $C$DW$1229, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1229, DW_AT_name("bDataType")
	.dwattr $C$DW$1229, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$1229, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1230	.dwtag  DW_TAG_member
	.dwattr $C$DW$1230, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1230, DW_AT_name("size")
	.dwattr $C$DW$1230, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$1230, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1231	.dwtag  DW_TAG_member
	.dwattr $C$DW$1231, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$1231, DW_AT_name("pObject")
	.dwattr $C$DW$1231, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$1231, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1231, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$184

$C$DW$T$181	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$181, DW_AT_name("subindex")
	.dwattr $C$DW$T$181, DW_AT_type(*$C$DW$T$184)
	.dwattr $C$DW$T$181, DW_AT_language(DW_LANG_C)

$C$DW$T$182	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$182, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$T$182, DW_AT_address_class(0x20)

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

$C$DW$1232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1232, DW_AT_name("AL")
	.dwattr $C$DW$1232, DW_AT_location[DW_OP_reg0]

$C$DW$1233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1233, DW_AT_name("AH")
	.dwattr $C$DW$1233, DW_AT_location[DW_OP_reg1]

$C$DW$1234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1234, DW_AT_name("PL")
	.dwattr $C$DW$1234, DW_AT_location[DW_OP_reg2]

$C$DW$1235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1235, DW_AT_name("PH")
	.dwattr $C$DW$1235, DW_AT_location[DW_OP_reg3]

$C$DW$1236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1236, DW_AT_name("SP")
	.dwattr $C$DW$1236, DW_AT_location[DW_OP_reg20]

$C$DW$1237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1237, DW_AT_name("XT")
	.dwattr $C$DW$1237, DW_AT_location[DW_OP_reg21]

$C$DW$1238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1238, DW_AT_name("T")
	.dwattr $C$DW$1238, DW_AT_location[DW_OP_reg22]

$C$DW$1239	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1239, DW_AT_name("ST0")
	.dwattr $C$DW$1239, DW_AT_location[DW_OP_reg23]

$C$DW$1240	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1240, DW_AT_name("ST1")
	.dwattr $C$DW$1240, DW_AT_location[DW_OP_reg24]

$C$DW$1241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1241, DW_AT_name("PC")
	.dwattr $C$DW$1241, DW_AT_location[DW_OP_reg25]

$C$DW$1242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1242, DW_AT_name("RPC")
	.dwattr $C$DW$1242, DW_AT_location[DW_OP_reg26]

$C$DW$1243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1243, DW_AT_name("FP")
	.dwattr $C$DW$1243, DW_AT_location[DW_OP_reg28]

$C$DW$1244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1244, DW_AT_name("DP")
	.dwattr $C$DW$1244, DW_AT_location[DW_OP_reg29]

$C$DW$1245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1245, DW_AT_name("SXM")
	.dwattr $C$DW$1245, DW_AT_location[DW_OP_reg30]

$C$DW$1246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1246, DW_AT_name("PM")
	.dwattr $C$DW$1246, DW_AT_location[DW_OP_reg31]

$C$DW$1247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1247, DW_AT_name("OVM")
	.dwattr $C$DW$1247, DW_AT_location[DW_OP_regx 0x20]

$C$DW$1248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1248, DW_AT_name("PAGE0")
	.dwattr $C$DW$1248, DW_AT_location[DW_OP_regx 0x21]

$C$DW$1249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1249, DW_AT_name("AMODE")
	.dwattr $C$DW$1249, DW_AT_location[DW_OP_regx 0x22]

$C$DW$1250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1250, DW_AT_name("INTM")
	.dwattr $C$DW$1250, DW_AT_location[DW_OP_regx 0x23]

$C$DW$1251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1251, DW_AT_name("IFR")
	.dwattr $C$DW$1251, DW_AT_location[DW_OP_regx 0x24]

$C$DW$1252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1252, DW_AT_name("IER")
	.dwattr $C$DW$1252, DW_AT_location[DW_OP_regx 0x25]

$C$DW$1253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1253, DW_AT_name("V")
	.dwattr $C$DW$1253, DW_AT_location[DW_OP_regx 0x26]

$C$DW$1254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1254, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$1254, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$1255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1255, DW_AT_name("VOL")
	.dwattr $C$DW$1255, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$1256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1256, DW_AT_name("AR0")
	.dwattr $C$DW$1256, DW_AT_location[DW_OP_reg4]

$C$DW$1257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1257, DW_AT_name("XAR0")
	.dwattr $C$DW$1257, DW_AT_location[DW_OP_reg5]

$C$DW$1258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1258, DW_AT_name("AR1")
	.dwattr $C$DW$1258, DW_AT_location[DW_OP_reg6]

$C$DW$1259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1259, DW_AT_name("XAR1")
	.dwattr $C$DW$1259, DW_AT_location[DW_OP_reg7]

$C$DW$1260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1260, DW_AT_name("AR2")
	.dwattr $C$DW$1260, DW_AT_location[DW_OP_reg8]

$C$DW$1261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1261, DW_AT_name("XAR2")
	.dwattr $C$DW$1261, DW_AT_location[DW_OP_reg9]

$C$DW$1262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1262, DW_AT_name("AR3")
	.dwattr $C$DW$1262, DW_AT_location[DW_OP_reg10]

$C$DW$1263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1263, DW_AT_name("XAR3")
	.dwattr $C$DW$1263, DW_AT_location[DW_OP_reg11]

$C$DW$1264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1264, DW_AT_name("AR4")
	.dwattr $C$DW$1264, DW_AT_location[DW_OP_reg12]

$C$DW$1265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1265, DW_AT_name("XAR4")
	.dwattr $C$DW$1265, DW_AT_location[DW_OP_reg13]

$C$DW$1266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1266, DW_AT_name("AR5")
	.dwattr $C$DW$1266, DW_AT_location[DW_OP_reg14]

$C$DW$1267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1267, DW_AT_name("XAR5")
	.dwattr $C$DW$1267, DW_AT_location[DW_OP_reg15]

$C$DW$1268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1268, DW_AT_name("AR6")
	.dwattr $C$DW$1268, DW_AT_location[DW_OP_reg16]

$C$DW$1269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1269, DW_AT_name("XAR6")
	.dwattr $C$DW$1269, DW_AT_location[DW_OP_reg17]

$C$DW$1270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1270, DW_AT_name("AR7")
	.dwattr $C$DW$1270, DW_AT_location[DW_OP_reg18]

$C$DW$1271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1271, DW_AT_name("XAR7")
	.dwattr $C$DW$1271, DW_AT_location[DW_OP_reg19]

$C$DW$1272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1272, DW_AT_name("R0HL")
	.dwattr $C$DW$1272, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$1273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1273, DW_AT_name("R0H")
	.dwattr $C$DW$1273, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$1274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1274, DW_AT_name("R1HL")
	.dwattr $C$DW$1274, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$1275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1275, DW_AT_name("R1H")
	.dwattr $C$DW$1275, DW_AT_location[DW_OP_regx 0x30]

$C$DW$1276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1276, DW_AT_name("R2HL")
	.dwattr $C$DW$1276, DW_AT_location[DW_OP_regx 0x33]

$C$DW$1277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1277, DW_AT_name("R2H")
	.dwattr $C$DW$1277, DW_AT_location[DW_OP_regx 0x34]

$C$DW$1278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1278, DW_AT_name("R3HL")
	.dwattr $C$DW$1278, DW_AT_location[DW_OP_regx 0x37]

$C$DW$1279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1279, DW_AT_name("R3H")
	.dwattr $C$DW$1279, DW_AT_location[DW_OP_regx 0x38]

$C$DW$1280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1280, DW_AT_name("R4HL")
	.dwattr $C$DW$1280, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$1281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1281, DW_AT_name("R4H")
	.dwattr $C$DW$1281, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$1282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1282, DW_AT_name("R5HL")
	.dwattr $C$DW$1282, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$1283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1283, DW_AT_name("R5H")
	.dwattr $C$DW$1283, DW_AT_location[DW_OP_regx 0x40]

$C$DW$1284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1284, DW_AT_name("R6HL")
	.dwattr $C$DW$1284, DW_AT_location[DW_OP_regx 0x43]

$C$DW$1285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1285, DW_AT_name("R6H")
	.dwattr $C$DW$1285, DW_AT_location[DW_OP_regx 0x44]

$C$DW$1286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1286, DW_AT_name("R7HL")
	.dwattr $C$DW$1286, DW_AT_location[DW_OP_regx 0x47]

$C$DW$1287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1287, DW_AT_name("R7H")
	.dwattr $C$DW$1287, DW_AT_location[DW_OP_regx 0x48]

$C$DW$1288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1288, DW_AT_name("RBL")
	.dwattr $C$DW$1288, DW_AT_location[DW_OP_regx 0x49]

$C$DW$1289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1289, DW_AT_name("RB")
	.dwattr $C$DW$1289, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$1290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1290, DW_AT_name("STFL")
	.dwattr $C$DW$1290, DW_AT_location[DW_OP_regx 0x27]

$C$DW$1291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1291, DW_AT_name("STF")
	.dwattr $C$DW$1291, DW_AT_location[DW_OP_regx 0x28]

$C$DW$1292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1292, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$1292, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

