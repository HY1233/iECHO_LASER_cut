;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bCanOpenStart+0,32
	.bits	0,16			; _bCanOpenStart @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_txa_fifo_in_use+0,32
	.bits	0,16			; _txa_fifo_in_use @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_txb_fifo_in_use+0,32
	.bits	0,16			; _txb_fifo_in_use @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Canaco_data+0,32
	.bits	0,32			; _Canaco_data @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Canbco_data+0,32
	.bits	0,32			; _Canbco_data @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ShowMessageInterrupt")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ShowMessageInterrupt")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$222)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("EnterOperationalState")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_EnterOperationalState")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$3


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("canDispatch")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_canDispatch")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$108)

$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$31)

	.dwendtag $C$DW$5

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("timers_a")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_timers_a")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$272)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("EnterInitialisationState")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_EnterInitialisationState")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("printf")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$217)

	.dwendtag $C$DW$11


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$213)

	.dwendtag $C$DW$13


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("HeartBeatError")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_HeartBeatError")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$108)

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$15

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("timers_b")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_timers_b")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$272)
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("PostEmcy")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_PostEmcy")
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$108)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$6)

$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$11)

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$19


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("PostTPDO")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_PostTPDO")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$24


$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("SlaveBootup")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_SlaveBootup")
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external
$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$108)

$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$26


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("SlaveStateChange")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_SlaveStateChange")
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$108)

$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$6)

$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$124)

	.dwendtag $C$DW$29


$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("EnterStoppedState")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_EnterStoppedState")
	.dwattr $C$DW$33, DW_AT_declaration
	.dwattr $C$DW$33, DW_AT_external
$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$33


$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("EnterPreOperationalState")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_EnterPreOperationalState")
	.dwattr $C$DW$35, DW_AT_declaration
	.dwattr $C$DW$35, DW_AT_external
$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$35

	.global	_bCanOpenStart
_bCanOpenStart:	.usect	".ebss",1,1,0
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("bCanOpenStart")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_bCanOpenStart")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_addr _bCanOpenStart]
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_external

	.global	_txa_fifo_in_use
_txa_fifo_in_use:	.usect	".ebss",1,1,0
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("txa_fifo_in_use")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_txa_fifo_in_use")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_addr _txa_fifo_in_use]
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$38, DW_AT_external


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
	.dwendtag $C$DW$39

	.global	_txb_fifo_in_use
_txb_fifo_in_use:	.usect	".ebss",1,1,0
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("txb_fifo_in_use")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_txb_fifo_in_use")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_addr _txb_fifo_in_use]
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$40, DW_AT_external


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("SetAlarm")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$108)

$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$13)

$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$167)

$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$13)

$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$41

_Canaco_data:	.usect	".ebss",2,1,1
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("Canaco_data")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_Canaco_data")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _Canaco_data]


$C$DW$48	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$48, DW_AT_name("memset")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_memset")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external
$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$3)

$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)

$C$DW$51	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$209)

	.dwendtag $C$DW$48

_Canbco_data:	.usect	".ebss",2,1,1
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("Canbco_data")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_Canbco_data")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _Canbco_data]

	.sect	".econst:_$P$T0$1"
	.clink
	.align	2
_$P$T0$1:
	.bits	0,32			; _$P$T0$1._MSGID._all @ 0
	.space	96

$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("$P$T0$1")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_$P$T0$1")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$205)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _$P$T0$1]

	.sect	".econst:_$P$T1$2"
	.clink
	.align	1
_$P$T1$2:
	.bits	0,16			; _$P$T1$2._cob_id @ 0
	.space	160

$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("$P$T1$2")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_$P$T1$2")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$179)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_addr _$P$T1$2]

$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("ECanaRegs")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_ECanaRegs")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$201)
	.dwattr $C$DW$55, DW_AT_declaration
	.dwattr $C$DW$55, DW_AT_external

$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("ECanbRegs")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_ECanbRegs")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$201)
	.dwattr $C$DW$56, DW_AT_declaration
	.dwattr $C$DW$56, DW_AT_external

$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("ECanaMOTORegs")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_ECanaMOTORegs")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$206)
	.dwattr $C$DW$57, DW_AT_declaration
	.dwattr $C$DW$57, DW_AT_external

$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("ECanbMOTORegs")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_ECanbMOTORegs")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$206)
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external

$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("ECanaMboxes")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_ECanaMboxes")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$199)
	.dwattr $C$DW$59, DW_AT_declaration
	.dwattr $C$DW$59, DW_AT_external

$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("ECanbMboxes")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_ECanbMboxes")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$199)
	.dwattr $C$DW$60, DW_AT_declaration
	.dwattr $C$DW$60, DW_AT_external

$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("CanbRxBuf")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_CanbRxBuf")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("CanaRxBuf")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_CanaRxBuf")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external

	.global	_messBuf_b
_messBuf_b:	.usect	"ExpandConstRam",390,1,1
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("messBuf_b")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_messBuf_b")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_addr _messBuf_b]
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$63, DW_AT_external

	.global	_messBuf
_messBuf:	.usect	"ExpandConstRam",390,1,1
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("messBuf")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_messBuf")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_addr _messBuf]
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$64, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/can_f28335f1.if F:/iECHO_LASER_cut/realease/can_f28335f1.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\249082 
	.sect	".text"
	.clink
	.global	_start_callback

$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("start_callback")
	.dwattr $C$DW$65, DW_AT_low_pc(_start_callback)
	.dwattr $C$DW$65, DW_AT_high_pc(0x00)
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_start_callback")
	.dwattr $C$DW$65, DW_AT_external
	.dwattr $C$DW$65, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$65, DW_AT_TI_begin_line(0x5a)
	.dwattr $C$DW$65, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$65, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 91,column 1,is_stmt,address _start_callback,isa 0

	.dwfde $C$DW$CIE, _start_callback
$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_name("d")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg12]

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("id")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  90 | void start_callback(CO_Data* d, UNS32 id)  /* ¿Õº¯Êý, ±¨¾¯Ê± »Øµ÷ , cal
;     | l back function */                                                     
;  92 | //      bAlarmChkStart++;                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _start_callback               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_start_callback:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 93,column 1,is_stmt,isa 0
$C$DW$68	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$65, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$65, DW_AT_TI_end_line(0x5d)
	.dwattr $C$DW$65, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$65

	.sect	".text"
	.clink
	.global	_initTimer

$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("initTimer")
	.dwattr $C$DW$69, DW_AT_low_pc(_initTimer)
	.dwattr $C$DW$69, DW_AT_high_pc(0x00)
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_initTimer")
	.dwattr $C$DW$69, DW_AT_external
	.dwattr $C$DW$69, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$69, DW_AT_TI_begin_line(0x63)
	.dwattr $C$DW$69, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$69, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 100,column 1,is_stmt,address _initTimer,isa 0

	.dwfde $C$DW$CIE, _initTimer
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_name("bCana")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  99 | void initTimer(int bCana) // Ö»¶ÔCANb, Æô¶¯ CanOpen, ¼ÆÊ±Æ÷ Çå 0       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _initTimer                    FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_initTimer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AL    assigned to _bCana
$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("bCana")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 102,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | if(bCana)                                                              
; 103 |         memset(timers_a,0,sizeof(s_timer_entry)*MAX_NB_TIMER );        
; 104 | else                                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |102| 
        B         $C$L1,NEQ             ; [CPU_] |102| 
        ; branchcc occurs ; [] |102| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 105,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | memset(timers_b,0,sizeof(s_timer_entry)*MAX_NB_TIMER );                
; 107 | // this is needed for correct canfestival virtual timer management star
;     | t                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#_timers_b       ; [CPU_U] |105| 
        RPT       #191
||     MOV       *XAR4++,#0            ; [CPU_] |105| 
        B         $C$L2,UNC             ; [CPU_] |105| 
        ; branch occurs ; [] |105| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 103,column 3,is_stmt,isa 0
        MOVL      XAR4,#_timers_a       ; [CPU_U] |103| 
        RPT       #191
||     MOV       *XAR4++,#0            ; [CPU_] |103| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 108,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | if(bCana)                                                              
; 109 |         SetAlarm(Canaco_data, 0, start_callback, 100000, 0);  /*Ö»¶Ô CA
;     | Nb  ±¨¾¯ start_callback, 100ms, µ¥´Î  */                               
; 110 | else                                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |108| 
        B         $C$L3,NEQ             ; [CPU_] |108| 
        ; branchcc occurs ; [] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 111,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | SetAlarm(Canbco_data, 0, start_callback, 100000, 0);  /*Ö»¶Ô CANb  ±¨¾¯
;     |  start_callback, 100ms, µ¥´Î  */                                       
;----------------------------------------------------------------------
        MOVL      XAR4,#100000          ; [CPU_U] |111| 
        MOVB      ACC,#0                ; [CPU_] |111| 
        MOVW      DP,#_Canbco_data      ; [CPU_U] 
        MOVL      *-SP[2],XAR4          ; [CPU_] |111| 
        MOVL      XAR5,#_start_callback ; [CPU_U] |111| 
        MOVL      *-SP[4],ACC           ; [CPU_] |111| 
        MOVL      XAR4,@_Canbco_data    ; [CPU_] |111| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |111| 
        ; call occurs [#_SetAlarm] ; [] |111| 
        B         $C$L4,UNC             ; [CPU_] |111| 
        ; branch occurs ; [] |111| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 109,column 3,is_stmt,isa 0
        MOVL      XAR4,#100000          ; [CPU_U] |109| 
        MOVB      ACC,#0                ; [CPU_] |109| 
        MOVW      DP,#_Canaco_data      ; [CPU_U] 
        MOVL      *-SP[2],XAR4          ; [CPU_] |109| 
        MOVL      XAR5,#_start_callback ; [CPU_U] |109| 
        MOVL      *-SP[4],ACC           ; [CPU_] |109| 
        MOVL      XAR4,@_Canaco_data    ; [CPU_] |109| 
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |109| 
        ; call occurs [#_SetAlarm] ; [] |109| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 113,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$69, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$69, DW_AT_TI_end_line(0x71)
	.dwattr $C$DW$69, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$69

	.sect	".text"
	.clink
	.global	_getTimer

$C$DW$75	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$75, DW_AT_name("getTimer")
	.dwattr $C$DW$75, DW_AT_low_pc(_getTimer)
	.dwattr $C$DW$75, DW_AT_high_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_getTimer")
	.dwattr $C$DW$75, DW_AT_external
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$75, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$75, DW_AT_TI_begin_line(0x73)
	.dwattr $C$DW$75, DW_AT_TI_begin_column(0x09)
	.dwattr $C$DW$75, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 116,column 1,is_stmt,address _getTimer,isa 0

	.dwfde $C$DW$CIE, _getTimer
$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_name("bCana")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 115 | TIMEVAL getTimer(int bCana)     // È¡µ±Ç° Ê±¼äÖµ                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getTimer                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getTimer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bCana
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("bCana")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg0]

;* AL    assigned to _time
$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("time")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_time")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 117 | TIMEVAL time;                                                          
; 118 | if(bCana)                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 119,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | time = ECanaRegs.CANTSC ;       // units: us                           
; 120 | else                                                                   
; 121 | time = ECanbRegs.CANTSC ;       // units: us                           
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |119| 
        B         $C$L5,EQ              ; [CPU_] |119| 
        ; branchcc occurs ; [] |119| 
        MOVW      DP,#_ECanaRegs+46     ; [CPU_U] 
        MOVL      ACC,@_ECanaRegs+46    ; [CPU_] |119| 
        B         $C$L6,UNC             ; [CPU_] |119| 
        ; branch occurs ; [] |119| 
$C$L5:    
        MOVW      DP,#_ECanbRegs+46     ; [CPU_U] 
        MOVL      ACC,@_ECanbRegs+46    ; [CPU_] |119| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 122,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | return time;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 124,column 1,is_stmt,isa 0
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$75, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$75, DW_AT_TI_end_line(0x7c)
	.dwattr $C$DW$75, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$75

	.sect	".text"
	.clink
	.global	_setTimer

$C$DW$80	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$80, DW_AT_name("setTimer")
	.dwattr $C$DW$80, DW_AT_low_pc(_setTimer)
	.dwattr $C$DW$80, DW_AT_high_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_setTimer")
	.dwattr $C$DW$80, DW_AT_external
	.dwattr $C$DW$80, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$80, DW_AT_TI_begin_line(0x7f)
	.dwattr $C$DW$80, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$80, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 128,column 1,is_stmt,address _setTimer,isa 0

	.dwfde $C$DW$CIE, _setTimer
$C$DW$81	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$81, DW_AT_name("value")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg0]

$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("bCana")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 127 | void setTimer(TIMEVAL value,int bCana)  /* ÉèÖÃ TCS Òç³ö Ê±¼ä */       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _setTimer                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_setTimer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _value
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("value")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg16]

;* AL    assigned to _bCana
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("bCana")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg0]

;* PL    assigned to _Flag
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("Flag")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_Flag")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg2]

;----------------------------------------------------------------------
; 129 | U32 Flag;                                                              
; 130 | // = ECanShadow.CANTRS.all;                                            
; 131 | //------- ÖØ Éè ³¬Ê±Ê±¼ä ----------------                              
;----------------------------------------------------------------------
        MOVL      XAR6,ACC              ; [CPU_] |128| 
        MOV       AL,AR4                ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 132,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | if(bCana){                                                             
; 133 |         Flag = ECanaRegs.CANTOC.all;                                   
; 134 |         Flag &= ~(1L<<16);      // Close rev 16 ³¬Ê±                   
; 135 |         ECanaRegs.CANTOC.all = Flag;    // Close rev 16 ³¬Ê±           
; 136 | }else{                                                                 
;----------------------------------------------------------------------
        B         $C$L7,NEQ             ; [CPU_] |132| 
        ; branchcc occurs ; [] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 137,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | Flag = ECanbRegs.CANTOC.all;                                           
; 138 | Flag &= ~(1L<<16);      // Close rev 16 ³¬Ê±                           
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbRegs+48     ; [CPU_U] 
        MOVL      P,@_ECanbRegs+48      ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 139,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | ECanbRegs.CANTOC.all = Flag;    // Close rev 16 ³¬Ê±                   
;----------------------------------------------------------------------
        AND       PH,#65534             ; [CPU_] |139| 
        MOVL      @_ECanbRegs+48,P      ; [CPU_] |139| 
        B         $C$L8,UNC             ; [CPU_] |139| 
        ; branch occurs ; [] |139| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 133,column 3,is_stmt,isa 0
        MOVW      DP,#_ECanaRegs+48     ; [CPU_U] 
        MOVL      P,@_ECanaRegs+48      ; [CPU_] |133| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 135,column 3,is_stmt,isa 0
        AND       PH,#65534             ; [CPU_] |135| 
        MOVL      @_ECanaRegs+48,P      ; [CPU_] |135| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | Flag |= (1L<<16);       // Open rev16                                  
;----------------------------------------------------------------------
        OR        PH,#1                 ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 143,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 143 | if(bCana){                                                             
; 144 |         ECanaMOTORegs.MOTO16 = value;   //  ³¬Ê±                       
; 145 |         ECanaRegs.CANTOC.all = Flag;    // Open rev 16 ³¬Ê± ±È½Ï ¿ª, ·¢
;     | ËÍ ³¬Ê± È«¿ª                                                           
; 146 | }else{                                                                 
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |143| 
        B         $C$L9,NEQ             ; [CPU_] |143| 
        ; branchcc occurs ; [] |143| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 147,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | ECanbMOTORegs.MOTO16 = value;   //  ³¬Ê±                               
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbMOTORegs+32 ; [CPU_U] 
        MOVL      @_ECanbMOTORegs+32,XAR6 ; [CPU_] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 148,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | ECanbRegs.CANTOC.all = Flag;    // Open rev 16 ³¬Ê± ±È½Ï ¿ª, ·¢ËÍ ³¬Ê±
;     | È«¿ª                                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_ECanbRegs+48     ; [CPU_U] 
        MOVL      @_ECanbRegs+48,P      ; [CPU_] |148| 
        B         $C$L10,UNC            ; [CPU_] |148| 
        ; branch occurs ; [] |148| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 144,column 3,is_stmt,isa 0
        MOVW      DP,#_ECanaMOTORegs+32 ; [CPU_U] 
        MOVL      @_ECanaMOTORegs+32,XAR6 ; [CPU_] |144| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 145,column 3,is_stmt,isa 0
        MOVW      DP,#_ECanaRegs+48     ; [CPU_U] 
        MOVL      @_ECanaRegs+48,P      ; [CPU_] |145| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 150,column 1,is_stmt,isa 0
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$80, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$80, DW_AT_TI_end_line(0x96)
	.dwattr $C$DW$80, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$80

	.sect	".text"
	.clink
	.global	_InitializeMessBuf

$C$DW$87	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$87, DW_AT_name("InitializeMessBuf")
	.dwattr $C$DW$87, DW_AT_low_pc(_InitializeMessBuf)
	.dwattr $C$DW$87, DW_AT_high_pc(0x00)
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_InitializeMessBuf")
	.dwattr $C$DW$87, DW_AT_external
	.dwattr $C$DW$87, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$87, DW_AT_TI_begin_line(0xb9)
	.dwattr $C$DW$87, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$87, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 186,column 1,is_stmt,address _InitializeMessBuf,isa 0

	.dwfde $C$DW$CIE, _InitializeMessBuf
;----------------------------------------------------------------------
; 185 | void    InitializeMessBuf() // can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ¼Î»         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitializeMessBuf            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitializeMessBuf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 187,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | MessBuf_Init(&messBuf); // ·¢ËÍ  can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ¼Î»       
;----------------------------------------------------------------------
        MOVL      XAR4,#_messBuf        ; [CPU_U] |187| 
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_name("_MessBuf_Init")
	.dwattr $C$DW$88, DW_AT_TI_call

        LCR       #_MessBuf_Init        ; [CPU_] |187| 
        ; call occurs [#_MessBuf_Init] ; [] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 188,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | MessBuf_Init(&messBuf_b); // ·¢ËÍ can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ¼Î»      
;----------------------------------------------------------------------
        MOVL      XAR4,#_messBuf_b      ; [CPU_U] |188| 
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_name("_MessBuf_Init")
	.dwattr $C$DW$89, DW_AT_TI_call

        LCR       #_MessBuf_Init        ; [CPU_] |188| 
        ; call occurs [#_MessBuf_Init] ; [] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 189,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | CanRxBuf_Init(&CanaRxBuf);   // ½ÓÊÕ  cana                             
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanaRxBuf      ; [CPU_U] |189| 
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_name("_CanRxBuf_Init")
	.dwattr $C$DW$90, DW_AT_TI_call

        LCR       #_CanRxBuf_Init       ; [CPU_] |189| 
        ; call occurs [#_CanRxBuf_Init] ; [] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | CanRxBuf_Init(&CanbRxBuf);      // ½ÓÊÕ                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanbRxBuf      ; [CPU_U] |190| 
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_name("_CanRxBuf_Init")
	.dwattr $C$DW$91, DW_AT_TI_call

        LCR       #_CanRxBuf_Init       ; [CPU_] |190| 
        ; call occurs [#_CanRxBuf_Init] ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 191,column 1,is_stmt,isa 0
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$87, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$87, DW_AT_TI_end_line(0xbf)
	.dwattr $C$DW$87, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$87

	.sect	".text"
	.clink
	.global	_canInit

$C$DW$93	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$93, DW_AT_name("canInit")
	.dwattr $C$DW$93, DW_AT_low_pc(_canInit)
	.dwattr $C$DW$93, DW_AT_high_pc(0x00)
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_canInit")
	.dwattr $C$DW$93, DW_AT_external
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$93, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$93, DW_AT_TI_begin_line(0xc2)
	.dwattr $C$DW$93, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$93, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 195,column 1,is_stmt,address _canInit,isa 0

	.dwfde $C$DW$CIE, _canInit
$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("bCana")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg14]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("d")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg12]

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("bitrate")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_bitrate")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 194 | unsigned char canInit(int bCana,CO_Data * d, uint32_t bitrate)  // mess
;     | Buf Ê×Î²Ö¸ÕëÏàµÈ, Ö¸ÏòÆðÊ¼µØÖ·,data »Øµ÷º¯Êý  ÉèÖÃ                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canInit                      FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_canInit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _d
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("d")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 199 | //bCana = *(d->iam_a_slave);  //  CANA ´Ó»ú                            
;----------------------------------------------------------------------
        MOV       AL,AR5                ; [CPU_] |195| 
        MOVL      XAR1,XAR4             ; [CPU_] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 200,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | if(bCana){                                                             
; 201 |         Canaco_data = d; // ±£´æµ½È«¾ÖÖ¸ÕëÖÐ                           
; 202 |         MessBuf_Init(&messBuf); /*// can ÏûÏ¢¶ÓÁÐ  0 , Ö¸Ïò ³õÊ¼Î»    *
;     | /                                                                      
; 203 |         CanRxBuf_Init(&CanaRxBuf);   // cana                           
; 205 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L11,NEQ            ; [CPU_] |200| 
        ; branchcc occurs ; [] |200| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 207,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | Canbco_data = d; // ±£´æµ½È«¾ÖÖ¸ÕëÖÐ                                   
;----------------------------------------------------------------------
        MOVW      DP,#_Canbco_data      ; [CPU_U] 
        MOVL      @_Canbco_data,XAR1    ; [CPU_] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 208,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | MessBuf_Init(&messBuf_b); // ·¢ËÍ can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ¼Î»      
;----------------------------------------------------------------------
        MOVL      XAR4,#_messBuf_b      ; [CPU_U] |208| 
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_MessBuf_Init")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_MessBuf_Init        ; [CPU_] |208| 
        ; call occurs [#_MessBuf_Init] ; [] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 209,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | CanRxBuf_Init(&CanbRxBuf); // ½ÓÊÕ »º´æ ¶ÓÁÐÖ¸Õë Ê×Î² ÏàµÈ
;     |                                                                        
; 211 | // »Øµ÷º¯Êý                                                            
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanbRxBuf      ; [CPU_U] |209| 
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_CanRxBuf_Init")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_CanRxBuf_Init       ; [CPU_] |209| 
        ; call occurs [#_CanRxBuf_Init] ; [] |209| 
        B         $C$L12,UNC            ; [CPU_] |209| 
        ; branch occurs ; [] |209| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 201,column 5,is_stmt,isa 0
        MOVW      DP,#_Canaco_data      ; [CPU_U] 
        MOVL      @_Canaco_data,XAR1    ; [CPU_] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 202,column 5,is_stmt,isa 0
        MOVL      XAR4,#_messBuf        ; [CPU_U] |202| 
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_name("_MessBuf_Init")
	.dwattr $C$DW$100, DW_AT_TI_call

        LCR       #_MessBuf_Init        ; [CPU_] |202| 
        ; call occurs [#_MessBuf_Init] ; [] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 203,column 5,is_stmt,isa 0
        MOVL      XAR4,#_CanaRxBuf      ; [CPU_U] |203| 
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_name("_CanRxBuf_Init")
	.dwattr $C$DW$101, DW_AT_TI_call

        LCR       #_CanRxBuf_Init       ; [CPU_] |203| 
        ; call occurs [#_CanRxBuf_Init] ; [] |203| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 212,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | d->heartbeatError = HeartBeatError;              // ConsumerHeartbeatAl
;     | arm µ÷ÓÃ, ÏÔÊ¾³ö´íÂë, Ô­±¾ÊÇ ¿Õº¯Êý                                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |212| 
        ADD       ACC,#689 << 3         ; [CPU_] |212| 
        MOVL      XAR4,ACC              ; [CPU_] |212| 
        MOVL      XAR5,#_HeartBeatError ; [CPU_U] |212| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 213,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | d->initialisation = EnterInitialisationState; //setState-Initialisation
;     | µ÷ÓÃ, ¿Õº¯Êý, Ô­±¾ÊÇ ¿Õº¯Êý                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |213| 
        ADD       ACC,#2745 << 1        ; [CPU_] |213| 
        MOVL      XAR4,ACC              ; [CPU_] |213| 
        MOVL      XAR5,#_EnterInitialisationState ; [CPU_U] |213| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | d->preOperational = EnterPreOperationalState; //setState-Pre_operationa
;     | l µ÷ÓÃ, ¸´Î» È«Ìå node Í¨ÐÅ²ã, Ô­ÊÇ _preOperational, ¸´Î» È«Ìå Ó¦ÓÃ²ã  
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |214| 
        ADD       ACC,#1373 << 2        ; [CPU_] |214| 
        MOVL      XAR4,ACC              ; [CPU_] |214| 
        MOVL      XAR5,#_EnterPreOperationalState ; [CPU_U] |214| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 215,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 215 | if (!(*(d->iam_a_slave)))       // Ö÷»ú , »Øµ÷ Æô¶¯ ËùÓÐ ´Ó»ú          
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |215| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |215| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |215| 
        B         $C$L13,NEQ            ; [CPU_] |215| 
        ; branchcc occurs ; [] |215| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 216,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | d->operational = EnterOperationalState;         //setState-Operational,
;     |   Æô¶¯ËùÓÐ ´Ó ½Úµã, Ô­±¾ _operational ¿Õº¯Êý                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |216| 
        ADD       ACC,#2747 << 1        ; [CPU_] |216| 
        MOVL      XAR4,ACC              ; [CPU_] |216| 
        MOVL      XAR5,#_EnterOperationalState ; [CPU_U] |216| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |216| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 217,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | d->post_SlaveStateChange = SlaveStateChange;//proceedNODE_GUARD-newNode
;     | State µ÷ÓÃ, ×´Ì¬ÇÐ»»ÏÔÊ¾, Ô­±¾ _post_SlaveStateChange ¿Õº¯Êý,          
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |217| 
        ADD       ACC,#2959 << 1        ; [CPU_] |217| 
        MOVL      XAR4,ACC              ; [CPU_] |217| 
        MOVL      XAR5,#_SlaveStateChange ; [CPU_U] |217| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |217| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 218,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | if (!(*(d->iam_a_slave)))       // Ö÷»ú , »Øµ÷ ÅäÖÃ ´Ó»ú               
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |218| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |218| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |218| 
        B         $C$L14,NEQ            ; [CPU_] |218| 
        ; branchcc occurs ; [] |218| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 219,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | d->post_SlaveBootup = SlaveBootup;   // Æô¶¯ÅäÖÃ, proceedNODE_GUARD-Ini
;     | tialisation µ÷ÓÃ, Æô¶¯ ³õÊ¼ ÅäÖÃ, Ô­±¾ _post_SlaveBootup ¿Õº¯Êý        
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |219| 
        ADD       ACC,#1479 << 2        ; [CPU_] |219| 
        MOVL      XAR4,ACC              ; [CPU_] |219| 
        MOVL      XAR5,#_SlaveBootup    ; [CPU_U] |219| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |219| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 220,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | d->stopped = EnterStoppedState;                         //setState-stop
;     |  µ÷ÓÃ, ÏÔÊ¾, Ô­±¾ _stopped, ¿Õº¯Êý                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |220| 
        ADD       ACC,#687 << 3         ; [CPU_] |220| 
        MOVL      XAR4,ACC              ; [CPU_] |220| 
        MOVL      XAR5,#_EnterStoppedState ; [CPU_U] |220| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |220| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 221,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | d->post_TPDO = PostTPDO;                                        //proce
;     | edSYNC µ÷ÓÃ, ¿Õº¯Êý, Ô­±¾¿Õº¯Êý_post_TPDO                              
; 222 | //d->post_RPDO = PostRPDO;                                             
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |221| 
        ADD       ACC,#2957 << 1        ; [CPU_] |221| 
        MOVL      XAR4,ACC              ; [CPU_] |221| 
        MOVL      XAR5,#_PostTPDO       ; [CPU_U] |221| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 223,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | d->post_emcy = PostEmcy;                                        //proce
;     | edEMCY µ÷ÓÃ, ÏÔÊ¾³ö´íÂë,  Ô­±¾¿Õº¯Êý _post_emcy,                       
; 225 | // WriteSDO ²ÎÊý CheckSDOBeforeContinue         //transfers[line].Callb
;     | ack = CheckSDOBeforeContinue, ±» proceedSDO µ÷ÓÃ.                      
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |223| 
        ADD       ACC,#1493 << 2        ; [CPU_] |223| 
        MOVL      XAR4,ACC              ; [CPU_] |223| 
        MOVL      XAR5,#_PostEmcy       ; [CPU_U] |223| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |223| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 227,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |227| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 228,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$93, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$93, DW_AT_TI_end_line(0xe4)
	.dwattr $C$DW$93, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$93

	.sect	".text"
	.clink
	.global	_setTxOVTime

$C$DW$103	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$103, DW_AT_name("setTxOVTime")
	.dwattr $C$DW$103, DW_AT_low_pc(_setTxOVTime)
	.dwattr $C$DW$103, DW_AT_high_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_setTxOVTime")
	.dwattr $C$DW$103, DW_AT_external
	.dwattr $C$DW$103, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$103, DW_AT_TI_begin_line(0xe8)
	.dwattr $C$DW$103, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$103, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 233,column 1,is_stmt,address _setTxOVTime,isa 0

	.dwfde $C$DW$CIE, _setTxOVTime
$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_name("pMotox")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_pMotox")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$230)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg12]

$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("pCanx")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_pCanx")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$202)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg14]

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_name("mboxX")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_mboxX")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_breg20 -5]

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("timex")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_timex")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 232 | void setTxOVTime(volatile U32 *pMotox,volatile struct ECAN_REGS *pCanx,
;     | int mboxX,U32 timex)                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _setTxOVTime                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_setTxOVTime:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pMotox
$C$DW$108	.dwtag  DW_TAG_variable
	.dwattr $C$DW$108, DW_AT_name("pMotox")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_pMotox")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$230)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pCanx
$C$DW$109	.dwtag  DW_TAG_variable
	.dwattr $C$DW$109, DW_AT_name("pCanx")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_pCanx")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$202)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg14]

;* T     assigned to _mboxX
$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("mboxX")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_mboxX")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg22]

$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("data")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 234 | U32 data;                                                              
;----------------------------------------------------------------------
        MOV       T,*-SP[5]             ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | *pMotox = pCanx->CANTSC + timex;        // 0.1s ·¢ËÍ³¬Ê±               
;----------------------------------------------------------------------
        MOVB      XAR0,#46              ; [CPU_] |235| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |235| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | data = pCanx->CANTOC.all;                                              
;----------------------------------------------------------------------
        MOVB      XAR0,#48              ; [CPU_] |236| 
        MOVL      ACC,*+XAR5[AR0]       ; [CPU_] |236| 
        MOVL      *-SP[2],ACC           ; [CPU_] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 237,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | data |= (1L<<mboxX);    // Éè TOCx                                     
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |237| 
        LSLL      ACC,T                 ; [CPU_] |237| 
        MOVL      P,ACC                 ; [CPU_] |237| 
        MOV       AL,*-SP[2]            ; [CPU_] |237| 
        OR        AL,PL                 ; [CPU_] |237| 
        MOV       *-SP[2],AL            ; [CPU_] |237| 
        MOV       AL,*-SP[1]            ; [CPU_] |237| 
        OR        AL,PH                 ; [CPU_] |237| 
        MOV       *-SP[1],AL            ; [CPU_] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 238,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | pCanx->CANTOC.all = data;                                              
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] |238| 
        MOVB      XAR0,#48              ; [CPU_] |238| 
        MOVL      *+XAR5[AR0],ACC       ; [CPU_] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 239,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$103, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$103, DW_AT_TI_end_line(0xef)
	.dwattr $C$DW$103, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$103

	.sect	".text"
	.clink
	.global	_lowlevel_canFilled

$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("lowlevel_canFilled")
	.dwattr $C$DW$113, DW_AT_low_pc(_lowlevel_canFilled)
	.dwattr $C$DW$113, DW_AT_high_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_lowlevel_canFilled")
	.dwattr $C$DW$113, DW_AT_external
	.dwattr $C$DW$113, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$113, DW_AT_TI_begin_line(0xf7)
	.dwattr $C$DW$113, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$113, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 248,column 1,is_stmt,address _lowlevel_canFilled,isa 0

	.dwfde $C$DW$CIE, _lowlevel_canFilled
$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_name("pCanBox")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_pCanBox")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$204)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg12]

$C$DW$115	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$115, DW_AT_name("m")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 247 | void lowlevel_canFilled( volatile struct MBOX *pCanBox,Message *m) //
;     | µ÷ÓÃÇ° Ðè¹Ø ME                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _lowlevel_canFilled           FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_lowlevel_canFilled:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR5   assigned to _m
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("m")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg14]

$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("TxMessage")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_TxMessage")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_breg20 -8]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 249,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | struct MBOX TxMessage = {0};                                           
; 251 | //-------- Ìî³ä ------------                                           
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |249| 
        SUBB      XAR6,#8               ; [CPU_U] |249| 
        MOVZ      AR6,AR6               ; [CPU_] |249| 
        MOVL      XAR7,#_$P$T0$1        ; [CPU_U] |249| 
        RPT       #7
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | TxMessage.MSGID.bit.STDMSGID = m->cob_id; // StdId                     
;----------------------------------------------------------------------
        AND       AL,*+XAR5[0],#0x07ff  ; [CPU_] |252| 
        AND       AH,*-SP[7],#0xe003    ; [CPU_] |252| 
        LSL       AL,2                  ; [CPU_] |252| 
        OR        AL,AH                 ; [CPU_] |252| 
        MOV       *-SP[7],AL            ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | TxMessage.MSGID.bit.IDE = CAN_ID_STD;                                  
; 254 | if(m->rtr)                                                             
;----------------------------------------------------------------------
        AND       *-SP[7],#0x7fff       ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 255,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 255 | TxMessage.MSGCTRL.bit.RTR = CAN_RTR_REMOTE;                            
; 256 | else                                                                   
; 257 | TxMessage.MSGCTRL.bit.RTR = CAN_RTR_DATA;                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |255| 
        MOV       AH,*+XAR5[1]          ; [CPU_] |255| 
        CMPB      AH,#0                 ; [CPU_] |255| 
        B         $C$L15,EQ             ; [CPU_] |255| 
        ; branchcc occurs ; [] |255| 
        MOVB      AL,#1                 ; [CPU_] |255| 
$C$L15:    
        ANDB      AL,#1                 ; [CPU_] |255| 
        AND       AH,*-SP[6],#0xffef    ; [CPU_] |255| 
        LSL       AL,4                  ; [CPU_] |255| 
        OR        AL,AH                 ; [CPU_] |255| 
        MOV       *-SP[6],AL            ; [CPU_] |255| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | TxMessage.MSGCTRL.bit.DLC = m->len;                                    
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[2]          ; [CPU_] |258| 
        AND       AH,*-SP[6],#0xfff0    ; [CPU_] |258| 
        ANDB      AL,#0x0f              ; [CPU_] |258| 
        OR        AL,AH                 ; [CPU_] |258| 
        MOV       *-SP[6],AL            ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | TxMessage.MDL.byte.BYTE0 = m->data[0];                                 
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[3]          ; [CPU_] |260| 
        MOV       AL,*-SP[3]            ; [CPU_] |260| 
        MOVB      AL.MSB,AH             ; [CPU_] |260| 
        MOV       *-SP[3],AL            ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | TxMessage.MDL.byte.BYTE1 = m->data[1];                                 
;----------------------------------------------------------------------
        MOV       AH,*-SP[3]            ; [CPU_] |261| 
        MOV       AL,*+XAR5[4]          ; [CPU_] |261| 
        MOVB      AH,AL.LSB             ; [CPU_] |261| 
        MOV       *-SP[3],AH            ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | TxMessage.MDL.byte.BYTE2 = m->data[2];                                 
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[5]          ; [CPU_] |262| 
        MOV       AL,*-SP[4]            ; [CPU_] |262| 
        MOVB      AL.MSB,AH             ; [CPU_] |262| 
        MOV       *-SP[4],AL            ; [CPU_] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | TxMessage.MDL.byte.BYTE3 = m->data[3];                                 
;----------------------------------------------------------------------
        MOV       AH,*-SP[4]            ; [CPU_] |263| 
        MOV       AL,*+XAR5[6]          ; [CPU_] |263| 
        MOVB      AH,AL.LSB             ; [CPU_] |263| 
        MOV       *-SP[4],AH            ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 264,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | TxMessage.MDH.byte.BYTE4 = m->data[4];                                 
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[7]          ; [CPU_] |264| 
        MOV       AL,*-SP[1]            ; [CPU_] |264| 
        MOVB      AL.MSB,AH             ; [CPU_] |264| 
        MOV       *-SP[1],AL            ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | TxMessage.MDH.byte.BYTE5 = m->data[5];                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |265| 
        MOV       AH,*-SP[1]            ; [CPU_] |265| 
        MOV       AL,*+XAR5[AR0]        ; [CPU_] |265| 
        MOVB      AH,AL.LSB             ; [CPU_] |265| 
        MOV       *-SP[1],AH            ; [CPU_] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 266,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | TxMessage.MDH.byte.BYTE6 = m->data[6];                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#9               ; [CPU_] |266| 
        MOV       AL,*-SP[2]            ; [CPU_] |266| 
        MOV       AH,*+XAR5[AR0]        ; [CPU_] |266| 
        MOVB      AL.MSB,AH             ; [CPU_] |266| 
        MOV       *-SP[2],AL            ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 267,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | TxMessage.MDH.byte.BYTE7 = m->data[7];                                 
; 269 | //------ Ð´Èë ------------                                             
;----------------------------------------------------------------------
        MOVB      XAR0,#10              ; [CPU_] |267| 
        MOV       AH,*-SP[2]            ; [CPU_] |267| 
        MOV       AL,*+XAR5[AR0]        ; [CPU_] |267| 
        MOVB      AH,AL.LSB             ; [CPU_] |267| 
        MOV       *-SP[2],AH            ; [CPU_] |267| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | *pCanBox = TxMessage;                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |270| 
        SUBB      XAR5,#8               ; [CPU_U] |270| 
        MOVZ      AR7,AR5               ; [CPU_] |270| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 272,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$113, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$113, DW_AT_TI_end_line(0x110)
	.dwattr $C$DW$113, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$113

	.sect	".text"
	.clink
	.global	_canTxHandler

$C$DW$119	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$119, DW_AT_name("canTxHandler")
	.dwattr $C$DW$119, DW_AT_low_pc(_canTxHandler)
	.dwattr $C$DW$119, DW_AT_high_pc(0x00)
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_canTxHandler")
	.dwattr $C$DW$119, DW_AT_external
	.dwattr $C$DW$119, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$119, DW_AT_TI_begin_line(0x114)
	.dwattr $C$DW$119, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$119, DW_AT_TI_max_frame_size(-84)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 277,column 1,is_stmt,address _canTxHandler,isa 0

	.dwfde $C$DW$CIE, _canTxHandler
$C$DW$120	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$120, DW_AT_name("bCana")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 276 | void canTxHandler(int bCana)    // ÖÐ¶Ïµ÷ÓÃ, »ò¹ØÖÐ¶Ïµ÷ÓÃ, 0~9 can ·¢ËÍ
;     | ÖÐ¶Ï , ·ÃÎÊÓÊÏäµÄ 2 ÖÖ·½·¨, 1, ÖÐ¶Ï·¨, 2, CDR ·¨, ¿ìËÙÐÞ¸ÄÓÊÏä, ÐèÊ¹ÓÃ 
;     | TRR, TRS                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canTxHandler                 FR SIZE:  82           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter, 69 Auto, 12 SOE     *
;***************************************************************

_canTxHandler:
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
        MOVZ      AR2,SP                ; [CPU_] 
        SUBB      FP,#14                ; [CPU_U] 
        ADDB      SP,#70                ; [CPU_U] 
	.dwcfi	cfa_offset, -84
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("bCana")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_breg20 -66]

;* AR1   assigned to _pCan
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("pCan")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$202)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg6]

;* AR4   assigned to _pCanBox
$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("pCanBox")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_pCanBox")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$200)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _pMoto
$C$DW$124	.dwtag  DW_TAG_variable
	.dwattr $C$DW$124, DW_AT_name("pMoto")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_pMoto")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$207)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg12]

$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("transflag")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_transflag")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_breg20 -70]

;* AR3   assigned to _pMess
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("pMess")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_pMess")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg10]

$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("len")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_breg20 -67]

$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("ECanShadow")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_breg20 -54]

$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("msg")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_msg")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_breg20 -65]

;----------------------------------------------------------------------
; 278 | volatile struct ECAN_REGS *pCan;                                       
; 279 | volatile struct ECAN_MBOXES *pCanBox;                                  
; 280 | volatile struct MBOX *pBox;                                            
; 281 | //volatile struct MOTO_REGS *pCanMoto;                                 
; 282 | struct ECAN_REGS ECanShadow;                                           
; 283 | volatile struct MOTO_REGS *pMoto;                                      
; 284 | unsigned long transflag;                                               
; 285 | Message msg;                                                           
; 286 | MessBuf_t *pMess;                                                      
; 287 | //U32 timevalue;                                                       
; 288 | int len;                                                               
; 290 | //--- ¶¨Ö¸Õë -------------                                             
;----------------------------------------------------------------------
        MOVL      XAR0,#18              ; [CPU_] |277| 
        MOV       *+FP[AR0],AL          ; [CPU_] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | if(bCana)                                                              
; 293 |         pCan    = &ECanaRegs;                                          
; 294 |         pCanBox = &ECanaMboxes; //.MBOX0;                              
; 295 |         pMess = &messBuf;                                              
; 296 |         pMoto = &ECanaMOTORegs;                                        
; 298 | else                                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |291| 
        B         $C$L16,NEQ            ; [CPU_] |291| 
        ; branchcc occurs ; [] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 300,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | pCan    = &ECanbRegs;                                                  
;----------------------------------------------------------------------
        MOVL      XAR1,#_ECanbRegs      ; [CPU_U] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 301,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | pCanBox = &ECanbMboxes; //.MBOX0;                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbMboxes    ; [CPU_U] |301| 
        MOV32     R6H,XAR4              ; [CPU_] |301| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 302,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | pMess = &messBuf_b;                                                    
;----------------------------------------------------------------------
        MOVL      XAR3,#_messBuf_b      ; [CPU_U] |302| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 303,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | pMoto = &ECanbMOTORegs;                                                
; 305 | //----- È¡Êý¾Ý -----------                                             
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbMOTORegs  ; [CPU_U] |303| 
        MOV32     R5H,XAR4              ; [CPU_] |303| 
        B         $C$L17,UNC            ; [CPU_] |303| 
        ; branch occurs ; [] |303| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 293,column 3,is_stmt,isa 0
        MOVL      XAR1,#_ECanaRegs      ; [CPU_U] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 294,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaMboxes    ; [CPU_U] |294| 
        MOV32     R6H,XAR4              ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 295,column 3,is_stmt,isa 0
        MOVL      XAR3,#_messBuf        ; [CPU_U] |295| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 296,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaMOTORegs  ; [CPU_U] |296| 
        MOV32     R5H,XAR4              ; [CPU_] |296| 
        NOP       ; [CPU_] 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 306,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | len = GetMessBuf_len(pMess); // È¡¶ÓÁÐ ³¤¶È                            
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |306| 
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_name("_GetMessBuf_len")
	.dwattr $C$DW$130, DW_AT_TI_call

        LCR       #_GetMessBuf_len      ; [CPU_] |306| 
        ; call occurs [#_GetMessBuf_len] ; [] |306| 
        MOVL      XAR0,#17              ; [CPU_] |306| 
        MOV       *+FP[AR0],AL          ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 307,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | transflag = 0L;                                                        
;----------------------------------------------------------------------
        MOVL      XAR0,#14              ; [CPU_] |307| 
        MOVB      ACC,#0                ; [CPU_] |307| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |307| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 309,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | if(len > 0) // ÓÐÊý¾Ý , Ò»´Î×î¶à ·¢ËÍ 10 Ìõ message ,10, 11,12,13,14,15
;     |  µÈ 6 £¬ÓÊÏäÎ´ÓÃ                                                       
; 313 |                 //-- ME Ðè¹Ø±Õ ²ÅÄÜ ÐÞ¸Ä MSGID------½ûÖ¹ bit15~bit6 ME
;     | , ²Å¿ÉÐÞ¸Ä MSGID -------------------                                   
; 314 |                 ECanShadow.CANME.all = pCan->CANME.all;                
; 315 |                 ECanShadow.CANME.all &= ~0x3FFL; // bit9~0 Çå0 , ½ûÖ¹ M
;     | E                                                                      
; 316 |                 pCan->CANME.all = ECanShadow.CANME.all;         // ½ûÖ¹
;     |                                                                        
; 318 |                 if(len > 10) len = 10;                                 
; 320 |                 if(len == 10)                                          
; 322 |                         pBox = &pCanBox->MBOX9;                        
; 323 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 324 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 325 |                         transflag |= (1L<<(--len));             // ÉèÖÃ
;     | ·¢ËÍ±êÖ¾                                                               
; 326 |                         setTxOVTime(&pMoto->MOTO9,pCan,9,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO9 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 329 |                 if(len == 9)                                           
; 331 |                         pBox = &pCanBox->MBOX8;                        
; 332 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 333 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 334 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 335 |                         setTxOVTime(&pMoto->MOTO8,pCan,8,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO8 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 338 |                 if(len == 8)                                           
; 340 |                         pBox = &pCanBox->MBOX7;                        
; 341 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 342 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 343 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 344 |                         setTxOVTime(&pMoto->MOTO7,pCan,7,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO7 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 347 |                 if(len == 7)                                           
; 349 |                         pBox = &pCanBox->MBOX6;                        
; 350 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 351 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 352 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 353 |                         setTxOVTime(&pMoto->MOTO6,pCan,6,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê±        pMoto->MOTO6 = pCan->CANTSC + 100000L;  // 0.1
;     | s ·¢ËÍ³¬Ê±                                                             
; 356 |                 if(len == 6)                                           
; 358 |                         pBox = &pCanBox->MBOX5;                        
; 359 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 360 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 361 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 362 |                         setTxOVTime(&pMoto->MOTO5,pCan,5,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO5 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 365 |                 if(len == 5)                                           
; 367 |                         pBox = &pCanBox->MBOX4;                        
; 368 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 369 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 370 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 371 |                         setTxOVTime(&pMoto->MOTO4,pCan,4,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO4 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 374 |                 if(len == 4)                                           
; 376 |                         pBox = &pCanBox->MBOX3;                        
; 377 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 378 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 379 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 380 |                         setTxOVTime(&pMoto->MOTO3,pCan,3,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO3 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 383 |                 if(len == 3)                                           
; 385 |                         pBox = &pCanBox->MBOX2;                        
; 386 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 387 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 388 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 389 |                         setTxOVTime(&pMoto->MOTO2,pCan,2,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO2 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 392 |                 if(len == 2)                                           
; 394 |                         pBox = &pCanBox->MBOX1;                        
; 395 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 396 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 397 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 398 |                         setTxOVTime(&pMoto->MOTO1,pCan,1,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO1 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 401 |                 if(len == 1)                                           
; 403 |                         pBox = &pCanBox->MBOX0;                        
; 404 |                         MessBuf_Read(pMess, &msg);      // È¡Êý        
; 405 |                         lowlevel_canFilled(pBox,&msg); // Ìî³ä         
; 406 |                         transflag |= (1L<<(--len));
;     |  // ÉèÖÃ·¢ËÍ±êÖ¾                                                       
; 407 |                         setTxOVTime(&pMoto->MOTO0,pCan,0,100000L);
;     |  // 0.1s ·¢ËÍ³¬Ê± pMoto->MOTO0 = pCan->CANTSC + 100000L; // 0.1s ·¢ËÍ³¬
;     | Ê±                                                                     
; 408 |                 } // end len==1                                        
; 409 |         }// end Ìî³ä                                                   
; 411 |         //-- ME Ðè¿ªÆô  -------------------                            
; 412 |         ECanShadow.CANME.all = pCan->CANME.all;                        
; 413 |         ECanShadow.CANME.all |= 0x3FFL; // bit15~6 Çå0 , ½ûÖ¹ ME       
; 414 |         pCan->CANME.all = ECanShadow.CANME.all;         // ½ûÖ¹        
; 416 |         // ·¢ËÍ                                                        
; 417 |         pCan->CANTRS.all |= transflag;  // 32bit ²Ù×÷  //BOX0 ·¢ËÍ     
; 418 |         if(bCana)       txa_fifo_in_use = 1;    // ÉèÖÃ Õý ÔÚ·¢ËÍ
;     |                                                                        
; 419 |         else            txb_fifo_in_use = 1;    //  ÔÚÖÐ¶ÏÖÐ, ²»ÐèÒª ¹Ø
;     | ÖÐ¶Ï                                                                   
; 421 | else // ÎÞÊý¾Ý                                                         
;----------------------------------------------------------------------
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        B         $C$L19,GT             ; [CPU_] |309| 
        ; branchcc occurs ; [] |309| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 423,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 423 | if(bCana)       txa_fifo_in_use = 0;    // ÉèÖÃ Õý ÔÚ·¢ËÍ
;     |                                                                        
;----------------------------------------------------------------------
        MOVL      XAR0,#18              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        B         $C$L18,NEQ            ; [CPU_] |423| 
        ; branchcc occurs ; [] |423| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 424,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 424 | else            txb_fifo_in_use = 0;    // ÔÚÖÐ¶ÏÖÐ, ²»ÐèÒª            
;----------------------------------------------------------------------
        MOVW      DP,#_txb_fifo_in_use  ; [CPU_U] 
        MOV       @_txb_fifo_in_use,#0  ; [CPU_] |424| 
        B         $C$L32,UNC            ; [CPU_] |424| 
        ; branch occurs ; [] |424| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 423,column 13,is_stmt,isa 0
        MOVW      DP,#_txa_fifo_in_use  ; [CPU_U] 
        MOV       @_txa_fifo_in_use,#0  ; [CPU_] |423| 
        B         $C$L32,UNC            ; [CPU_] |423| 
        ; branch occurs ; [] |423| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 314,column 4,is_stmt,isa 0
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |314| 
        MOVL      *-SP[54],ACC          ; [CPU_] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 315,column 4,is_stmt,isa 0
        AND       *-SP[54],#64512       ; [CPU_] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 316,column 4,is_stmt,isa 0
        MOVL      ACC,*-SP[54]          ; [CPU_] |316| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |316| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 318,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#10                ; [CPU_] |318| 
        B         $C$L20,LEQ            ; [CPU_] |318| 
        ; branchcc occurs ; [] |318| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 318,column 17,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |318| 
        MOVL      XAR0,#17              ; [CPU_] |318| 
        MOV       *+FP[AR0],AL          ; [CPU_] |318| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 320,column 4,is_stmt,isa 0
        CMPB      AL,#10                ; [CPU_] |320| 
        B         $C$L21,NEQ            ; [CPU_] |320| 
        ; branchcc occurs ; [] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 322,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |322| 
        ADDB      ACC,#72               ; [CPU_] |322| 
        MOV32     R4H,ACC               ; [CPU_] |322| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 323,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |323| 
        MOVL      XAR4,XAR3             ; [CPU_] |323| 
        SUBB      XAR5,#65              ; [CPU_U] |323| 
        MOVZ      AR5,AR5               ; [CPU_] |323| 
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |323| 
        ; call occurs [#_MessBuf_Read] ; [] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 324,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |324| 
        SUBB      XAR5,#65              ; [CPU_U] |324| 
        MOVZ      AR5,AR5               ; [CPU_] |324| 
        MOV32     XAR4,R4H              ; [CPU_] |324| 
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |324| 
        ; call occurs [#_lowlevel_canFilled] ; [] |324| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 325,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |325| 
        ADDB      AL,#-1                ; [CPU_] |325| 
        MOV       *+FP[AR0],AL          ; [CPU_] |325| 
        MOVL      XAR0,#17              ; [CPU_] |325| 
        MOVB      ACC,#1                ; [CPU_] |325| 
        MOV       T,*+FP[AR0]           ; [CPU_] |325| 
        MOVL      XAR0,#14              ; [CPU_] |325| 
        LSLL      ACC,T                 ; [CPU_] |325| 
        MOVL      P,ACC                 ; [CPU_] |325| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |325| 
        MOVL      XAR0,#14              ; [CPU_] |325| 
        OR        AL,PL                 ; [CPU_] |325| 
        MOV       *+FP[AR0],AL          ; [CPU_] |325| 
        MOVL      XAR0,#15              ; [CPU_] |325| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |325| 
        MOVL      XAR0,#15              ; [CPU_] |325| 
        OR        AL,PH                 ; [CPU_] |325| 
        MOV       *+FP[AR0],AL          ; [CPU_] |325| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 326,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |326| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |326| 
        MOVB      *-SP[1],#9,UNC        ; [CPU_] |326| 
        MOVL      ACC,XAR6              ; [CPU_] |326| 
        ADDB      XAR4,#18              ; [CPU_] |326| 
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$133, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |326| 
        ; call occurs [#_setTxOVTime] ; [] |326| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 329,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#9                 ; [CPU_] |329| 
        B         $C$L22,NEQ            ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 331,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |331| 
        ADDB      ACC,#64               ; [CPU_] |331| 
        MOV32     R4H,ACC               ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 332,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |332| 
        MOVL      XAR4,XAR3             ; [CPU_] |332| 
        SUBB      XAR5,#65              ; [CPU_U] |332| 
        MOVZ      AR5,AR5               ; [CPU_] |332| 
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$134, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |332| 
        ; call occurs [#_MessBuf_Read] ; [] |332| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 333,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |333| 
        SUBB      XAR5,#65              ; [CPU_U] |333| 
        MOVZ      AR5,AR5               ; [CPU_] |333| 
        MOV32     XAR4,R4H              ; [CPU_] |333| 
$C$DW$135	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$135, DW_AT_low_pc(0x00)
	.dwattr $C$DW$135, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$135, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |333| 
        ; call occurs [#_lowlevel_canFilled] ; [] |333| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 334,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |334| 
        ADDB      AL,#-1                ; [CPU_] |334| 
        MOV       *+FP[AR0],AL          ; [CPU_] |334| 
        MOVL      XAR0,#17              ; [CPU_] |334| 
        MOVB      ACC,#1                ; [CPU_] |334| 
        MOV       T,*+FP[AR0]           ; [CPU_] |334| 
        MOVL      XAR0,#14              ; [CPU_] |334| 
        LSLL      ACC,T                 ; [CPU_] |334| 
        MOVL      P,ACC                 ; [CPU_] |334| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |334| 
        MOVL      XAR0,#14              ; [CPU_] |334| 
        OR        AL,PL                 ; [CPU_] |334| 
        MOV       *+FP[AR0],AL          ; [CPU_] |334| 
        MOVL      XAR0,#15              ; [CPU_] |334| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |334| 
        MOVL      XAR0,#15              ; [CPU_] |334| 
        OR        AL,PH                 ; [CPU_] |334| 
        MOV       *+FP[AR0],AL          ; [CPU_] |334| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 335,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |335| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |335| 
        MOVB      *-SP[1],#8,UNC        ; [CPU_] |335| 
        MOVL      ACC,XAR6              ; [CPU_] |335| 
        ADDB      XAR4,#16              ; [CPU_] |335| 
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$136, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |335| 
        ; call occurs [#_setTxOVTime] ; [] |335| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 338,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#8                 ; [CPU_] |338| 
        B         $C$L23,NEQ            ; [CPU_] |338| 
        ; branchcc occurs ; [] |338| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 340,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |340| 
        ADDB      ACC,#56               ; [CPU_] |340| 
        MOV32     R4H,ACC               ; [CPU_] |340| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 341,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |341| 
        MOVL      XAR4,XAR3             ; [CPU_] |341| 
        SUBB      XAR5,#65              ; [CPU_U] |341| 
        MOVZ      AR5,AR5               ; [CPU_] |341| 
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$137, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |341| 
        ; call occurs [#_MessBuf_Read] ; [] |341| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 342,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |342| 
        SUBB      XAR5,#65              ; [CPU_U] |342| 
        MOVZ      AR5,AR5               ; [CPU_] |342| 
        MOV32     XAR4,R4H              ; [CPU_] |342| 
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$138, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |342| 
        ; call occurs [#_lowlevel_canFilled] ; [] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 343,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |343| 
        ADDB      AL,#-1                ; [CPU_] |343| 
        MOV       *+FP[AR0],AL          ; [CPU_] |343| 
        MOVL      XAR0,#17              ; [CPU_] |343| 
        MOVB      ACC,#1                ; [CPU_] |343| 
        MOV       T,*+FP[AR0]           ; [CPU_] |343| 
        MOVL      XAR0,#14              ; [CPU_] |343| 
        LSLL      ACC,T                 ; [CPU_] |343| 
        MOVL      P,ACC                 ; [CPU_] |343| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |343| 
        MOVL      XAR0,#14              ; [CPU_] |343| 
        OR        AL,PL                 ; [CPU_] |343| 
        MOV       *+FP[AR0],AL          ; [CPU_] |343| 
        MOVL      XAR0,#15              ; [CPU_] |343| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |343| 
        MOVL      XAR0,#15              ; [CPU_] |343| 
        OR        AL,PH                 ; [CPU_] |343| 
        MOV       *+FP[AR0],AL          ; [CPU_] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 344,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |344| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |344| 
        MOVB      *-SP[1],#7,UNC        ; [CPU_] |344| 
        MOVL      ACC,XAR6              ; [CPU_] |344| 
        ADDB      XAR4,#14              ; [CPU_] |344| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |344| 
        ; call occurs [#_setTxOVTime] ; [] |344| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 347,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#7                 ; [CPU_] |347| 
        B         $C$L24,NEQ            ; [CPU_] |347| 
        ; branchcc occurs ; [] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 349,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |349| 
        ADDB      ACC,#48               ; [CPU_] |349| 
        MOV32     R4H,ACC               ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 350,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |350| 
        MOVL      XAR4,XAR3             ; [CPU_] |350| 
        SUBB      XAR5,#65              ; [CPU_U] |350| 
        MOVZ      AR5,AR5               ; [CPU_] |350| 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |350| 
        ; call occurs [#_MessBuf_Read] ; [] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 351,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |351| 
        SUBB      XAR5,#65              ; [CPU_U] |351| 
        MOVZ      AR5,AR5               ; [CPU_] |351| 
        MOV32     XAR4,R4H              ; [CPU_] |351| 
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$141, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |351| 
        ; call occurs [#_lowlevel_canFilled] ; [] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 352,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |352| 
        ADDB      AL,#-1                ; [CPU_] |352| 
        MOV       *+FP[AR0],AL          ; [CPU_] |352| 
        MOVL      XAR0,#17              ; [CPU_] |352| 
        MOVB      ACC,#1                ; [CPU_] |352| 
        MOV       T,*+FP[AR0]           ; [CPU_] |352| 
        MOVL      XAR0,#14              ; [CPU_] |352| 
        LSLL      ACC,T                 ; [CPU_] |352| 
        MOVL      P,ACC                 ; [CPU_] |352| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |352| 
        MOVL      XAR0,#14              ; [CPU_] |352| 
        OR        AL,PL                 ; [CPU_] |352| 
        MOV       *+FP[AR0],AL          ; [CPU_] |352| 
        MOVL      XAR0,#15              ; [CPU_] |352| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |352| 
        MOVL      XAR0,#15              ; [CPU_] |352| 
        OR        AL,PH                 ; [CPU_] |352| 
        MOV       *+FP[AR0],AL          ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 353,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |353| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |353| 
        MOVB      *-SP[1],#6,UNC        ; [CPU_] |353| 
        MOVL      ACC,XAR6              ; [CPU_] |353| 
        ADDB      XAR4,#12              ; [CPU_] |353| 
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$142, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |353| 
        ; call occurs [#_setTxOVTime] ; [] |353| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 356,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#6                 ; [CPU_] |356| 
        B         $C$L25,NEQ            ; [CPU_] |356| 
        ; branchcc occurs ; [] |356| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 358,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |358| 
        ADDB      ACC,#40               ; [CPU_] |358| 
        MOV32     R4H,ACC               ; [CPU_] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 359,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |359| 
        MOVL      XAR4,XAR3             ; [CPU_] |359| 
        SUBB      XAR5,#65              ; [CPU_U] |359| 
        MOVZ      AR5,AR5               ; [CPU_] |359| 
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$143, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |359| 
        ; call occurs [#_MessBuf_Read] ; [] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 360,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |360| 
        SUBB      XAR5,#65              ; [CPU_U] |360| 
        MOVZ      AR5,AR5               ; [CPU_] |360| 
        MOV32     XAR4,R4H              ; [CPU_] |360| 
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |360| 
        ; call occurs [#_lowlevel_canFilled] ; [] |360| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 361,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |361| 
        ADDB      AL,#-1                ; [CPU_] |361| 
        MOV       *+FP[AR0],AL          ; [CPU_] |361| 
        MOVL      XAR0,#17              ; [CPU_] |361| 
        MOVB      ACC,#1                ; [CPU_] |361| 
        MOV       T,*+FP[AR0]           ; [CPU_] |361| 
        MOVL      XAR0,#14              ; [CPU_] |361| 
        LSLL      ACC,T                 ; [CPU_] |361| 
        MOVL      P,ACC                 ; [CPU_] |361| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |361| 
        MOVL      XAR0,#14              ; [CPU_] |361| 
        OR        AL,PL                 ; [CPU_] |361| 
        MOV       *+FP[AR0],AL          ; [CPU_] |361| 
        MOVL      XAR0,#15              ; [CPU_] |361| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |361| 
        MOVL      XAR0,#15              ; [CPU_] |361| 
        OR        AL,PH                 ; [CPU_] |361| 
        MOV       *+FP[AR0],AL          ; [CPU_] |361| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 362,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |362| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |362| 
        MOVB      *-SP[1],#5,UNC        ; [CPU_] |362| 
        MOVL      ACC,XAR6              ; [CPU_] |362| 
        ADDB      XAR4,#10              ; [CPU_] |362| 
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |362| 
        ; call occurs [#_setTxOVTime] ; [] |362| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 365,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#5                 ; [CPU_] |365| 
        B         $C$L26,NEQ            ; [CPU_] |365| 
        ; branchcc occurs ; [] |365| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 367,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |367| 
        ADDB      ACC,#32               ; [CPU_] |367| 
        MOV32     R4H,ACC               ; [CPU_] |367| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 368,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |368| 
        MOVL      XAR4,XAR3             ; [CPU_] |368| 
        SUBB      XAR5,#65              ; [CPU_U] |368| 
        MOVZ      AR5,AR5               ; [CPU_] |368| 
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |368| 
        ; call occurs [#_MessBuf_Read] ; [] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 369,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |369| 
        SUBB      XAR5,#65              ; [CPU_U] |369| 
        MOVZ      AR5,AR5               ; [CPU_] |369| 
        MOV32     XAR4,R4H              ; [CPU_] |369| 
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |369| 
        ; call occurs [#_lowlevel_canFilled] ; [] |369| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 370,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |370| 
        ADDB      AL,#-1                ; [CPU_] |370| 
        MOV       *+FP[AR0],AL          ; [CPU_] |370| 
        MOVL      XAR0,#17              ; [CPU_] |370| 
        MOVB      ACC,#1                ; [CPU_] |370| 
        MOV       T,*+FP[AR0]           ; [CPU_] |370| 
        MOVL      XAR0,#14              ; [CPU_] |370| 
        LSLL      ACC,T                 ; [CPU_] |370| 
        MOVL      P,ACC                 ; [CPU_] |370| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |370| 
        MOVL      XAR0,#14              ; [CPU_] |370| 
        OR        AL,PL                 ; [CPU_] |370| 
        MOV       *+FP[AR0],AL          ; [CPU_] |370| 
        MOVL      XAR0,#15              ; [CPU_] |370| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |370| 
        MOVL      XAR0,#15              ; [CPU_] |370| 
        OR        AL,PH                 ; [CPU_] |370| 
        MOV       *+FP[AR0],AL          ; [CPU_] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 371,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |371| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |371| 
        MOVB      *-SP[1],#4,UNC        ; [CPU_] |371| 
        MOVL      ACC,XAR6              ; [CPU_] |371| 
        ADDB      XAR4,#8               ; [CPU_] |371| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |371| 
        ; call occurs [#_setTxOVTime] ; [] |371| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 374,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#4                 ; [CPU_] |374| 
        B         $C$L27,NEQ            ; [CPU_] |374| 
        ; branchcc occurs ; [] |374| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 376,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |376| 
        ADDB      ACC,#24               ; [CPU_] |376| 
        MOV32     R4H,ACC               ; [CPU_] |376| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 377,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |377| 
        MOVL      XAR4,XAR3             ; [CPU_] |377| 
        SUBB      XAR5,#65              ; [CPU_U] |377| 
        MOVZ      AR5,AR5               ; [CPU_] |377| 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |377| 
        ; call occurs [#_MessBuf_Read] ; [] |377| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 378,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |378| 
        SUBB      XAR5,#65              ; [CPU_U] |378| 
        MOVZ      AR5,AR5               ; [CPU_] |378| 
        MOV32     XAR4,R4H              ; [CPU_] |378| 
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$150, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |378| 
        ; call occurs [#_lowlevel_canFilled] ; [] |378| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 379,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |379| 
        ADDB      AL,#-1                ; [CPU_] |379| 
        MOV       *+FP[AR0],AL          ; [CPU_] |379| 
        MOVL      XAR0,#17              ; [CPU_] |379| 
        MOVB      ACC,#1                ; [CPU_] |379| 
        MOV       T,*+FP[AR0]           ; [CPU_] |379| 
        MOVL      XAR0,#14              ; [CPU_] |379| 
        LSLL      ACC,T                 ; [CPU_] |379| 
        MOVL      P,ACC                 ; [CPU_] |379| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |379| 
        MOVL      XAR0,#14              ; [CPU_] |379| 
        OR        AL,PL                 ; [CPU_] |379| 
        MOV       *+FP[AR0],AL          ; [CPU_] |379| 
        MOVL      XAR0,#15              ; [CPU_] |379| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |379| 
        MOVL      XAR0,#15              ; [CPU_] |379| 
        OR        AL,PH                 ; [CPU_] |379| 
        MOV       *+FP[AR0],AL          ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 380,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |380| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |380| 
        MOVB      *-SP[1],#3,UNC        ; [CPU_] |380| 
        MOVL      ACC,XAR6              ; [CPU_] |380| 
        ADDB      XAR4,#6               ; [CPU_] |380| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |380| 
        ; call occurs [#_setTxOVTime] ; [] |380| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 383,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |383| 
        B         $C$L28,NEQ            ; [CPU_] |383| 
        ; branchcc occurs ; [] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 385,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |385| 
        ADDB      ACC,#16               ; [CPU_] |385| 
        MOV32     R4H,ACC               ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 386,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |386| 
        MOVL      XAR4,XAR3             ; [CPU_] |386| 
        SUBB      XAR5,#65              ; [CPU_U] |386| 
        MOVZ      AR5,AR5               ; [CPU_] |386| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |386| 
        ; call occurs [#_MessBuf_Read] ; [] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 387,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |387| 
        SUBB      XAR5,#65              ; [CPU_U] |387| 
        MOVZ      AR5,AR5               ; [CPU_] |387| 
        MOV32     XAR4,R4H              ; [CPU_] |387| 
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |387| 
        ; call occurs [#_lowlevel_canFilled] ; [] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 388,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |388| 
        ADDB      AL,#-1                ; [CPU_] |388| 
        MOV       *+FP[AR0],AL          ; [CPU_] |388| 
        MOVL      XAR0,#17              ; [CPU_] |388| 
        MOVB      ACC,#1                ; [CPU_] |388| 
        MOV       T,*+FP[AR0]           ; [CPU_] |388| 
        MOVL      XAR0,#14              ; [CPU_] |388| 
        LSLL      ACC,T                 ; [CPU_] |388| 
        MOVL      P,ACC                 ; [CPU_] |388| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |388| 
        MOVL      XAR0,#14              ; [CPU_] |388| 
        OR        AL,PL                 ; [CPU_] |388| 
        MOV       *+FP[AR0],AL          ; [CPU_] |388| 
        MOVL      XAR0,#15              ; [CPU_] |388| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |388| 
        MOVL      XAR0,#15              ; [CPU_] |388| 
        OR        AL,PH                 ; [CPU_] |388| 
        MOV       *+FP[AR0],AL          ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 389,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |389| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |389| 
        MOVB      *-SP[1],#2,UNC        ; [CPU_] |389| 
        MOVL      ACC,XAR6              ; [CPU_] |389| 
        ADDB      XAR4,#4               ; [CPU_] |389| 
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |389| 
        ; call occurs [#_setTxOVTime] ; [] |389| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 392,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |392| 
        B         $C$L29,NEQ            ; [CPU_] |392| 
        ; branchcc occurs ; [] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 394,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R4H               ; [CPU_] |394| 
        ADDB      ACC,#8                ; [CPU_] |394| 
        MOV32     R4H,ACC               ; [CPU_] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 395,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |395| 
        MOVL      XAR4,XAR3             ; [CPU_] |395| 
        SUBB      XAR5,#65              ; [CPU_U] |395| 
        MOVZ      AR5,AR5               ; [CPU_] |395| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |395| 
        ; call occurs [#_MessBuf_Read] ; [] |395| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 396,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |396| 
        SUBB      XAR5,#65              ; [CPU_U] |396| 
        MOVZ      AR5,AR5               ; [CPU_] |396| 
        MOV32     XAR4,R4H              ; [CPU_] |396| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |396| 
        ; call occurs [#_lowlevel_canFilled] ; [] |396| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 397,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#17              ; [CPU_] |397| 
        ADDB      AL,#-1                ; [CPU_] |397| 
        MOV       *+FP[AR0],AL          ; [CPU_] |397| 
        MOVL      XAR0,#17              ; [CPU_] |397| 
        MOVB      ACC,#1                ; [CPU_] |397| 
        MOV       T,*+FP[AR0]           ; [CPU_] |397| 
        MOVL      XAR0,#14              ; [CPU_] |397| 
        LSLL      ACC,T                 ; [CPU_] |397| 
        MOVL      P,ACC                 ; [CPU_] |397| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |397| 
        MOVL      XAR0,#14              ; [CPU_] |397| 
        OR        AL,PL                 ; [CPU_] |397| 
        MOV       *+FP[AR0],AL          ; [CPU_] |397| 
        MOVL      XAR0,#15              ; [CPU_] |397| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |397| 
        MOVL      XAR0,#15              ; [CPU_] |397| 
        OR        AL,PH                 ; [CPU_] |397| 
        MOV       *+FP[AR0],AL          ; [CPU_] |397| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 398,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |398| 
        MOV32     XAR4,R5H              ; [CPU_] 
        MOVL      XAR5,XAR1             ; [CPU_] |398| 
        MOVB      *-SP[1],#1,UNC        ; [CPU_] |398| 
        MOVL      ACC,XAR6              ; [CPU_] |398| 
        ADDB      XAR4,#2               ; [CPU_] |398| 
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |398| 
        ; call occurs [#_setTxOVTime] ; [] |398| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 401,column 4,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |401| 
        B         $C$L30,NEQ            ; [CPU_] |401| 
        ; branchcc occurs ; [] |401| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 403,column 5,is_stmt,isa 0
        MOV32     R4H,R6H               ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 404,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |404| 
        MOVL      XAR4,XAR3             ; [CPU_] |404| 
        SUBB      XAR5,#65              ; [CPU_U] |404| 
        MOVZ      AR5,AR5               ; [CPU_] |404| 
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_MessBuf_Read")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_MessBuf_Read        ; [CPU_] |404| 
        ; call occurs [#_MessBuf_Read] ; [] |404| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 405,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |405| 
        SUBB      XAR5,#65              ; [CPU_U] |405| 
        MOV32     XAR4,R4H              ; [CPU_] |405| 
        MOVZ      AR5,AR5               ; [CPU_] |405| 
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |405| 
        ; call occurs [#_lowlevel_canFilled] ; [] |405| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 406,column 5,is_stmt,isa 0
        MOVL      XAR0,#17              ; [CPU_] |406| 
        MOVB      ACC,#1                ; [CPU_] |406| 
        MOVL      P,ACC                 ; [CPU_] |406| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |406| 
        ADDB      AL,#-1                ; [CPU_] |406| 
        MOVL      XAR0,#14              ; [CPU_] |406| 
        MOVP      T,AL                  ; [CPU_] 
        LSLL      ACC,T                 ; [CPU_] |406| 
        MOVL      P,ACC                 ; [CPU_] |406| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |406| 
        MOVL      XAR0,#14              ; [CPU_] |406| 
        OR        AL,PL                 ; [CPU_] |406| 
        MOV       *+FP[AR0],AL          ; [CPU_] |406| 
        MOVL      XAR0,#15              ; [CPU_] |406| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |406| 
        MOVL      XAR0,#15              ; [CPU_] |406| 
        OR        AL,PH                 ; [CPU_] |406| 
        MOV       *+FP[AR0],AL          ; [CPU_] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 407,column 5,is_stmt,isa 0
        MOVL      XAR6,#100000          ; [CPU_U] |407| 
        MOV32     XAR4,R5H              ; [CPU_] |407| 
        MOVL      XAR5,XAR1             ; [CPU_] |407| 
        MOV       *-SP[1],#0            ; [CPU_] |407| 
        MOVL      ACC,XAR6              ; [CPU_] |407| 
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$160, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |407| 
        ; call occurs [#_setTxOVTime] ; [] |407| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 412,column 3,is_stmt,isa 0
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |412| 
        MOVL      *-SP[54],ACC          ; [CPU_] |412| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 413,column 3,is_stmt,isa 0
        OR        *-SP[54],#1023        ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 414,column 3,is_stmt,isa 0
        MOVL      ACC,*-SP[54]          ; [CPU_] |414| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 417,column 3,is_stmt,isa 0
        MOVL      XAR0,#14              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        MOVL      XAR0,#15              ; [CPU_] |417| 
        OR        *+XAR1[4],AL          ; [CPU_] |417| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |417| 
        OR        *+XAR1[5],AL          ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 418,column 3,is_stmt,isa 0
        MOVL      XAR0,#18              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        B         $C$L31,NEQ            ; [CPU_] |418| 
        ; branchcc occurs ; [] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 419,column 9,is_stmt,isa 0
        MOVW      DP,#_txb_fifo_in_use  ; [CPU_U] 
        MOVB      @_txb_fifo_in_use,#1,UNC ; [CPU_] |419| 
        B         $C$L32,UNC            ; [CPU_] |419| 
        ; branch occurs ; [] |419| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 418,column 13,is_stmt,isa 0
        MOVW      DP,#_txa_fifo_in_use  ; [CPU_U] 
        MOVB      @_txa_fifo_in_use,#1,UNC ; [CPU_] |418| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 426,column 1,is_stmt,isa 0
        SUBB      SP,#70                ; [CPU_U] 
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
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$119, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$119, DW_AT_TI_end_line(0x1aa)
	.dwattr $C$DW$119, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$119

	.sect	".text"
	.clink
	.global	_lowlevel_canSend

$C$DW$162	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$162, DW_AT_name("lowlevel_canSend")
	.dwattr $C$DW$162, DW_AT_low_pc(_lowlevel_canSend)
	.dwattr $C$DW$162, DW_AT_high_pc(0x00)
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_lowlevel_canSend")
	.dwattr $C$DW$162, DW_AT_external
	.dwattr $C$DW$162, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$162, DW_AT_TI_begin_line(0x1ad)
	.dwattr $C$DW$162, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$162, DW_AT_TI_max_frame_size(-60)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 430,column 1,is_stmt,address _lowlevel_canSend,isa 0

	.dwfde $C$DW$CIE, _lowlevel_canSend
$C$DW$163	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$163, DW_AT_name("bCana")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg0]

$C$DW$164	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$164, DW_AT_name("m")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 429 | void lowlevel_canSend( U32 bCana,Message *m) // Ðè ÖÐ¶Ï »ò ¹ØÖÐ¶Ï µ÷ÓÃ,
;     |  Ö±½Ó·¢ËÍ                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _lowlevel_canSend             FR SIZE:  58           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter, 53 Auto,  4 SOE     *
;***************************************************************

_lowlevel_canSend:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#54                ; [CPU_U] 
	.dwcfi	cfa_offset, -60
;* AL    assigned to _bCana
$C$DW$165	.dwtag  DW_TAG_variable
	.dwattr $C$DW$165, DW_AT_name("bCana")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg0]

;* AR1   assigned to _pCan
$C$DW$166	.dwtag  DW_TAG_variable
	.dwattr $C$DW$166, DW_AT_name("pCan")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$202)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg6]

;* AR4   assigned to _pCanBox
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("pCanBox")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_pCanBox")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$200)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg12]

;* AR3   assigned to _pMoto
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("pMoto")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_pMoto")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$207)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg10]

$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("ECanShadow")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_ECanShadow")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_breg20 -54]

;----------------------------------------------------------------------
; 431 | volatile struct ECAN_REGS *pCan;                                       
; 432 | volatile struct ECAN_MBOXES *pCanBox;                                  
; 433 | volatile struct MBOX *pBox;                                            
; 434 | struct ECAN_REGS ECanShadow;                                           
; 435 | volatile struct MOTO_REGS *pMoto;                                      
; 436 | //U32 data;                                                            
; 438 | //--- ¶¨Ö¸Õë -------------                                             
;----------------------------------------------------------------------
        MOVL      XAR5,XAR4             ; [CPU_] |430| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 439,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 439 | if(bCana)                                                              
; 441 |         pCan    = &ECanaRegs;                                          
; 442 |         pCanBox = &ECanaMboxes; //.MBOX0;                              
; 443 |         pMoto   = &ECanaMOTORegs;                                      
; 445 | else                                                                   
;----------------------------------------------------------------------
        TEST      ACC                   ; [CPU_] |439| 
        B         $C$L33,NEQ            ; [CPU_] |439| 
        ; branchcc occurs ; [] |439| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 447,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | pCan    = &ECanbRegs;                                                  
;----------------------------------------------------------------------
        MOVL      XAR1,#_ECanbRegs      ; [CPU_U] |447| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 448,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | pCanBox = &ECanbMboxes; //.MBOX0;                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbMboxes    ; [CPU_U] |448| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 449,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | pMoto   = &ECanbMOTORegs;                                              
; 452 | //-- ME Ðè¹Ø±Õ ²ÅÄÜ ÐÞ¸Ä MSGID------½ûÖ¹ bit15~bit6 ME , ²Å¿ÉÐÞ¸Ä MSGID
;     |  -------------------                                                   
;----------------------------------------------------------------------
        MOVL      XAR3,#_ECanbMOTORegs  ; [CPU_U] |449| 
        B         $C$L34,UNC            ; [CPU_] |449| 
        ; branch occurs ; [] |449| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 441,column 3,is_stmt,isa 0
        MOVL      XAR1,#_ECanaRegs      ; [CPU_U] |441| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 442,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaMboxes    ; [CPU_U] |442| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 443,column 3,is_stmt,isa 0
        MOVL      XAR3,#_ECanaMOTORegs  ; [CPU_U] |443| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 453,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 453 | ECanShadow.CANME.all = pCan->CANME.all;                                
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |453| 
        MOVL      *-SP[54],ACC          ; [CPU_] |453| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 454,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | ECanShadow.CANME.all &= ~(1L<<0);       // 0xFFFFFFFEL; // bit0 Çå0 , ½
;     | ûÖ¹ ME                                                                 
;----------------------------------------------------------------------
        AND       *-SP[54],#65534       ; [CPU_] |454| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 455,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 455 | pCan->CANME.all = ECanShadow.CANME.all;         // ½ûÖ¹                
; 457 | //------ Ð´Èë -------                                                  
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[54]          ; [CPU_] |455| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |455| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | pBox = &pCanBox->MBOX0;                                                
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 459,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 459 | lowlevel_canFilled(pBox,m); // Ìî³ä                                    
;----------------------------------------------------------------------
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_lowlevel_canFilled")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_lowlevel_canFilled  ; [CPU_] |459| 
        ; call occurs [#_lowlevel_canFilled] ; [] |459| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 460,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 460 | setTxOVTime(&pMoto->MOTO0,pCan,0,100000L);      // 0.1s ·¢ËÍ³¬Ê±       
; 461 | //-- ME Ðè¿ªÆô  -------------------                                    
;----------------------------------------------------------------------
        MOVL      XAR6,#100000          ; [CPU_U] |460| 
        MOV       *-SP[1],#0            ; [CPU_] |460| 
        MOVL      XAR4,XAR3             ; [CPU_] |460| 
        MOVL      XAR5,XAR1             ; [CPU_] |460| 
        MOVL      ACC,XAR6              ; [CPU_] |460| 
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_setTxOVTime")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_setTxOVTime         ; [CPU_] |460| 
        ; call occurs [#_setTxOVTime] ; [] |460| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | ECanShadow.CANME.all = pCan->CANME.all;                                
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |462| 
        MOVL      *-SP[54],ACC          ; [CPU_] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | ECanShadow.CANME.all |= (1L<<0); //0x3FFL; // ¿ª ME                    
;----------------------------------------------------------------------
        OR        *-SP[54],#1           ; [CPU_] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 464,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | pCan->CANME.all = ECanShadow.CANME.all;         // ¿ªÆô                
; 466 | //  ¼ÆÊ±Æ÷ Çå 0                                                        
; 467 | //EALLOW;                                                              
; 468 | //pCan->CANTSC = 0x00000000;    // ¼ÆÊýÆ÷ Çå 0 ,  60ms ³¬Ê±            
; 469 | //EDIS;                                                                
; 471 | //--- ·¢ËÍ ----                                                        
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[54]          ; [CPU_] |464| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 472,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | pCan->CANTRS.all |= 0x01L;      // 32bit ²Ù×÷  / ÉèÖÃ·¢ËÍ±êÖ¾          
;----------------------------------------------------------------------
        OR        *+XAR1[4],#1          ; [CPU_] |472| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 474,column 1,is_stmt,isa 0
        SUBB      SP,#54                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$162, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$162, DW_AT_TI_end_line(0x1da)
	.dwattr $C$DW$162, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$162

	.sect	".text"
	.clink
	.global	_canSend

$C$DW$173	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$173, DW_AT_name("canSend")
	.dwattr $C$DW$173, DW_AT_low_pc(_canSend)
	.dwattr $C$DW$173, DW_AT_high_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_canSend")
	.dwattr $C$DW$173, DW_AT_external
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$173, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$173, DW_AT_TI_begin_line(0x1dd)
	.dwattr $C$DW$173, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$173, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 478,column 1,is_stmt,address _canSend,isa 0

	.dwfde $C$DW$CIE, _canSend
$C$DW$174	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$174, DW_AT_name("portx")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_portx")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg0]

$C$DW$175	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$175, DW_AT_name("m")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 477 | unsigned char canSend(CAN_PORT portx, Message *m)  // ·µ»Ø 0 ±íÊ¾ ³É¹¦ 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canSend                      FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  8 SOE     *
;***************************************************************

_canSend:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* AR1   assigned to _portx
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("portx")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_portx")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _cpu_sr
$C$DW$177	.dwtag  DW_TAG_variable
	.dwattr $C$DW$177, DW_AT_name("cpu_sr")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$177, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _rv
$C$DW$178	.dwtag  DW_TAG_variable
	.dwattr $C$DW$178, DW_AT_name("rv")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_rv")
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$178, DW_AT_location[DW_OP_reg10]

;* AR3   assigned to _pMess
$C$DW$179	.dwtag  DW_TAG_variable
	.dwattr $C$DW$179, DW_AT_name("pMess")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_pMess")
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$179, DW_AT_location[DW_OP_reg10]

;* AR4   assigned to _pCan
$C$DW$180	.dwtag  DW_TAG_variable
	.dwattr $C$DW$180, DW_AT_name("pCan")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_pCan")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$202)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_reg12]

$C$DW$181	.dwtag  DW_TAG_variable
	.dwattr $C$DW$181, DW_AT_name("trans")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_trans")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$228)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_breg20 -4]

$C$DW$182	.dwtag  DW_TAG_variable
	.dwattr $C$DW$182, DW_AT_name("tx_fifo_in_use")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_tx_fifo_in_use")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_breg20 -1]

;----------------------------------------------------------------------
; 479 | CPU_SR_ALLOC();                                                        
; 480 | unsigned char rv=0;                                                    
; 481 | MessBuf_t *pMess ;      // CANa                                        
; 482 | volatile struct ECAN_REGS *pCan;                                       
; 483 | U32 trans;                                                             
; 484 | //U32 portx = (U32)notused;                                            
; 485 | uint8_t tx_fifo_in_use;                                                
; 487 | //--- ¶¨Ö¸Õë -------------                                             
; 488 | //portx = !portx;       // need rem                                    
;----------------------------------------------------------------------
        MOV32     R4H,XAR4              ; [CPU_] |478| 
        MOVZ      AR1,AL                ; [CPU_] |478| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 489,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 489 | if(portx)       // CANa                                                
; 491 |         tx_fifo_in_use =txa_fifo_in_use;                               
; 492 |         pCan    = &ECanaRegs;                                          
; 493 |         pMess   = &messBuf;                                            
; 495 | else    // CANb                                                        
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |489| 
        B         $C$L35,NEQ            ; [CPU_] |489| 
        ; branchcc occurs ; [] |489| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 497,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 497 | tx_fifo_in_use =txb_fifo_in_use;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_txb_fifo_in_use  ; [CPU_U] 
        MOV       AL,@_txb_fifo_in_use  ; [CPU_] |497| 
        MOV       *-SP[1],AL            ; [CPU_] |497| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 498,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | pCan    = &ECanbRegs;                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#_ECanbRegs      ; [CPU_U] |498| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 499,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 499 | pMess   = &messBuf_b;                                                  
; 501 | //----------²é¿´·¢ËÍ Öµ---------------------                           
;----------------------------------------------------------------------
        MOVL      XAR3,#_messBuf_b      ; [CPU_U] |499| 
        B         $C$L36,UNC            ; [CPU_] |499| 
        ; branch occurs ; [] |499| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 491,column 3,is_stmt,isa 0
        MOVW      DP,#_txa_fifo_in_use  ; [CPU_U] 
        MOV       AL,@_txa_fifo_in_use  ; [CPU_] |491| 
        MOV       *-SP[1],AL            ; [CPU_] |491| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 492,column 3,is_stmt,isa 0
        MOVL      XAR4,#_ECanaRegs      ; [CPU_U] |492| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 493,column 3,is_stmt,isa 0
        MOVL      XAR3,#_messBuf        ; [CPU_U] |493| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 502,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | trans = pCan->CANTRS.all & 0x01L;                                      
; 504 | //                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |502| 
        MOVB      AH,#0                 ; [CPU_] |502| 
        ANDB      AL,#0x01              ; [CPU_] |502| 
        MOVL      *-SP[4],ACC           ; [CPU_] |502| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | DisableInterrupt;       // ¹ØÖÐ¶Ï                                      
;----------------------------------------------------------------------
$C$DW$183	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$183, DW_AT_low_pc(0x00)
	.dwattr $C$DW$183, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$183, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |505| 
        ; call occurs [#_CPU_SR_Save] ; [] |505| 
        MOVZ      AR2,AL                ; [CPU_] |505| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 506,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | if (tx_fifo_in_use) //  Õý ÔÚ ·¢ËÍ                                     
; 507 |         rv = MessBuf_Write(pMess, m);   // ? 0 : 1; // MessBuf_Write ·µ
;     | »Ø 1, ±íÊ¾ ÎÞ¿Õ¼ä , ÎÞ¿Õ¼ä rv = 0, ·ñÔò rv=1(³É¹¦)                     
; 508 | else{                                                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        B         $C$L40,NEQ            ; [CPU_] |506| 
        ; branchcc occurs ; [] |506| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 509,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | if(trans)       // ÕýÔÚ·¢ËÍ , »á²úÉúÖÐ¶Ï, Ö»ÐèÐ´Èë¶ÓÁÐ, Í¬Ê± ËµÃ÷ÓÐ´íÎó
; 511 |         printf("\n Cana send error! "); // ÏÔÊ¾ ³ö´íÐÅÏ¢               
; 512 |         rv = MessBuf_Write(pMess, m);   // ? 0 : 1; // MessBuf_Write ·µ
;     | »Ø 1, ±íÊ¾ ÎÞ¿Õ¼ä , ÎÞ¿Õ¼ä rv = 0, ·ñÔò rv=1(³É¹¦)                     
; 514 | else // Î´·¢ËÍ, ÔòÆô¶¯ ·¢ËÍ                                            
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] 
        B         $C$L37,NEQ            ; [CPU_] |509| 
        ; branchcc occurs ; [] |509| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 516,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | lowlevel_canSend(portx,m); // µÍ²ãÖ±½Ó ·¢ËÍ                            
;----------------------------------------------------------------------
        MOVU      ACC,AR1               ; [CPU_] |516| 
        MOV32     XAR4,R4H              ; [CPU_] |516| 
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_lowlevel_canSend")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_lowlevel_canSend    ; [CPU_] |516| 
        ; call occurs [#_lowlevel_canSend] ; [] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 517,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 517 | rv = 0; // ±íÊ¾ ³É¹¦                                                   
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |517| 
        B         $C$L38,UNC            ; [CPU_] |517| 
        ; branch occurs ; [] |517| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 511,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |511| 
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_printf")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |511| 
        ; call occurs [#_printf] ; [] |511| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 512,column 4,is_stmt,isa 0
        MOVL      XAR4,XAR3             ; [CPU_] |512| 
        MOV32     XAR5,R4H              ; [CPU_] |512| 
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_MessBuf_Write")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_MessBuf_Write       ; [CPU_] |512| 
        ; call occurs [#_MessBuf_Write] ; [] |512| 
        MOVZ      AR3,AL                ; [CPU_] |512| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 519,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | if(portx)       txa_fifo_in_use = 1;    // ÉèÖÃ Õý ÔÚ·¢ËÍ
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L39,NEQ            ; [CPU_] |519| 
        ; branchcc occurs ; [] |519| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 520,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 520 | else            txb_fifo_in_use = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_txb_fifo_in_use  ; [CPU_U] 
        MOVB      @_txb_fifo_in_use,#1,UNC ; [CPU_] |520| 
        B         $C$L41,UNC            ; [CPU_] |520| 
        ; branch occurs ; [] |520| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 519,column 13,is_stmt,isa 0
        MOVW      DP,#_txa_fifo_in_use  ; [CPU_U] 
        MOVB      @_txa_fifo_in_use,#1,UNC ; [CPU_] |519| 
        B         $C$L41,UNC            ; [CPU_] |519| 
        ; branch occurs ; [] |519| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 507,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR3             ; [CPU_] |507| 
        MOV32     XAR5,R4H              ; [CPU_] |507| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_MessBuf_Write")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_MessBuf_Write       ; [CPU_] |507| 
        ; call occurs [#_MessBuf_Write] ; [] |507| 
        MOVZ      AR3,AL                ; [CPU_] |507| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 523,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 523 | EnableInterrupt;        // ¿ªÖÐ¶Ï                                      
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |523| 
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |523| 
        ; call occurs [#_CPU_SR_Restore] ; [] |523| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 524,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 524 | return rv;                                                             
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] |524| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 525,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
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
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$173, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$173, DW_AT_TI_end_line(0x20d)
	.dwattr $C$DW$173, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$173

	.sect	".text"
	.clink
	.global	_CAN_Receive

$C$DW$190	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$190, DW_AT_name("CAN_Receive")
	.dwattr $C$DW$190, DW_AT_low_pc(_CAN_Receive)
	.dwattr $C$DW$190, DW_AT_high_pc(0x00)
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_CAN_Receive")
	.dwattr $C$DW$190, DW_AT_external
	.dwattr $C$DW$190, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$190, DW_AT_TI_begin_line(0x216)
	.dwattr $C$DW$190, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$190, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 535,column 1,is_stmt,address _CAN_Receive,isa 0

	.dwfde $C$DW$CIE, _CAN_Receive
$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_name("pBox")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_pBox")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$204)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg12]

$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_name("pRevBuf")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_pRevBuf")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg14]

$C$DW$193	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$193, DW_AT_name("dispStr")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_dispStr")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$222)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 534 | void CAN_Receive(volatile struct MBOX *pBox,CanRxBuf_t *pRevBuf, char *
;     | dispStr ) // ÖÐ¶Ï »ò ¹ØÖÐ¶ÏÊ± µ÷ÓÃ .                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CAN_Receive                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CAN_Receive:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _pBox
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("pBox")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_pBox")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$204)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pRevBuf
$C$DW$195	.dwtag  DW_TAG_variable
	.dwattr $C$DW$195, DW_AT_name("pRevBuf")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_pRevBuf")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg14]

;* PL    assigned to _dispStr
$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("dispStr")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_dispStr")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$222)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg2]

;* AL    assigned to _Space
$C$DW$197	.dwtag  DW_TAG_variable
	.dwattr $C$DW$197, DW_AT_name("Space")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_Space")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 536 | int Space;                                                             
;----------------------------------------------------------------------
        MOVL      P,*-SP[4]             ; [CPU_] |535| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 539,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | Space = (pRevBuf->writep < pRevBuf->readp) ?                           
; 540 |         (pRevBuf->readp - pRevBuf->writep -1) : (pRevBuf->readp - pRevB
;     | uf->writep + (CANRX_BUFFER_SIZE-1));                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#1 << 8           ; [CPU_] |539| 
        MOVL      XAR6,ACC              ; [CPU_] |539| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |539| 
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#129 << 1         ; [CPU_] |539| 
        MOVL      XAR6,ACC              ; [CPU_] |539| 
        MOVL      ACC,XAR7              ; [CPU_] |539| 
        CMPL      ACC,*+XAR6[0]         ; [CPU_] |539| 
        B         $C$L42,LOS            ; [CPU_] |539| 
        ; branchcc occurs ; [] |539| 
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#129 << 1         ; [CPU_] |539| 
        MOVL      XAR7,ACC              ; [CPU_] |539| 
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#1 << 8           ; [CPU_] |539| 
        MOVL      XAR6,ACC              ; [CPU_] |539| 
        MOVL      ACC,*+XAR6[0]         ; [CPU_] |539| 
        MOVL      XAR6,XAR7             ; [CPU_] |539| 
        SETC      SXM                   ; [CPU_] 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |539| 
        SFR       ACC,4                 ; [CPU_] |539| 
        ADDB      AL,#-1                ; [CPU_] |539| 
        B         $C$L43,UNC            ; [CPU_] |539| 
        ; branch occurs ; [] |539| 
$C$L42:    
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#129 << 1         ; [CPU_] |539| 
        MOVL      XAR7,ACC              ; [CPU_] |539| 
        MOVL      ACC,XAR5              ; [CPU_] |539| 
        ADD       ACC,#1 << 8           ; [CPU_] |539| 
        MOVL      XAR6,ACC              ; [CPU_] |539| 
        MOVL      ACC,*+XAR6[0]         ; [CPU_] |539| 
        MOVL      XAR6,XAR7             ; [CPU_] |539| 
        SETC      SXM                   ; [CPU_] 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |539| 
        SFR       ACC,4                 ; [CPU_] |539| 
        ADDB      AL,#15                ; [CPU_] |539| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | if(Space == 0)  // ³¤¶È                                                
; 543 |         ShowMessageInterrupt(dispStr);                                 
; 544 |         return ;  //²»¹»³¤ , ÎÞ¿Õ¼ä                                    
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |541| 
        B         $C$L46,EQ             ; [CPU_] |541| 
        ; branchcc occurs ; [] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 547,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 547 | pRevBuf->writep->IDE =(uint8_t)0x01 & pBox->MSGID.bit.IDE;             
;----------------------------------------------------------------------
        AND       AL,*+XAR4[1],#0x8000  ; [CPU_] |547| 
        LSR       AL,15                 ; [CPU_] |547| 
        MOVZ      AR7,AL                ; [CPU_] |547| 
        MOVL      ACC,XAR5              ; [CPU_] |547| 
        ADD       ACC,#129 << 1         ; [CPU_] |547| 
        MOVL      XAR6,ACC              ; [CPU_] |547| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |547| 
        MOV       *+XAR6[4],AR7         ; [CPU_] |547| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 548,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 548 | if (pRevBuf->writep->IDE == CAN_Id_Standard) // ±ê×¼Ö¡                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |548| 
        ADD       ACC,#129 << 1         ; [CPU_] |548| 
        MOVL      XAR6,ACC              ; [CPU_] |548| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |548| 
        MOV       AL,*+XAR6[4]          ; [CPU_] |548| 
        B         $C$L44,NEQ            ; [CPU_] |548| 
        ; branchcc occurs ; [] |548| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 550,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 550 | pRevBuf->writep->StdId = pBox->MSGID.bit.STDMSGID ;                    
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[1]          ; [CPU_] |550| 
        LSR       AL,2                  ; [CPU_] |550| 
        AND       AL,#0x07ff            ; [CPU_] |550| 
        MOVZ      AR7,AL                ; [CPU_] |550| 
        MOVL      ACC,XAR5              ; [CPU_] |550| 
        ADD       ACC,#129 << 1         ; [CPU_] |550| 
        MOVL      XAR6,ACC              ; [CPU_] |550| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |550| 
        MOVL      *+XAR6[0],XAR7        ; [CPU_] |550| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 551,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 552 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L45,UNC            ; [CPU_] |551| 
        ; branch occurs ; [] |551| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 554,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 554 | pRevBuf->writep->ExtId = (uint32_t)0x1FFFFFFF & (pBox->MSGID.all );    
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |554| 
        ADD       ACC,#129 << 1         ; [CPU_] |554| 
        MOVL      XAR6,ACC              ; [CPU_] |554| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |554| 
        MOVL      P,*+XAR4[0]           ; [CPU_] |554| 
        AND       PH,#8191              ; [CPU_] |554| 
        MOVL      *+XAR6[2],P           ; [CPU_] |554| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 557,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 557 | pRevBuf->writep->RTR = pBox->MSGCTRL.bit.RTR ;                         
;----------------------------------------------------------------------
        AND       AL,*+XAR4[2],#0x0010  ; [CPU_] |557| 
        LSR       AL,4                  ; [CPU_] |557| 
        MOVZ      AR7,AL                ; [CPU_] |557| 
        MOVL      ACC,XAR5              ; [CPU_] |557| 
        ADD       ACC,#129 << 1         ; [CPU_] |557| 
        MOVL      XAR6,ACC              ; [CPU_] |557| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |557| 
        MOV       *+XAR6[5],AR7         ; [CPU_] |557| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 559,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 559 | pRevBuf->writep->DLC = pBox->MSGCTRL.bit.DLC ;                         
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[2]          ; [CPU_] |559| 
        ANDB      AL,#0x0f              ; [CPU_] |559| 
        MOVZ      AR7,AL                ; [CPU_] |559| 
        MOVL      ACC,XAR5              ; [CPU_] |559| 
        ADD       ACC,#129 << 1         ; [CPU_] |559| 
        MOVL      XAR6,ACC              ; [CPU_] |559| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |559| 
        MOV       *+XAR6[6],AR7         ; [CPU_] |559| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 561,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 561 | pRevBuf->writep->Data[0] = pBox->MDL.byte.BYTE0 ; //(uint8_t)0xFF & pBo
;     | x->MDL.byte.BYTE0 ; //                                                 
;----------------------------------------------------------------------
        AND       AL,*+XAR4[5],#0xff00  ; [CPU_] |561| 
        LSR       AL,8                  ; [CPU_] |561| 
        MOVZ      AR7,AL                ; [CPU_] |561| 
        MOVL      ACC,XAR5              ; [CPU_] |561| 
        ADD       ACC,#129 << 1         ; [CPU_] |561| 
        MOVL      XAR6,ACC              ; [CPU_] |561| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |561| 
        MOV       *+XAR6[7],AR7         ; [CPU_] |561| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 562,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 562 | pRevBuf->writep->Data[1] = pBox->MDL.byte.BYTE1 ; //(uint8_t)0xFF & pBo
;     | x->MDL.byte.BYTE1 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |562| 
        ADD       ACC,#129 << 1         ; [CPU_] |562| 
        MOVL      XAR6,ACC              ; [CPU_] |562| 
        MOVB      ACC,#8                ; [CPU_] |562| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |562| 
        MOVL      XAR6,ACC              ; [CPU_] |562| 
        MOV       AL,*+XAR4[5]          ; [CPU_] |562| 
        ANDB      AL,#0xff              ; [CPU_] |562| 
        MOV       *+XAR6[0],AL          ; [CPU_] |562| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 563,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 563 | pRevBuf->writep->Data[2] = pBox->MDL.byte.BYTE2 ; //(uint8_t)0xFF & pBo
;     | x->MDL.byte.BYTE2 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |563| 
        ADD       ACC,#129 << 1         ; [CPU_] |563| 
        MOVL      XAR6,ACC              ; [CPU_] |563| 
        MOVB      ACC,#9                ; [CPU_] |563| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |563| 
        MOVL      XAR6,ACC              ; [CPU_] |563| 
        AND       AL,*+XAR4[4],#0xff00  ; [CPU_] |563| 
        LSR       AL,8                  ; [CPU_] |563| 
        MOV       *+XAR6[0],AL          ; [CPU_] |563| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 564,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 564 | pRevBuf->writep->Data[3] = pBox->MDL.byte.BYTE3 ; //(uint8_t)0xFF & pBo
;     | x->MDL.byte.BYTE3 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |564| 
        ADD       ACC,#129 << 1         ; [CPU_] |564| 
        MOVL      XAR6,ACC              ; [CPU_] |564| 
        MOVB      ACC,#10               ; [CPU_] |564| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |564| 
        MOVL      XAR6,ACC              ; [CPU_] |564| 
        MOV       AL,*+XAR4[4]          ; [CPU_] |564| 
        ANDB      AL,#0xff              ; [CPU_] |564| 
        MOV       *+XAR6[0],AL          ; [CPU_] |564| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 565,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 565 | pRevBuf->writep->Data[4] = pBox->MDH.byte.BYTE4 ; //(uint8_t)0xFF & pBo
;     | x->MDH.byte.BYTE4 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |565| 
        ADD       ACC,#129 << 1         ; [CPU_] |565| 
        MOVL      XAR6,ACC              ; [CPU_] |565| 
        MOVB      ACC,#11               ; [CPU_] |565| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |565| 
        MOVL      XAR6,ACC              ; [CPU_] |565| 
        AND       AL,*+XAR4[7],#0xff00  ; [CPU_] |565| 
        LSR       AL,8                  ; [CPU_] |565| 
        MOV       *+XAR6[0],AL          ; [CPU_] |565| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 566,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | pRevBuf->writep->Data[5] = pBox->MDH.byte.BYTE5 ; //(uint8_t)0xFF & pBo
;     | x->MDH.byte.BYTE5 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |566| 
        ADD       ACC,#129 << 1         ; [CPU_] |566| 
        MOVL      XAR6,ACC              ; [CPU_] |566| 
        MOVB      ACC,#12               ; [CPU_] |566| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |566| 
        MOVL      XAR6,ACC              ; [CPU_] |566| 
        MOV       AL,*+XAR4[7]          ; [CPU_] |566| 
        ANDB      AL,#0xff              ; [CPU_] |566| 
        MOV       *+XAR6[0],AL          ; [CPU_] |566| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 567,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 567 | pRevBuf->writep->Data[6] = pBox->MDH.byte.BYTE6 ; //(uint8_t)0xFF & pBo
;     | x->MDH.byte.BYTE6 ; //                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |567| 
        ADD       ACC,#129 << 1         ; [CPU_] |567| 
        MOVL      XAR6,ACC              ; [CPU_] |567| 
        MOVB      ACC,#13               ; [CPU_] |567| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |567| 
        MOVL      XAR6,ACC              ; [CPU_] |567| 
        AND       AL,*+XAR4[6],#0xff00  ; [CPU_] |567| 
        LSR       AL,8                  ; [CPU_] |567| 
        MOV       *+XAR6[0],AL          ; [CPU_] |567| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 568,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | pRevBuf->writep->Data[7] = pBox->MDH.byte.BYTE7 ; //(uint8_t)0xFF & pBo
;     | x->MDH.byte.BYTE7 ; //                                                 
; 570 | //------- ÒÆ¶¯Ö¸Õë -----------                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |568| 
        ADD       ACC,#129 << 1         ; [CPU_] |568| 
        MOVL      XAR6,ACC              ; [CPU_] |568| 
        MOVB      ACC,#14               ; [CPU_] |568| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |568| 
        MOVL      XAR7,ACC              ; [CPU_] |568| 
        MOV       AL,*+XAR4[6]          ; [CPU_] |568| 
        MOVL      XAR4,XAR7             ; [CPU_] |568| 
        ANDB      AL,#0xff              ; [CPU_] |568| 
        MOV       *+XAR4[0],AL          ; [CPU_] |568| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | pRevBuf->writep++;                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |571| 
        ADD       ACC,#129 << 1         ; [CPU_] |571| 
        MOVL      XAR4,ACC              ; [CPU_] |571| 
        MOVB      ACC,#16               ; [CPU_] |571| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 572,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | if (pRevBuf->writep >= (pRevBuf->Buf + CANRX_BUFFER_SIZE ))            
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |572| 
        ADD       ACC,#1 << 8           ; [CPU_] |572| 
        MOVL      XAR6,ACC              ; [CPU_] |572| 
        MOVL      ACC,XAR5              ; [CPU_] |572| 
        ADD       ACC,#129 << 1         ; [CPU_] |572| 
        MOVL      XAR4,ACC              ; [CPU_] |572| 
        MOVL      ACC,XAR6              ; [CPU_] |572| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |572| 
        B         $C$L47,HI             ; [CPU_] |572| 
        ; branchcc occurs ; [] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 573,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | pRevBuf->writep = pRevBuf->Buf;                                        
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |573| 
        ADD       ACC,#129 << 1         ; [CPU_] |573| 
        MOVL      XAR4,ACC              ; [CPU_] |573| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |573| 
        B         $C$L47,UNC            ; [CPU_] |573| 
        ; branch occurs ; [] |573| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 543,column 3,is_stmt,isa 0
        MOVL      XAR4,P                ; [CPU_] |543| 
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_name("_ShowMessageInterrupt")
	.dwattr $C$DW$198, DW_AT_TI_call

        LCR       #_ShowMessageInterrupt ; [CPU_] |543| 
        ; call occurs [#_ShowMessageInterrupt] ; [] |543| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 575,column 1,is_stmt,isa 0
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$190, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$190, DW_AT_TI_end_line(0x23f)
	.dwattr $C$DW$190, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$190

	.sect	".text"
	.clink
	.global	_canChangeBaudRate_driver

$C$DW$200	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$200, DW_AT_name("canChangeBaudRate_driver")
	.dwattr $C$DW$200, DW_AT_low_pc(_canChangeBaudRate_driver)
	.dwattr $C$DW$200, DW_AT_high_pc(0x00)
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_canChangeBaudRate_driver")
	.dwattr $C$DW$200, DW_AT_external
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$200, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$200, DW_AT_TI_begin_line(0x242)
	.dwattr $C$DW$200, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$200, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 579,column 1,is_stmt,address _canChangeBaudRate_driver,isa 0

	.dwfde $C$DW$CIE, _canChangeBaudRate_driver
$C$DW$201	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$201, DW_AT_name("fd")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_fd")
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$208)
	.dwattr $C$DW$201, DW_AT_location[DW_OP_reg12]

$C$DW$202	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$202, DW_AT_name("baud")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_baud")
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$222)
	.dwattr $C$DW$202, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 578 | unsigned char canChangeBaudRate_driver( CAN_HANDLE fd, char* baud)     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canChangeBaudRate_driver     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_canChangeBaudRate_driver:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 580,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 581,column 1,is_stmt,isa 0
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$200, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$200, DW_AT_TI_end_line(0x245)
	.dwattr $C$DW$200, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$200

	.sect	".text"
	.clink
	.global	_canRxDealHandler

$C$DW$204	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$204, DW_AT_name("canRxDealHandler")
	.dwattr $C$DW$204, DW_AT_low_pc(_canRxDealHandler)
	.dwattr $C$DW$204, DW_AT_high_pc(0x00)
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_canRxDealHandler")
	.dwattr $C$DW$204, DW_AT_external
	.dwattr $C$DW$204, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$204, DW_AT_TI_begin_line(0x24f)
	.dwattr $C$DW$204, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$204, DW_AT_TI_max_frame_size(-20)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 592,column 1,is_stmt,address _canRxDealHandler,isa 0

	.dwfde $C$DW$CIE, _canRxDealHandler
$C$DW$205	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$205, DW_AT_name("canport")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_canport")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 591 | void canRxDealHandler(int canport) // canopen ½ÓÊÕ ´¦Àí                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canRxDealHandler             FR SIZE:  18           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 11 Auto,  6 SOE     *
;***************************************************************

_canRxDealHandler:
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
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -20
;* AR2   assigned to _canport
$C$DW$206	.dwtag  DW_TAG_variable
	.dwattr $C$DW$206, DW_AT_name("canport")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_canport")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _bFail
$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("bFail")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_bFail")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _pBuf
$C$DW$208	.dwtag  DW_TAG_variable
	.dwattr $C$DW$208, DW_AT_name("pBuf")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_pBuf")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg10]

$C$DW$209	.dwtag  DW_TAG_variable
	.dwattr $C$DW$209, DW_AT_name("rxm")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_rxm")
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$209, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 593 | int bFail;                                                             
; 594 | CanRxBuf_t      *pBuf;                                                 
;----------------------------------------------------------------------
        MOVZ      AR2,AL                ; [CPU_] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 595,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 595 | Message rxm = {0};                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |595| 
        SUBB      XAR4,#11              ; [CPU_U] |595| 
        MOVZ      AR4,AR4               ; [CPU_] |595| 
        MOVL      XAR7,#_$P$T1$2        ; [CPU_U] |595| 
        RPT       #10
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |595| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 597,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 597 | if(bCanOpenStart == 0)  return; // Î´¿ªÊ¼                              
; 598 | if(canport == CANa)     {// CANa                                       
;----------------------------------------------------------------------
        MOVW      DP,#_bCanOpenStart    ; [CPU_U] 
        MOV       AL,@_bCanOpenStart    ; [CPU_] |597| 
        B         $C$L52,EQ             ; [CPU_] |597| 
        ; branchcc occurs ; [] |597| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 599,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 599 | pBuf = &CanaRxBuf;                                                     
; 600 | }else{  // CANb                                                        
; 601 | pBuf = &CanbRxBuf;                                                     
; 604 | //------ Ò»´Î´¦Àí Íê ËùÓÐÊý¾Ý ----------                               
; 605 | do{                                                                    
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |599| 
        B         $C$L48,NEQ            ; [CPU_] |599| 
        ; branchcc occurs ; [] |599| 
        MOVL      XAR3,#_CanaRxBuf      ; [CPU_U] |599| 
        B         $C$L49,UNC            ; [CPU_] |599| 
        ; branch occurs ; [] |599| 
$C$L48:    
        MOVL      XAR3,#_CanbRxBuf      ; [CPU_U] |599| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 606,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 606 | bFail = CanRxBuf_Read(pBuf,&rxm); // ÓÐ Êý¾Ý                           
; 607 | if(bFail == 0) {// ÓÐ Êý¾Ý                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |606| 
        MOVL      XAR4,XAR3             ; [CPU_] |606| 
        SUBB      XAR5,#11              ; [CPU_U] |606| 
        MOVZ      AR5,AR5               ; [CPU_] |606| 
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_CanRxBuf_Read")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_CanRxBuf_Read       ; [CPU_] |606| 
        ; call occurs [#_CanRxBuf_Read] ; [] |606| 
        CMPB      AL,#0                 ; [CPU_] |606| 
        MOVZ      AR1,AL                ; [CPU_] |606| 
        B         $C$L51,NEQ            ; [CPU_] |606| 
        ; branchcc occurs ; [] |606| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 608,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 608 | if(canport)                                                            
; 609 |         canDispatch(Canaco_data, &rxm);  /* Cana ·ÖÅä, ·¢ËÍ ¹ý³Ì Êý¾Ý*/
; 610 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L50,NEQ            ; [CPU_] |608| 
        ; branchcc occurs ; [] |608| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 611,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | canDispatch(Canbco_data, &rxm);  /* Canb ·ÖÅä, ·¢ËÍ ¹ý³Ì Êý¾Ý*/        
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |611| 
        MOVW      DP,#_Canbco_data      ; [CPU_U] 
        MOVL      XAR4,@_Canbco_data    ; [CPU_] |611| 
        SUBB      XAR5,#11              ; [CPU_U] |611| 
        MOVZ      AR5,AR5               ; [CPU_] |611| 
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_name("_canDispatch")
	.dwattr $C$DW$211, DW_AT_TI_call

        LCR       #_canDispatch         ; [CPU_] |611| 
        ; call occurs [#_canDispatch] ; [] |611| 
        B         $C$L51,UNC            ; [CPU_] |611| 
        ; branch occurs ; [] |611| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 609,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |609| 
        MOVW      DP,#_Canaco_data      ; [CPU_U] 
        MOVL      XAR4,@_Canaco_data    ; [CPU_] |609| 
        SUBB      XAR5,#11              ; [CPU_U] |609| 
        MOVZ      AR5,AR5               ; [CPU_] |609| 
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_canDispatch")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_canDispatch         ; [CPU_] |609| 
        ; call occurs [#_canDispatch] ; [] |609| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 613,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 613 | }while(!bFail);                                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L49,EQ             ; [CPU_] |613| 
        ; branchcc occurs ; [] |613| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 614,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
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
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$204, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$204, DW_AT_TI_end_line(0x266)
	.dwattr $C$DW$204, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$204

	.sect	".text"
	.clink
	.global	_CanRxBuf_Init

$C$DW$214	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$214, DW_AT_name("CanRxBuf_Init")
	.dwattr $C$DW$214, DW_AT_low_pc(_CanRxBuf_Init)
	.dwattr $C$DW$214, DW_AT_high_pc(0x00)
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_CanRxBuf_Init")
	.dwattr $C$DW$214, DW_AT_external
	.dwattr $C$DW$214, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$214, DW_AT_TI_begin_line(0x274)
	.dwattr $C$DW$214, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$214, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 629,column 1,is_stmt,address _CanRxBuf_Init,isa 0

	.dwfde $C$DW$CIE, _CanRxBuf_Init
$C$DW$215	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$215, DW_AT_name("pFifo")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 628 | void CanRxBuf_Init(CanRxBuf_t *pFifo)                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CanRxBuf_Init                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_CanRxBuf_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _pFifo
$C$DW$216	.dwtag  DW_TAG_variable
	.dwattr $C$DW$216, DW_AT_name("pFifo")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _cpu_sr
$C$DW$217	.dwtag  DW_TAG_variable
	.dwattr $C$DW$217, DW_AT_name("cpu_sr")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 630 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 632,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |632| 
        ; call occurs [#_CPU_SR_Save] ; [] |632| 
        MOVZ      AR6,AL                ; [CPU_] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 633,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 633 | pFifo->readp=pFifo->writep=pFifo->Buf;  // can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ
;     | ¼Î»                                                                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |633| 
        ADD       ACC,#129 << 1         ; [CPU_] |633| 
        MOVL      XAR4,ACC              ; [CPU_] |633| 
        MOVL      ACC,XAR2              ; [CPU_] |633| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |633| 
        ADD       ACC,#1 << 8           ; [CPU_] |633| 
        MOVL      XAR4,ACC              ; [CPU_] |633| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |633| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 634,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |634| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |634| 
        ; call occurs [#_CPU_SR_Restore] ; [] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 635,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$214, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$214, DW_AT_TI_end_line(0x27b)
	.dwattr $C$DW$214, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$214

	.sect	".text"
	.clink
	.global	_MessBuf_Init

$C$DW$221	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$221, DW_AT_name("MessBuf_Init")
	.dwattr $C$DW$221, DW_AT_low_pc(_MessBuf_Init)
	.dwattr $C$DW$221, DW_AT_high_pc(0x00)
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_MessBuf_Init")
	.dwattr $C$DW$221, DW_AT_external
	.dwattr $C$DW$221, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$221, DW_AT_TI_begin_line(0x281)
	.dwattr $C$DW$221, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$221, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 642,column 1,is_stmt,address _MessBuf_Init,isa 0

	.dwfde $C$DW$CIE, _MessBuf_Init
$C$DW$222	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$222, DW_AT_name("pFifo")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 641 | void MessBuf_Init(MessBuf_t *pFifo)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MessBuf_Init                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_MessBuf_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _pFifo
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("pFifo")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _cpu_sr
$C$DW$224	.dwtag  DW_TAG_variable
	.dwattr $C$DW$224, DW_AT_name("cpu_sr")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 643 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |642| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 645,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 645 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |645| 
        ; call occurs [#_CPU_SR_Save] ; [] |645| 
        MOVZ      AR6,AL                ; [CPU_] |645| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 646,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | pFifo->readp=pFifo->writep=pFifo->Buf;  // can ÏûÏ¢¶ÓÁÐ Çå 0 , Ö¸Ïò ³õÊ
;     | ¼Î»                                                                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |646| 
        ADD       ACC,#97 << 2          ; [CPU_] |646| 
        MOVL      XAR4,ACC              ; [CPU_] |646| 
        MOVL      ACC,XAR2              ; [CPU_] |646| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |646| 
        ADD       ACC,#193 << 1         ; [CPU_] |646| 
        MOVL      XAR4,ACC              ; [CPU_] |646| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |646| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 647,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |647| 
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |647| 
        ; call occurs [#_CPU_SR_Restore] ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 648,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$221, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$221, DW_AT_TI_end_line(0x288)
	.dwattr $C$DW$221, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$221

	.sect	".text"
	.clink
	.global	_GetMessBuf_len

$C$DW$228	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$228, DW_AT_name("GetMessBuf_len")
	.dwattr $C$DW$228, DW_AT_low_pc(_GetMessBuf_len)
	.dwattr $C$DW$228, DW_AT_high_pc(0x00)
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_GetMessBuf_len")
	.dwattr $C$DW$228, DW_AT_external
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$228, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$228, DW_AT_TI_begin_line(0x28b)
	.dwattr $C$DW$228, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$228, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 652,column 1,is_stmt,address _GetMessBuf_len,isa 0

	.dwfde $C$DW$CIE, _GetMessBuf_len
$C$DW$229	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$229, DW_AT_name("pFifo")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$229, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 651 | int GetMessBuf_len(MessBuf_t *pFifo) // Ð´Èë »º´æ                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetMessBuf_len               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetMessBuf_len:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR7   assigned to _pFifo
$C$DW$230	.dwtag  DW_TAG_variable
	.dwattr $C$DW$230, DW_AT_name("pFifo")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg18]

;* AL    assigned to _Space
$C$DW$231	.dwtag  DW_TAG_variable
	.dwattr $C$DW$231, DW_AT_name("Space")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_Space")
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$231, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 653 | int Space;                                                             
;----------------------------------------------------------------------
        MOVL      XAR7,XAR4             ; [CPU_] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 656,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 656 | Space = (pFifo->writep < pFifo->readp) ?                               
; 657 |         (pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writ
;     | ep + (MESS_BUFFER_SIZE-1));                                            
; 658 | //------- ¼ÆËã ¶ÓÁÐ ³¤¶È --------                                      
;----------------------------------------------------------------------
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        ADD       ACC,#193 << 1         ; [CPU_] |656| 
        MOVL      XAR4,ACC              ; [CPU_] |656| 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |656| 
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        ADD       ACC,#97 << 2          ; [CPU_] |656| 
        MOVL      XAR4,ACC              ; [CPU_] |656| 
        MOVL      ACC,XAR6              ; [CPU_] |656| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |656| 
        B         $C$L53,LOS            ; [CPU_] |656| 
        ; branchcc occurs ; [] |656| 
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        ADD       ACC,#97 << 2          ; [CPU_] |656| 
        MOVL      XAR6,ACC              ; [CPU_] |656| 
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        MOVB      XAR7,#11              ; [CPU_] |656| 
        ADD       ACC,#193 << 1         ; [CPU_] |656| 
        MOVL      XAR4,ACC              ; [CPU_] |656| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |656| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |656| 
        MOVL      XAR4,XAR6             ; [CPU_] |656| 
        SUBL      ACC,*+XAR4[0]         ; [CPU_] |656| 
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_name("L$$DIV")
	.dwattr $C$DW$232, DW_AT_TI_call

        FFC       XAR7,#L$$DIV          ; [CPU_] |656| 
        ; call occurs [#L$$DIV] ; [] |656| 
        ADDB      AL,#-1                ; [CPU_] |656| 
        B         $C$L54,UNC            ; [CPU_] |656| 
        ; branch occurs ; [] |656| 
$C$L53:    
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        ADD       ACC,#97 << 2          ; [CPU_] |656| 
        MOVL      XAR6,ACC              ; [CPU_] |656| 
        MOVL      ACC,XAR7              ; [CPU_] |656| 
        MOVB      XAR7,#11              ; [CPU_] |656| 
        ADD       ACC,#193 << 1         ; [CPU_] |656| 
        MOVL      XAR4,ACC              ; [CPU_] |656| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |656| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |656| 
        MOVL      XAR4,XAR6             ; [CPU_] |656| 
        SUBL      ACC,*+XAR4[0]         ; [CPU_] |656| 
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_name("L$$DIV")
	.dwattr $C$DW$233, DW_AT_TI_call

        FFC       XAR7,#L$$DIV          ; [CPU_] |656| 
        ; call occurs [#L$$DIV] ; [] |656| 
        ADDB      AL,#34                ; [CPU_] |656| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 659,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | Space = MESS_BUFFER_SIZE - Space-1;  // ¼ÆËã ³¤¶È                      
;----------------------------------------------------------------------
        MOVB      AH,#34                ; [CPU_] |659| 
        SUBR      AL,AH                 ; [CPU_] |659| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 661,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 661 | return Space;  // ·µ»Ø ¶ÓÁÐ ³¤¶È                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 662,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$228, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$228, DW_AT_TI_end_line(0x296)
	.dwattr $C$DW$228, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$228

	.sect	".text"
	.clink
	.global	_MessBuf_Write

$C$DW$235	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$235, DW_AT_name("MessBuf_Write")
	.dwattr $C$DW$235, DW_AT_low_pc(_MessBuf_Write)
	.dwattr $C$DW$235, DW_AT_high_pc(0x00)
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_MessBuf_Write")
	.dwattr $C$DW$235, DW_AT_external
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$235, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$235, DW_AT_TI_begin_line(0x29c)
	.dwattr $C$DW$235, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$235, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 669,column 1,is_stmt,address _MessBuf_Write,isa 0

	.dwfde $C$DW$CIE, _MessBuf_Write
$C$DW$236	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$236, DW_AT_name("pFifo")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg12]

$C$DW$237	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$237, DW_AT_name("pgd")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_pgd")
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 668 | int MessBuf_Write(MessBuf_t *pFifo, Message *pgd) // ¹ØÖÐ¶Ï ºó ²ÅÄÜ µ÷Ó
;     | Ã,  Ð´Èë »º´æ                                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MessBuf_Write                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MessBuf_Write:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR0   assigned to _pFifo
$C$DW$238	.dwtag  DW_TAG_variable
	.dwattr $C$DW$238, DW_AT_name("pFifo")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg4]

;* AR5   assigned to _pgd
$C$DW$239	.dwtag  DW_TAG_variable
	.dwattr $C$DW$239, DW_AT_name("pgd")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_pgd")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_reg14]

;* AL    assigned to _Space
$C$DW$240	.dwtag  DW_TAG_variable
	.dwattr $C$DW$240, DW_AT_name("Space")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_Space")
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$240, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 670 | int Space;                                                             
;----------------------------------------------------------------------
        MOVL      XAR0,XAR4             ; [CPU_] |669| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 673,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 673 | Space = (pFifo->writep < pFifo->readp) ?                               
; 674 |         (pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writ
;     | ep + (MESS_BUFFER_SIZE-1));                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |673| 
        ADD       ACC,#193 << 1         ; [CPU_] |673| 
        MOVL      XAR6,ACC              ; [CPU_] |673| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |673| 
        MOVL      ACC,XAR0              ; [CPU_] |673| 
        ADD       ACC,#97 << 2          ; [CPU_] |673| 
        MOVL      XAR6,ACC              ; [CPU_] |673| 
        MOVL      ACC,XAR7              ; [CPU_] |673| 
        CMPL      ACC,*+XAR6[0]         ; [CPU_] |673| 
        B         $C$L55,LOS            ; [CPU_] |673| 
        ; branchcc occurs ; [] |673| 
        MOVL      ACC,XAR4              ; [CPU_] |673| 
        MOVB      XAR7,#11              ; [CPU_] |673| 
        ADD       ACC,#97 << 2          ; [CPU_] |673| 
        MOVL      XAR4,ACC              ; [CPU_] |673| 
        MOVL      ACC,XAR0              ; [CPU_] |673| 
        ADD       ACC,#193 << 1         ; [CPU_] |673| 
        MOVL      XAR6,ACC              ; [CPU_] |673| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |673| 
        MOVL      ACC,*+XAR6[0]         ; [CPU_] |673| 
        MOVL      XAR6,XAR4             ; [CPU_] |673| 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |673| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("L$$DIV")
	.dwattr $C$DW$241, DW_AT_TI_call

        FFC       XAR7,#L$$DIV          ; [CPU_] |673| 
        ; call occurs [#L$$DIV] ; [] |673| 
        ADDB      AL,#-1                ; [CPU_] |673| 
        B         $C$L56,UNC            ; [CPU_] |673| 
        ; branch occurs ; [] |673| 
$C$L55:    
        MOVL      ACC,XAR4              ; [CPU_] |673| 
        MOVB      XAR7,#11              ; [CPU_] |673| 
        ADD       ACC,#97 << 2          ; [CPU_] |673| 
        MOVL      XAR4,ACC              ; [CPU_] |673| 
        MOVL      ACC,XAR0              ; [CPU_] |673| 
        ADD       ACC,#193 << 1         ; [CPU_] |673| 
        MOVL      XAR6,ACC              ; [CPU_] |673| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |673| 
        MOVL      ACC,*+XAR6[0]         ; [CPU_] |673| 
        MOVL      XAR6,XAR4             ; [CPU_] |673| 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |673| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("L$$DIV")
	.dwattr $C$DW$242, DW_AT_TI_call

        FFC       XAR7,#L$$DIV          ; [CPU_] |673| 
        ; call occurs [#L$$DIV] ; [] |673| 
        ADDB      AL,#34                ; [CPU_] |673| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 675,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 675 | if(Space == 0)  // ³¤¶È                                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |675| 
        B         $C$L57,NEQ            ; [CPU_] |675| 
        ; branchcc occurs ; [] |675| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 676,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 676 | return 1;  //²»¹»³¤ , Ôò·µ»Ø 1, ÎÞ¿Õ¼ä                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |676| 
        B         $C$L59,UNC            ; [CPU_] |676| 
        ; branch occurs ; [] |676| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 677,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 677 | *(pFifo->writep)=*pgd;  // Ð´Èë¶ÓÁÐ                                    
; 678 | //------ ÒÆ¶¯Ö¸Õë -------                                              
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |677| 
        ADD       ACC,#97 << 2          ; [CPU_] |677| 
        MOVL      XAR6,ACC              ; [CPU_] |677| 
        MOVL      XAR7,XAR5             ; [CPU_] |677| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |677| 
        RPT       #10
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |677| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 679,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 679 | pFifo->writep++;                                                       
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |679| 
        ADD       ACC,#97 << 2          ; [CPU_] |679| 
        MOVL      XAR5,ACC              ; [CPU_] |679| 
        MOVB      ACC,#11               ; [CPU_] |679| 
        ADDL      *+XAR5[0],ACC         ; [CPU_] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 680,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 680 | if (pFifo->writep >= (pFifo->Buf + MESS_BUFFER_SIZE ))                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |680| 
        ADD       ACC,#385 << 0         ; [CPU_] |680| 
        MOVL      XAR4,ACC              ; [CPU_] |680| 
        MOVL      ACC,XAR0              ; [CPU_] |680| 
        ADD       ACC,#97 << 2          ; [CPU_] |680| 
        MOVL      XAR5,ACC              ; [CPU_] |680| 
        MOVL      ACC,XAR4              ; [CPU_] |680| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |680| 
        B         $C$L58,HI             ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 681,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 681 | pFifo->writep = pFifo->Buf;                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |681| 
        ADD       ACC,#97 << 2          ; [CPU_] |681| 
        MOVL      XAR5,ACC              ; [CPU_] |681| 
        MOVL      *+XAR5[0],XAR0        ; [CPU_] |681| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 682,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 682 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |682| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 683,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$235, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$235, DW_AT_TI_end_line(0x2ab)
	.dwattr $C$DW$235, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$235

	.sect	".text"
	.clink
	.global	_MessBuf_Read

$C$DW$244	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$244, DW_AT_name("MessBuf_Read")
	.dwattr $C$DW$244, DW_AT_low_pc(_MessBuf_Read)
	.dwattr $C$DW$244, DW_AT_high_pc(0x00)
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_MessBuf_Read")
	.dwattr $C$DW$244, DW_AT_external
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$244, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$244, DW_AT_TI_begin_line(0x2b1)
	.dwattr $C$DW$244, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$244, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 690,column 1,is_stmt,address _MessBuf_Read,isa 0

	.dwfde $C$DW$CIE, _MessBuf_Read
$C$DW$245	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$245, DW_AT_name("pFifo")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg12]

$C$DW$246	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$246, DW_AT_name("pgd")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_pgd")
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 689 | int MessBuf_Read(MessBuf_t *pFifo, Message *pgd) // ÖÐ¶Ïµ÷ÓÃ , ²»ÐèÒª ¹
;     | ØÖÐ¶Ï, ´Ó pFifo ÖÐ ¶ÁÊý¾Ý µ½ pgd ÖÐ                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MessBuf_Read                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MessBuf_Read:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _pFifo
$C$DW$247	.dwtag  DW_TAG_variable
	.dwattr $C$DW$247, DW_AT_name("pFifo")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$186)
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg2]

        MOVL      P,XAR4                ; [CPU_] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 691,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 691 | if (pFifo->readp == pFifo->writep)                                     
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |691| 
        ADD       ACC,#97 << 2          ; [CPU_] |691| 
        MOVL      XAR6,ACC              ; [CPU_] |691| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |691| 
        MOVL      ACC,P                 ; [CPU_] |691| 
        ADD       ACC,#193 << 1         ; [CPU_] |691| 
        MOVL      XAR6,ACC              ; [CPU_] |691| 
        MOVL      ACC,XAR7              ; [CPU_] |691| 
        CMPL      ACC,*+XAR6[0]         ; [CPU_] |691| 
        B         $C$L60,NEQ            ; [CPU_] |691| 
        ; branchcc occurs ; [] |691| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 692,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |692| 
        B         $C$L62,UNC            ; [CPU_] |692| 
        ; branch occurs ; [] |692| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 693,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 693 | *pgd=*(pFifo->readp);                                                  
; 694 | //---ÖÐ¶Ïµ÷ÓÃ, ²»Ðè ¹ØÖÐ¶Ï´¦Àí --- ÒÆ¶¯Ö¸Õë -------                    
; 695 | //DisableInterrupt;                                                    
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |693| 
        ADD       ACC,#193 << 1         ; [CPU_] |693| 
        MOVL      XAR6,ACC              ; [CPU_] |693| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |693| 
        RPT       #10
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |693| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 696,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 696 | pFifo->readp++;                                                        
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |696| 
        ADD       ACC,#193 << 1         ; [CPU_] |696| 
        MOVL      XAR5,ACC              ; [CPU_] |696| 
        MOVB      ACC,#11               ; [CPU_] |696| 
        ADDL      *+XAR5[0],ACC         ; [CPU_] |696| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 697,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 697 | if(pFifo->readp >= (pFifo->Buf + MESS_BUFFER_SIZE))                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |697| 
        ADD       ACC,#385 << 0         ; [CPU_] |697| 
        MOVL      XAR4,ACC              ; [CPU_] |697| 
        MOVL      ACC,P                 ; [CPU_] |697| 
        ADD       ACC,#193 << 1         ; [CPU_] |697| 
        MOVL      XAR5,ACC              ; [CPU_] |697| 
        MOVL      ACC,XAR4              ; [CPU_] |697| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |697| 
        B         $C$L61,HI             ; [CPU_] |697| 
        ; branchcc occurs ; [] |697| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 698,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 698 | pFifo->readp = pFifo->Buf;                                             
; 699 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |698| 
        ADD       ACC,#193 << 1         ; [CPU_] |698| 
        MOVL      XAR5,ACC              ; [CPU_] |698| 
        MOVL      *+XAR5[0],P           ; [CPU_] |698| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 701,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 701 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |701| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 702,column 1,is_stmt,isa 0
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$244, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$244, DW_AT_TI_end_line(0x2be)
	.dwattr $C$DW$244, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$244

	.sect	".text"
	.clink
	.global	_CanRxBuf_Write

$C$DW$249	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$249, DW_AT_name("CanRxBuf_Write")
	.dwattr $C$DW$249, DW_AT_low_pc(_CanRxBuf_Write)
	.dwattr $C$DW$249, DW_AT_high_pc(0x00)
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_CanRxBuf_Write")
	.dwattr $C$DW$249, DW_AT_external
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$249, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$249, DW_AT_TI_begin_line(0x2c0)
	.dwattr $C$DW$249, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$249, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 705,column 1,is_stmt,address _CanRxBuf_Write,isa 0

	.dwfde $C$DW$CIE, _CanRxBuf_Write
$C$DW$250	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$250, DW_AT_name("pFifo")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg12]

$C$DW$251	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$251, DW_AT_name("pgd")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_pgd")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 704 | int CanRxBuf_Write(CanRxBuf_t *pFifo, CanRxMsg *pgd) // ÔÝÊ±Î´ÓÃ,  ¹ØÖÐ
;     | ¶Ï ºó ²ÅÄÜ µ÷ÓÃ,  Ð´Èë »º´æ                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CanRxBuf_Write               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CanRxBuf_Write:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _pFifo
$C$DW$252	.dwtag  DW_TAG_variable
	.dwattr $C$DW$252, DW_AT_name("pFifo")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _pgd
$C$DW$253	.dwtag  DW_TAG_variable
	.dwattr $C$DW$253, DW_AT_name("pgd")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_pgd")
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg18]

;* AL    assigned to _Space
$C$DW$254	.dwtag  DW_TAG_variable
	.dwattr $C$DW$254, DW_AT_name("Space")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_Space")
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 706 | int Space;                                                             
;----------------------------------------------------------------------
        MOVL      P,XAR4                ; [CPU_] |705| 
        MOVL      XAR7,XAR5             ; [CPU_] |705| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 709,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 709 | Space = (pFifo->writep < pFifo->readp) ?                               
; 710 |         (pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writ
;     | ep + (CANRX_BUFFER_SIZE-1));                                           
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |709| 
        ADD       ACC,#1 << 8           ; [CPU_] |709| 
        MOVL      XAR5,ACC              ; [CPU_] |709| 
        MOVL      XAR6,*+XAR5[0]        ; [CPU_] |709| 
        MOVL      ACC,P                 ; [CPU_] |709| 
        ADD       ACC,#129 << 1         ; [CPU_] |709| 
        MOVL      XAR5,ACC              ; [CPU_] |709| 
        MOVL      ACC,XAR6              ; [CPU_] |709| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |709| 
        B         $C$L63,LOS            ; [CPU_] |709| 
        ; branchcc occurs ; [] |709| 
        MOVL      ACC,XAR4              ; [CPU_] |709| 
        ADD       ACC,#129 << 1         ; [CPU_] |709| 
        MOVL      XAR4,ACC              ; [CPU_] |709| 
        MOVL      ACC,P                 ; [CPU_] |709| 
        ADD       ACC,#1 << 8           ; [CPU_] |709| 
        MOVL      XAR5,ACC              ; [CPU_] |709| 
        MOVL      ACC,*+XAR5[0]         ; [CPU_] |709| 
        MOVL      XAR5,XAR4             ; [CPU_] |709| 
        SETC      SXM                   ; [CPU_] 
        SUBL      ACC,*+XAR5[0]         ; [CPU_] |709| 
        SFR       ACC,4                 ; [CPU_] |709| 
        ADDB      AL,#-1                ; [CPU_] |709| 
        B         $C$L64,UNC            ; [CPU_] |709| 
        ; branch occurs ; [] |709| 
$C$L63:    
        MOVL      ACC,XAR4              ; [CPU_] |709| 
        ADD       ACC,#129 << 1         ; [CPU_] |709| 
        MOVL      XAR4,ACC              ; [CPU_] |709| 
        MOVL      ACC,P                 ; [CPU_] |709| 
        ADD       ACC,#1 << 8           ; [CPU_] |709| 
        MOVL      XAR5,ACC              ; [CPU_] |709| 
        MOVL      ACC,*+XAR5[0]         ; [CPU_] |709| 
        MOVL      XAR5,XAR4             ; [CPU_] |709| 
        SETC      SXM                   ; [CPU_] 
        SUBL      ACC,*+XAR5[0]         ; [CPU_] |709| 
        SFR       ACC,4                 ; [CPU_] |709| 
        ADDB      AL,#15                ; [CPU_] |709| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 711,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 711 | if(Space == 0)  // ³¤¶È                                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |711| 
        B         $C$L65,NEQ            ; [CPU_] |711| 
        ; branchcc occurs ; [] |711| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 712,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 712 | return 1;  //²»¹»³¤ , Ôò·µ»Ø 1, ÎÞ¿Õ¼ä                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |712| 
        B         $C$L67,UNC            ; [CPU_] |712| 
        ; branch occurs ; [] |712| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 713,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 713 | *(pFifo->writep)=*pgd;  // Ð´Èë¶ÓÁÐ                                    
; 714 | //------ ÒÆ¶¯Ö¸Õë -------                                              
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |713| 
        ADD       ACC,#129 << 1         ; [CPU_] |713| 
        MOVL      XAR5,ACC              ; [CPU_] |713| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |713| 
        RPT       #15
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |713| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 715,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | pFifo->writep++;                                                       
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |715| 
        ADD       ACC,#129 << 1         ; [CPU_] |715| 
        MOVL      XAR5,ACC              ; [CPU_] |715| 
        MOVB      ACC,#16               ; [CPU_] |715| 
        ADDL      *+XAR5[0],ACC         ; [CPU_] |715| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 716,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 716 | if (pFifo->writep >= (pFifo->Buf + CANRX_BUFFER_SIZE ))                
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |716| 
        ADD       ACC,#1 << 8           ; [CPU_] |716| 
        MOVL      XAR4,ACC              ; [CPU_] |716| 
        MOVL      ACC,P                 ; [CPU_] |716| 
        ADD       ACC,#129 << 1         ; [CPU_] |716| 
        MOVL      XAR5,ACC              ; [CPU_] |716| 
        MOVL      ACC,XAR4              ; [CPU_] |716| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |716| 
        B         $C$L66,HI             ; [CPU_] |716| 
        ; branchcc occurs ; [] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 717,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 717 | pFifo->writep = pFifo->Buf;                                            
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |717| 
        ADD       ACC,#129 << 1         ; [CPU_] |717| 
        MOVL      XAR5,ACC              ; [CPU_] |717| 
        MOVL      *+XAR5[0],P           ; [CPU_] |717| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 718,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 718 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |718| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 719,column 1,is_stmt,isa 0
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$249, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$249, DW_AT_TI_end_line(0x2cf)
	.dwattr $C$DW$249, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$249

	.sect	".text"
	.clink
	.global	_CanRxBuf_Read

$C$DW$256	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$256, DW_AT_name("CanRxBuf_Read")
	.dwattr $C$DW$256, DW_AT_low_pc(_CanRxBuf_Read)
	.dwattr $C$DW$256, DW_AT_high_pc(0x00)
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_CanRxBuf_Read")
	.dwattr $C$DW$256, DW_AT_external
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$256, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$256, DW_AT_TI_begin_line(0x2dc)
	.dwattr $C$DW$256, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$256, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 733,column 1,is_stmt,address _CanRxBuf_Read,isa 0

	.dwfde $C$DW$CIE, _CanRxBuf_Read
$C$DW$257	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$257, DW_AT_name("pFifo")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$257, DW_AT_location[DW_OP_reg12]

$C$DW$258	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$258, DW_AT_name("mrx")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_mrx")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 732 | int CanRxBuf_Read(CanRxBuf_t *pFifo, Message *mrx) // Ö÷³ÌÐò µ÷ÓÃ , ÐèÒ
;     | ª ¹ØÖÐ¶Ï, ´Ó pFifo ÖÐ ¶ÁÊý¾Ý µ½ pgd ÖÐ                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CanRxBuf_Read                FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_CanRxBuf_Read:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _pFifo
$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("pFifo")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_pFifo")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _mrx
$C$DW$260	.dwtag  DW_TAG_variable
	.dwattr $C$DW$260, DW_AT_name("mrx")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_mrx")
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$260, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _cpu_sr
$C$DW$261	.dwtag  DW_TAG_variable
	.dwattr $C$DW$261, DW_AT_name("cpu_sr")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _i
$C$DW$262	.dwtag  DW_TAG_variable
	.dwattr $C$DW$262, DW_AT_name("i")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$262, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 734 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR1,XAR5             ; [CPU_] |733| 
        MOVL      XAR2,XAR4             ; [CPU_] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 736,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | while(pFifo->readp != pFifo->writep)    // ÓÐÊý¾Ý                      
; 738 |         if(pFifo->readp->IDE == 1)      // Ìø¹ý À©Õ¹Ö¡                 
; 740 |                 //--- Ö÷³ÌÐò µ÷ÓÃ, --- ÒÆ¶¯Ö¸Õë -------                
; 741 |                 DisableInterrupt;                                      
; 742 |                 pFifo->readp++;                                        
; 743 |                 if(pFifo->readp >= (pFifo->Buf + CANRX_BUFFER_SIZE))   
; 744 |                         pFifo->readp = pFifo->Buf;                     
; 745 |                 EnableInterrupt;                                       
; 746 |                 continue;                                              
; 748 |         //----- ×ªÒÆÊý¾Ý ---------                                     
; 749 |         mrx->cob_id = pFifo->readp->StdId;                             
; 750 |         if(pFifo->readp->RTR == CAN_RTR_REMOTE)                        
; 751 |                 mrx->rtr = 1;                                          
; 752 |         mrx->len = pFifo->readp->DLC;                                  
; 754 |                 int i;                                                 
; 755 |                 for(i=0 ; i< mrx->len ; i++) // È¡Êý¾Ý                 
;----------------------------------------------------------------------
        B         $C$L71,UNC            ; [CPU_] |736| 
        ; branch occurs ; [] |736| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 756,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 756 | mrx->data[i] = pFifo->readp->Data[i];                                  
; 758 | //--- Ö÷³ÌÐò µ÷ÓÃ, --- ÒÆ¶¯Ö¸Õë -------                                
; 759 | DisableInterrupt;                                                      
; 760 | pFifo->readp++;                                                        
; 761 | if(pFifo->readp >= (pFifo->Buf + CANRX_BUFFER_SIZE))                   
; 762 | pFifo->readp = pFifo->Buf;                                             
; 763 | EnableInterrupt;                                                       
; 765 | return 0;               // È¡Êý¾Ý ³É¹¦ , ·µ»Ø 0                        
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |756| 
        ADD       ACC,#1 << 8           ; [CPU_] |756| 
        MOVL      XAR4,ACC              ; [CPU_] |756| 
        MOV       ACC,AR5               ; [CPU_] |756| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |756| 
        MOVL      XAR4,ACC              ; [CPU_] |756| 
        MOVZ      AR6,*+XAR4[7]         ; [CPU_] |756| 
        MOVL      ACC,XAR1              ; [CPU_] |756| 
        ADD       ACC,AR5               ; [CPU_] |756| 
        MOVL      XAR4,ACC              ; [CPU_] |756| 
        MOV       *+XAR4[3],AR6         ; [CPU_] |756| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 755,column 28,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |755| 
        B         $C$L74,UNC            ; [CPU_] |755| 
        ; branch occurs ; [] |755| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 741,column 4,is_stmt,isa 0
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |741| 
        ; call occurs [#_CPU_SR_Save] ; [] |741| 
        MOVZ      AR6,AL                ; [CPU_] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 742,column 4,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |742| 
        ADD       ACC,#1 << 8           ; [CPU_] |742| 
        MOVL      XAR4,ACC              ; [CPU_] |742| 
        MOVB      ACC,#16               ; [CPU_] |742| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 743,column 4,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |743| 
        ADD       ACC,#1 << 8           ; [CPU_] |743| 
        MOVL      XAR7,ACC              ; [CPU_] |743| 
        MOVL      ACC,XAR2              ; [CPU_] |743| 
        ADD       ACC,#1 << 8           ; [CPU_] |743| 
        MOVL      XAR4,ACC              ; [CPU_] |743| 
        MOVL      ACC,XAR7              ; [CPU_] |743| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |743| 
        B         $C$L70,HI             ; [CPU_] |743| 
        ; branchcc occurs ; [] |743| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 744,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |744| 
        ADD       ACC,#1 << 8           ; [CPU_] |744| 
        MOVL      XAR4,ACC              ; [CPU_] |744| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |744| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 745,column 4,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] |745| 
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |745| 
        ; call occurs [#_CPU_SR_Restore] ; [] |745| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 736,column 8,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |736| 
        ADD       ACC,#129 << 1         ; [CPU_] |736| 
        MOVL      XAR4,ACC              ; [CPU_] |736| 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |736| 
        MOVL      ACC,XAR2              ; [CPU_] |736| 
        ADD       ACC,#1 << 8           ; [CPU_] |736| 
        MOVL      XAR4,ACC              ; [CPU_] |736| 
        MOVL      ACC,XAR6              ; [CPU_] |736| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |736| 
        B         $C$L72,NEQ            ; [CPU_] |736| 
        ; branchcc occurs ; [] |736| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 767,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 767 | return 1; // ÎÞÊý¾Ý                                                    
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |767| 
        B         $C$L76,UNC            ; [CPU_] |767| 
        ; branch occurs ; [] |767| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 738,column 3,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |738| 
        ADD       ACC,#1 << 8           ; [CPU_] |738| 
        MOVL      XAR4,ACC              ; [CPU_] |738| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |738| 
        MOV       AL,*+XAR4[4]          ; [CPU_] |738| 
        CMPB      AL,#1                 ; [CPU_] |738| 
        B         $C$L69,EQ             ; [CPU_] |738| 
        ; branchcc occurs ; [] |738| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 749,column 3,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |749| 
        ADD       ACC,#1 << 8           ; [CPU_] |749| 
        MOVL      XAR4,ACC              ; [CPU_] |749| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |749| 
        MOV       AL,*XAR7              ; [CPU_] |749| 
        MOV       *+XAR1[0],AL          ; [CPU_] |749| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 750,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |750| 
        ADD       ACC,#1 << 8           ; [CPU_] |750| 
        MOVL      XAR4,ACC              ; [CPU_] |750| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |750| 
        MOV       AL,*+XAR4[5]          ; [CPU_] |750| 
        CMPB      AL,#1                 ; [CPU_] |750| 
        B         $C$L73,NEQ            ; [CPU_] |750| 
        ; branchcc occurs ; [] |750| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 751,column 4,is_stmt,isa 0
        MOVB      *+XAR1[1],#1,UNC      ; [CPU_] |751| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 752,column 3,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |752| 
        ADD       ACC,#1 << 8           ; [CPU_] |752| 
        MOVL      XAR4,ACC              ; [CPU_] |752| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |752| 
        MOV       AL,*+XAR4[6]          ; [CPU_] |752| 
        MOV       *+XAR1[2],AL          ; [CPU_] |752| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 755,column 8,is_stmt,isa 0
        MOVB      XAR5,#0               ; [CPU_] |755| 
        SETC      SXM                   ; [CPU_] 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 755,column 14,is_stmt,isa 0
        MOV       AL,AR5                ; [CPU_] 
        CMP       AL,*+XAR1[2]          ; [CPU_] |755| 
        B         $C$L68,LO             ; [CPU_] |755| 
        ; branchcc occurs ; [] |755| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 759,column 3,is_stmt,isa 0
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$265, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |759| 
        ; call occurs [#_CPU_SR_Save] ; [] |759| 
        MOVZ      AR6,AL                ; [CPU_] |759| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 760,column 3,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |760| 
        ADD       ACC,#1 << 8           ; [CPU_] |760| 
        MOVL      XAR4,ACC              ; [CPU_] |760| 
        MOVB      ACC,#16               ; [CPU_] |760| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |760| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 761,column 3,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |761| 
        ADD       ACC,#1 << 8           ; [CPU_] |761| 
        MOVL      XAR7,ACC              ; [CPU_] |761| 
        MOVL      ACC,XAR2              ; [CPU_] |761| 
        ADD       ACC,#1 << 8           ; [CPU_] |761| 
        MOVL      XAR4,ACC              ; [CPU_] |761| 
        MOVL      ACC,XAR7              ; [CPU_] |761| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |761| 
        B         $C$L75,HI             ; [CPU_] |761| 
        ; branchcc occurs ; [] |761| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 762,column 4,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |762| 
        ADD       ACC,#1 << 8           ; [CPU_] |762| 
        MOVL      XAR4,ACC              ; [CPU_] |762| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |762| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 763,column 3,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] |763| 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |763| 
        ; call occurs [#_CPU_SR_Restore] ; [] |763| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 765,column 3,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |765| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c",line 769,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$256, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c")
	.dwattr $C$DW$256, DW_AT_TI_end_line(0x301)
	.dwattr $C$DW$256, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$256

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," Cana send error! ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ShowMessageInterrupt
	.global	_EnterOperationalState
	.global	_canDispatch
	.global	_timers_a
	.global	_EnterInitialisationState
	.global	_printf
	.global	_CPU_SR_Restore
	.global	_HeartBeatError
	.global	_timers_b
	.global	_PostEmcy
	.global	_PostTPDO
	.global	_SlaveBootup
	.global	_SlaveStateChange
	.global	_EnterStoppedState
	.global	_EnterPreOperationalState
	.global	_CPU_SR_Save
	.global	_SetAlarm
	.global	_memset
	.global	_ECanaRegs
	.global	_ECanbRegs
	.global	_ECanaMOTORegs
	.global	_ECanbMOTORegs
	.global	_ECanaMboxes
	.global	_ECanbMboxes
	.global	_CanbRxBuf
	.global	_CanaRxBuf
	.global	L$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$170	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$170, DW_AT_byte_size(0x01)
$C$DW$268	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$268, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$268, DW_AT_const_value(0x00)

$C$DW$269	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$269, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$269, DW_AT_const_value(0x01)

$C$DW$270	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$270, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$270, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$170

$C$DW$T$171	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$171, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$171, DW_AT_type(*$C$DW$T$170)
	.dwattr $C$DW$T$171, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$271, DW_AT_name("cob_id")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$272, DW_AT_name("rtr")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$273, DW_AT_name("len")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$274, DW_AT_name("data")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("Message")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)

$C$DW$275	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$29)

$C$DW$T$179	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$179, DW_AT_type(*$C$DW$275)


$C$DW$T$30	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$30, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x181)
$C$DW$276	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$276, DW_AT_upper_bound(0x22)

	.dwendtag $C$DW$T$30

$C$DW$T$31	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$31, DW_AT_address_class(0x20)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$277, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$278, DW_AT_name("csSDO")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$279, DW_AT_name("csEmergency")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$280	.dwtag  DW_TAG_member
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$280, DW_AT_name("csSYNC")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$280, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$280, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$281, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$282, DW_AT_name("csPDO")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$283, DW_AT_name("csLSS")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$125	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$125, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$125, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$125, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$284, DW_AT_name("errCode")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$285, DW_AT_name("errRegMask")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$286, DW_AT_name("active")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$160	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$160, DW_AT_name("s_errors")
	.dwattr $C$DW$T$160, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$160, DW_AT_language(DW_LANG_C)


$C$DW$T$161	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$161, DW_AT_type(*$C$DW$T$160)
	.dwattr $C$DW$T$161, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$161, DW_AT_byte_size(0x18)
$C$DW$287	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$287, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$161


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x10)
$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$288, DW_AT_name("StdId")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_StdId")
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$289, DW_AT_name("ExtId")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_ExtId")
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$290, DW_AT_name("IDE")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_IDE")
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$291, DW_AT_name("RTR")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_RTR")
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$292, DW_AT_name("DLC")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_DLC")
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$293, DW_AT_name("Data")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_Data")
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("CanRxMsg")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$26	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x100)
$C$DW$294	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$294, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$26

$C$DW$T$27	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$27, DW_AT_address_class(0x20)


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x104)
$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$295, DW_AT_name("Buf")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_Buf")
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$296, DW_AT_name("readp")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_readp")
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x100]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$297, DW_AT_name("writep")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_writep")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x102]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$T$182	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$182, DW_AT_name("CanRxBuf_t")
	.dwattr $C$DW$T$182, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$182, DW_AT_language(DW_LANG_C)

$C$DW$T$183	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$183, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$T$183, DW_AT_address_class(0x20)


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x186)
$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$298, DW_AT_name("Buf")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_Buf")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$299, DW_AT_name("readp")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_readp")
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x182]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$300, DW_AT_name("writep")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_writep")
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x184]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32

$C$DW$T$185	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$185, DW_AT_name("MessBuf_t")
	.dwattr $C$DW$T$185, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$T$185, DW_AT_language(DW_LANG_C)

$C$DW$T$186	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$186, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$T$186, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("CANAA_BITS")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x02)
$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$301, DW_AT_name("AA0")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_AA0")
	.dwattr $C$DW$301, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$301, DW_AT_bit_size(0x01)
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$302, DW_AT_name("AA1")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_AA1")
	.dwattr $C$DW$302, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$302, DW_AT_bit_size(0x01)
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$303, DW_AT_name("AA2")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_AA2")
	.dwattr $C$DW$303, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$303, DW_AT_bit_size(0x01)
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$304, DW_AT_name("AA3")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_AA3")
	.dwattr $C$DW$304, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$304, DW_AT_bit_size(0x01)
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$305, DW_AT_name("AA4")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_AA4")
	.dwattr $C$DW$305, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$305, DW_AT_bit_size(0x01)
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$306, DW_AT_name("AA5")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_AA5")
	.dwattr $C$DW$306, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$306, DW_AT_bit_size(0x01)
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$307, DW_AT_name("AA6")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_AA6")
	.dwattr $C$DW$307, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$307, DW_AT_bit_size(0x01)
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$308, DW_AT_name("AA7")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_AA7")
	.dwattr $C$DW$308, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$308, DW_AT_bit_size(0x01)
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$309, DW_AT_name("AA8")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_AA8")
	.dwattr $C$DW$309, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$309, DW_AT_bit_size(0x01)
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$310, DW_AT_name("AA9")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_AA9")
	.dwattr $C$DW$310, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$310, DW_AT_bit_size(0x01)
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$311, DW_AT_name("AA10")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_AA10")
	.dwattr $C$DW$311, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$311, DW_AT_bit_size(0x01)
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$312, DW_AT_name("AA11")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_AA11")
	.dwattr $C$DW$312, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$312, DW_AT_bit_size(0x01)
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$313, DW_AT_name("AA12")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_AA12")
	.dwattr $C$DW$313, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$313, DW_AT_bit_size(0x01)
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$314, DW_AT_name("AA13")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_AA13")
	.dwattr $C$DW$314, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$314, DW_AT_bit_size(0x01)
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$315, DW_AT_name("AA14")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_AA14")
	.dwattr $C$DW$315, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$315, DW_AT_bit_size(0x01)
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$316, DW_AT_name("AA15")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_AA15")
	.dwattr $C$DW$316, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$316, DW_AT_bit_size(0x01)
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$317, DW_AT_name("AA16")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_AA16")
	.dwattr $C$DW$317, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$317, DW_AT_bit_size(0x01)
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$318, DW_AT_name("AA17")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_AA17")
	.dwattr $C$DW$318, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$318, DW_AT_bit_size(0x01)
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$319, DW_AT_name("AA18")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_AA18")
	.dwattr $C$DW$319, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$319, DW_AT_bit_size(0x01)
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$320, DW_AT_name("AA19")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_AA19")
	.dwattr $C$DW$320, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$320, DW_AT_bit_size(0x01)
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$321, DW_AT_name("AA20")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_AA20")
	.dwattr $C$DW$321, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$321, DW_AT_bit_size(0x01)
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$322, DW_AT_name("AA21")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_AA21")
	.dwattr $C$DW$322, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$322, DW_AT_bit_size(0x01)
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$323, DW_AT_name("AA22")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_AA22")
	.dwattr $C$DW$323, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$323, DW_AT_bit_size(0x01)
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$324, DW_AT_name("AA23")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_AA23")
	.dwattr $C$DW$324, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$324, DW_AT_bit_size(0x01)
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$325, DW_AT_name("AA24")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_AA24")
	.dwattr $C$DW$325, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$325, DW_AT_bit_size(0x01)
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$326, DW_AT_name("AA25")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_AA25")
	.dwattr $C$DW$326, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$326, DW_AT_bit_size(0x01)
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$327, DW_AT_name("AA26")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_AA26")
	.dwattr $C$DW$327, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$327, DW_AT_bit_size(0x01)
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$328, DW_AT_name("AA27")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_AA27")
	.dwattr $C$DW$328, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$328, DW_AT_bit_size(0x01)
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$329, DW_AT_name("AA28")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_AA28")
	.dwattr $C$DW$329, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$329, DW_AT_bit_size(0x01)
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$330, DW_AT_name("AA29")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_AA29")
	.dwattr $C$DW$330, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$330, DW_AT_bit_size(0x01)
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$331, DW_AT_name("AA30")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_AA30")
	.dwattr $C$DW$331, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$331, DW_AT_bit_size(0x01)
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$332, DW_AT_name("AA31")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_AA31")
	.dwattr $C$DW$332, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$332, DW_AT_bit_size(0x01)
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("CANAA_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x02)
$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$333, DW_AT_name("all")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$334, DW_AT_name("bit")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("CANBTC_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x02)
$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$335, DW_AT_name("TSEG2REG")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_TSEG2REG")
	.dwattr $C$DW$335, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$335, DW_AT_bit_size(0x03)
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$336, DW_AT_name("TSEG1REG")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_TSEG1REG")
	.dwattr $C$DW$336, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$336, DW_AT_bit_size(0x04)
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$337, DW_AT_name("SAM")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_SAM")
	.dwattr $C$DW$337, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$337, DW_AT_bit_size(0x01)
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$338, DW_AT_name("SJWREG")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_SJWREG")
	.dwattr $C$DW$338, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$338, DW_AT_bit_size(0x02)
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$339, DW_AT_name("rsvd1")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$339, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$339, DW_AT_bit_size(0x06)
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$340, DW_AT_name("BRPREG")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_BRPREG")
	.dwattr $C$DW$340, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$340, DW_AT_bit_size(0x08)
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$341, DW_AT_name("rsvd2")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$341, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$341, DW_AT_bit_size(0x08)
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("CANBTC_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x02)
$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$342, DW_AT_name("all")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$343, DW_AT_name("bit")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("CANES_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x02)
$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$344, DW_AT_name("TM")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_TM")
	.dwattr $C$DW$344, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$344, DW_AT_bit_size(0x01)
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$345, DW_AT_name("RM")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_RM")
	.dwattr $C$DW$345, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$345, DW_AT_bit_size(0x01)
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$346, DW_AT_name("rsvd1")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$346, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$346, DW_AT_bit_size(0x01)
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$347, DW_AT_name("PDA")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_PDA")
	.dwattr $C$DW$347, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$347, DW_AT_bit_size(0x01)
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$348, DW_AT_name("CCE")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_CCE")
	.dwattr $C$DW$348, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$348, DW_AT_bit_size(0x01)
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$349, DW_AT_name("SMA")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_SMA")
	.dwattr $C$DW$349, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$349, DW_AT_bit_size(0x01)
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$350, DW_AT_name("rsvd2")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$350, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$350, DW_AT_bit_size(0x0a)
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$351, DW_AT_name("EW")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_EW")
	.dwattr $C$DW$351, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$351, DW_AT_bit_size(0x01)
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$352, DW_AT_name("EP")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_EP")
	.dwattr $C$DW$352, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$352, DW_AT_bit_size(0x01)
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$353, DW_AT_name("BO")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_BO")
	.dwattr $C$DW$353, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$353, DW_AT_bit_size(0x01)
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$354, DW_AT_name("ACKE")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_ACKE")
	.dwattr $C$DW$354, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$354, DW_AT_bit_size(0x01)
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$355, DW_AT_name("SE")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_SE")
	.dwattr $C$DW$355, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$355, DW_AT_bit_size(0x01)
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$356, DW_AT_name("CRCE")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_CRCE")
	.dwattr $C$DW$356, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$356, DW_AT_bit_size(0x01)
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$357, DW_AT_name("SA1")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_SA1")
	.dwattr $C$DW$357, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$357, DW_AT_bit_size(0x01)
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$358, DW_AT_name("BE")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_BE")
	.dwattr $C$DW$358, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$358, DW_AT_bit_size(0x01)
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$359, DW_AT_name("FE")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_FE")
	.dwattr $C$DW$359, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$359, DW_AT_bit_size(0x01)
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$360, DW_AT_name("rsvd3")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$360, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$360, DW_AT_bit_size(0x07)
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("CANES_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x02)
$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$361, DW_AT_name("all")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$362, DW_AT_name("bit")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("CANGAM_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x02)
$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$363, DW_AT_name("GAM150")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_GAM150")
	.dwattr $C$DW$363, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$363, DW_AT_bit_size(0x10)
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$364, DW_AT_name("GAM2816")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_GAM2816")
	.dwattr $C$DW$364, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$364, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$365, DW_AT_name("rsvd")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$365, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$365, DW_AT_bit_size(0x02)
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$366, DW_AT_name("AMI")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_AMI")
	.dwattr $C$DW$366, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$366, DW_AT_bit_size(0x01)
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("CANGAM_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x02)
$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$367, DW_AT_name("all")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$368, DW_AT_name("bit")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("CANGIF0_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x02)
$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$369, DW_AT_name("MIV0")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_MIV0")
	.dwattr $C$DW$369, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$369, DW_AT_bit_size(0x05)
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$370, DW_AT_name("rsvd1")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$370, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$370, DW_AT_bit_size(0x03)
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$371, DW_AT_name("WLIF0")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_WLIF0")
	.dwattr $C$DW$371, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$371, DW_AT_bit_size(0x01)
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$372, DW_AT_name("EPIF0")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_EPIF0")
	.dwattr $C$DW$372, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$372, DW_AT_bit_size(0x01)
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$373, DW_AT_name("BOIF0")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_BOIF0")
	.dwattr $C$DW$373, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$373, DW_AT_bit_size(0x01)
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$374, DW_AT_name("RMLIF0")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_RMLIF0")
	.dwattr $C$DW$374, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$374, DW_AT_bit_size(0x01)
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$375, DW_AT_name("WUIF0")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_WUIF0")
	.dwattr $C$DW$375, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$375, DW_AT_bit_size(0x01)
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$376, DW_AT_name("WDIF0")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_WDIF0")
	.dwattr $C$DW$376, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$376, DW_AT_bit_size(0x01)
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$377, DW_AT_name("AAIF0")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_AAIF0")
	.dwattr $C$DW$377, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$377, DW_AT_bit_size(0x01)
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$378, DW_AT_name("GMIF0")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_GMIF0")
	.dwattr $C$DW$378, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$378, DW_AT_bit_size(0x01)
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$379, DW_AT_name("TCOF0")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_TCOF0")
	.dwattr $C$DW$379, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$379, DW_AT_bit_size(0x01)
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$380, DW_AT_name("MTOF0")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_MTOF0")
	.dwattr $C$DW$380, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$380, DW_AT_bit_size(0x01)
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$381, DW_AT_name("rsvd2")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$381, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("CANGIF0_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x02)
$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$382, DW_AT_name("all")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$383, DW_AT_name("bit")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("CANGIF1_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x02)
$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$384, DW_AT_name("MIV1")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_MIV1")
	.dwattr $C$DW$384, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$384, DW_AT_bit_size(0x05)
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$385, DW_AT_name("rsvd1")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$385, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$385, DW_AT_bit_size(0x03)
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$386, DW_AT_name("WLIF1")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_WLIF1")
	.dwattr $C$DW$386, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$386, DW_AT_bit_size(0x01)
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$387, DW_AT_name("EPIF1")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_EPIF1")
	.dwattr $C$DW$387, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$387, DW_AT_bit_size(0x01)
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$388, DW_AT_name("BOIF1")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_BOIF1")
	.dwattr $C$DW$388, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$388, DW_AT_bit_size(0x01)
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$389, DW_AT_name("RMLIF1")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_RMLIF1")
	.dwattr $C$DW$389, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$389, DW_AT_bit_size(0x01)
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$390, DW_AT_name("WUIF1")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_WUIF1")
	.dwattr $C$DW$390, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$390, DW_AT_bit_size(0x01)
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$391, DW_AT_name("WDIF1")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_WDIF1")
	.dwattr $C$DW$391, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$391, DW_AT_bit_size(0x01)
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$392, DW_AT_name("AAIF1")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_AAIF1")
	.dwattr $C$DW$392, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$392, DW_AT_bit_size(0x01)
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$393, DW_AT_name("GMIF1")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_GMIF1")
	.dwattr $C$DW$393, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$393, DW_AT_bit_size(0x01)
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$394, DW_AT_name("TCOF1")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_TCOF1")
	.dwattr $C$DW$394, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$394, DW_AT_bit_size(0x01)
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$395, DW_AT_name("MTOF1")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_MTOF1")
	.dwattr $C$DW$395, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$395, DW_AT_bit_size(0x01)
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$396, DW_AT_name("rsvd2")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$396, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$396, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("CANGIF1_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x02)
$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$397, DW_AT_name("all")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$398, DW_AT_name("bit")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("CANGIM_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$399, DW_AT_name("I0EN")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_I0EN")
	.dwattr $C$DW$399, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$399, DW_AT_bit_size(0x01)
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$400, DW_AT_name("I1EN")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_I1EN")
	.dwattr $C$DW$400, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$400, DW_AT_bit_size(0x01)
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$401, DW_AT_name("GIL")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_GIL")
	.dwattr $C$DW$401, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$401, DW_AT_bit_size(0x01)
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$402, DW_AT_name("rsvd1")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$402, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$402, DW_AT_bit_size(0x05)
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$403, DW_AT_name("WLIM")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_WLIM")
	.dwattr $C$DW$403, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$403, DW_AT_bit_size(0x01)
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$404, DW_AT_name("EPIM")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_EPIM")
	.dwattr $C$DW$404, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$404, DW_AT_bit_size(0x01)
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$405, DW_AT_name("BOIM")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_BOIM")
	.dwattr $C$DW$405, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$405, DW_AT_bit_size(0x01)
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$406, DW_AT_name("RMLIM")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_RMLIM")
	.dwattr $C$DW$406, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$406, DW_AT_bit_size(0x01)
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$407, DW_AT_name("WUIM")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_WUIM")
	.dwattr $C$DW$407, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$407, DW_AT_bit_size(0x01)
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$408, DW_AT_name("WDIM")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_WDIM")
	.dwattr $C$DW$408, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$408, DW_AT_bit_size(0x01)
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$409, DW_AT_name("AAIM")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_AAIM")
	.dwattr $C$DW$409, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$409, DW_AT_bit_size(0x01)
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$410, DW_AT_name("rsvd2")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$410, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$410, DW_AT_bit_size(0x01)
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$411, DW_AT_name("TCOM")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_TCOM")
	.dwattr $C$DW$411, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$411, DW_AT_bit_size(0x01)
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$412, DW_AT_name("MTOM")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_MTOM")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$413, DW_AT_name("rsvd3")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$413, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("CANGIM_REG")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x02)
$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$414, DW_AT_name("all")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$415, DW_AT_name("bit")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("CANMC_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x02)
$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$416, DW_AT_name("MBNR")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_MBNR")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$416, DW_AT_bit_size(0x05)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$417, DW_AT_name("SRES")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_SRES")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$418, DW_AT_name("STM")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_STM")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$419, DW_AT_name("ABO")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_ABO")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$420, DW_AT_name("CDR")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_CDR")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$420, DW_AT_bit_size(0x01)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$421, DW_AT_name("WUBA")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_WUBA")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$421, DW_AT_bit_size(0x01)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$422, DW_AT_name("DBO")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_DBO")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$422, DW_AT_bit_size(0x01)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$423, DW_AT_name("PDR")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_PDR")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$424, DW_AT_name("CCR")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_CCR")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$425, DW_AT_name("SCB")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_SCB")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$426, DW_AT_name("TCC")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_TCC")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$426, DW_AT_bit_size(0x01)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$427, DW_AT_name("MBCC")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_MBCC")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$427, DW_AT_bit_size(0x01)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$428, DW_AT_name("SUSP")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_SUSP")
	.dwattr $C$DW$428, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$428, DW_AT_bit_size(0x01)
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$429, DW_AT_name("rsvd")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$429, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$429, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("CANMC_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x02)
$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$430, DW_AT_name("all")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$431, DW_AT_name("bit")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("CANMDH_BYTES")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x02)
$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$432, DW_AT_name("BYTE7")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_BYTE7")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$432, DW_AT_bit_size(0x08)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$433, DW_AT_name("BYTE6")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_BYTE6")
	.dwattr $C$DW$433, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$433, DW_AT_bit_size(0x08)
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$434, DW_AT_name("BYTE5")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_BYTE5")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$434, DW_AT_bit_size(0x08)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$435, DW_AT_name("BYTE4")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_BYTE4")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$435, DW_AT_bit_size(0x08)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$52, DW_AT_name("CANMDH_REG")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x02)
$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$436, DW_AT_name("all")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$437, DW_AT_name("word")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$438, DW_AT_name("byte")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_byte")
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$53, DW_AT_name("CANMDH_WORDS")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x02)
$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$439, DW_AT_name("LOW_WORD")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_LOW_WORD")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$439, DW_AT_bit_size(0x10)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$440, DW_AT_name("HI_WORD")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_HI_WORD")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$440, DW_AT_bit_size(0x10)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("CANMDL_BYTES")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x02)
$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$441, DW_AT_name("BYTE3")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_BYTE3")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$441, DW_AT_bit_size(0x08)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$442, DW_AT_name("BYTE2")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_BYTE2")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$442, DW_AT_bit_size(0x08)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$443, DW_AT_name("BYTE1")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_BYTE1")
	.dwattr $C$DW$443, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$443, DW_AT_bit_size(0x08)
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$444, DW_AT_name("BYTE0")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_BYTE0")
	.dwattr $C$DW$444, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$444, DW_AT_bit_size(0x08)
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$55	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$55, DW_AT_name("CANMDL_REG")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x02)
$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$445, DW_AT_name("all")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$446, DW_AT_name("word")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$447, DW_AT_name("byte")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_byte")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55


$C$DW$T$56	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$56, DW_AT_name("CANMDL_WORDS")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x02)
$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$448, DW_AT_name("LOW_WORD")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_LOW_WORD")
	.dwattr $C$DW$448, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$448, DW_AT_bit_size(0x10)
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$449, DW_AT_name("HI_WORD")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_HI_WORD")
	.dwattr $C$DW$449, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$449, DW_AT_bit_size(0x10)
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$57	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$57, DW_AT_name("CANMD_BITS")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x02)
$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$450, DW_AT_name("MD0")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_MD0")
	.dwattr $C$DW$450, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$450, DW_AT_bit_size(0x01)
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$451, DW_AT_name("MD1")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_MD1")
	.dwattr $C$DW$451, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$451, DW_AT_bit_size(0x01)
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$452, DW_AT_name("MD2")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_MD2")
	.dwattr $C$DW$452, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$452, DW_AT_bit_size(0x01)
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$453, DW_AT_name("MD3")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_MD3")
	.dwattr $C$DW$453, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$453, DW_AT_bit_size(0x01)
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$454, DW_AT_name("MD4")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_MD4")
	.dwattr $C$DW$454, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$454, DW_AT_bit_size(0x01)
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$455, DW_AT_name("MD5")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_MD5")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$455, DW_AT_bit_size(0x01)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$456, DW_AT_name("MD6")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_MD6")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$456, DW_AT_bit_size(0x01)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$457, DW_AT_name("MD7")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_MD7")
	.dwattr $C$DW$457, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$457, DW_AT_bit_size(0x01)
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$458, DW_AT_name("MD8")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_MD8")
	.dwattr $C$DW$458, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$458, DW_AT_bit_size(0x01)
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$459, DW_AT_name("MD9")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_MD9")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$459, DW_AT_bit_size(0x01)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$460, DW_AT_name("MD10")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_MD10")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$461, DW_AT_name("MD11")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_MD11")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$462, DW_AT_name("MD12")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_MD12")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$462, DW_AT_bit_size(0x01)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$463, DW_AT_name("MD13")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_MD13")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$463, DW_AT_bit_size(0x01)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$464, DW_AT_name("MD14")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_MD14")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$464, DW_AT_bit_size(0x01)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$465, DW_AT_name("MD15")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_MD15")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$465, DW_AT_bit_size(0x01)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$466, DW_AT_name("MD16")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_MD16")
	.dwattr $C$DW$466, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$466, DW_AT_bit_size(0x01)
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$467, DW_AT_name("MD17")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_MD17")
	.dwattr $C$DW$467, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$467, DW_AT_bit_size(0x01)
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$468, DW_AT_name("MD18")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_MD18")
	.dwattr $C$DW$468, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$468, DW_AT_bit_size(0x01)
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$469, DW_AT_name("MD19")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_MD19")
	.dwattr $C$DW$469, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$469, DW_AT_bit_size(0x01)
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$470, DW_AT_name("MD20")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_MD20")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$470, DW_AT_bit_size(0x01)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$471, DW_AT_name("MD21")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_MD21")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$471, DW_AT_bit_size(0x01)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$472, DW_AT_name("MD22")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_MD22")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$473, DW_AT_name("MD23")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_MD23")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$473, DW_AT_bit_size(0x01)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$474, DW_AT_name("MD24")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_MD24")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$474, DW_AT_bit_size(0x01)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$475, DW_AT_name("MD25")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_MD25")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$476, DW_AT_name("MD26")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_MD26")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$476, DW_AT_bit_size(0x01)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$477, DW_AT_name("MD27")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_MD27")
	.dwattr $C$DW$477, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$477, DW_AT_bit_size(0x01)
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$478, DW_AT_name("MD28")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_MD28")
	.dwattr $C$DW$478, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$478, DW_AT_bit_size(0x01)
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$479, DW_AT_name("MD29")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_MD29")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$480, DW_AT_name("MD30")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_MD30")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$480, DW_AT_bit_size(0x01)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$481, DW_AT_name("MD31")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_MD31")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$481, DW_AT_bit_size(0x01)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$58, DW_AT_name("CANMD_REG")
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x02)
$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$482, DW_AT_name("all")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$483, DW_AT_name("bit")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$59, DW_AT_name("CANME_BITS")
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x02)
$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$484, DW_AT_name("ME0")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_ME0")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$484, DW_AT_bit_size(0x01)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$485, DW_AT_name("ME1")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_ME1")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$485, DW_AT_bit_size(0x01)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$486, DW_AT_name("ME2")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_ME2")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$486, DW_AT_bit_size(0x01)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$487, DW_AT_name("ME3")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_ME3")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$487, DW_AT_bit_size(0x01)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$488, DW_AT_name("ME4")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_ME4")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$488, DW_AT_bit_size(0x01)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$489, DW_AT_name("ME5")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_ME5")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$490, DW_AT_name("ME6")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_ME6")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$491, DW_AT_name("ME7")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_ME7")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$491, DW_AT_bit_size(0x01)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$492, DW_AT_name("ME8")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_ME8")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$493, DW_AT_name("ME9")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_ME9")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$494, DW_AT_name("ME10")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_ME10")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$494, DW_AT_bit_size(0x01)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$495, DW_AT_name("ME11")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_ME11")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$495, DW_AT_bit_size(0x01)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$496, DW_AT_name("ME12")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_ME12")
	.dwattr $C$DW$496, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$496, DW_AT_bit_size(0x01)
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$497, DW_AT_name("ME13")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_ME13")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$497, DW_AT_bit_size(0x01)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$498, DW_AT_name("ME14")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_ME14")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$499, DW_AT_name("ME15")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_ME15")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$500, DW_AT_name("ME16")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_ME16")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$501, DW_AT_name("ME17")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_ME17")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$502, DW_AT_name("ME18")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_ME18")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$503, DW_AT_name("ME19")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_ME19")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$504, DW_AT_name("ME20")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_ME20")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$505, DW_AT_name("ME21")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_ME21")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$506, DW_AT_name("ME22")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_ME22")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$507, DW_AT_name("ME23")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_ME23")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$508, DW_AT_name("ME24")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_ME24")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$508, DW_AT_bit_size(0x01)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$509, DW_AT_name("ME25")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_ME25")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$510, DW_AT_name("ME26")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_ME26")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$511, DW_AT_name("ME27")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_ME27")
	.dwattr $C$DW$511, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$511, DW_AT_bit_size(0x01)
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$512, DW_AT_name("ME28")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_ME28")
	.dwattr $C$DW$512, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$512, DW_AT_bit_size(0x01)
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$513, DW_AT_name("ME29")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_ME29")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$513, DW_AT_bit_size(0x01)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$514, DW_AT_name("ME30")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_ME30")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$515, DW_AT_name("ME31")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_ME31")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$60, DW_AT_name("CANME_REG")
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x02)
$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$516, DW_AT_name("all")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$517, DW_AT_name("bit")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$60


$C$DW$T$61	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$61, DW_AT_name("CANMIL_BITS")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x02)
$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$518, DW_AT_name("MIL0")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_MIL0")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$518, DW_AT_bit_size(0x01)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$519, DW_AT_name("MIL1")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_MIL1")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$520, DW_AT_name("MIL2")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_MIL2")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$521, DW_AT_name("MIL3")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_MIL3")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$522, DW_AT_name("MIL4")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_MIL4")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$523, DW_AT_name("MIL5")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_MIL5")
	.dwattr $C$DW$523, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$523, DW_AT_bit_size(0x01)
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$524, DW_AT_name("MIL6")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_MIL6")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$524, DW_AT_bit_size(0x01)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$525, DW_AT_name("MIL7")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_MIL7")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$526, DW_AT_name("MIL8")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_MIL8")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$527, DW_AT_name("MIL9")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_MIL9")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$527, DW_AT_bit_size(0x01)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$528, DW_AT_name("MIL10")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_MIL10")
	.dwattr $C$DW$528, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$528, DW_AT_bit_size(0x01)
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$529, DW_AT_name("MIL11")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_MIL11")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$530, DW_AT_name("MIL12")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_MIL12")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$530, DW_AT_bit_size(0x01)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$531, DW_AT_name("MIL13")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_MIL13")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$531, DW_AT_bit_size(0x01)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$532, DW_AT_name("MIL14")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_MIL14")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$533, DW_AT_name("MIL15")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_MIL15")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$534, DW_AT_name("MIL16")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_MIL16")
	.dwattr $C$DW$534, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$534, DW_AT_bit_size(0x01)
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$535, DW_AT_name("MIL17")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_MIL17")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$535, DW_AT_bit_size(0x01)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$536, DW_AT_name("MIL18")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_MIL18")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$537, DW_AT_name("MIL19")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_MIL19")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$538, DW_AT_name("MIL20")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_MIL20")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$539, DW_AT_name("MIL21")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_MIL21")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$540, DW_AT_name("MIL22")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_MIL22")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$541, DW_AT_name("MIL23")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_MIL23")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$541, DW_AT_bit_size(0x01)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$542, DW_AT_name("MIL24")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_MIL24")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$542, DW_AT_bit_size(0x01)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$543, DW_AT_name("MIL25")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_MIL25")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$543, DW_AT_bit_size(0x01)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$544, DW_AT_name("MIL26")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_MIL26")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$545, DW_AT_name("MIL27")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_MIL27")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$545, DW_AT_bit_size(0x01)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$546, DW_AT_name("MIL28")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_MIL28")
	.dwattr $C$DW$546, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$546, DW_AT_bit_size(0x01)
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$547, DW_AT_name("MIL29")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_MIL29")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$547, DW_AT_bit_size(0x01)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$548, DW_AT_name("MIL30")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_MIL30")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$549, DW_AT_name("MIL31")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_MIL31")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$549, DW_AT_bit_size(0x01)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61


$C$DW$T$62	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$62, DW_AT_name("CANMIL_REG")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x02)
$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$550, DW_AT_name("all")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$551, DW_AT_name("bit")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62


$C$DW$T$63	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$63, DW_AT_name("CANMIM_BITS")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x02)
$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$552, DW_AT_name("MIM0")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_MIM0")
	.dwattr $C$DW$552, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$552, DW_AT_bit_size(0x01)
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$553, DW_AT_name("MIM1")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_MIM1")
	.dwattr $C$DW$553, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$553, DW_AT_bit_size(0x01)
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$554, DW_AT_name("MIM2")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_MIM2")
	.dwattr $C$DW$554, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$554, DW_AT_bit_size(0x01)
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$555, DW_AT_name("MIM3")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_MIM3")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$555, DW_AT_bit_size(0x01)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$556, DW_AT_name("MIM4")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_MIM4")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$556, DW_AT_bit_size(0x01)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$557, DW_AT_name("MIM5")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_MIM5")
	.dwattr $C$DW$557, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$557, DW_AT_bit_size(0x01)
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$558, DW_AT_name("MIM6")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_MIM6")
	.dwattr $C$DW$558, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$558, DW_AT_bit_size(0x01)
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$559, DW_AT_name("MIM7")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_MIM7")
	.dwattr $C$DW$559, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$559, DW_AT_bit_size(0x01)
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$560, DW_AT_name("MIM8")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_MIM8")
	.dwattr $C$DW$560, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$560, DW_AT_bit_size(0x01)
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$561, DW_AT_name("MIM9")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_MIM9")
	.dwattr $C$DW$561, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$561, DW_AT_bit_size(0x01)
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$562, DW_AT_name("MIM10")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_MIM10")
	.dwattr $C$DW$562, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$562, DW_AT_bit_size(0x01)
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$563, DW_AT_name("MIM11")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_MIM11")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$563, DW_AT_bit_size(0x01)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$564, DW_AT_name("MIM12")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_MIM12")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$565, DW_AT_name("MIM13")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_MIM13")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$566, DW_AT_name("MIM14")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_MIM14")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$567, DW_AT_name("MIM15")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_MIM15")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$567, DW_AT_bit_size(0x01)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$568, DW_AT_name("MIM16")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_MIM16")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$568, DW_AT_bit_size(0x01)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$569, DW_AT_name("MIM17")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_MIM17")
	.dwattr $C$DW$569, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$569, DW_AT_bit_size(0x01)
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$570, DW_AT_name("MIM18")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_MIM18")
	.dwattr $C$DW$570, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$570, DW_AT_bit_size(0x01)
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$571, DW_AT_name("MIM19")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_MIM19")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$571, DW_AT_bit_size(0x01)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$572, DW_AT_name("MIM20")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_MIM20")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$572, DW_AT_bit_size(0x01)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$573, DW_AT_name("MIM21")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_MIM21")
	.dwattr $C$DW$573, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$573, DW_AT_bit_size(0x01)
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$574, DW_AT_name("MIM22")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_MIM22")
	.dwattr $C$DW$574, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$574, DW_AT_bit_size(0x01)
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$575, DW_AT_name("MIM23")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_MIM23")
	.dwattr $C$DW$575, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$575, DW_AT_bit_size(0x01)
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$576, DW_AT_name("MIM24")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_MIM24")
	.dwattr $C$DW$576, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$576, DW_AT_bit_size(0x01)
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$577, DW_AT_name("MIM25")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_MIM25")
	.dwattr $C$DW$577, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$577, DW_AT_bit_size(0x01)
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$578, DW_AT_name("MIM26")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_MIM26")
	.dwattr $C$DW$578, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$578, DW_AT_bit_size(0x01)
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$579, DW_AT_name("MIM27")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_MIM27")
	.dwattr $C$DW$579, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$579, DW_AT_bit_size(0x01)
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$580, DW_AT_name("MIM28")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_MIM28")
	.dwattr $C$DW$580, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$580, DW_AT_bit_size(0x01)
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$581, DW_AT_name("MIM29")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_MIM29")
	.dwattr $C$DW$581, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$581, DW_AT_bit_size(0x01)
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$582, DW_AT_name("MIM30")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_MIM30")
	.dwattr $C$DW$582, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$582, DW_AT_bit_size(0x01)
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$583, DW_AT_name("MIM31")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_MIM31")
	.dwattr $C$DW$583, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$583, DW_AT_bit_size(0x01)
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$64, DW_AT_name("CANMIM_REG")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x02)
$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$584, DW_AT_name("all")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$585, DW_AT_name("bit")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$65	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$65, DW_AT_name("CANMSGCTRL_BITS")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x02)
$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$586, DW_AT_name("DLC")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_DLC")
	.dwattr $C$DW$586, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$586, DW_AT_bit_size(0x04)
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$587, DW_AT_name("RTR")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_RTR")
	.dwattr $C$DW$587, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$587, DW_AT_bit_size(0x01)
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$588, DW_AT_name("rsvd1")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$588, DW_AT_bit_size(0x03)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$589, DW_AT_name("TPL")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_TPL")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$589, DW_AT_bit_size(0x05)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$590, DW_AT_name("rsvd2")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$590, DW_AT_bit_size(0x03)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$591, DW_AT_name("rsvd3")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$591, DW_AT_bit_size(0x10)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$66, DW_AT_name("CANMSGCTRL_REG")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x02)
$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$592, DW_AT_name("all")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$593, DW_AT_name("bit")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$67, DW_AT_name("CANMSGID_BITS")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x02)
$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$594, DW_AT_name("EXTMSGID_L")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_EXTMSGID_L")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$594, DW_AT_bit_size(0x10)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$595, DW_AT_name("EXTMSGID_H")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_EXTMSGID_H")
	.dwattr $C$DW$595, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$595, DW_AT_bit_size(0x02)
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$596, DW_AT_name("STDMSGID")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_STDMSGID")
	.dwattr $C$DW$596, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$596, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$597, DW_AT_name("AAM")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_AAM")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$597, DW_AT_bit_size(0x01)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$598, DW_AT_name("AME")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_AME")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$598, DW_AT_bit_size(0x01)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$599, DW_AT_name("IDE")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_IDE")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$599, DW_AT_bit_size(0x01)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$68, DW_AT_name("CANMSGID_REG")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x02)
$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$600, DW_AT_name("all")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$601, DW_AT_name("bit")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("CANOPC_BITS")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x02)
$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$602, DW_AT_name("OPC0")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_OPC0")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$603, DW_AT_name("OPC1")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_OPC1")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$604, DW_AT_name("OPC2")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_OPC2")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$605, DW_AT_name("OPC3")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_OPC3")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$606, DW_AT_name("OPC4")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_OPC4")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$607, DW_AT_name("OPC5")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_OPC5")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$607, DW_AT_bit_size(0x01)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$608, DW_AT_name("OPC6")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_OPC6")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$608, DW_AT_bit_size(0x01)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$609, DW_AT_name("OPC7")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_OPC7")
	.dwattr $C$DW$609, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$609, DW_AT_bit_size(0x01)
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$610, DW_AT_name("OPC8")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_OPC8")
	.dwattr $C$DW$610, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$610, DW_AT_bit_size(0x01)
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$611, DW_AT_name("OPC9")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_OPC9")
	.dwattr $C$DW$611, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$611, DW_AT_bit_size(0x01)
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$612, DW_AT_name("OPC10")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_OPC10")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$612, DW_AT_bit_size(0x01)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$613, DW_AT_name("OPC11")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_OPC11")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$613, DW_AT_bit_size(0x01)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$614, DW_AT_name("OPC12")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_OPC12")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$614, DW_AT_bit_size(0x01)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$615, DW_AT_name("OPC13")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_OPC13")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$615, DW_AT_bit_size(0x01)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$616, DW_AT_name("OPC14")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_OPC14")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$616, DW_AT_bit_size(0x01)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$617, DW_AT_name("OPC15")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_OPC15")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$617, DW_AT_bit_size(0x01)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$618, DW_AT_name("OPC16")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_OPC16")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$618, DW_AT_bit_size(0x01)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$619, DW_AT_name("OPC17")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_OPC17")
	.dwattr $C$DW$619, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$619, DW_AT_bit_size(0x01)
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$620, DW_AT_name("OPC18")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_OPC18")
	.dwattr $C$DW$620, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$620, DW_AT_bit_size(0x01)
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$621, DW_AT_name("OPC19")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_OPC19")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$621, DW_AT_bit_size(0x01)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$622, DW_AT_name("OPC20")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_OPC20")
	.dwattr $C$DW$622, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$622, DW_AT_bit_size(0x01)
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$623, DW_AT_name("OPC21")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_OPC21")
	.dwattr $C$DW$623, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$623, DW_AT_bit_size(0x01)
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$624, DW_AT_name("OPC22")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_OPC22")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$624, DW_AT_bit_size(0x01)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$625, DW_AT_name("OPC23")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_OPC23")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$625, DW_AT_bit_size(0x01)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$626, DW_AT_name("OPC24")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_OPC24")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$626, DW_AT_bit_size(0x01)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$627, DW_AT_name("OPC25")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_OPC25")
	.dwattr $C$DW$627, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$627, DW_AT_bit_size(0x01)
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$628, DW_AT_name("OPC26")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_OPC26")
	.dwattr $C$DW$628, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$628, DW_AT_bit_size(0x01)
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$629, DW_AT_name("OPC27")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_OPC27")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$629, DW_AT_bit_size(0x01)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$630, DW_AT_name("OPC28")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_OPC28")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$630, DW_AT_bit_size(0x01)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$631, DW_AT_name("OPC29")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_OPC29")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$631, DW_AT_bit_size(0x01)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$632, DW_AT_name("OPC30")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_OPC30")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$632, DW_AT_bit_size(0x01)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$633, DW_AT_name("OPC31")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_OPC31")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$633, DW_AT_bit_size(0x01)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69


$C$DW$T$70	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$70, DW_AT_name("CANOPC_REG")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x02)
$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$634, DW_AT_name("all")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$635, DW_AT_name("bit")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("CANREC_BITS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x02)
$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$636, DW_AT_name("REC")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_REC")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$636, DW_AT_bit_size(0x08)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$637, DW_AT_name("rsvd1")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$637, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$637, DW_AT_bit_size(0x08)
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$638, DW_AT_name("rsvd2")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$638, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$638, DW_AT_bit_size(0x10)
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$72, DW_AT_name("CANREC_REG")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x02)
$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$639, DW_AT_name("all")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$640, DW_AT_name("bit")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$73, DW_AT_name("CANRFP_BITS")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x02)
$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$641, DW_AT_name("RFP0")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_RFP0")
	.dwattr $C$DW$641, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$641, DW_AT_bit_size(0x01)
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$642, DW_AT_name("RFP1")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_RFP1")
	.dwattr $C$DW$642, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$642, DW_AT_bit_size(0x01)
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$643, DW_AT_name("RFP2")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_RFP2")
	.dwattr $C$DW$643, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$643, DW_AT_bit_size(0x01)
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$644, DW_AT_name("RFP3")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_RFP3")
	.dwattr $C$DW$644, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$644, DW_AT_bit_size(0x01)
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$645, DW_AT_name("RFP4")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_RFP4")
	.dwattr $C$DW$645, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$645, DW_AT_bit_size(0x01)
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$646, DW_AT_name("RFP5")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_RFP5")
	.dwattr $C$DW$646, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$646, DW_AT_bit_size(0x01)
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$647, DW_AT_name("RFP6")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_RFP6")
	.dwattr $C$DW$647, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$647, DW_AT_bit_size(0x01)
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$648, DW_AT_name("RFP7")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_RFP7")
	.dwattr $C$DW$648, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$648, DW_AT_bit_size(0x01)
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$649, DW_AT_name("RFP8")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_RFP8")
	.dwattr $C$DW$649, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$649, DW_AT_bit_size(0x01)
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$650, DW_AT_name("RFP9")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_RFP9")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$651, DW_AT_name("RFP10")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_RFP10")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$651, DW_AT_bit_size(0x01)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$652, DW_AT_name("RFP11")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_RFP11")
	.dwattr $C$DW$652, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$652, DW_AT_bit_size(0x01)
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$653, DW_AT_name("RFP12")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_RFP12")
	.dwattr $C$DW$653, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$653, DW_AT_bit_size(0x01)
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$654, DW_AT_name("RFP13")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_RFP13")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$655, DW_AT_name("RFP14")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_RFP14")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$656, DW_AT_name("RFP15")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_RFP15")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$657, DW_AT_name("RFP16")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_RFP16")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$658, DW_AT_name("RFP17")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_RFP17")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$659, DW_AT_name("RFP18")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_RFP18")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$660, DW_AT_name("RFP19")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_RFP19")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$661, DW_AT_name("RFP20")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_RFP20")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$662, DW_AT_name("RFP21")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_RFP21")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$663, DW_AT_name("RFP22")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_RFP22")
	.dwattr $C$DW$663, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$663, DW_AT_bit_size(0x01)
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$664, DW_AT_name("RFP23")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_RFP23")
	.dwattr $C$DW$664, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$664, DW_AT_bit_size(0x01)
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$665, DW_AT_name("RFP24")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_RFP24")
	.dwattr $C$DW$665, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$665, DW_AT_bit_size(0x01)
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$666, DW_AT_name("RFP25")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_RFP25")
	.dwattr $C$DW$666, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$666, DW_AT_bit_size(0x01)
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$667, DW_AT_name("RFP26")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_RFP26")
	.dwattr $C$DW$667, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$667, DW_AT_bit_size(0x01)
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$668, DW_AT_name("RFP27")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_RFP27")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$668, DW_AT_bit_size(0x01)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$669, DW_AT_name("RFP28")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_RFP28")
	.dwattr $C$DW$669, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$669, DW_AT_bit_size(0x01)
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$670, DW_AT_name("RFP29")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_RFP29")
	.dwattr $C$DW$670, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$670, DW_AT_bit_size(0x01)
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$671, DW_AT_name("RFP30")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_RFP30")
	.dwattr $C$DW$671, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$671, DW_AT_bit_size(0x01)
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$672, DW_AT_name("RFP31")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_RFP31")
	.dwattr $C$DW$672, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$672, DW_AT_bit_size(0x01)
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$74, DW_AT_name("CANRFP_REG")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x02)
$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$673, DW_AT_name("all")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$674, DW_AT_name("bit")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74


$C$DW$T$75	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$75, DW_AT_name("CANRIOC_BITS")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x02)
$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$675, DW_AT_name("rsvd1")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$675, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$675, DW_AT_bit_size(0x03)
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$676, DW_AT_name("RXFUNC")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_RXFUNC")
	.dwattr $C$DW$676, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$676, DW_AT_bit_size(0x01)
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$677, DW_AT_name("rsvd2")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$677, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$677, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$678, DW_AT_name("rsvd3")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$678, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$678, DW_AT_bit_size(0x10)
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75


$C$DW$T$76	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$76, DW_AT_name("CANRIOC_REG")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x02)
$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$679, DW_AT_name("all")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$680, DW_AT_name("bit")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76


$C$DW$T$77	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$77, DW_AT_name("CANRML_BITS")
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x02)
$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$681, DW_AT_name("RML0")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_RML0")
	.dwattr $C$DW$681, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$681, DW_AT_bit_size(0x01)
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$682, DW_AT_name("RML1")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_RML1")
	.dwattr $C$DW$682, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$682, DW_AT_bit_size(0x01)
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$683, DW_AT_name("RML2")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_RML2")
	.dwattr $C$DW$683, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$683, DW_AT_bit_size(0x01)
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$684, DW_AT_name("RML3")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_RML3")
	.dwattr $C$DW$684, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$684, DW_AT_bit_size(0x01)
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$685, DW_AT_name("RML4")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_RML4")
	.dwattr $C$DW$685, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$685, DW_AT_bit_size(0x01)
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$686, DW_AT_name("RML5")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_RML5")
	.dwattr $C$DW$686, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$686, DW_AT_bit_size(0x01)
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$687, DW_AT_name("RML6")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_RML6")
	.dwattr $C$DW$687, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$687, DW_AT_bit_size(0x01)
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$688, DW_AT_name("RML7")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_RML7")
	.dwattr $C$DW$688, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$688, DW_AT_bit_size(0x01)
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$689, DW_AT_name("RML8")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_RML8")
	.dwattr $C$DW$689, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$689, DW_AT_bit_size(0x01)
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$690, DW_AT_name("RML9")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_RML9")
	.dwattr $C$DW$690, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$690, DW_AT_bit_size(0x01)
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$691, DW_AT_name("RML10")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_RML10")
	.dwattr $C$DW$691, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$691, DW_AT_bit_size(0x01)
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$692, DW_AT_name("RML11")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_RML11")
	.dwattr $C$DW$692, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$692, DW_AT_bit_size(0x01)
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$693, DW_AT_name("RML12")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_RML12")
	.dwattr $C$DW$693, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$693, DW_AT_bit_size(0x01)
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$694, DW_AT_name("RML13")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_RML13")
	.dwattr $C$DW$694, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$694, DW_AT_bit_size(0x01)
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$695, DW_AT_name("RML14")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_RML14")
	.dwattr $C$DW$695, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$695, DW_AT_bit_size(0x01)
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$696, DW_AT_name("RML15")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_RML15")
	.dwattr $C$DW$696, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$696, DW_AT_bit_size(0x01)
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$697, DW_AT_name("RML16")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_RML16")
	.dwattr $C$DW$697, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$697, DW_AT_bit_size(0x01)
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$698, DW_AT_name("RML17")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_RML17")
	.dwattr $C$DW$698, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$698, DW_AT_bit_size(0x01)
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$699, DW_AT_name("RML18")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_RML18")
	.dwattr $C$DW$699, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$699, DW_AT_bit_size(0x01)
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$700, DW_AT_name("RML19")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_RML19")
	.dwattr $C$DW$700, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$700, DW_AT_bit_size(0x01)
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$701, DW_AT_name("RML20")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_RML20")
	.dwattr $C$DW$701, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$701, DW_AT_bit_size(0x01)
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$702, DW_AT_name("RML21")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_RML21")
	.dwattr $C$DW$702, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$702, DW_AT_bit_size(0x01)
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$703, DW_AT_name("RML22")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_RML22")
	.dwattr $C$DW$703, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$703, DW_AT_bit_size(0x01)
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$704, DW_AT_name("RML23")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_RML23")
	.dwattr $C$DW$704, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$704, DW_AT_bit_size(0x01)
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$705, DW_AT_name("RML24")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_RML24")
	.dwattr $C$DW$705, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$705, DW_AT_bit_size(0x01)
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$706, DW_AT_name("RML25")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_RML25")
	.dwattr $C$DW$706, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$706, DW_AT_bit_size(0x01)
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$707, DW_AT_name("RML26")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_RML26")
	.dwattr $C$DW$707, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$707, DW_AT_bit_size(0x01)
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$708, DW_AT_name("RML27")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_RML27")
	.dwattr $C$DW$708, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$708, DW_AT_bit_size(0x01)
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$709, DW_AT_name("RML28")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_RML28")
	.dwattr $C$DW$709, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$709, DW_AT_bit_size(0x01)
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$710, DW_AT_name("RML29")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_RML29")
	.dwattr $C$DW$710, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$710, DW_AT_bit_size(0x01)
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$711, DW_AT_name("RML30")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_RML30")
	.dwattr $C$DW$711, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$711, DW_AT_bit_size(0x01)
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$712, DW_AT_name("RML31")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_RML31")
	.dwattr $C$DW$712, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$712, DW_AT_bit_size(0x01)
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$77


$C$DW$T$78	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$78, DW_AT_name("CANRML_REG")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x02)
$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$713, DW_AT_name("all")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$714, DW_AT_name("bit")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78


$C$DW$T$79	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$79, DW_AT_name("CANRMP_BITS")
	.dwattr $C$DW$T$79, DW_AT_byte_size(0x02)
$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$715, DW_AT_name("RMP0")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_RMP0")
	.dwattr $C$DW$715, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$715, DW_AT_bit_size(0x01)
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$716, DW_AT_name("RMP1")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_RMP1")
	.dwattr $C$DW$716, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$716, DW_AT_bit_size(0x01)
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$717, DW_AT_name("RMP2")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_RMP2")
	.dwattr $C$DW$717, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$717, DW_AT_bit_size(0x01)
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$718, DW_AT_name("RMP3")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_RMP3")
	.dwattr $C$DW$718, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$718, DW_AT_bit_size(0x01)
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$719, DW_AT_name("RMP4")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_RMP4")
	.dwattr $C$DW$719, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$719, DW_AT_bit_size(0x01)
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$720, DW_AT_name("RMP5")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_RMP5")
	.dwattr $C$DW$720, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$720, DW_AT_bit_size(0x01)
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$721, DW_AT_name("RMP6")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_RMP6")
	.dwattr $C$DW$721, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$721, DW_AT_bit_size(0x01)
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$722	.dwtag  DW_TAG_member
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$722, DW_AT_name("RMP7")
	.dwattr $C$DW$722, DW_AT_TI_symbol_name("_RMP7")
	.dwattr $C$DW$722, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$722, DW_AT_bit_size(0x01)
	.dwattr $C$DW$722, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$722, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$723, DW_AT_name("RMP8")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_RMP8")
	.dwattr $C$DW$723, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$723, DW_AT_bit_size(0x01)
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$724	.dwtag  DW_TAG_member
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$724, DW_AT_name("RMP9")
	.dwattr $C$DW$724, DW_AT_TI_symbol_name("_RMP9")
	.dwattr $C$DW$724, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$724, DW_AT_bit_size(0x01)
	.dwattr $C$DW$724, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$724, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$725, DW_AT_name("RMP10")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_RMP10")
	.dwattr $C$DW$725, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$725, DW_AT_bit_size(0x01)
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$726, DW_AT_name("RMP11")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_RMP11")
	.dwattr $C$DW$726, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$726, DW_AT_bit_size(0x01)
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$727, DW_AT_name("RMP12")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_RMP12")
	.dwattr $C$DW$727, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$727, DW_AT_bit_size(0x01)
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$728, DW_AT_name("RMP13")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_RMP13")
	.dwattr $C$DW$728, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$728, DW_AT_bit_size(0x01)
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$729, DW_AT_name("RMP14")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_RMP14")
	.dwattr $C$DW$729, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$729, DW_AT_bit_size(0x01)
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$730	.dwtag  DW_TAG_member
	.dwattr $C$DW$730, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$730, DW_AT_name("RMP15")
	.dwattr $C$DW$730, DW_AT_TI_symbol_name("_RMP15")
	.dwattr $C$DW$730, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$730, DW_AT_bit_size(0x01)
	.dwattr $C$DW$730, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$730, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$731, DW_AT_name("RMP16")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_RMP16")
	.dwattr $C$DW$731, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$731, DW_AT_bit_size(0x01)
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$732, DW_AT_name("RMP17")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_RMP17")
	.dwattr $C$DW$732, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$732, DW_AT_bit_size(0x01)
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$733, DW_AT_name("RMP18")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_RMP18")
	.dwattr $C$DW$733, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$733, DW_AT_bit_size(0x01)
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$734, DW_AT_name("RMP19")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_RMP19")
	.dwattr $C$DW$734, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$734, DW_AT_bit_size(0x01)
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$735, DW_AT_name("RMP20")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_RMP20")
	.dwattr $C$DW$735, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$735, DW_AT_bit_size(0x01)
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$736, DW_AT_name("RMP21")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_RMP21")
	.dwattr $C$DW$736, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$736, DW_AT_bit_size(0x01)
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$737, DW_AT_name("RMP22")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_RMP22")
	.dwattr $C$DW$737, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$737, DW_AT_bit_size(0x01)
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$738, DW_AT_name("RMP23")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_RMP23")
	.dwattr $C$DW$738, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$738, DW_AT_bit_size(0x01)
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$739, DW_AT_name("RMP24")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_RMP24")
	.dwattr $C$DW$739, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$739, DW_AT_bit_size(0x01)
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$740, DW_AT_name("RMP25")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_RMP25")
	.dwattr $C$DW$740, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$740, DW_AT_bit_size(0x01)
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$741, DW_AT_name("RMP26")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_RMP26")
	.dwattr $C$DW$741, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$741, DW_AT_bit_size(0x01)
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$742, DW_AT_name("RMP27")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_RMP27")
	.dwattr $C$DW$742, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$742, DW_AT_bit_size(0x01)
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$743, DW_AT_name("RMP28")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_RMP28")
	.dwattr $C$DW$743, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$743, DW_AT_bit_size(0x01)
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$744, DW_AT_name("RMP29")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_RMP29")
	.dwattr $C$DW$744, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$744, DW_AT_bit_size(0x01)
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$745, DW_AT_name("RMP30")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_RMP30")
	.dwattr $C$DW$745, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$745, DW_AT_bit_size(0x01)
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$746, DW_AT_name("RMP31")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_RMP31")
	.dwattr $C$DW$746, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$746, DW_AT_bit_size(0x01)
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$79


$C$DW$T$80	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$80, DW_AT_name("CANRMP_REG")
	.dwattr $C$DW$T$80, DW_AT_byte_size(0x02)
$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$747, DW_AT_name("all")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$748, DW_AT_name("bit")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$80


$C$DW$T$81	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$81, DW_AT_name("CANTA_BITS")
	.dwattr $C$DW$T$81, DW_AT_byte_size(0x02)
$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$749, DW_AT_name("TA0")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_TA0")
	.dwattr $C$DW$749, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$749, DW_AT_bit_size(0x01)
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$750, DW_AT_name("TA1")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_TA1")
	.dwattr $C$DW$750, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$750, DW_AT_bit_size(0x01)
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$751, DW_AT_name("TA2")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_TA2")
	.dwattr $C$DW$751, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$751, DW_AT_bit_size(0x01)
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$752, DW_AT_name("TA3")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_TA3")
	.dwattr $C$DW$752, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$752, DW_AT_bit_size(0x01)
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$753, DW_AT_name("TA4")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_TA4")
	.dwattr $C$DW$753, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$753, DW_AT_bit_size(0x01)
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$754, DW_AT_name("TA5")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_TA5")
	.dwattr $C$DW$754, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$754, DW_AT_bit_size(0x01)
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$755, DW_AT_name("TA6")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_TA6")
	.dwattr $C$DW$755, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$755, DW_AT_bit_size(0x01)
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$756, DW_AT_name("TA7")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_TA7")
	.dwattr $C$DW$756, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$756, DW_AT_bit_size(0x01)
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$757, DW_AT_name("TA8")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_TA8")
	.dwattr $C$DW$757, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$757, DW_AT_bit_size(0x01)
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$758, DW_AT_name("TA9")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_TA9")
	.dwattr $C$DW$758, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$758, DW_AT_bit_size(0x01)
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$759, DW_AT_name("TA10")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_TA10")
	.dwattr $C$DW$759, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$759, DW_AT_bit_size(0x01)
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$760, DW_AT_name("TA11")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_TA11")
	.dwattr $C$DW$760, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$760, DW_AT_bit_size(0x01)
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$761, DW_AT_name("TA12")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_TA12")
	.dwattr $C$DW$761, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$761, DW_AT_bit_size(0x01)
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$762, DW_AT_name("TA13")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_TA13")
	.dwattr $C$DW$762, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$762, DW_AT_bit_size(0x01)
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$763, DW_AT_name("TA14")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_TA14")
	.dwattr $C$DW$763, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$763, DW_AT_bit_size(0x01)
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$764, DW_AT_name("TA15")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_TA15")
	.dwattr $C$DW$764, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$764, DW_AT_bit_size(0x01)
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$765, DW_AT_name("TA16")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_TA16")
	.dwattr $C$DW$765, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$765, DW_AT_bit_size(0x01)
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$766, DW_AT_name("TA17")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_TA17")
	.dwattr $C$DW$766, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$766, DW_AT_bit_size(0x01)
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$767, DW_AT_name("TA18")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_TA18")
	.dwattr $C$DW$767, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$767, DW_AT_bit_size(0x01)
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$768, DW_AT_name("TA19")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_TA19")
	.dwattr $C$DW$768, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$768, DW_AT_bit_size(0x01)
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$769, DW_AT_name("TA20")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_TA20")
	.dwattr $C$DW$769, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$769, DW_AT_bit_size(0x01)
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$770, DW_AT_name("TA21")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_TA21")
	.dwattr $C$DW$770, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$770, DW_AT_bit_size(0x01)
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$771, DW_AT_name("TA22")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_TA22")
	.dwattr $C$DW$771, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$771, DW_AT_bit_size(0x01)
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$772, DW_AT_name("TA23")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_TA23")
	.dwattr $C$DW$772, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$772, DW_AT_bit_size(0x01)
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$773, DW_AT_name("TA24")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_TA24")
	.dwattr $C$DW$773, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$773, DW_AT_bit_size(0x01)
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$774, DW_AT_name("TA25")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_TA25")
	.dwattr $C$DW$774, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$774, DW_AT_bit_size(0x01)
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$775, DW_AT_name("TA26")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_TA26")
	.dwattr $C$DW$775, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$775, DW_AT_bit_size(0x01)
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$776, DW_AT_name("TA27")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_TA27")
	.dwattr $C$DW$776, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$776, DW_AT_bit_size(0x01)
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$777, DW_AT_name("TA28")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_TA28")
	.dwattr $C$DW$777, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$777, DW_AT_bit_size(0x01)
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$778, DW_AT_name("TA29")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_TA29")
	.dwattr $C$DW$778, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$778, DW_AT_bit_size(0x01)
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$779, DW_AT_name("TA30")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_TA30")
	.dwattr $C$DW$779, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$779, DW_AT_bit_size(0x01)
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$780, DW_AT_name("TA31")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_TA31")
	.dwattr $C$DW$780, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$780, DW_AT_bit_size(0x01)
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$81


$C$DW$T$82	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$82, DW_AT_name("CANTA_REG")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x02)
$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$781, DW_AT_name("all")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$782, DW_AT_name("bit")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82


$C$DW$T$83	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$83, DW_AT_name("CANTEC_BITS")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x02)
$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$783, DW_AT_name("TEC")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_TEC")
	.dwattr $C$DW$783, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$783, DW_AT_bit_size(0x08)
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$784, DW_AT_name("rsvd1")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$784, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$784, DW_AT_bit_size(0x08)
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$785, DW_AT_name("rsvd2")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$785, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$785, DW_AT_bit_size(0x10)
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$84, DW_AT_name("CANTEC_REG")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x02)
$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$786, DW_AT_name("all")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$787, DW_AT_name("bit")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$85, DW_AT_name("CANTIOC_BITS")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x02)
$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$788, DW_AT_name("rsvd1")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$788, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$788, DW_AT_bit_size(0x03)
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$789, DW_AT_name("TXFUNC")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_TXFUNC")
	.dwattr $C$DW$789, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$789, DW_AT_bit_size(0x01)
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$790, DW_AT_name("rsvd2")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$790, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$790, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$791, DW_AT_name("rsvd3")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$791, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$791, DW_AT_bit_size(0x10)
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$86, DW_AT_name("CANTIOC_REG")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x02)
$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$792, DW_AT_name("all")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$793, DW_AT_name("bit")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86


$C$DW$T$87	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$87, DW_AT_name("CANTOC_BITS")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x02)
$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$794, DW_AT_name("TOC0")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_TOC0")
	.dwattr $C$DW$794, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$794, DW_AT_bit_size(0x01)
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$795, DW_AT_name("TOC1")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_TOC1")
	.dwattr $C$DW$795, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$795, DW_AT_bit_size(0x01)
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$796, DW_AT_name("TOC2")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_TOC2")
	.dwattr $C$DW$796, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$796, DW_AT_bit_size(0x01)
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$797, DW_AT_name("TOC3")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_TOC3")
	.dwattr $C$DW$797, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$797, DW_AT_bit_size(0x01)
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$798, DW_AT_name("TOC4")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_TOC4")
	.dwattr $C$DW$798, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$798, DW_AT_bit_size(0x01)
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$799, DW_AT_name("TOC5")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_TOC5")
	.dwattr $C$DW$799, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$799, DW_AT_bit_size(0x01)
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$800, DW_AT_name("TOC6")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_TOC6")
	.dwattr $C$DW$800, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$800, DW_AT_bit_size(0x01)
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$801, DW_AT_name("TOC7")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_TOC7")
	.dwattr $C$DW$801, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$801, DW_AT_bit_size(0x01)
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$802, DW_AT_name("TOC8")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_TOC8")
	.dwattr $C$DW$802, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$802, DW_AT_bit_size(0x01)
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$803, DW_AT_name("TOC9")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_TOC9")
	.dwattr $C$DW$803, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$803, DW_AT_bit_size(0x01)
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$804, DW_AT_name("TOC10")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_TOC10")
	.dwattr $C$DW$804, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$804, DW_AT_bit_size(0x01)
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$805, DW_AT_name("TOC11")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_TOC11")
	.dwattr $C$DW$805, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$805, DW_AT_bit_size(0x01)
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$806, DW_AT_name("TOC12")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_TOC12")
	.dwattr $C$DW$806, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$806, DW_AT_bit_size(0x01)
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$807, DW_AT_name("TOC13")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_TOC13")
	.dwattr $C$DW$807, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$807, DW_AT_bit_size(0x01)
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$808, DW_AT_name("TOC14")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_TOC14")
	.dwattr $C$DW$808, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$808, DW_AT_bit_size(0x01)
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$809, DW_AT_name("TOC15")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_TOC15")
	.dwattr $C$DW$809, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$809, DW_AT_bit_size(0x01)
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$810, DW_AT_name("TOC16")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_TOC16")
	.dwattr $C$DW$810, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$810, DW_AT_bit_size(0x01)
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$811, DW_AT_name("TOC17")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_TOC17")
	.dwattr $C$DW$811, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$811, DW_AT_bit_size(0x01)
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$812, DW_AT_name("TOC18")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_TOC18")
	.dwattr $C$DW$812, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$812, DW_AT_bit_size(0x01)
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$813, DW_AT_name("TOC19")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_TOC19")
	.dwattr $C$DW$813, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$813, DW_AT_bit_size(0x01)
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$814, DW_AT_name("TOC20")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_TOC20")
	.dwattr $C$DW$814, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$814, DW_AT_bit_size(0x01)
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$815, DW_AT_name("TOC21")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_TOC21")
	.dwattr $C$DW$815, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$815, DW_AT_bit_size(0x01)
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$816, DW_AT_name("TOC22")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_TOC22")
	.dwattr $C$DW$816, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$816, DW_AT_bit_size(0x01)
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$817, DW_AT_name("TOC23")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_TOC23")
	.dwattr $C$DW$817, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$817, DW_AT_bit_size(0x01)
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$818, DW_AT_name("TOC24")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_TOC24")
	.dwattr $C$DW$818, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$818, DW_AT_bit_size(0x01)
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$819, DW_AT_name("TOC25")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_TOC25")
	.dwattr $C$DW$819, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$819, DW_AT_bit_size(0x01)
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$820, DW_AT_name("TOC26")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_TOC26")
	.dwattr $C$DW$820, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$820, DW_AT_bit_size(0x01)
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$821, DW_AT_name("TOC27")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_TOC27")
	.dwattr $C$DW$821, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$821, DW_AT_bit_size(0x01)
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$822, DW_AT_name("TOC28")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_TOC28")
	.dwattr $C$DW$822, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$822, DW_AT_bit_size(0x01)
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$823, DW_AT_name("TOC29")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_TOC29")
	.dwattr $C$DW$823, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$823, DW_AT_bit_size(0x01)
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$824, DW_AT_name("TOC30")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_TOC30")
	.dwattr $C$DW$824, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$824, DW_AT_bit_size(0x01)
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$825, DW_AT_name("TOC31")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_TOC31")
	.dwattr $C$DW$825, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$825, DW_AT_bit_size(0x01)
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$88, DW_AT_name("CANTOC_REG")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x02)
$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$826, DW_AT_name("all")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$827, DW_AT_name("bit")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$89, DW_AT_name("CANTOS_BITS")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x02)
$C$DW$828	.dwtag  DW_TAG_member
	.dwattr $C$DW$828, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$828, DW_AT_name("TOS0")
	.dwattr $C$DW$828, DW_AT_TI_symbol_name("_TOS0")
	.dwattr $C$DW$828, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$828, DW_AT_bit_size(0x01)
	.dwattr $C$DW$828, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$828, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$829, DW_AT_name("TOS1")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_TOS1")
	.dwattr $C$DW$829, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$829, DW_AT_bit_size(0x01)
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$830, DW_AT_name("TOS2")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_TOS2")
	.dwattr $C$DW$830, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$830, DW_AT_bit_size(0x01)
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$831, DW_AT_name("TOS3")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_TOS3")
	.dwattr $C$DW$831, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$831, DW_AT_bit_size(0x01)
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$832	.dwtag  DW_TAG_member
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$832, DW_AT_name("TOS4")
	.dwattr $C$DW$832, DW_AT_TI_symbol_name("_TOS4")
	.dwattr $C$DW$832, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$832, DW_AT_bit_size(0x01)
	.dwattr $C$DW$832, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$832, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$833	.dwtag  DW_TAG_member
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$833, DW_AT_name("TOS5")
	.dwattr $C$DW$833, DW_AT_TI_symbol_name("_TOS5")
	.dwattr $C$DW$833, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$833, DW_AT_bit_size(0x01)
	.dwattr $C$DW$833, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$833, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$834	.dwtag  DW_TAG_member
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$834, DW_AT_name("TOS6")
	.dwattr $C$DW$834, DW_AT_TI_symbol_name("_TOS6")
	.dwattr $C$DW$834, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$834, DW_AT_bit_size(0x01)
	.dwattr $C$DW$834, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$834, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$835	.dwtag  DW_TAG_member
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$835, DW_AT_name("TOS7")
	.dwattr $C$DW$835, DW_AT_TI_symbol_name("_TOS7")
	.dwattr $C$DW$835, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$835, DW_AT_bit_size(0x01)
	.dwattr $C$DW$835, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$835, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$836, DW_AT_name("TOS8")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_TOS8")
	.dwattr $C$DW$836, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$836, DW_AT_bit_size(0x01)
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$837, DW_AT_name("TOS9")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_TOS9")
	.dwattr $C$DW$837, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$837, DW_AT_bit_size(0x01)
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$838, DW_AT_name("TOS10")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_TOS10")
	.dwattr $C$DW$838, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$838, DW_AT_bit_size(0x01)
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$839, DW_AT_name("TOS11")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_TOS11")
	.dwattr $C$DW$839, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$839, DW_AT_bit_size(0x01)
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$840	.dwtag  DW_TAG_member
	.dwattr $C$DW$840, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$840, DW_AT_name("TOS12")
	.dwattr $C$DW$840, DW_AT_TI_symbol_name("_TOS12")
	.dwattr $C$DW$840, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$840, DW_AT_bit_size(0x01)
	.dwattr $C$DW$840, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$840, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$841	.dwtag  DW_TAG_member
	.dwattr $C$DW$841, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$841, DW_AT_name("TOS13")
	.dwattr $C$DW$841, DW_AT_TI_symbol_name("_TOS13")
	.dwattr $C$DW$841, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$841, DW_AT_bit_size(0x01)
	.dwattr $C$DW$841, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$841, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$842	.dwtag  DW_TAG_member
	.dwattr $C$DW$842, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$842, DW_AT_name("TOS14")
	.dwattr $C$DW$842, DW_AT_TI_symbol_name("_TOS14")
	.dwattr $C$DW$842, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$842, DW_AT_bit_size(0x01)
	.dwattr $C$DW$842, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$842, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$843	.dwtag  DW_TAG_member
	.dwattr $C$DW$843, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$843, DW_AT_name("TOS15")
	.dwattr $C$DW$843, DW_AT_TI_symbol_name("_TOS15")
	.dwattr $C$DW$843, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$843, DW_AT_bit_size(0x01)
	.dwattr $C$DW$843, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$843, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$844	.dwtag  DW_TAG_member
	.dwattr $C$DW$844, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$844, DW_AT_name("TOS16")
	.dwattr $C$DW$844, DW_AT_TI_symbol_name("_TOS16")
	.dwattr $C$DW$844, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$844, DW_AT_bit_size(0x01)
	.dwattr $C$DW$844, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$844, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$845	.dwtag  DW_TAG_member
	.dwattr $C$DW$845, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$845, DW_AT_name("TOS17")
	.dwattr $C$DW$845, DW_AT_TI_symbol_name("_TOS17")
	.dwattr $C$DW$845, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$845, DW_AT_bit_size(0x01)
	.dwattr $C$DW$845, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$845, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$846	.dwtag  DW_TAG_member
	.dwattr $C$DW$846, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$846, DW_AT_name("TOS18")
	.dwattr $C$DW$846, DW_AT_TI_symbol_name("_TOS18")
	.dwattr $C$DW$846, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$846, DW_AT_bit_size(0x01)
	.dwattr $C$DW$846, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$846, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$847	.dwtag  DW_TAG_member
	.dwattr $C$DW$847, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$847, DW_AT_name("TOS19")
	.dwattr $C$DW$847, DW_AT_TI_symbol_name("_TOS19")
	.dwattr $C$DW$847, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$847, DW_AT_bit_size(0x01)
	.dwattr $C$DW$847, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$847, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$848	.dwtag  DW_TAG_member
	.dwattr $C$DW$848, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$848, DW_AT_name("TOS20")
	.dwattr $C$DW$848, DW_AT_TI_symbol_name("_TOS20")
	.dwattr $C$DW$848, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$848, DW_AT_bit_size(0x01)
	.dwattr $C$DW$848, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$848, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$849	.dwtag  DW_TAG_member
	.dwattr $C$DW$849, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$849, DW_AT_name("TOS21")
	.dwattr $C$DW$849, DW_AT_TI_symbol_name("_TOS21")
	.dwattr $C$DW$849, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$849, DW_AT_bit_size(0x01)
	.dwattr $C$DW$849, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$849, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$850	.dwtag  DW_TAG_member
	.dwattr $C$DW$850, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$850, DW_AT_name("TOS22")
	.dwattr $C$DW$850, DW_AT_TI_symbol_name("_TOS22")
	.dwattr $C$DW$850, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$850, DW_AT_bit_size(0x01)
	.dwattr $C$DW$850, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$850, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$851	.dwtag  DW_TAG_member
	.dwattr $C$DW$851, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$851, DW_AT_name("TOS23")
	.dwattr $C$DW$851, DW_AT_TI_symbol_name("_TOS23")
	.dwattr $C$DW$851, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$851, DW_AT_bit_size(0x01)
	.dwattr $C$DW$851, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$851, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$852	.dwtag  DW_TAG_member
	.dwattr $C$DW$852, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$852, DW_AT_name("TOS24")
	.dwattr $C$DW$852, DW_AT_TI_symbol_name("_TOS24")
	.dwattr $C$DW$852, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$852, DW_AT_bit_size(0x01)
	.dwattr $C$DW$852, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$852, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$853	.dwtag  DW_TAG_member
	.dwattr $C$DW$853, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$853, DW_AT_name("TOS25")
	.dwattr $C$DW$853, DW_AT_TI_symbol_name("_TOS25")
	.dwattr $C$DW$853, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$853, DW_AT_bit_size(0x01)
	.dwattr $C$DW$853, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$853, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$854	.dwtag  DW_TAG_member
	.dwattr $C$DW$854, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$854, DW_AT_name("TOS26")
	.dwattr $C$DW$854, DW_AT_TI_symbol_name("_TOS26")
	.dwattr $C$DW$854, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$854, DW_AT_bit_size(0x01)
	.dwattr $C$DW$854, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$854, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$855	.dwtag  DW_TAG_member
	.dwattr $C$DW$855, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$855, DW_AT_name("TOS27")
	.dwattr $C$DW$855, DW_AT_TI_symbol_name("_TOS27")
	.dwattr $C$DW$855, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$855, DW_AT_bit_size(0x01)
	.dwattr $C$DW$855, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$855, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$856	.dwtag  DW_TAG_member
	.dwattr $C$DW$856, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$856, DW_AT_name("TOS28")
	.dwattr $C$DW$856, DW_AT_TI_symbol_name("_TOS28")
	.dwattr $C$DW$856, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$856, DW_AT_bit_size(0x01)
	.dwattr $C$DW$856, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$856, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$857	.dwtag  DW_TAG_member
	.dwattr $C$DW$857, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$857, DW_AT_name("TOS29")
	.dwattr $C$DW$857, DW_AT_TI_symbol_name("_TOS29")
	.dwattr $C$DW$857, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$857, DW_AT_bit_size(0x01)
	.dwattr $C$DW$857, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$857, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$858	.dwtag  DW_TAG_member
	.dwattr $C$DW$858, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$858, DW_AT_name("TOS30")
	.dwattr $C$DW$858, DW_AT_TI_symbol_name("_TOS30")
	.dwattr $C$DW$858, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$858, DW_AT_bit_size(0x01)
	.dwattr $C$DW$858, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$858, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$859	.dwtag  DW_TAG_member
	.dwattr $C$DW$859, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$859, DW_AT_name("TOS31")
	.dwattr $C$DW$859, DW_AT_TI_symbol_name("_TOS31")
	.dwattr $C$DW$859, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$859, DW_AT_bit_size(0x01)
	.dwattr $C$DW$859, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$859, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$90, DW_AT_name("CANTOS_REG")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x02)
$C$DW$860	.dwtag  DW_TAG_member
	.dwattr $C$DW$860, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$860, DW_AT_name("all")
	.dwattr $C$DW$860, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$860, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$860, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$861	.dwtag  DW_TAG_member
	.dwattr $C$DW$861, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$861, DW_AT_name("bit")
	.dwattr $C$DW$861, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$861, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$861, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$91, DW_AT_name("CANTRR_BITS")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x02)
$C$DW$862	.dwtag  DW_TAG_member
	.dwattr $C$DW$862, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$862, DW_AT_name("TRR0")
	.dwattr $C$DW$862, DW_AT_TI_symbol_name("_TRR0")
	.dwattr $C$DW$862, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$862, DW_AT_bit_size(0x01)
	.dwattr $C$DW$862, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$862, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$863	.dwtag  DW_TAG_member
	.dwattr $C$DW$863, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$863, DW_AT_name("TRR1")
	.dwattr $C$DW$863, DW_AT_TI_symbol_name("_TRR1")
	.dwattr $C$DW$863, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$863, DW_AT_bit_size(0x01)
	.dwattr $C$DW$863, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$863, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$864	.dwtag  DW_TAG_member
	.dwattr $C$DW$864, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$864, DW_AT_name("TRR2")
	.dwattr $C$DW$864, DW_AT_TI_symbol_name("_TRR2")
	.dwattr $C$DW$864, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$864, DW_AT_bit_size(0x01)
	.dwattr $C$DW$864, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$864, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$865	.dwtag  DW_TAG_member
	.dwattr $C$DW$865, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$865, DW_AT_name("TRR3")
	.dwattr $C$DW$865, DW_AT_TI_symbol_name("_TRR3")
	.dwattr $C$DW$865, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$865, DW_AT_bit_size(0x01)
	.dwattr $C$DW$865, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$865, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$866	.dwtag  DW_TAG_member
	.dwattr $C$DW$866, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$866, DW_AT_name("TRR4")
	.dwattr $C$DW$866, DW_AT_TI_symbol_name("_TRR4")
	.dwattr $C$DW$866, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$866, DW_AT_bit_size(0x01)
	.dwattr $C$DW$866, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$866, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$867	.dwtag  DW_TAG_member
	.dwattr $C$DW$867, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$867, DW_AT_name("TRR5")
	.dwattr $C$DW$867, DW_AT_TI_symbol_name("_TRR5")
	.dwattr $C$DW$867, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$867, DW_AT_bit_size(0x01)
	.dwattr $C$DW$867, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$867, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$868	.dwtag  DW_TAG_member
	.dwattr $C$DW$868, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$868, DW_AT_name("TRR6")
	.dwattr $C$DW$868, DW_AT_TI_symbol_name("_TRR6")
	.dwattr $C$DW$868, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$868, DW_AT_bit_size(0x01)
	.dwattr $C$DW$868, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$868, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$869	.dwtag  DW_TAG_member
	.dwattr $C$DW$869, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$869, DW_AT_name("TRR7")
	.dwattr $C$DW$869, DW_AT_TI_symbol_name("_TRR7")
	.dwattr $C$DW$869, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$869, DW_AT_bit_size(0x01)
	.dwattr $C$DW$869, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$869, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$870	.dwtag  DW_TAG_member
	.dwattr $C$DW$870, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$870, DW_AT_name("TRR8")
	.dwattr $C$DW$870, DW_AT_TI_symbol_name("_TRR8")
	.dwattr $C$DW$870, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$870, DW_AT_bit_size(0x01)
	.dwattr $C$DW$870, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$870, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$871	.dwtag  DW_TAG_member
	.dwattr $C$DW$871, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$871, DW_AT_name("TRR9")
	.dwattr $C$DW$871, DW_AT_TI_symbol_name("_TRR9")
	.dwattr $C$DW$871, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$871, DW_AT_bit_size(0x01)
	.dwattr $C$DW$871, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$871, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$872	.dwtag  DW_TAG_member
	.dwattr $C$DW$872, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$872, DW_AT_name("TRR10")
	.dwattr $C$DW$872, DW_AT_TI_symbol_name("_TRR10")
	.dwattr $C$DW$872, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$872, DW_AT_bit_size(0x01)
	.dwattr $C$DW$872, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$872, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$873	.dwtag  DW_TAG_member
	.dwattr $C$DW$873, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$873, DW_AT_name("TRR11")
	.dwattr $C$DW$873, DW_AT_TI_symbol_name("_TRR11")
	.dwattr $C$DW$873, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$873, DW_AT_bit_size(0x01)
	.dwattr $C$DW$873, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$873, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$874	.dwtag  DW_TAG_member
	.dwattr $C$DW$874, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$874, DW_AT_name("TRR12")
	.dwattr $C$DW$874, DW_AT_TI_symbol_name("_TRR12")
	.dwattr $C$DW$874, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$874, DW_AT_bit_size(0x01)
	.dwattr $C$DW$874, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$874, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$875	.dwtag  DW_TAG_member
	.dwattr $C$DW$875, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$875, DW_AT_name("TRR13")
	.dwattr $C$DW$875, DW_AT_TI_symbol_name("_TRR13")
	.dwattr $C$DW$875, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$875, DW_AT_bit_size(0x01)
	.dwattr $C$DW$875, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$875, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$876	.dwtag  DW_TAG_member
	.dwattr $C$DW$876, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$876, DW_AT_name("TRR14")
	.dwattr $C$DW$876, DW_AT_TI_symbol_name("_TRR14")
	.dwattr $C$DW$876, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$876, DW_AT_bit_size(0x01)
	.dwattr $C$DW$876, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$876, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$877	.dwtag  DW_TAG_member
	.dwattr $C$DW$877, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$877, DW_AT_name("TRR15")
	.dwattr $C$DW$877, DW_AT_TI_symbol_name("_TRR15")
	.dwattr $C$DW$877, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$877, DW_AT_bit_size(0x01)
	.dwattr $C$DW$877, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$877, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$878	.dwtag  DW_TAG_member
	.dwattr $C$DW$878, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$878, DW_AT_name("TRR16")
	.dwattr $C$DW$878, DW_AT_TI_symbol_name("_TRR16")
	.dwattr $C$DW$878, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$878, DW_AT_bit_size(0x01)
	.dwattr $C$DW$878, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$878, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$879	.dwtag  DW_TAG_member
	.dwattr $C$DW$879, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$879, DW_AT_name("TRR17")
	.dwattr $C$DW$879, DW_AT_TI_symbol_name("_TRR17")
	.dwattr $C$DW$879, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$879, DW_AT_bit_size(0x01)
	.dwattr $C$DW$879, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$879, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$880	.dwtag  DW_TAG_member
	.dwattr $C$DW$880, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$880, DW_AT_name("TRR18")
	.dwattr $C$DW$880, DW_AT_TI_symbol_name("_TRR18")
	.dwattr $C$DW$880, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$880, DW_AT_bit_size(0x01)
	.dwattr $C$DW$880, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$880, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$881	.dwtag  DW_TAG_member
	.dwattr $C$DW$881, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$881, DW_AT_name("TRR19")
	.dwattr $C$DW$881, DW_AT_TI_symbol_name("_TRR19")
	.dwattr $C$DW$881, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$881, DW_AT_bit_size(0x01)
	.dwattr $C$DW$881, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$881, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$882	.dwtag  DW_TAG_member
	.dwattr $C$DW$882, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$882, DW_AT_name("TRR20")
	.dwattr $C$DW$882, DW_AT_TI_symbol_name("_TRR20")
	.dwattr $C$DW$882, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$882, DW_AT_bit_size(0x01)
	.dwattr $C$DW$882, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$882, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$883	.dwtag  DW_TAG_member
	.dwattr $C$DW$883, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$883, DW_AT_name("TRR21")
	.dwattr $C$DW$883, DW_AT_TI_symbol_name("_TRR21")
	.dwattr $C$DW$883, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$883, DW_AT_bit_size(0x01)
	.dwattr $C$DW$883, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$883, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$884	.dwtag  DW_TAG_member
	.dwattr $C$DW$884, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$884, DW_AT_name("TRR22")
	.dwattr $C$DW$884, DW_AT_TI_symbol_name("_TRR22")
	.dwattr $C$DW$884, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$884, DW_AT_bit_size(0x01)
	.dwattr $C$DW$884, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$884, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$885	.dwtag  DW_TAG_member
	.dwattr $C$DW$885, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$885, DW_AT_name("TRR23")
	.dwattr $C$DW$885, DW_AT_TI_symbol_name("_TRR23")
	.dwattr $C$DW$885, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$885, DW_AT_bit_size(0x01)
	.dwattr $C$DW$885, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$885, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$886	.dwtag  DW_TAG_member
	.dwattr $C$DW$886, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$886, DW_AT_name("TRR24")
	.dwattr $C$DW$886, DW_AT_TI_symbol_name("_TRR24")
	.dwattr $C$DW$886, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$886, DW_AT_bit_size(0x01)
	.dwattr $C$DW$886, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$886, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$887	.dwtag  DW_TAG_member
	.dwattr $C$DW$887, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$887, DW_AT_name("TRR25")
	.dwattr $C$DW$887, DW_AT_TI_symbol_name("_TRR25")
	.dwattr $C$DW$887, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$887, DW_AT_bit_size(0x01)
	.dwattr $C$DW$887, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$887, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$888	.dwtag  DW_TAG_member
	.dwattr $C$DW$888, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$888, DW_AT_name("TRR26")
	.dwattr $C$DW$888, DW_AT_TI_symbol_name("_TRR26")
	.dwattr $C$DW$888, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$888, DW_AT_bit_size(0x01)
	.dwattr $C$DW$888, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$888, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$889	.dwtag  DW_TAG_member
	.dwattr $C$DW$889, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$889, DW_AT_name("TRR27")
	.dwattr $C$DW$889, DW_AT_TI_symbol_name("_TRR27")
	.dwattr $C$DW$889, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$889, DW_AT_bit_size(0x01)
	.dwattr $C$DW$889, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$889, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$890	.dwtag  DW_TAG_member
	.dwattr $C$DW$890, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$890, DW_AT_name("TRR28")
	.dwattr $C$DW$890, DW_AT_TI_symbol_name("_TRR28")
	.dwattr $C$DW$890, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$890, DW_AT_bit_size(0x01)
	.dwattr $C$DW$890, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$890, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$891	.dwtag  DW_TAG_member
	.dwattr $C$DW$891, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$891, DW_AT_name("TRR29")
	.dwattr $C$DW$891, DW_AT_TI_symbol_name("_TRR29")
	.dwattr $C$DW$891, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$891, DW_AT_bit_size(0x01)
	.dwattr $C$DW$891, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$891, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$892	.dwtag  DW_TAG_member
	.dwattr $C$DW$892, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$892, DW_AT_name("TRR30")
	.dwattr $C$DW$892, DW_AT_TI_symbol_name("_TRR30")
	.dwattr $C$DW$892, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$892, DW_AT_bit_size(0x01)
	.dwattr $C$DW$892, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$892, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$893	.dwtag  DW_TAG_member
	.dwattr $C$DW$893, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$893, DW_AT_name("TRR31")
	.dwattr $C$DW$893, DW_AT_TI_symbol_name("_TRR31")
	.dwattr $C$DW$893, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$893, DW_AT_bit_size(0x01)
	.dwattr $C$DW$893, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$893, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$92, DW_AT_name("CANTRR_REG")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x02)
$C$DW$894	.dwtag  DW_TAG_member
	.dwattr $C$DW$894, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$894, DW_AT_name("all")
	.dwattr $C$DW$894, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$894, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$894, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$895	.dwtag  DW_TAG_member
	.dwattr $C$DW$895, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$895, DW_AT_name("bit")
	.dwattr $C$DW$895, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$895, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$895, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$93, DW_AT_name("CANTRS_BITS")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x02)
$C$DW$896	.dwtag  DW_TAG_member
	.dwattr $C$DW$896, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$896, DW_AT_name("TRS0")
	.dwattr $C$DW$896, DW_AT_TI_symbol_name("_TRS0")
	.dwattr $C$DW$896, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$896, DW_AT_bit_size(0x01)
	.dwattr $C$DW$896, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$896, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$897	.dwtag  DW_TAG_member
	.dwattr $C$DW$897, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$897, DW_AT_name("TRS1")
	.dwattr $C$DW$897, DW_AT_TI_symbol_name("_TRS1")
	.dwattr $C$DW$897, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$897, DW_AT_bit_size(0x01)
	.dwattr $C$DW$897, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$897, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$898	.dwtag  DW_TAG_member
	.dwattr $C$DW$898, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$898, DW_AT_name("TRS2")
	.dwattr $C$DW$898, DW_AT_TI_symbol_name("_TRS2")
	.dwattr $C$DW$898, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$898, DW_AT_bit_size(0x01)
	.dwattr $C$DW$898, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$898, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$899	.dwtag  DW_TAG_member
	.dwattr $C$DW$899, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$899, DW_AT_name("TRS3")
	.dwattr $C$DW$899, DW_AT_TI_symbol_name("_TRS3")
	.dwattr $C$DW$899, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$899, DW_AT_bit_size(0x01)
	.dwattr $C$DW$899, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$899, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$900	.dwtag  DW_TAG_member
	.dwattr $C$DW$900, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$900, DW_AT_name("TRS4")
	.dwattr $C$DW$900, DW_AT_TI_symbol_name("_TRS4")
	.dwattr $C$DW$900, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$900, DW_AT_bit_size(0x01)
	.dwattr $C$DW$900, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$900, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$901	.dwtag  DW_TAG_member
	.dwattr $C$DW$901, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$901, DW_AT_name("TRS5")
	.dwattr $C$DW$901, DW_AT_TI_symbol_name("_TRS5")
	.dwattr $C$DW$901, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$901, DW_AT_bit_size(0x01)
	.dwattr $C$DW$901, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$901, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$902	.dwtag  DW_TAG_member
	.dwattr $C$DW$902, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$902, DW_AT_name("TRS6")
	.dwattr $C$DW$902, DW_AT_TI_symbol_name("_TRS6")
	.dwattr $C$DW$902, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$902, DW_AT_bit_size(0x01)
	.dwattr $C$DW$902, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$902, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$903	.dwtag  DW_TAG_member
	.dwattr $C$DW$903, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$903, DW_AT_name("TRS7")
	.dwattr $C$DW$903, DW_AT_TI_symbol_name("_TRS7")
	.dwattr $C$DW$903, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$903, DW_AT_bit_size(0x01)
	.dwattr $C$DW$903, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$903, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$904	.dwtag  DW_TAG_member
	.dwattr $C$DW$904, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$904, DW_AT_name("TRS8")
	.dwattr $C$DW$904, DW_AT_TI_symbol_name("_TRS8")
	.dwattr $C$DW$904, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$904, DW_AT_bit_size(0x01)
	.dwattr $C$DW$904, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$904, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$905	.dwtag  DW_TAG_member
	.dwattr $C$DW$905, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$905, DW_AT_name("TRS9")
	.dwattr $C$DW$905, DW_AT_TI_symbol_name("_TRS9")
	.dwattr $C$DW$905, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$905, DW_AT_bit_size(0x01)
	.dwattr $C$DW$905, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$905, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$906	.dwtag  DW_TAG_member
	.dwattr $C$DW$906, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$906, DW_AT_name("TRS10")
	.dwattr $C$DW$906, DW_AT_TI_symbol_name("_TRS10")
	.dwattr $C$DW$906, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$906, DW_AT_bit_size(0x01)
	.dwattr $C$DW$906, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$906, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$907	.dwtag  DW_TAG_member
	.dwattr $C$DW$907, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$907, DW_AT_name("TRS11")
	.dwattr $C$DW$907, DW_AT_TI_symbol_name("_TRS11")
	.dwattr $C$DW$907, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$907, DW_AT_bit_size(0x01)
	.dwattr $C$DW$907, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$907, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$908	.dwtag  DW_TAG_member
	.dwattr $C$DW$908, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$908, DW_AT_name("TRS12")
	.dwattr $C$DW$908, DW_AT_TI_symbol_name("_TRS12")
	.dwattr $C$DW$908, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$908, DW_AT_bit_size(0x01)
	.dwattr $C$DW$908, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$908, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$909	.dwtag  DW_TAG_member
	.dwattr $C$DW$909, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$909, DW_AT_name("TRS13")
	.dwattr $C$DW$909, DW_AT_TI_symbol_name("_TRS13")
	.dwattr $C$DW$909, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$909, DW_AT_bit_size(0x01)
	.dwattr $C$DW$909, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$909, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$910	.dwtag  DW_TAG_member
	.dwattr $C$DW$910, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$910, DW_AT_name("TRS14")
	.dwattr $C$DW$910, DW_AT_TI_symbol_name("_TRS14")
	.dwattr $C$DW$910, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$910, DW_AT_bit_size(0x01)
	.dwattr $C$DW$910, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$910, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$911	.dwtag  DW_TAG_member
	.dwattr $C$DW$911, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$911, DW_AT_name("TRS15")
	.dwattr $C$DW$911, DW_AT_TI_symbol_name("_TRS15")
	.dwattr $C$DW$911, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$911, DW_AT_bit_size(0x01)
	.dwattr $C$DW$911, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$911, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$912	.dwtag  DW_TAG_member
	.dwattr $C$DW$912, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$912, DW_AT_name("TRS16")
	.dwattr $C$DW$912, DW_AT_TI_symbol_name("_TRS16")
	.dwattr $C$DW$912, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$912, DW_AT_bit_size(0x01)
	.dwattr $C$DW$912, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$912, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$913	.dwtag  DW_TAG_member
	.dwattr $C$DW$913, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$913, DW_AT_name("TRS17")
	.dwattr $C$DW$913, DW_AT_TI_symbol_name("_TRS17")
	.dwattr $C$DW$913, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$913, DW_AT_bit_size(0x01)
	.dwattr $C$DW$913, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$913, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$914	.dwtag  DW_TAG_member
	.dwattr $C$DW$914, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$914, DW_AT_name("TRS18")
	.dwattr $C$DW$914, DW_AT_TI_symbol_name("_TRS18")
	.dwattr $C$DW$914, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$914, DW_AT_bit_size(0x01)
	.dwattr $C$DW$914, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$914, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$915	.dwtag  DW_TAG_member
	.dwattr $C$DW$915, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$915, DW_AT_name("TRS19")
	.dwattr $C$DW$915, DW_AT_TI_symbol_name("_TRS19")
	.dwattr $C$DW$915, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$915, DW_AT_bit_size(0x01)
	.dwattr $C$DW$915, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$915, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$916	.dwtag  DW_TAG_member
	.dwattr $C$DW$916, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$916, DW_AT_name("TRS20")
	.dwattr $C$DW$916, DW_AT_TI_symbol_name("_TRS20")
	.dwattr $C$DW$916, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$916, DW_AT_bit_size(0x01)
	.dwattr $C$DW$916, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$916, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$917	.dwtag  DW_TAG_member
	.dwattr $C$DW$917, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$917, DW_AT_name("TRS21")
	.dwattr $C$DW$917, DW_AT_TI_symbol_name("_TRS21")
	.dwattr $C$DW$917, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$917, DW_AT_bit_size(0x01)
	.dwattr $C$DW$917, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$917, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$918	.dwtag  DW_TAG_member
	.dwattr $C$DW$918, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$918, DW_AT_name("TRS22")
	.dwattr $C$DW$918, DW_AT_TI_symbol_name("_TRS22")
	.dwattr $C$DW$918, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$918, DW_AT_bit_size(0x01)
	.dwattr $C$DW$918, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$918, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$919	.dwtag  DW_TAG_member
	.dwattr $C$DW$919, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$919, DW_AT_name("TRS23")
	.dwattr $C$DW$919, DW_AT_TI_symbol_name("_TRS23")
	.dwattr $C$DW$919, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$919, DW_AT_bit_size(0x01)
	.dwattr $C$DW$919, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$919, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$920	.dwtag  DW_TAG_member
	.dwattr $C$DW$920, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$920, DW_AT_name("TRS24")
	.dwattr $C$DW$920, DW_AT_TI_symbol_name("_TRS24")
	.dwattr $C$DW$920, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$920, DW_AT_bit_size(0x01)
	.dwattr $C$DW$920, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$920, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$921	.dwtag  DW_TAG_member
	.dwattr $C$DW$921, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$921, DW_AT_name("TRS25")
	.dwattr $C$DW$921, DW_AT_TI_symbol_name("_TRS25")
	.dwattr $C$DW$921, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$921, DW_AT_bit_size(0x01)
	.dwattr $C$DW$921, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$921, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$922	.dwtag  DW_TAG_member
	.dwattr $C$DW$922, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$922, DW_AT_name("TRS26")
	.dwattr $C$DW$922, DW_AT_TI_symbol_name("_TRS26")
	.dwattr $C$DW$922, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$922, DW_AT_bit_size(0x01)
	.dwattr $C$DW$922, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$922, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$923	.dwtag  DW_TAG_member
	.dwattr $C$DW$923, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$923, DW_AT_name("TRS27")
	.dwattr $C$DW$923, DW_AT_TI_symbol_name("_TRS27")
	.dwattr $C$DW$923, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$923, DW_AT_bit_size(0x01)
	.dwattr $C$DW$923, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$923, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$924	.dwtag  DW_TAG_member
	.dwattr $C$DW$924, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$924, DW_AT_name("TRS28")
	.dwattr $C$DW$924, DW_AT_TI_symbol_name("_TRS28")
	.dwattr $C$DW$924, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$924, DW_AT_bit_size(0x01)
	.dwattr $C$DW$924, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$924, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$925	.dwtag  DW_TAG_member
	.dwattr $C$DW$925, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$925, DW_AT_name("TRS29")
	.dwattr $C$DW$925, DW_AT_TI_symbol_name("_TRS29")
	.dwattr $C$DW$925, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$925, DW_AT_bit_size(0x01)
	.dwattr $C$DW$925, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$925, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$926	.dwtag  DW_TAG_member
	.dwattr $C$DW$926, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$926, DW_AT_name("TRS30")
	.dwattr $C$DW$926, DW_AT_TI_symbol_name("_TRS30")
	.dwattr $C$DW$926, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$926, DW_AT_bit_size(0x01)
	.dwattr $C$DW$926, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$926, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$927	.dwtag  DW_TAG_member
	.dwattr $C$DW$927, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$927, DW_AT_name("TRS31")
	.dwattr $C$DW$927, DW_AT_TI_symbol_name("_TRS31")
	.dwattr $C$DW$927, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$927, DW_AT_bit_size(0x01)
	.dwattr $C$DW$927, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$927, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$94, DW_AT_name("CANTRS_REG")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x02)
$C$DW$928	.dwtag  DW_TAG_member
	.dwattr $C$DW$928, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$928, DW_AT_name("all")
	.dwattr $C$DW$928, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$928, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$928, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$929	.dwtag  DW_TAG_member
	.dwattr $C$DW$929, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$929, DW_AT_name("bit")
	.dwattr $C$DW$929, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$929, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$929, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$95, DW_AT_name("ECAN_MBOXES")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x100)
$C$DW$930	.dwtag  DW_TAG_member
	.dwattr $C$DW$930, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$930, DW_AT_name("MBOX0")
	.dwattr $C$DW$930, DW_AT_TI_symbol_name("_MBOX0")
	.dwattr $C$DW$930, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$930, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$931	.dwtag  DW_TAG_member
	.dwattr $C$DW$931, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$931, DW_AT_name("MBOX1")
	.dwattr $C$DW$931, DW_AT_TI_symbol_name("_MBOX1")
	.dwattr $C$DW$931, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$931, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$932	.dwtag  DW_TAG_member
	.dwattr $C$DW$932, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$932, DW_AT_name("MBOX2")
	.dwattr $C$DW$932, DW_AT_TI_symbol_name("_MBOX2")
	.dwattr $C$DW$932, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$932, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$933	.dwtag  DW_TAG_member
	.dwattr $C$DW$933, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$933, DW_AT_name("MBOX3")
	.dwattr $C$DW$933, DW_AT_TI_symbol_name("_MBOX3")
	.dwattr $C$DW$933, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$933, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$934	.dwtag  DW_TAG_member
	.dwattr $C$DW$934, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$934, DW_AT_name("MBOX4")
	.dwattr $C$DW$934, DW_AT_TI_symbol_name("_MBOX4")
	.dwattr $C$DW$934, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$934, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$935	.dwtag  DW_TAG_member
	.dwattr $C$DW$935, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$935, DW_AT_name("MBOX5")
	.dwattr $C$DW$935, DW_AT_TI_symbol_name("_MBOX5")
	.dwattr $C$DW$935, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$935, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$936	.dwtag  DW_TAG_member
	.dwattr $C$DW$936, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$936, DW_AT_name("MBOX6")
	.dwattr $C$DW$936, DW_AT_TI_symbol_name("_MBOX6")
	.dwattr $C$DW$936, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$936, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$937	.dwtag  DW_TAG_member
	.dwattr $C$DW$937, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$937, DW_AT_name("MBOX7")
	.dwattr $C$DW$937, DW_AT_TI_symbol_name("_MBOX7")
	.dwattr $C$DW$937, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$937, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$938	.dwtag  DW_TAG_member
	.dwattr $C$DW$938, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$938, DW_AT_name("MBOX8")
	.dwattr $C$DW$938, DW_AT_TI_symbol_name("_MBOX8")
	.dwattr $C$DW$938, DW_AT_data_member_location[DW_OP_plus_uconst 0x40]
	.dwattr $C$DW$938, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$939	.dwtag  DW_TAG_member
	.dwattr $C$DW$939, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$939, DW_AT_name("MBOX9")
	.dwattr $C$DW$939, DW_AT_TI_symbol_name("_MBOX9")
	.dwattr $C$DW$939, DW_AT_data_member_location[DW_OP_plus_uconst 0x48]
	.dwattr $C$DW$939, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$940	.dwtag  DW_TAG_member
	.dwattr $C$DW$940, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$940, DW_AT_name("MBOX10")
	.dwattr $C$DW$940, DW_AT_TI_symbol_name("_MBOX10")
	.dwattr $C$DW$940, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$940, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$941	.dwtag  DW_TAG_member
	.dwattr $C$DW$941, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$941, DW_AT_name("MBOX11")
	.dwattr $C$DW$941, DW_AT_TI_symbol_name("_MBOX11")
	.dwattr $C$DW$941, DW_AT_data_member_location[DW_OP_plus_uconst 0x58]
	.dwattr $C$DW$941, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$942	.dwtag  DW_TAG_member
	.dwattr $C$DW$942, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$942, DW_AT_name("MBOX12")
	.dwattr $C$DW$942, DW_AT_TI_symbol_name("_MBOX12")
	.dwattr $C$DW$942, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$942, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$943	.dwtag  DW_TAG_member
	.dwattr $C$DW$943, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$943, DW_AT_name("MBOX13")
	.dwattr $C$DW$943, DW_AT_TI_symbol_name("_MBOX13")
	.dwattr $C$DW$943, DW_AT_data_member_location[DW_OP_plus_uconst 0x68]
	.dwattr $C$DW$943, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$944	.dwtag  DW_TAG_member
	.dwattr $C$DW$944, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$944, DW_AT_name("MBOX14")
	.dwattr $C$DW$944, DW_AT_TI_symbol_name("_MBOX14")
	.dwattr $C$DW$944, DW_AT_data_member_location[DW_OP_plus_uconst 0x70]
	.dwattr $C$DW$944, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$945	.dwtag  DW_TAG_member
	.dwattr $C$DW$945, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$945, DW_AT_name("MBOX15")
	.dwattr $C$DW$945, DW_AT_TI_symbol_name("_MBOX15")
	.dwattr $C$DW$945, DW_AT_data_member_location[DW_OP_plus_uconst 0x78]
	.dwattr $C$DW$945, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$946	.dwtag  DW_TAG_member
	.dwattr $C$DW$946, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$946, DW_AT_name("MBOX16")
	.dwattr $C$DW$946, DW_AT_TI_symbol_name("_MBOX16")
	.dwattr $C$DW$946, DW_AT_data_member_location[DW_OP_plus_uconst 0x80]
	.dwattr $C$DW$946, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$947	.dwtag  DW_TAG_member
	.dwattr $C$DW$947, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$947, DW_AT_name("MBOX17")
	.dwattr $C$DW$947, DW_AT_TI_symbol_name("_MBOX17")
	.dwattr $C$DW$947, DW_AT_data_member_location[DW_OP_plus_uconst 0x88]
	.dwattr $C$DW$947, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$948	.dwtag  DW_TAG_member
	.dwattr $C$DW$948, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$948, DW_AT_name("MBOX18")
	.dwattr $C$DW$948, DW_AT_TI_symbol_name("_MBOX18")
	.dwattr $C$DW$948, DW_AT_data_member_location[DW_OP_plus_uconst 0x90]
	.dwattr $C$DW$948, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$949	.dwtag  DW_TAG_member
	.dwattr $C$DW$949, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$949, DW_AT_name("MBOX19")
	.dwattr $C$DW$949, DW_AT_TI_symbol_name("_MBOX19")
	.dwattr $C$DW$949, DW_AT_data_member_location[DW_OP_plus_uconst 0x98]
	.dwattr $C$DW$949, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$950	.dwtag  DW_TAG_member
	.dwattr $C$DW$950, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$950, DW_AT_name("MBOX20")
	.dwattr $C$DW$950, DW_AT_TI_symbol_name("_MBOX20")
	.dwattr $C$DW$950, DW_AT_data_member_location[DW_OP_plus_uconst 0xa0]
	.dwattr $C$DW$950, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$951	.dwtag  DW_TAG_member
	.dwattr $C$DW$951, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$951, DW_AT_name("MBOX21")
	.dwattr $C$DW$951, DW_AT_TI_symbol_name("_MBOX21")
	.dwattr $C$DW$951, DW_AT_data_member_location[DW_OP_plus_uconst 0xa8]
	.dwattr $C$DW$951, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$952	.dwtag  DW_TAG_member
	.dwattr $C$DW$952, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$952, DW_AT_name("MBOX22")
	.dwattr $C$DW$952, DW_AT_TI_symbol_name("_MBOX22")
	.dwattr $C$DW$952, DW_AT_data_member_location[DW_OP_plus_uconst 0xb0]
	.dwattr $C$DW$952, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$953	.dwtag  DW_TAG_member
	.dwattr $C$DW$953, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$953, DW_AT_name("MBOX23")
	.dwattr $C$DW$953, DW_AT_TI_symbol_name("_MBOX23")
	.dwattr $C$DW$953, DW_AT_data_member_location[DW_OP_plus_uconst 0xb8]
	.dwattr $C$DW$953, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$954	.dwtag  DW_TAG_member
	.dwattr $C$DW$954, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$954, DW_AT_name("MBOX24")
	.dwattr $C$DW$954, DW_AT_TI_symbol_name("_MBOX24")
	.dwattr $C$DW$954, DW_AT_data_member_location[DW_OP_plus_uconst 0xc0]
	.dwattr $C$DW$954, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$955	.dwtag  DW_TAG_member
	.dwattr $C$DW$955, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$955, DW_AT_name("MBOX25")
	.dwattr $C$DW$955, DW_AT_TI_symbol_name("_MBOX25")
	.dwattr $C$DW$955, DW_AT_data_member_location[DW_OP_plus_uconst 0xc8]
	.dwattr $C$DW$955, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$956	.dwtag  DW_TAG_member
	.dwattr $C$DW$956, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$956, DW_AT_name("MBOX26")
	.dwattr $C$DW$956, DW_AT_TI_symbol_name("_MBOX26")
	.dwattr $C$DW$956, DW_AT_data_member_location[DW_OP_plus_uconst 0xd0]
	.dwattr $C$DW$956, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$957	.dwtag  DW_TAG_member
	.dwattr $C$DW$957, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$957, DW_AT_name("MBOX27")
	.dwattr $C$DW$957, DW_AT_TI_symbol_name("_MBOX27")
	.dwattr $C$DW$957, DW_AT_data_member_location[DW_OP_plus_uconst 0xd8]
	.dwattr $C$DW$957, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$958	.dwtag  DW_TAG_member
	.dwattr $C$DW$958, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$958, DW_AT_name("MBOX28")
	.dwattr $C$DW$958, DW_AT_TI_symbol_name("_MBOX28")
	.dwattr $C$DW$958, DW_AT_data_member_location[DW_OP_plus_uconst 0xe0]
	.dwattr $C$DW$958, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$959	.dwtag  DW_TAG_member
	.dwattr $C$DW$959, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$959, DW_AT_name("MBOX29")
	.dwattr $C$DW$959, DW_AT_TI_symbol_name("_MBOX29")
	.dwattr $C$DW$959, DW_AT_data_member_location[DW_OP_plus_uconst 0xe8]
	.dwattr $C$DW$959, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$960	.dwtag  DW_TAG_member
	.dwattr $C$DW$960, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$960, DW_AT_name("MBOX30")
	.dwattr $C$DW$960, DW_AT_TI_symbol_name("_MBOX30")
	.dwattr $C$DW$960, DW_AT_data_member_location[DW_OP_plus_uconst 0xf0]
	.dwattr $C$DW$960, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$961	.dwtag  DW_TAG_member
	.dwattr $C$DW$961, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$961, DW_AT_name("MBOX31")
	.dwattr $C$DW$961, DW_AT_TI_symbol_name("_MBOX31")
	.dwattr $C$DW$961, DW_AT_data_member_location[DW_OP_plus_uconst 0xf8]
	.dwattr $C$DW$961, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95

$C$DW$962	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$962, DW_AT_type(*$C$DW$T$95)

$C$DW$T$199	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$199, DW_AT_type(*$C$DW$962)

$C$DW$T$200	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$200, DW_AT_type(*$C$DW$T$199)
	.dwattr $C$DW$T$200, DW_AT_address_class(0x20)


$C$DW$T$96	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$96, DW_AT_name("ECAN_REGS")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x34)
$C$DW$963	.dwtag  DW_TAG_member
	.dwattr $C$DW$963, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$963, DW_AT_name("CANME")
	.dwattr $C$DW$963, DW_AT_TI_symbol_name("_CANME")
	.dwattr $C$DW$963, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$963, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$964	.dwtag  DW_TAG_member
	.dwattr $C$DW$964, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$964, DW_AT_name("CANMD")
	.dwattr $C$DW$964, DW_AT_TI_symbol_name("_CANMD")
	.dwattr $C$DW$964, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$964, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$965	.dwtag  DW_TAG_member
	.dwattr $C$DW$965, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$965, DW_AT_name("CANTRS")
	.dwattr $C$DW$965, DW_AT_TI_symbol_name("_CANTRS")
	.dwattr $C$DW$965, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$965, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$966	.dwtag  DW_TAG_member
	.dwattr $C$DW$966, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$966, DW_AT_name("CANTRR")
	.dwattr $C$DW$966, DW_AT_TI_symbol_name("_CANTRR")
	.dwattr $C$DW$966, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$966, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$967	.dwtag  DW_TAG_member
	.dwattr $C$DW$967, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$967, DW_AT_name("CANTA")
	.dwattr $C$DW$967, DW_AT_TI_symbol_name("_CANTA")
	.dwattr $C$DW$967, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$967, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$968	.dwtag  DW_TAG_member
	.dwattr $C$DW$968, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$968, DW_AT_name("CANAA")
	.dwattr $C$DW$968, DW_AT_TI_symbol_name("_CANAA")
	.dwattr $C$DW$968, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$968, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$969	.dwtag  DW_TAG_member
	.dwattr $C$DW$969, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$969, DW_AT_name("CANRMP")
	.dwattr $C$DW$969, DW_AT_TI_symbol_name("_CANRMP")
	.dwattr $C$DW$969, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$969, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$970	.dwtag  DW_TAG_member
	.dwattr $C$DW$970, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$970, DW_AT_name("CANRML")
	.dwattr $C$DW$970, DW_AT_TI_symbol_name("_CANRML")
	.dwattr $C$DW$970, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$970, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$971	.dwtag  DW_TAG_member
	.dwattr $C$DW$971, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$971, DW_AT_name("CANRFP")
	.dwattr $C$DW$971, DW_AT_TI_symbol_name("_CANRFP")
	.dwattr $C$DW$971, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$971, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$972	.dwtag  DW_TAG_member
	.dwattr $C$DW$972, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$972, DW_AT_name("CANGAM")
	.dwattr $C$DW$972, DW_AT_TI_symbol_name("_CANGAM")
	.dwattr $C$DW$972, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$972, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$973	.dwtag  DW_TAG_member
	.dwattr $C$DW$973, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$973, DW_AT_name("CANMC")
	.dwattr $C$DW$973, DW_AT_TI_symbol_name("_CANMC")
	.dwattr $C$DW$973, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$973, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$974	.dwtag  DW_TAG_member
	.dwattr $C$DW$974, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$974, DW_AT_name("CANBTC")
	.dwattr $C$DW$974, DW_AT_TI_symbol_name("_CANBTC")
	.dwattr $C$DW$974, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$974, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$975	.dwtag  DW_TAG_member
	.dwattr $C$DW$975, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$975, DW_AT_name("CANES")
	.dwattr $C$DW$975, DW_AT_TI_symbol_name("_CANES")
	.dwattr $C$DW$975, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$975, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$976	.dwtag  DW_TAG_member
	.dwattr $C$DW$976, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$976, DW_AT_name("CANTEC")
	.dwattr $C$DW$976, DW_AT_TI_symbol_name("_CANTEC")
	.dwattr $C$DW$976, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$976, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$977	.dwtag  DW_TAG_member
	.dwattr $C$DW$977, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$977, DW_AT_name("CANREC")
	.dwattr $C$DW$977, DW_AT_TI_symbol_name("_CANREC")
	.dwattr $C$DW$977, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$977, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$978	.dwtag  DW_TAG_member
	.dwattr $C$DW$978, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$978, DW_AT_name("CANGIF0")
	.dwattr $C$DW$978, DW_AT_TI_symbol_name("_CANGIF0")
	.dwattr $C$DW$978, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$978, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$979	.dwtag  DW_TAG_member
	.dwattr $C$DW$979, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$979, DW_AT_name("CANGIM")
	.dwattr $C$DW$979, DW_AT_TI_symbol_name("_CANGIM")
	.dwattr $C$DW$979, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$979, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$980	.dwtag  DW_TAG_member
	.dwattr $C$DW$980, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$980, DW_AT_name("CANGIF1")
	.dwattr $C$DW$980, DW_AT_TI_symbol_name("_CANGIF1")
	.dwattr $C$DW$980, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$980, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$981	.dwtag  DW_TAG_member
	.dwattr $C$DW$981, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$981, DW_AT_name("CANMIM")
	.dwattr $C$DW$981, DW_AT_TI_symbol_name("_CANMIM")
	.dwattr $C$DW$981, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$981, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$982	.dwtag  DW_TAG_member
	.dwattr $C$DW$982, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$982, DW_AT_name("CANMIL")
	.dwattr $C$DW$982, DW_AT_TI_symbol_name("_CANMIL")
	.dwattr $C$DW$982, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$982, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$983	.dwtag  DW_TAG_member
	.dwattr $C$DW$983, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$983, DW_AT_name("CANOPC")
	.dwattr $C$DW$983, DW_AT_TI_symbol_name("_CANOPC")
	.dwattr $C$DW$983, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$983, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$984	.dwtag  DW_TAG_member
	.dwattr $C$DW$984, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$984, DW_AT_name("CANTIOC")
	.dwattr $C$DW$984, DW_AT_TI_symbol_name("_CANTIOC")
	.dwattr $C$DW$984, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$984, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$985	.dwtag  DW_TAG_member
	.dwattr $C$DW$985, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$985, DW_AT_name("CANRIOC")
	.dwattr $C$DW$985, DW_AT_TI_symbol_name("_CANRIOC")
	.dwattr $C$DW$985, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$985, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$986	.dwtag  DW_TAG_member
	.dwattr $C$DW$986, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$986, DW_AT_name("CANTSC")
	.dwattr $C$DW$986, DW_AT_TI_symbol_name("_CANTSC")
	.dwattr $C$DW$986, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$986, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$987	.dwtag  DW_TAG_member
	.dwattr $C$DW$987, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$987, DW_AT_name("CANTOC")
	.dwattr $C$DW$987, DW_AT_TI_symbol_name("_CANTOC")
	.dwattr $C$DW$987, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$987, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$988	.dwtag  DW_TAG_member
	.dwattr $C$DW$988, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$988, DW_AT_name("CANTOS")
	.dwattr $C$DW$988, DW_AT_TI_symbol_name("_CANTOS")
	.dwattr $C$DW$988, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$988, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96

$C$DW$989	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$989, DW_AT_type(*$C$DW$T$96)

$C$DW$T$201	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$201, DW_AT_type(*$C$DW$989)

$C$DW$T$202	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$202, DW_AT_type(*$C$DW$T$201)
	.dwattr $C$DW$T$202, DW_AT_address_class(0x20)


$C$DW$T$97	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$97, DW_AT_name("MBOX")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x08)
$C$DW$990	.dwtag  DW_TAG_member
	.dwattr $C$DW$990, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$990, DW_AT_name("MSGID")
	.dwattr $C$DW$990, DW_AT_TI_symbol_name("_MSGID")
	.dwattr $C$DW$990, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$990, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$991	.dwtag  DW_TAG_member
	.dwattr $C$DW$991, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$991, DW_AT_name("MSGCTRL")
	.dwattr $C$DW$991, DW_AT_TI_symbol_name("_MSGCTRL")
	.dwattr $C$DW$991, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$991, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$992	.dwtag  DW_TAG_member
	.dwattr $C$DW$992, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$992, DW_AT_name("MDL")
	.dwattr $C$DW$992, DW_AT_TI_symbol_name("_MDL")
	.dwattr $C$DW$992, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$992, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$993	.dwtag  DW_TAG_member
	.dwattr $C$DW$993, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$993, DW_AT_name("MDH")
	.dwattr $C$DW$993, DW_AT_TI_symbol_name("_MDH")
	.dwattr $C$DW$993, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$993, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$994	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$994, DW_AT_type(*$C$DW$T$97)

$C$DW$T$203	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$203, DW_AT_type(*$C$DW$994)

$C$DW$T$204	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$204, DW_AT_type(*$C$DW$T$203)
	.dwattr $C$DW$T$204, DW_AT_address_class(0x20)

$C$DW$995	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$995, DW_AT_type(*$C$DW$T$97)

$C$DW$T$205	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$205, DW_AT_type(*$C$DW$995)


$C$DW$T$98	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$98, DW_AT_name("MOTO_REGS")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x40)
$C$DW$996	.dwtag  DW_TAG_member
	.dwattr $C$DW$996, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$996, DW_AT_name("MOTO0")
	.dwattr $C$DW$996, DW_AT_TI_symbol_name("_MOTO0")
	.dwattr $C$DW$996, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$996, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$997	.dwtag  DW_TAG_member
	.dwattr $C$DW$997, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$997, DW_AT_name("MOTO1")
	.dwattr $C$DW$997, DW_AT_TI_symbol_name("_MOTO1")
	.dwattr $C$DW$997, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$997, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$998	.dwtag  DW_TAG_member
	.dwattr $C$DW$998, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$998, DW_AT_name("MOTO2")
	.dwattr $C$DW$998, DW_AT_TI_symbol_name("_MOTO2")
	.dwattr $C$DW$998, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$998, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$999	.dwtag  DW_TAG_member
	.dwattr $C$DW$999, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$999, DW_AT_name("MOTO3")
	.dwattr $C$DW$999, DW_AT_TI_symbol_name("_MOTO3")
	.dwattr $C$DW$999, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$999, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1000	.dwtag  DW_TAG_member
	.dwattr $C$DW$1000, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1000, DW_AT_name("MOTO4")
	.dwattr $C$DW$1000, DW_AT_TI_symbol_name("_MOTO4")
	.dwattr $C$DW$1000, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1000, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1001	.dwtag  DW_TAG_member
	.dwattr $C$DW$1001, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1001, DW_AT_name("MOTO5")
	.dwattr $C$DW$1001, DW_AT_TI_symbol_name("_MOTO5")
	.dwattr $C$DW$1001, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1001, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1002	.dwtag  DW_TAG_member
	.dwattr $C$DW$1002, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1002, DW_AT_name("MOTO6")
	.dwattr $C$DW$1002, DW_AT_TI_symbol_name("_MOTO6")
	.dwattr $C$DW$1002, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1002, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1003	.dwtag  DW_TAG_member
	.dwattr $C$DW$1003, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1003, DW_AT_name("MOTO7")
	.dwattr $C$DW$1003, DW_AT_TI_symbol_name("_MOTO7")
	.dwattr $C$DW$1003, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1003, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1004	.dwtag  DW_TAG_member
	.dwattr $C$DW$1004, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1004, DW_AT_name("MOTO8")
	.dwattr $C$DW$1004, DW_AT_TI_symbol_name("_MOTO8")
	.dwattr $C$DW$1004, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1004, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1005	.dwtag  DW_TAG_member
	.dwattr $C$DW$1005, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1005, DW_AT_name("MOTO9")
	.dwattr $C$DW$1005, DW_AT_TI_symbol_name("_MOTO9")
	.dwattr $C$DW$1005, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$1005, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1006	.dwtag  DW_TAG_member
	.dwattr $C$DW$1006, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1006, DW_AT_name("MOTO10")
	.dwattr $C$DW$1006, DW_AT_TI_symbol_name("_MOTO10")
	.dwattr $C$DW$1006, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$1006, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1007	.dwtag  DW_TAG_member
	.dwattr $C$DW$1007, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1007, DW_AT_name("MOTO11")
	.dwattr $C$DW$1007, DW_AT_TI_symbol_name("_MOTO11")
	.dwattr $C$DW$1007, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1007, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1008	.dwtag  DW_TAG_member
	.dwattr $C$DW$1008, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1008, DW_AT_name("MOTO12")
	.dwattr $C$DW$1008, DW_AT_TI_symbol_name("_MOTO12")
	.dwattr $C$DW$1008, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$1008, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1009	.dwtag  DW_TAG_member
	.dwattr $C$DW$1009, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1009, DW_AT_name("MOTO13")
	.dwattr $C$DW$1009, DW_AT_TI_symbol_name("_MOTO13")
	.dwattr $C$DW$1009, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$1009, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1010	.dwtag  DW_TAG_member
	.dwattr $C$DW$1010, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1010, DW_AT_name("MOTO14")
	.dwattr $C$DW$1010, DW_AT_TI_symbol_name("_MOTO14")
	.dwattr $C$DW$1010, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$1010, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1011	.dwtag  DW_TAG_member
	.dwattr $C$DW$1011, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1011, DW_AT_name("MOTO15")
	.dwattr $C$DW$1011, DW_AT_TI_symbol_name("_MOTO15")
	.dwattr $C$DW$1011, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$1011, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1012	.dwtag  DW_TAG_member
	.dwattr $C$DW$1012, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1012, DW_AT_name("MOTO16")
	.dwattr $C$DW$1012, DW_AT_TI_symbol_name("_MOTO16")
	.dwattr $C$DW$1012, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$1012, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1013	.dwtag  DW_TAG_member
	.dwattr $C$DW$1013, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1013, DW_AT_name("MOTO17")
	.dwattr $C$DW$1013, DW_AT_TI_symbol_name("_MOTO17")
	.dwattr $C$DW$1013, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$1013, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1014	.dwtag  DW_TAG_member
	.dwattr $C$DW$1014, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1014, DW_AT_name("MOTO18")
	.dwattr $C$DW$1014, DW_AT_TI_symbol_name("_MOTO18")
	.dwattr $C$DW$1014, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$1014, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1015	.dwtag  DW_TAG_member
	.dwattr $C$DW$1015, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1015, DW_AT_name("MOTO19")
	.dwattr $C$DW$1015, DW_AT_TI_symbol_name("_MOTO19")
	.dwattr $C$DW$1015, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$1015, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1016	.dwtag  DW_TAG_member
	.dwattr $C$DW$1016, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1016, DW_AT_name("MOTO20")
	.dwattr $C$DW$1016, DW_AT_TI_symbol_name("_MOTO20")
	.dwattr $C$DW$1016, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$1016, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1017	.dwtag  DW_TAG_member
	.dwattr $C$DW$1017, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1017, DW_AT_name("MOTO21")
	.dwattr $C$DW$1017, DW_AT_TI_symbol_name("_MOTO21")
	.dwattr $C$DW$1017, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$1017, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1018	.dwtag  DW_TAG_member
	.dwattr $C$DW$1018, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1018, DW_AT_name("MOTO22")
	.dwattr $C$DW$1018, DW_AT_TI_symbol_name("_MOTO22")
	.dwattr $C$DW$1018, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$1018, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1019	.dwtag  DW_TAG_member
	.dwattr $C$DW$1019, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1019, DW_AT_name("MOTO23")
	.dwattr $C$DW$1019, DW_AT_TI_symbol_name("_MOTO23")
	.dwattr $C$DW$1019, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$1019, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1020	.dwtag  DW_TAG_member
	.dwattr $C$DW$1020, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1020, DW_AT_name("MOTO24")
	.dwattr $C$DW$1020, DW_AT_TI_symbol_name("_MOTO24")
	.dwattr $C$DW$1020, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$1020, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1021	.dwtag  DW_TAG_member
	.dwattr $C$DW$1021, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1021, DW_AT_name("MOTO25")
	.dwattr $C$DW$1021, DW_AT_TI_symbol_name("_MOTO25")
	.dwattr $C$DW$1021, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$1021, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1022	.dwtag  DW_TAG_member
	.dwattr $C$DW$1022, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1022, DW_AT_name("MOTO26")
	.dwattr $C$DW$1022, DW_AT_TI_symbol_name("_MOTO26")
	.dwattr $C$DW$1022, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$1022, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1023	.dwtag  DW_TAG_member
	.dwattr $C$DW$1023, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1023, DW_AT_name("MOTO27")
	.dwattr $C$DW$1023, DW_AT_TI_symbol_name("_MOTO27")
	.dwattr $C$DW$1023, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$1023, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1024	.dwtag  DW_TAG_member
	.dwattr $C$DW$1024, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1024, DW_AT_name("MOTO28")
	.dwattr $C$DW$1024, DW_AT_TI_symbol_name("_MOTO28")
	.dwattr $C$DW$1024, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$1024, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1025	.dwtag  DW_TAG_member
	.dwattr $C$DW$1025, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1025, DW_AT_name("MOTO29")
	.dwattr $C$DW$1025, DW_AT_TI_symbol_name("_MOTO29")
	.dwattr $C$DW$1025, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$1025, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1026	.dwtag  DW_TAG_member
	.dwattr $C$DW$1026, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1026, DW_AT_name("MOTO30")
	.dwattr $C$DW$1026, DW_AT_TI_symbol_name("_MOTO30")
	.dwattr $C$DW$1026, DW_AT_data_member_location[DW_OP_plus_uconst 0x3c]
	.dwattr $C$DW$1026, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1027	.dwtag  DW_TAG_member
	.dwattr $C$DW$1027, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$1027, DW_AT_name("MOTO31")
	.dwattr $C$DW$1027, DW_AT_TI_symbol_name("_MOTO31")
	.dwattr $C$DW$1027, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$1027, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98

$C$DW$1028	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1028, DW_AT_type(*$C$DW$T$98)

$C$DW$T$206	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$206, DW_AT_type(*$C$DW$1028)

$C$DW$T$207	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$207, DW_AT_type(*$C$DW$T$206)
	.dwattr $C$DW$T$207, DW_AT_address_class(0x20)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$T$208	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$208, DW_AT_name("CAN_HANDLE")
	.dwattr $C$DW$T$208, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$T$208, DW_AT_language(DW_LANG_C)


$C$DW$T$109	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$109, DW_AT_language(DW_LANG_C)
$C$DW$1029	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1029, DW_AT_type(*$C$DW$T$108)

$C$DW$1030	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1030, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$109

$C$DW$T$110	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$110, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$T$110, DW_AT_address_class(0x20)

$C$DW$T$167	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$167, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$167, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$167, DW_AT_language(DW_LANG_C)


$C$DW$T$126	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$126, DW_AT_language(DW_LANG_C)
$C$DW$1031	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1031, DW_AT_type(*$C$DW$T$108)

	.dwendtag $C$DW$T$126

$C$DW$T$127	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$127, DW_AT_type(*$C$DW$T$126)
	.dwattr $C$DW$T$127, DW_AT_address_class(0x20)

$C$DW$T$128	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$128, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$128, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$128, DW_AT_language(DW_LANG_C)

$C$DW$T$130	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$130, DW_AT_name("operational_t")
	.dwattr $C$DW$T$130, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$130, DW_AT_language(DW_LANG_C)

$C$DW$T$141	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$141, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$141, DW_AT_language(DW_LANG_C)

$C$DW$T$140	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$140, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$140, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$140, DW_AT_language(DW_LANG_C)

$C$DW$T$129	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$129, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$129, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$129, DW_AT_language(DW_LANG_C)

$C$DW$T$131	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$131, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$131, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$131, DW_AT_language(DW_LANG_C)


$C$DW$T$134	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$134, DW_AT_language(DW_LANG_C)
$C$DW$1032	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1032, DW_AT_type(*$C$DW$T$108)

$C$DW$1033	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1033, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$134

$C$DW$T$135	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$135, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$T$135, DW_AT_address_class(0x20)

$C$DW$T$172	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$172, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$172, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$172, DW_AT_language(DW_LANG_C)

$C$DW$T$136	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$136, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$136, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$136, DW_AT_language(DW_LANG_C)

$C$DW$T$139	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$139, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$139, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$139, DW_AT_language(DW_LANG_C)

$C$DW$T$142	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$142, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$142, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$142, DW_AT_language(DW_LANG_C)


$C$DW$T$143	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$143, DW_AT_language(DW_LANG_C)
$C$DW$1034	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1034, DW_AT_type(*$C$DW$T$108)

$C$DW$1035	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1035, DW_AT_type(*$C$DW$T$6)

$C$DW$1036	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1036, DW_AT_type(*$C$DW$T$124)

	.dwendtag $C$DW$T$143

$C$DW$T$144	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$144, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$T$144, DW_AT_address_class(0x20)

$C$DW$T$145	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$145, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$145, DW_AT_type(*$C$DW$T$144)
	.dwattr $C$DW$T$145, DW_AT_language(DW_LANG_C)


$C$DW$T$155	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$155, DW_AT_language(DW_LANG_C)
$C$DW$1037	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1037, DW_AT_type(*$C$DW$T$108)

$C$DW$1038	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1038, DW_AT_type(*$C$DW$T$11)

$C$DW$1039	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1039, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$155

$C$DW$T$156	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$156, DW_AT_type(*$C$DW$T$155)
	.dwattr $C$DW$T$156, DW_AT_address_class(0x20)

$C$DW$T$157	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$157, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$T$156)
	.dwattr $C$DW$T$157, DW_AT_language(DW_LANG_C)


$C$DW$T$162	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$162, DW_AT_language(DW_LANG_C)
$C$DW$1040	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1040, DW_AT_type(*$C$DW$T$108)

$C$DW$1041	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1041, DW_AT_type(*$C$DW$T$6)

$C$DW$1042	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1042, DW_AT_type(*$C$DW$T$11)

$C$DW$1043	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1043, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$162

$C$DW$T$163	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$163, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$T$163, DW_AT_address_class(0x20)

$C$DW$T$164	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$164, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$164, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$164, DW_AT_language(DW_LANG_C)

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
$C$DW$1044	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1044, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$100	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$100, DW_AT_address_class(0x20)

$C$DW$1045	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1045, DW_AT_type(*$C$DW$T$6)

$C$DW$T$116	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$1045)

$C$DW$T$117	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$117, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$T$117, DW_AT_address_class(0x20)


$C$DW$T$138	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$138, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$138, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$138, DW_AT_byte_size(0x80)
$C$DW$1046	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1046, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$138


$C$DW$T$169	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$169, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$169, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$169, DW_AT_byte_size(0x200)
$C$DW$1047	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1047, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$169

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

$C$DW$T$212	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$212, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$212, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$212, DW_AT_language(DW_LANG_C)

$C$DW$T$213	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$213, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$213, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$T$213, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$106	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$106, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$106, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$146	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$146, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$146, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$146, DW_AT_language(DW_LANG_C)

$C$DW$T$33	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$33, DW_AT_name("Uint16")
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)

$C$DW$1048	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1048, DW_AT_type(*$C$DW$T$11)

$C$DW$T$114	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$1048)

$C$DW$T$115	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$T$115, DW_AT_address_class(0x20)

$C$DW$T$133	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$133, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$133, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$228	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$228, DW_AT_name("U32")
	.dwattr $C$DW$T$228, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$228, DW_AT_language(DW_LANG_C)

$C$DW$1049	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1049, DW_AT_type(*$C$DW$T$228)

$C$DW$T$229	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$229, DW_AT_type(*$C$DW$1049)

$C$DW$T$230	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$230, DW_AT_type(*$C$DW$T$229)
	.dwattr $C$DW$T$230, DW_AT_address_class(0x20)

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("Uint32")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)


$C$DW$T$118	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$118, DW_AT_language(DW_LANG_C)
$C$DW$1050	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1050, DW_AT_type(*$C$DW$T$6)

$C$DW$1051	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1051, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$118

$C$DW$T$119	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$T$119, DW_AT_address_class(0x20)

$C$DW$T$120	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$120, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$120, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$T$120, DW_AT_language(DW_LANG_C)

$C$DW$T$132	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$132, DW_AT_address_class(0x20)


$C$DW$T$147	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$147, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$147, DW_AT_language(DW_LANG_C)
$C$DW$1052	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1052, DW_AT_type(*$C$DW$T$108)

$C$DW$1053	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1053, DW_AT_type(*$C$DW$T$103)

$C$DW$1054	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1054, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$147

$C$DW$T$148	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$148, DW_AT_type(*$C$DW$T$147)
	.dwattr $C$DW$T$148, DW_AT_address_class(0x20)

$C$DW$T$149	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$149, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$149, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$T$149, DW_AT_language(DW_LANG_C)

$C$DW$T$150	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$150, DW_AT_type(*$C$DW$T$149)
	.dwattr $C$DW$T$150, DW_AT_address_class(0x20)

$C$DW$T$151	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$151, DW_AT_type(*$C$DW$T$150)
	.dwattr $C$DW$T$151, DW_AT_address_class(0x20)

$C$DW$T$209	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$209, DW_AT_name("size_t")
	.dwattr $C$DW$T$209, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$209, DW_AT_language(DW_LANG_C)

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

$C$DW$1055	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1055, DW_AT_type(*$C$DW$T$5)

$C$DW$T$216	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$216, DW_AT_type(*$C$DW$1055)

$C$DW$T$217	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$217, DW_AT_type(*$C$DW$T$216)
	.dwattr $C$DW$T$217, DW_AT_address_class(0x20)

$C$DW$T$222	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$222, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$222, DW_AT_address_class(0x20)


$C$DW$T$158	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$158, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$158, DW_AT_byte_size(0x01)
$C$DW$1056	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1056, DW_AT_name("Error_free")
	.dwattr $C$DW$1056, DW_AT_const_value(0x00)

$C$DW$1057	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1057, DW_AT_name("Error_occurred")
	.dwattr $C$DW$1057, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$158

$C$DW$T$159	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$159, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$159, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$T$159, DW_AT_language(DW_LANG_C)


$C$DW$T$123	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$123, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$123, DW_AT_byte_size(0x01)
$C$DW$1058	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1058, DW_AT_name("Initialisation")
	.dwattr $C$DW$1058, DW_AT_const_value(0x00)

$C$DW$1059	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1059, DW_AT_name("Disconnected")
	.dwattr $C$DW$1059, DW_AT_const_value(0x01)

$C$DW$1060	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1060, DW_AT_name("Connecting")
	.dwattr $C$DW$1060, DW_AT_const_value(0x02)

$C$DW$1061	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1061, DW_AT_name("Preparing")
	.dwattr $C$DW$1061, DW_AT_const_value(0x02)

$C$DW$1062	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1062, DW_AT_name("Stopped")
	.dwattr $C$DW$1062, DW_AT_const_value(0x04)

$C$DW$1063	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1063, DW_AT_name("Operational")
	.dwattr $C$DW$1063, DW_AT_const_value(0x05)

$C$DW$1064	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1064, DW_AT_name("Pre_operational")
	.dwattr $C$DW$1064, DW_AT_const_value(0x7f)

$C$DW$1065	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$1065, DW_AT_name("Unknown_state")
	.dwattr $C$DW$1065, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$123

$C$DW$T$124	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$124, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$124, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$T$124, DW_AT_language(DW_LANG_C)


$C$DW$T$137	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$137, DW_AT_type(*$C$DW$T$124)
	.dwattr $C$DW$T$137, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$137, DW_AT_byte_size(0x80)
$C$DW$1066	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1066, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$137


$C$DW$T$99	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$99, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x06)
$C$DW$1067	.dwtag  DW_TAG_member
	.dwattr $C$DW$1067, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1067, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$1067, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$1067, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1067, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1068	.dwtag  DW_TAG_member
	.dwattr $C$DW$1068, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1068, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$1068, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$1068, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1068, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1069	.dwtag  DW_TAG_member
	.dwattr $C$DW$1069, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1069, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$1069, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$1069, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1069, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1070	.dwtag  DW_TAG_member
	.dwattr $C$DW$1070, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1070, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$1070, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$1070, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1070, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1071	.dwtag  DW_TAG_member
	.dwattr $C$DW$1071, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1071, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$1071, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$1071, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1071, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1072	.dwtag  DW_TAG_member
	.dwattr $C$DW$1072, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1072, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$1072, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$1072, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$1072, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99

$C$DW$T$111	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$111, DW_AT_name("quick_index")
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$111, DW_AT_language(DW_LANG_C)

$C$DW$1073	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1073, DW_AT_type(*$C$DW$T$111)

$C$DW$T$112	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$1073)

$C$DW$T$113	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$T$113, DW_AT_address_class(0x20)


$C$DW$T$165	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$165, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$165, DW_AT_byte_size(0x1756)
$C$DW$1074	.dwtag  DW_TAG_member
	.dwattr $C$DW$1074, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1074, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$1074, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$1074, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1074, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1075	.dwtag  DW_TAG_member
	.dwattr $C$DW$1075, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1075, DW_AT_name("objdict")
	.dwattr $C$DW$1075, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$1075, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1075, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1076	.dwtag  DW_TAG_member
	.dwattr $C$DW$1076, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$1076, DW_AT_name("PDO_status")
	.dwattr $C$DW$1076, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$1076, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1076, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1077	.dwtag  DW_TAG_member
	.dwattr $C$DW$1077, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$1077, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$1077, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$1077, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1077, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1078	.dwtag  DW_TAG_member
	.dwattr $C$DW$1078, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$1078, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$1078, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$1078, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1078, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1079	.dwtag  DW_TAG_member
	.dwattr $C$DW$1079, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1079, DW_AT_name("sendTimer")
	.dwattr $C$DW$1079, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$1079, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1079, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1080	.dwtag  DW_TAG_member
	.dwattr $C$DW$1080, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$1080, DW_AT_name("firstIndex")
	.dwattr $C$DW$1080, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$1080, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1080, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1081	.dwtag  DW_TAG_member
	.dwattr $C$DW$1081, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$1081, DW_AT_name("lastIndex")
	.dwattr $C$DW$1081, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$1081, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1081, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1082	.dwtag  DW_TAG_member
	.dwattr $C$DW$1082, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$1082, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$1082, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$1082, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1082, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1083	.dwtag  DW_TAG_member
	.dwattr $C$DW$1083, DW_AT_type(*$C$DW$T$117)
	.dwattr $C$DW$1083, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$1083, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$1083, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$1083, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1084	.dwtag  DW_TAG_member
	.dwattr $C$DW$1084, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$1084, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$1084, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$1084, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$1084, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1085	.dwtag  DW_TAG_member
	.dwattr $C$DW$1085, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$1085, DW_AT_name("transfers")
	.dwattr $C$DW$1085, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$1085, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1085, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1086	.dwtag  DW_TAG_member
	.dwattr $C$DW$1086, DW_AT_type(*$C$DW$T$124)
	.dwattr $C$DW$1086, DW_AT_name("nodeState")
	.dwattr $C$DW$1086, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$1086, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$1086, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1087	.dwtag  DW_TAG_member
	.dwattr $C$DW$1087, DW_AT_type(*$C$DW$T$125)
	.dwattr $C$DW$1087, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$1087, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$1087, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$1087, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1088	.dwtag  DW_TAG_member
	.dwattr $C$DW$1088, DW_AT_type(*$C$DW$T$128)
	.dwattr $C$DW$1088, DW_AT_name("initialisation")
	.dwattr $C$DW$1088, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$1088, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$1088, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1089	.dwtag  DW_TAG_member
	.dwattr $C$DW$1089, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$1089, DW_AT_name("preOperational")
	.dwattr $C$DW$1089, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$1089, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$1089, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1090	.dwtag  DW_TAG_member
	.dwattr $C$DW$1090, DW_AT_type(*$C$DW$T$130)
	.dwattr $C$DW$1090, DW_AT_name("operational")
	.dwattr $C$DW$1090, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$1090, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$1090, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1091	.dwtag  DW_TAG_member
	.dwattr $C$DW$1091, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$1091, DW_AT_name("stopped")
	.dwattr $C$DW$1091, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$1091, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$1091, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1092	.dwtag  DW_TAG_member
	.dwattr $C$DW$1092, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$1092, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$1092, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$1092, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$1092, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1093	.dwtag  DW_TAG_member
	.dwattr $C$DW$1093, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$1093, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$1093, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$1093, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$1093, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1094	.dwtag  DW_TAG_member
	.dwattr $C$DW$1094, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1094, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$1094, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$1094, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$1094, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1095	.dwtag  DW_TAG_member
	.dwattr $C$DW$1095, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1095, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$1095, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$1095, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$1095, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1096	.dwtag  DW_TAG_member
	.dwattr $C$DW$1096, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$1096, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$1096, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$1096, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$1096, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1097	.dwtag  DW_TAG_member
	.dwattr $C$DW$1097, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$1097, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$1097, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$1097, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$1097, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1098	.dwtag  DW_TAG_member
	.dwattr $C$DW$1098, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1098, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$1098, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$1098, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$1098, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1099	.dwtag  DW_TAG_member
	.dwattr $C$DW$1099, DW_AT_type(*$C$DW$T$136)
	.dwattr $C$DW$1099, DW_AT_name("heartbeatError")
	.dwattr $C$DW$1099, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$1099, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$1099, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1100	.dwtag  DW_TAG_member
	.dwattr $C$DW$1100, DW_AT_type(*$C$DW$T$137)
	.dwattr $C$DW$1100, DW_AT_name("NMTable")
	.dwattr $C$DW$1100, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$1100, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$1100, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1101	.dwtag  DW_TAG_member
	.dwattr $C$DW$1101, DW_AT_type(*$C$DW$T$138)
	.dwattr $C$DW$1101, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$1101, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$1101, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$1101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1102	.dwtag  DW_TAG_member
	.dwattr $C$DW$1102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1102, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$1102, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$1102, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$1102, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1103	.dwtag  DW_TAG_member
	.dwattr $C$DW$1103, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1103, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$1103, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$1103, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$1103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1104	.dwtag  DW_TAG_member
	.dwattr $C$DW$1104, DW_AT_type(*$C$DW$T$139)
	.dwattr $C$DW$1104, DW_AT_name("nodeguardError")
	.dwattr $C$DW$1104, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$1104, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$1104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1105	.dwtag  DW_TAG_member
	.dwattr $C$DW$1105, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$1105, DW_AT_name("GuardTime")
	.dwattr $C$DW$1105, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$1105, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$1105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1106	.dwtag  DW_TAG_member
	.dwattr $C$DW$1106, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1106, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$1106, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$1106, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$1106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1107	.dwtag  DW_TAG_member
	.dwattr $C$DW$1107, DW_AT_type(*$C$DW$T$138)
	.dwattr $C$DW$1107, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$1107, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$1107, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$1107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1108	.dwtag  DW_TAG_member
	.dwattr $C$DW$1108, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1108, DW_AT_name("syncTimer")
	.dwattr $C$DW$1108, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$1108, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$1108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1109	.dwtag  DW_TAG_member
	.dwattr $C$DW$1109, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1109, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$1109, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$1109, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$1109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1110	.dwtag  DW_TAG_member
	.dwattr $C$DW$1110, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1110, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$1110, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$1110, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$1110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1111	.dwtag  DW_TAG_member
	.dwattr $C$DW$1111, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$1111, DW_AT_name("post_sync")
	.dwattr $C$DW$1111, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$1111, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$1111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1112	.dwtag  DW_TAG_member
	.dwattr $C$DW$1112, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$1112, DW_AT_name("post_TPDO")
	.dwattr $C$DW$1112, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$1112, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$1112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1113	.dwtag  DW_TAG_member
	.dwattr $C$DW$1113, DW_AT_type(*$C$DW$T$142)
	.dwattr $C$DW$1113, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$1113, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$1113, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$1113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1114	.dwtag  DW_TAG_member
	.dwattr $C$DW$1114, DW_AT_type(*$C$DW$T$145)
	.dwattr $C$DW$1114, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$1114, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$1114, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$1114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1115	.dwtag  DW_TAG_member
	.dwattr $C$DW$1115, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1115, DW_AT_name("toggle")
	.dwattr $C$DW$1115, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$1115, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$1115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1116	.dwtag  DW_TAG_member
	.dwattr $C$DW$1116, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$1116, DW_AT_name("canHandle")
	.dwattr $C$DW$1116, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$1116, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$1116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1117	.dwtag  DW_TAG_member
	.dwattr $C$DW$1117, DW_AT_type(*$C$DW$T$154)
	.dwattr $C$DW$1117, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$1117, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$1117, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$1117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1118	.dwtag  DW_TAG_member
	.dwattr $C$DW$1118, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$1118, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$1118, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$1118, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$1118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1119	.dwtag  DW_TAG_member
	.dwattr $C$DW$1119, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$1119, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$1119, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$1119, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$1119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1120	.dwtag  DW_TAG_member
	.dwattr $C$DW$1120, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1120, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$1120, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$1120, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$1120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1121	.dwtag  DW_TAG_member
	.dwattr $C$DW$1121, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1121, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$1121, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$1121, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$1121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1122	.dwtag  DW_TAG_member
	.dwattr $C$DW$1122, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1122, DW_AT_name("dcf_status")
	.dwattr $C$DW$1122, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$1122, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$1122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1123	.dwtag  DW_TAG_member
	.dwattr $C$DW$1123, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1123, DW_AT_name("dcf_size")
	.dwattr $C$DW$1123, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$1123, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$1123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1124	.dwtag  DW_TAG_member
	.dwattr $C$DW$1124, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1124, DW_AT_name("dcf_data")
	.dwattr $C$DW$1124, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$1124, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$1124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1125	.dwtag  DW_TAG_member
	.dwattr $C$DW$1125, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$1125, DW_AT_name("error_state")
	.dwattr $C$DW$1125, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$1125, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$1125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1126	.dwtag  DW_TAG_member
	.dwattr $C$DW$1126, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1126, DW_AT_name("error_history_size")
	.dwattr $C$DW$1126, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$1126, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$1126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1127	.dwtag  DW_TAG_member
	.dwattr $C$DW$1127, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1127, DW_AT_name("error_number")
	.dwattr $C$DW$1127, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$1127, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$1127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1128	.dwtag  DW_TAG_member
	.dwattr $C$DW$1128, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1128, DW_AT_name("error_first_element")
	.dwattr $C$DW$1128, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$1128, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$1128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1129	.dwtag  DW_TAG_member
	.dwattr $C$DW$1129, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$1129, DW_AT_name("error_register")
	.dwattr $C$DW$1129, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$1129, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$1129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1130	.dwtag  DW_TAG_member
	.dwattr $C$DW$1130, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$1130, DW_AT_name("error_cobid")
	.dwattr $C$DW$1130, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$1130, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$1130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1131	.dwtag  DW_TAG_member
	.dwattr $C$DW$1131, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$1131, DW_AT_name("error_data")
	.dwattr $C$DW$1131, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$1131, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$1131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1132	.dwtag  DW_TAG_member
	.dwattr $C$DW$1132, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$1132, DW_AT_name("post_emcy")
	.dwattr $C$DW$1132, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$1132, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$1132, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$165

$C$DW$T$107	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$107, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)

$C$DW$T$108	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$T$108, DW_AT_address_class(0x20)


$C$DW$T$166	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$166, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$166, DW_AT_byte_size(0x0e)
$C$DW$1133	.dwtag  DW_TAG_member
	.dwattr $C$DW$1133, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1133, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$1133, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$1133, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1134	.dwtag  DW_TAG_member
	.dwattr $C$DW$1134, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1134, DW_AT_name("event_timer")
	.dwattr $C$DW$1134, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$1134, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1135	.dwtag  DW_TAG_member
	.dwattr $C$DW$1135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1135, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$1135, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$1135, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1136	.dwtag  DW_TAG_member
	.dwattr $C$DW$1136, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$1136, DW_AT_name("last_message")
	.dwattr $C$DW$1136, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$1136, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1136, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$166

$C$DW$T$104	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$104, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)

$C$DW$T$105	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$T$105, DW_AT_address_class(0x20)


$C$DW$T$168	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$168, DW_AT_name("struct_s_timer_entry")
	.dwattr $C$DW$T$168, DW_AT_byte_size(0x0c)
$C$DW$1137	.dwtag  DW_TAG_member
	.dwattr $C$DW$1137, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1137, DW_AT_name("state")
	.dwattr $C$DW$1137, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$1137, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1138	.dwtag  DW_TAG_member
	.dwattr $C$DW$1138, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1138, DW_AT_name("d")
	.dwattr $C$DW$1138, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$1138, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1139	.dwtag  DW_TAG_member
	.dwattr $C$DW$1139, DW_AT_type(*$C$DW$T$167)
	.dwattr $C$DW$1139, DW_AT_name("callback")
	.dwattr $C$DW$1139, DW_AT_TI_symbol_name("_callback")
	.dwattr $C$DW$1139, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1140	.dwtag  DW_TAG_member
	.dwattr $C$DW$1140, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1140, DW_AT_name("id")
	.dwattr $C$DW$1140, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$1140, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1141	.dwtag  DW_TAG_member
	.dwattr $C$DW$1141, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1141, DW_AT_name("val")
	.dwattr $C$DW$1141, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$1141, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1142	.dwtag  DW_TAG_member
	.dwattr $C$DW$1142, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1142, DW_AT_name("interval")
	.dwattr $C$DW$1142, DW_AT_TI_symbol_name("_interval")
	.dwattr $C$DW$1142, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1142, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$168

$C$DW$T$271	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$271, DW_AT_name("s_timer_entry")
	.dwattr $C$DW$T$271, DW_AT_type(*$C$DW$T$168)
	.dwattr $C$DW$T$271, DW_AT_language(DW_LANG_C)


$C$DW$T$272	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$272, DW_AT_type(*$C$DW$T$271)
	.dwattr $C$DW$T$272, DW_AT_language(DW_LANG_C)
$C$DW$1143	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$272


$C$DW$T$173	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$173, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$173, DW_AT_byte_size(0x222)
$C$DW$1144	.dwtag  DW_TAG_member
	.dwattr $C$DW$1144, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1144, DW_AT_name("CliServNbr")
	.dwattr $C$DW$1144, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$1144, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1145	.dwtag  DW_TAG_member
	.dwattr $C$DW$1145, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1145, DW_AT_name("whoami")
	.dwattr $C$DW$1145, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$1145, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1146	.dwtag  DW_TAG_member
	.dwattr $C$DW$1146, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1146, DW_AT_name("state")
	.dwattr $C$DW$1146, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$1146, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1147	.dwtag  DW_TAG_member
	.dwattr $C$DW$1147, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1147, DW_AT_name("toggle")
	.dwattr $C$DW$1147, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$1147, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1148	.dwtag  DW_TAG_member
	.dwattr $C$DW$1148, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1148, DW_AT_name("abortCode")
	.dwattr $C$DW$1148, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$1148, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1149	.dwtag  DW_TAG_member
	.dwattr $C$DW$1149, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1149, DW_AT_name("index")
	.dwattr $C$DW$1149, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$1149, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1150	.dwtag  DW_TAG_member
	.dwattr $C$DW$1150, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1150, DW_AT_name("subIndex")
	.dwattr $C$DW$1150, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$1150, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$1150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1151	.dwtag  DW_TAG_member
	.dwattr $C$DW$1151, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1151, DW_AT_name("count")
	.dwattr $C$DW$1151, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$1151, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1152	.dwtag  DW_TAG_member
	.dwattr $C$DW$1152, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1152, DW_AT_name("offset")
	.dwattr $C$DW$1152, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$1152, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1153	.dwtag  DW_TAG_member
	.dwattr $C$DW$1153, DW_AT_type(*$C$DW$T$169)
	.dwattr $C$DW$1153, DW_AT_name("data")
	.dwattr $C$DW$1153, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$1153, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1154	.dwtag  DW_TAG_member
	.dwattr $C$DW$1154, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1154, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$1154, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$1154, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$1154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1155	.dwtag  DW_TAG_member
	.dwattr $C$DW$1155, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1155, DW_AT_name("blksize")
	.dwattr $C$DW$1155, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$1155, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$1155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1156	.dwtag  DW_TAG_member
	.dwattr $C$DW$1156, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1156, DW_AT_name("ackseq")
	.dwattr $C$DW$1156, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$1156, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$1156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1157	.dwtag  DW_TAG_member
	.dwattr $C$DW$1157, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1157, DW_AT_name("objsize")
	.dwattr $C$DW$1157, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$1157, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$1157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1158	.dwtag  DW_TAG_member
	.dwattr $C$DW$1158, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1158, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$1158, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$1158, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$1158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1159	.dwtag  DW_TAG_member
	.dwattr $C$DW$1159, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1159, DW_AT_name("seqno")
	.dwattr $C$DW$1159, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$1159, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$1159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1160	.dwtag  DW_TAG_member
	.dwattr $C$DW$1160, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1160, DW_AT_name("endfield")
	.dwattr $C$DW$1160, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$1160, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$1160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1161	.dwtag  DW_TAG_member
	.dwattr $C$DW$1161, DW_AT_type(*$C$DW$T$171)
	.dwattr $C$DW$1161, DW_AT_name("rxstep")
	.dwattr $C$DW$1161, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$1161, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$1161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1162	.dwtag  DW_TAG_member
	.dwattr $C$DW$1162, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$1162, DW_AT_name("tmpData")
	.dwattr $C$DW$1162, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$1162, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$1162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1163	.dwtag  DW_TAG_member
	.dwattr $C$DW$1163, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1163, DW_AT_name("dataType")
	.dwattr $C$DW$1163, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$1163, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$1163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1164	.dwtag  DW_TAG_member
	.dwattr $C$DW$1164, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1164, DW_AT_name("timer")
	.dwattr $C$DW$1164, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$1164, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$1164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1165	.dwtag  DW_TAG_member
	.dwattr $C$DW$1165, DW_AT_type(*$C$DW$T$172)
	.dwattr $C$DW$1165, DW_AT_name("Callback")
	.dwattr $C$DW$1165, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$1165, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$1165, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$173

$C$DW$T$121	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$121, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$121, DW_AT_type(*$C$DW$T$173)
	.dwattr $C$DW$T$121, DW_AT_language(DW_LANG_C)


$C$DW$T$122	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$122, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$T$122, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$122, DW_AT_byte_size(0x1554)
$C$DW$1166	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1166, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$122


$C$DW$T$176	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$176, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$176, DW_AT_byte_size(0x04)
$C$DW$1167	.dwtag  DW_TAG_member
	.dwattr $C$DW$1167, DW_AT_type(*$C$DW$T$175)
	.dwattr $C$DW$1167, DW_AT_name("pSubindex")
	.dwattr $C$DW$1167, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$1167, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1168	.dwtag  DW_TAG_member
	.dwattr $C$DW$1168, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1168, DW_AT_name("bSubCount")
	.dwattr $C$DW$1168, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$1168, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1169	.dwtag  DW_TAG_member
	.dwattr $C$DW$1169, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1169, DW_AT_name("index")
	.dwattr $C$DW$1169, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$1169, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$1169, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$176

$C$DW$T$101	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$101, DW_AT_name("indextable")
	.dwattr $C$DW$T$101, DW_AT_type(*$C$DW$T$176)
	.dwattr $C$DW$T$101, DW_AT_language(DW_LANG_C)

$C$DW$1170	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1170, DW_AT_type(*$C$DW$T$101)

$C$DW$T$102	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$1170)

$C$DW$T$103	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$103, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$T$103, DW_AT_address_class(0x20)


$C$DW$T$152	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$152, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$T$152, DW_AT_language(DW_LANG_C)
$C$DW$1171	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1171, DW_AT_type(*$C$DW$T$11)

$C$DW$1172	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1172, DW_AT_type(*$C$DW$T$132)

$C$DW$1173	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$1173, DW_AT_type(*$C$DW$T$151)

	.dwendtag $C$DW$T$152

$C$DW$T$153	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$153, DW_AT_type(*$C$DW$T$152)
	.dwattr $C$DW$T$153, DW_AT_address_class(0x20)

$C$DW$T$154	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$154, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$154, DW_AT_type(*$C$DW$T$153)
	.dwattr $C$DW$T$154, DW_AT_language(DW_LANG_C)


$C$DW$T$177	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$177, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$177, DW_AT_byte_size(0x06)
$C$DW$1174	.dwtag  DW_TAG_member
	.dwattr $C$DW$1174, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1174, DW_AT_name("bAccessType")
	.dwattr $C$DW$1174, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$1174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1175	.dwtag  DW_TAG_member
	.dwattr $C$DW$1175, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1175, DW_AT_name("bDataType")
	.dwattr $C$DW$1175, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$1175, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1176	.dwtag  DW_TAG_member
	.dwattr $C$DW$1176, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1176, DW_AT_name("size")
	.dwattr $C$DW$1176, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$1176, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1177	.dwtag  DW_TAG_member
	.dwattr $C$DW$1177, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$1177, DW_AT_name("pObject")
	.dwattr $C$DW$1177, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$1177, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1177, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$177

$C$DW$T$174	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$174, DW_AT_name("subindex")
	.dwattr $C$DW$T$174, DW_AT_type(*$C$DW$T$177)
	.dwattr $C$DW$T$174, DW_AT_language(DW_LANG_C)

$C$DW$T$175	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$175, DW_AT_type(*$C$DW$T$174)
	.dwattr $C$DW$T$175, DW_AT_address_class(0x20)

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

$C$DW$1178	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1178, DW_AT_name("AL")
	.dwattr $C$DW$1178, DW_AT_location[DW_OP_reg0]

$C$DW$1179	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1179, DW_AT_name("AH")
	.dwattr $C$DW$1179, DW_AT_location[DW_OP_reg1]

$C$DW$1180	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1180, DW_AT_name("PL")
	.dwattr $C$DW$1180, DW_AT_location[DW_OP_reg2]

$C$DW$1181	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1181, DW_AT_name("PH")
	.dwattr $C$DW$1181, DW_AT_location[DW_OP_reg3]

$C$DW$1182	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1182, DW_AT_name("SP")
	.dwattr $C$DW$1182, DW_AT_location[DW_OP_reg20]

$C$DW$1183	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1183, DW_AT_name("XT")
	.dwattr $C$DW$1183, DW_AT_location[DW_OP_reg21]

$C$DW$1184	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1184, DW_AT_name("T")
	.dwattr $C$DW$1184, DW_AT_location[DW_OP_reg22]

$C$DW$1185	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1185, DW_AT_name("ST0")
	.dwattr $C$DW$1185, DW_AT_location[DW_OP_reg23]

$C$DW$1186	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1186, DW_AT_name("ST1")
	.dwattr $C$DW$1186, DW_AT_location[DW_OP_reg24]

$C$DW$1187	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1187, DW_AT_name("PC")
	.dwattr $C$DW$1187, DW_AT_location[DW_OP_reg25]

$C$DW$1188	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1188, DW_AT_name("RPC")
	.dwattr $C$DW$1188, DW_AT_location[DW_OP_reg26]

$C$DW$1189	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1189, DW_AT_name("FP")
	.dwattr $C$DW$1189, DW_AT_location[DW_OP_reg28]

$C$DW$1190	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1190, DW_AT_name("DP")
	.dwattr $C$DW$1190, DW_AT_location[DW_OP_reg29]

$C$DW$1191	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1191, DW_AT_name("SXM")
	.dwattr $C$DW$1191, DW_AT_location[DW_OP_reg30]

$C$DW$1192	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1192, DW_AT_name("PM")
	.dwattr $C$DW$1192, DW_AT_location[DW_OP_reg31]

$C$DW$1193	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1193, DW_AT_name("OVM")
	.dwattr $C$DW$1193, DW_AT_location[DW_OP_regx 0x20]

$C$DW$1194	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1194, DW_AT_name("PAGE0")
	.dwattr $C$DW$1194, DW_AT_location[DW_OP_regx 0x21]

$C$DW$1195	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1195, DW_AT_name("AMODE")
	.dwattr $C$DW$1195, DW_AT_location[DW_OP_regx 0x22]

$C$DW$1196	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1196, DW_AT_name("INTM")
	.dwattr $C$DW$1196, DW_AT_location[DW_OP_regx 0x23]

$C$DW$1197	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1197, DW_AT_name("IFR")
	.dwattr $C$DW$1197, DW_AT_location[DW_OP_regx 0x24]

$C$DW$1198	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1198, DW_AT_name("IER")
	.dwattr $C$DW$1198, DW_AT_location[DW_OP_regx 0x25]

$C$DW$1199	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1199, DW_AT_name("V")
	.dwattr $C$DW$1199, DW_AT_location[DW_OP_regx 0x26]

$C$DW$1200	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1200, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$1200, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$1201	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1201, DW_AT_name("VOL")
	.dwattr $C$DW$1201, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$1202	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1202, DW_AT_name("AR0")
	.dwattr $C$DW$1202, DW_AT_location[DW_OP_reg4]

$C$DW$1203	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1203, DW_AT_name("XAR0")
	.dwattr $C$DW$1203, DW_AT_location[DW_OP_reg5]

$C$DW$1204	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1204, DW_AT_name("AR1")
	.dwattr $C$DW$1204, DW_AT_location[DW_OP_reg6]

$C$DW$1205	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1205, DW_AT_name("XAR1")
	.dwattr $C$DW$1205, DW_AT_location[DW_OP_reg7]

$C$DW$1206	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1206, DW_AT_name("AR2")
	.dwattr $C$DW$1206, DW_AT_location[DW_OP_reg8]

$C$DW$1207	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1207, DW_AT_name("XAR2")
	.dwattr $C$DW$1207, DW_AT_location[DW_OP_reg9]

$C$DW$1208	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1208, DW_AT_name("AR3")
	.dwattr $C$DW$1208, DW_AT_location[DW_OP_reg10]

$C$DW$1209	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1209, DW_AT_name("XAR3")
	.dwattr $C$DW$1209, DW_AT_location[DW_OP_reg11]

$C$DW$1210	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1210, DW_AT_name("AR4")
	.dwattr $C$DW$1210, DW_AT_location[DW_OP_reg12]

$C$DW$1211	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1211, DW_AT_name("XAR4")
	.dwattr $C$DW$1211, DW_AT_location[DW_OP_reg13]

$C$DW$1212	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1212, DW_AT_name("AR5")
	.dwattr $C$DW$1212, DW_AT_location[DW_OP_reg14]

$C$DW$1213	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1213, DW_AT_name("XAR5")
	.dwattr $C$DW$1213, DW_AT_location[DW_OP_reg15]

$C$DW$1214	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1214, DW_AT_name("AR6")
	.dwattr $C$DW$1214, DW_AT_location[DW_OP_reg16]

$C$DW$1215	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1215, DW_AT_name("XAR6")
	.dwattr $C$DW$1215, DW_AT_location[DW_OP_reg17]

$C$DW$1216	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1216, DW_AT_name("AR7")
	.dwattr $C$DW$1216, DW_AT_location[DW_OP_reg18]

$C$DW$1217	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1217, DW_AT_name("XAR7")
	.dwattr $C$DW$1217, DW_AT_location[DW_OP_reg19]

$C$DW$1218	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1218, DW_AT_name("R0HL")
	.dwattr $C$DW$1218, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$1219	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1219, DW_AT_name("R0H")
	.dwattr $C$DW$1219, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$1220	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1220, DW_AT_name("R1HL")
	.dwattr $C$DW$1220, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$1221	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1221, DW_AT_name("R1H")
	.dwattr $C$DW$1221, DW_AT_location[DW_OP_regx 0x30]

$C$DW$1222	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1222, DW_AT_name("R2HL")
	.dwattr $C$DW$1222, DW_AT_location[DW_OP_regx 0x33]

$C$DW$1223	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1223, DW_AT_name("R2H")
	.dwattr $C$DW$1223, DW_AT_location[DW_OP_regx 0x34]

$C$DW$1224	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1224, DW_AT_name("R3HL")
	.dwattr $C$DW$1224, DW_AT_location[DW_OP_regx 0x37]

$C$DW$1225	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1225, DW_AT_name("R3H")
	.dwattr $C$DW$1225, DW_AT_location[DW_OP_regx 0x38]

$C$DW$1226	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1226, DW_AT_name("R4HL")
	.dwattr $C$DW$1226, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$1227	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1227, DW_AT_name("R4H")
	.dwattr $C$DW$1227, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$1228	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1228, DW_AT_name("R5HL")
	.dwattr $C$DW$1228, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$1229	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1229, DW_AT_name("R5H")
	.dwattr $C$DW$1229, DW_AT_location[DW_OP_regx 0x40]

$C$DW$1230	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1230, DW_AT_name("R6HL")
	.dwattr $C$DW$1230, DW_AT_location[DW_OP_regx 0x43]

$C$DW$1231	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1231, DW_AT_name("R6H")
	.dwattr $C$DW$1231, DW_AT_location[DW_OP_regx 0x44]

$C$DW$1232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1232, DW_AT_name("R7HL")
	.dwattr $C$DW$1232, DW_AT_location[DW_OP_regx 0x47]

$C$DW$1233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1233, DW_AT_name("R7H")
	.dwattr $C$DW$1233, DW_AT_location[DW_OP_regx 0x48]

$C$DW$1234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1234, DW_AT_name("RBL")
	.dwattr $C$DW$1234, DW_AT_location[DW_OP_regx 0x49]

$C$DW$1235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1235, DW_AT_name("RB")
	.dwattr $C$DW$1235, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$1236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1236, DW_AT_name("STFL")
	.dwattr $C$DW$1236, DW_AT_location[DW_OP_regx 0x27]

$C$DW$1237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1237, DW_AT_name("STF")
	.dwattr $C$DW$1237, DW_AT_location[DW_OP_regx 0x28]

$C$DW$1238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1238, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$1238, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

