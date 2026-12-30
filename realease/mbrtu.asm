;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:45 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ModbusDataTimer+0,32
	.bits	-1,16			; _ModbusDataTimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_ModbusDataTimer_callback+0,32
	.bits	0,32			; _ModbusDataTimer_callback @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ssprintf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$71)

$C$DW$3	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("OSprintf")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_OSprintf")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$71)

$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$4


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("OSTimeDly")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_OSTimeDly")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$58)

	.dwendtag $C$DW$7


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("eMBWritePortSCIC")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_eMBWritePortSCIC")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$67)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$9


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("MBerrShow")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_MBerrShow")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$71)

$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$27)

	.dwendtag $C$DW$12

$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("ScicRxBuf")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_ScicRxBuf")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$49)

	.dwendtag $C$DW$16


$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("OSSemSet")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_OSSemSet")
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external
$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$57)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$20)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$59)

	.dwendtag $C$DW$18


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("OSSemPend")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_OSSemPend")
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$57)

$C$DW$24	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$58)

$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$59)

	.dwendtag $C$DW$22

	.global	_ModbusDataTimer
_ModbusDataTimer:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("ModbusDataTimer")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_ModbusDataTimer")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _ModbusDataTimer]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_external

$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("End1No")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_End1No")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external

_eSndState:	.usect	".ebss",1,1,0
$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("eSndState")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_eSndState")
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$28, DW_AT_location[DW_OP_addr _eSndState]

_eRcvState:	.usect	".ebss",1,1,0
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("eRcvState")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_eRcvState")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_addr _eRcvState]

$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("Head1No")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_Head1No")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external


$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("xMBPortSerialInit")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_xMBPortSerialInit")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external
$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$30)

$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$31)

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$30)

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$25)

	.dwendtag $C$DW$31


$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("MBusRevData_main")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_MBusRevData_main")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external
	.dwendtag $C$DW$36


$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("MDelAlarm")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_MDelAlarm")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external
$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$81)

$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$54)

	.dwendtag $C$DW$37


$C$DW$40	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$40, DW_AT_name("MSetAlarm")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_MSetAlarm")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external
$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$54)

$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$84)

$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$84)

$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$55)

	.dwendtag $C$DW$40


$C$DW$45	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$45, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external
	.dwendtag $C$DW$45

	.global	_ModbusDataTimer_callback
_ModbusDataTimer_callback:	.usect	".ebss",2,1,1
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("ModbusDataTimer_callback")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_ModbusDataTimer_callback")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _ModbusDataTimer_callback]
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$46, DW_AT_external

$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("_485RevSem")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("__485RevSem")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$47, DW_AT_declaration
	.dwattr $C$DW$47, DW_AT_external


$C$DW$48	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$48, DW_AT_name("memcpy")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external
$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$3)

$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$46)

$C$DW$51	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$48

	.global	_CRC_16_Tab
	.sect	"OPT_DATA2"
	.align	1
_CRC_16_Tab:
	.bits	0,16			; _CRC_16_Tab[0] @ 0
	.bits	52225,16			; _CRC_16_Tab[1] @ 16
	.bits	55297,16			; _CRC_16_Tab[2] @ 32
	.bits	5120,16			; _CRC_16_Tab[3] @ 48
	.bits	61441,16			; _CRC_16_Tab[4] @ 64
	.bits	15360,16			; _CRC_16_Tab[5] @ 80
	.bits	10240,16			; _CRC_16_Tab[6] @ 96
	.bits	58369,16			; _CRC_16_Tab[7] @ 112
	.bits	40961,16			; _CRC_16_Tab[8] @ 128
	.bits	27648,16			; _CRC_16_Tab[9] @ 144
	.bits	30720,16			; _CRC_16_Tab[10] @ 160
	.bits	46081,16			; _CRC_16_Tab[11] @ 176
	.bits	20480,16			; _CRC_16_Tab[12] @ 192
	.bits	39937,16			; _CRC_16_Tab[13] @ 208
	.bits	34817,16			; _CRC_16_Tab[14] @ 224
	.bits	17408,16			; _CRC_16_Tab[15] @ 240

$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("CRC_16_Tab")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_CRC_16_Tab")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _CRC_16_Tab]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$52, DW_AT_external

	.global	_ReceiveStrBlock
_ReceiveStrBlock:	.usect	"MODBUSRAMBLOCK",300,1,0
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("ReceiveStrBlock")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_ReceiveStrBlock")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _ReceiveStrBlock]
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$53, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\146682 
	.sect	".text"
	.clink
	.global	_crc16

$C$DW$54	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$54, DW_AT_name("crc16")
	.dwattr $C$DW$54, DW_AT_low_pc(_crc16)
	.dwattr $C$DW$54, DW_AT_high_pc(0x00)
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_crc16")
	.dwattr $C$DW$54, DW_AT_external
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$54, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$54, DW_AT_TI_begin_line(0x6b)
	.dwattr $C$DW$54, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$54, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 108,column 1,is_stmt,address _crc16,isa 0

	.dwfde $C$DW$CIE, _crc16
$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_name("pdata")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg12]

$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_name("pdata_len")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_pdata_len")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 107 | unsigned int crc16(unsigned char * pdata, unsigned char pdata_len)     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _crc16                        FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_crc16:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("pdata")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_breg20 -2]

$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("pdata_len")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_pdata_len")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_breg20 -3]

$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("i")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_breg20 -4]

$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("temp")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_breg20 -5]

$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("crc_16")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_crc_16")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_breg20 -6]

;----------------------------------------------------------------------
; 109 | unsigned char i,temp;                                                  
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |108| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 110,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | unsigned int crc_16 = 0xffff;                                          
;----------------------------------------------------------------------
        MOV       *-SP[6],#65535        ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 111,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | for(i=0;i<pdata_len;i++)                                               
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |111| 
        B         $C$L2,UNC             ; [CPU_] |111| 
        ; branch occurs ; [] |111| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 113,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | temp = ((unsigned char)(crc_16&0x000F))^(pdata[i]&0x0F);               
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |113| 
        MOVZ      AR0,*-SP[4]           ; [CPU_] |113| 
        MOV       AH,*-SP[6]            ; [CPU_] |113| 
        ANDB      AH,#0x0f              ; [CPU_] |113| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |113| 
        ANDB      AL,#0x0f              ; [CPU_] |113| 
        XOR       AL,AH                 ; [CPU_] |113| 
        MOV       *-SP[5],AL            ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 114,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | crc_16 >>= 4;                                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |114| 
        LSR       AL,4                  ; [CPU_] |114| 
        MOV       *-SP[6],AL            ; [CPU_] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 115,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | crc_16 ^= CRC_16_Tab[temp];                                            
;----------------------------------------------------------------------
        MOVZ      AR0,*-SP[5]           ; [CPU_] |115| 
        MOVL      XAR4,#_CRC_16_Tab     ; [CPU_U] |115| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |115| 
        XOR       *-SP[6],AL            ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 116,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | temp = ((unsigned char)(crc_16&0x000F))^(pdata[i]>>4);                 
;----------------------------------------------------------------------
        MOVZ      AR0,*-SP[4]           ; [CPU_] |116| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |116| 
        MOV       AH,*-SP[6]            ; [CPU_] |116| 
        ANDB      AH,#0x0f              ; [CPU_] |116| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |116| 
        LSR       AL,4                  ; [CPU_] |116| 
        XOR       AL,AH                 ; [CPU_] |116| 
        MOV       *-SP[5],AL            ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 117,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | crc_16 >>= 4;                                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |117| 
        LSR       AL,4                  ; [CPU_] |117| 
        MOV       *-SP[6],AL            ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 118,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | crc_16 ^= CRC_16_Tab[temp];                                            
;----------------------------------------------------------------------
        MOVZ      AR0,*-SP[5]           ; [CPU_] |118| 
        MOVL      XAR4,#_CRC_16_Tab     ; [CPU_U] |118| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |118| 
        XOR       *-SP[6],AL            ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 111,column 23,is_stmt,isa 0
        INC       *-SP[4]               ; [CPU_] |111| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 111,column 11,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |111| 
        CMP       AL,*-SP[4]            ; [CPU_] |111| 
        B         $C$L1,HI              ; [CPU_] |111| 
        ; branchcc occurs ; [] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 120,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | return crc_16;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 121,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$54, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$54, DW_AT_TI_end_line(0x79)
	.dwattr $C$DW$54, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$54

	.sect	".text"
	.clink
	.global	_eMBRTUInit

$C$DW$63	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$63, DW_AT_name("eMBRTUInit")
	.dwattr $C$DW$63, DW_AT_low_pc(_eMBRTUInit)
	.dwattr $C$DW$63, DW_AT_high_pc(0x00)
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_eMBRTUInit")
	.dwattr $C$DW$63, DW_AT_external
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$63, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$63, DW_AT_TI_begin_line(0x7f)
	.dwattr $C$DW$63, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$63, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 128,column 1,is_stmt,address _eMBRTUInit,isa 0

	.dwfde $C$DW$CIE, _eMBRTUInit
$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg12]

$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_name("ucPort")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_ucPort")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg14]

$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg0]

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("eParity")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_eParity")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 127 | eMBErrorCode  eMBRTUInit( UCHAR ucSlaveAddress, UCHAR ucPort, ULONG ulB
;     | audRate, eMBParity eParity )                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBRTUInit                   FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  7 Auto,  0 SOE     *
;***************************************************************

_eMBRTUInit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_breg20 -2]

$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("ucPort")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_ucPort")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_breg20 -3]

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_breg20 -6]

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("eStatus")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_eStatus")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_breg20 -7]

$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("cpu_sr")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_breg20 -8]

        MOV       *-SP[3],AR5           ; [CPU_] |128| 
        MOV       *-SP[2],AR4           ; [CPU_] |128| 
        MOVL      *-SP[6],ACC           ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 129,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | eMBErrorCode    eStatus = MB_ENOERR;                                   
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 131,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |131| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 133,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | ( void )ucSlaveAddress;                                                
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 134,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | ENTER_CRITICAL_SECTION(  ); // ¹ØÖÐ¶Ï , ÓÐ ucCriticalNesting Ç¶Ì×¼ÆËã  
;----------------------------------------------------------------------
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |134| 
        ; call occurs [#_CPU_SR_Save] ; [] |134| 
        MOV       *-SP[8],AL            ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 137,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | eRcvState = STATE_RX_INIT;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOV       @_eRcvState,#0        ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 138,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | eSndState = STATE_TX_IDLE; // ÉèÎª  ¿ÕÏÐ ×´Ì¬                          
;----------------------------------------------------------------------
        MOV       @_eSndState,#0        ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 139,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | if( xMBPortSerialInit( ucPort, ulBaudRate, 8, eParity ) == FALSE )     
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |139| 
        MOVB      XAR5,#8               ; [CPU_] |139| 
        MOV       *-SP[1],AL            ; [CPU_] |139| 
        MOVZ      AR4,*-SP[3]           ; [CPU_] |139| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |139| 
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_name("_xMBPortSerialInit")
	.dwattr $C$DW$74, DW_AT_TI_call

        LCR       #_xMBPortSerialInit   ; [CPU_] |139| 
        ; call occurs [#_xMBPortSerialInit] ; [] |139| 
        CMPB      AL,#0                 ; [CPU_] |139| 
        B         $C$L3,NEQ             ; [CPU_] |139| 
        ; branchcc occurs ; [] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 141,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | eStatus = MB_EPORTERR;                                                 
;----------------------------------------------------------------------
        MOVB      *-SP[7],#9,UNC        ; [CPU_] |141| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 144,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | EXIT_CRITICAL_SECTION(  );  // ¿ªÖÐ¶Ï                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[8]            ; [CPU_] |144| 
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$75, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |144| 
        ; call occurs [#_CPU_SR_Restore] ; [] |144| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 146,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | return eStatus;                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |146| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 147,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$63, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$63, DW_AT_TI_end_line(0x93)
	.dwattr $C$DW$63, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$63

	.sect	".text"
	.clink
	.global	_vMBPortTimersDisable

$C$DW$77	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$77, DW_AT_name("vMBPortTimersDisable")
	.dwattr $C$DW$77, DW_AT_low_pc(_vMBPortTimersDisable)
	.dwattr $C$DW$77, DW_AT_high_pc(0x00)
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_vMBPortTimersDisable")
	.dwattr $C$DW$77, DW_AT_external
	.dwattr $C$DW$77, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$77, DW_AT_TI_begin_line(0x96)
	.dwattr $C$DW$77, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$77, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 151,column 1,is_stmt,address _vMBPortTimersDisable,isa 0

	.dwfde $C$DW$CIE, _vMBPortTimersDisable
;----------------------------------------------------------------------
; 150 | void vMBPortTimersDisable( void ) // ÓÉÖÐ¶Ï µ÷ÓÃ. ¹Ø±Õ 10ms ³¬Ê±       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _vMBPortTimersDisable         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_vMBPortTimersDisable:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback); 
;----------------------------------------------------------------------
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       AL,@_ModbusDataTimer  ; [CPU_] |152| 
        MOVL      XAR4,@_ModbusDataTimer_callback ; [CPU_] |152| 
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_MDelAlarm")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_MDelAlarm           ; [CPU_] |152| 
        ; call occurs [#_MDelAlarm] ; [] |152| 
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       @_ModbusDataTimer,AL  ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 153,column 1,is_stmt,isa 0
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$77, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$77, DW_AT_TI_end_line(0x99)
	.dwattr $C$DW$77, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$77

	.sect	".text"
	.clink
	.global	_eMBRTUReceive

$C$DW$80	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$80, DW_AT_name("eMBRTUReceive")
	.dwattr $C$DW$80, DW_AT_low_pc(_eMBRTUReceive)
	.dwattr $C$DW$80, DW_AT_high_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_eMBRTUReceive")
	.dwattr $C$DW$80, DW_AT_external
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$80, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$80, DW_AT_TI_begin_line(0xa0)
	.dwattr $C$DW$80, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$80, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 161,column 1,is_stmt,address _eMBRTUReceive,isa 0

	.dwfde $C$DW$CIE, _eMBRTUReceive
$C$DW$81	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$81, DW_AT_name("pucRcvAddress")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_pucRcvAddress")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg12]

$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("pucFrame")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg14]

$C$DW$83	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$83, DW_AT_name("pusLength")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_pusLength")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 160 | eMBErrorCode  eMBRTUReceive( UCHAR * pucRcvAddress, UCHAR ** pucFrame,
;     | USHORT * pusLength )//   ÑéÖ¤ crc, ²¢ È¡Éè±¸µØÖ·, Êý¾ÝµØÖ·, ¼°³¤¶È. ÓÉÂ
;     | ÖÑ¯ Ó¦´ð µ÷ÓÃ                                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBRTUReceive                FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_eMBRTUReceive:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("pucRcvAddress")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_pucRcvAddress")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_breg20 -6]

$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("pucFrame")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_breg20 -8]

$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("eStatus")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_eStatus")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_breg20 -9]

        MOVL      *-SP[8],XAR5          ; [CPU_] |161| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 162,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | eMBErrorCode    eStatus = MB_ENOERR;                                   
; 165 | assert( usRcvBufferPos < MB_SER_PDU_SIZE_MAX );  // 256                
;----------------------------------------------------------------------
        MOV       *-SP[9],#0            ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 168,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | if( ( usRcvBufferPos >= MB_SER_PDU_SIZE_MIN )                          
; 169 |     && ( crc16( ucRTUBuf, usRcvBufferPos ) == 0 ) ) //Crc ÕýÈ·         
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       AL,@_End1No           ; [CPU_] |168| 
        CMPB      AL,#4                 ; [CPU_] |168| 
        B         $C$L4,LT              ; [CPU_] |168| 
        ; branchcc occurs ; [] |168| 
        MOV       AL,@_End1No           ; [CPU_] |168| 
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |168| 
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_name("_crc16")
	.dwattr $C$DW$87, DW_AT_TI_call

        LCR       #_crc16               ; [CPU_] |168| 
        ; call occurs [#_crc16] ; [] |168| 
        CMPB      AL,#0                 ; [CPU_] |168| 
        B         $C$L4,NEQ             ; [CPU_] |168| 
        ; branchcc occurs ; [] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 171,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | memcpy(ReceiveStrBlock,ucRTUBuf,usRcvBufferPos);                       
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR5,#_ScicRxBuf      ; [CPU_U] |171| 
        MOVL      XAR4,#_ReceiveStrBlock ; [CPU_U] |171| 
        MOV       ACC,@_End1No          ; [CPU_] |171| 
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_name("_memcpy")
	.dwattr $C$DW$88, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |171| 
        ; call occurs [#_memcpy] ; [] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 175,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | *pucRcvAddress = ReceiveStrBlock[MB_SER_PDU_ADDR_OFF]; // È¡ Éè±¸ µØÖ· 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |175| 
        MOVW      DP,#_ReceiveStrBlock  ; [CPU_U] 
        MOV       AL,@_ReceiveStrBlock  ; [CPU_] |175| 
        MOV       *+XAR4[0],AL          ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 180,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | *pusLength = ( USHORT )( usRcvBufferPos - MB_SER_PDU_PDU_OFF - MB_SER_P
;     | DU_SIZE_CRC );  // È¡Êý¾Ý ³¤¶È                                         
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[14]         ; [CPU_] |180| 
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       AL,@_End1No           ; [CPU_] |180| 
        ADDB      AL,#-3                ; [CPU_] |180| 
        MOV       *+XAR4[0],AL          ; [CPU_] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 183,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | *pucFrame = ( UCHAR * ) & ReceiveStrBlock[MB_SER_PDU_PDU_OFF]; // È¡Êý¾
;     | Ý Ê×µØÖ·¡£ ²ÉÓÃ ScicRxBuf È«¾Ö±äÁ¿Êý×é                                 
; 184 | // xFrameReceived = TRUE;                                              
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[8]          ; [CPU_] |183| 
        MOVL      XAR4,#_ReceiveStrBlock+1 ; [CPU_U] |183| 
        MOVL      *+XAR5[0],XAR4        ; [CPU_] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 185,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 186 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L7,UNC             ; [CPU_] |185| 
        ; branch occurs ; [] |185| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 188,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | ucRTUBuf[usRcvBufferPos] = 0;   // ×Ö·ûÎ²                              
;----------------------------------------------------------------------
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |188| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |188| 
        ADD       ACC,@_End1No          ; [CPU_] |188| 
        MOVL      XAR4,ACC              ; [CPU_] |188| 
        MOV       *+XAR4[0],#0          ; [CPU_] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 189,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | if(usRcvBufferPos < MB_SER_PDU_SIZE_MIN) {                             
;----------------------------------------------------------------------
        MOV       AL,@_End1No           ; [CPU_] |189| 
        CMPB      AL,#4                 ; [CPU_] |189| 
        B         $C$L5,GEQ             ; [CPU_] |189| 
        ; branchcc occurs ; [] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 190,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | ssprintf("\n SIZE_MIN,%s \n",ucRTUBuf);                                
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL1         ; [CPU_U] |190| 
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |190| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |190| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |190| 
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_name("_ssprintf")
	.dwattr $C$DW$89, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |190| 
        ; call occurs [#_ssprintf] ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 191,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | }else{                                                                 
;----------------------------------------------------------------------
        B         $C$L6,UNC             ; [CPU_] |191| 
        ; branch occurs ; [] |191| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 192,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | ssprintf("\n CRC_ERR,%s \n",ucRTUBuf);                                 
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL2         ; [CPU_U] |192| 
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |192| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |192| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |192| 
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_name("_ssprintf")
	.dwattr $C$DW$90, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |192| 
        ; call occurs [#_ssprintf] ; [] |192| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 194,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 194 | eStatus = MB_EIO;  // CRC ³ö´í                                         
;----------------------------------------------------------------------
        MOVB      *-SP[9],#11,UNC       ; [CPU_] |194| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 197,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | return eStatus;                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[9]            ; [CPU_] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 198,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$80, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$80, DW_AT_TI_end_line(0xc6)
	.dwattr $C$DW$80, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$80

	.sect	".text"
	.clink
	.global	_eMBRtuDataBuild

$C$DW$92	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$92, DW_AT_name("eMBRtuDataBuild")
	.dwattr $C$DW$92, DW_AT_low_pc(_eMBRtuDataBuild)
	.dwattr $C$DW$92, DW_AT_high_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_eMBRtuDataBuild")
	.dwattr $C$DW$92, DW_AT_external
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$92, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$92, DW_AT_TI_begin_line(0xc9)
	.dwattr $C$DW$92, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$92, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 202,column 1,is_stmt,address _eMBRtuDataBuild,isa 0

	.dwfde $C$DW$CIE, _eMBRtuDataBuild
$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg0]

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("pucFrame")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg12]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("cmd")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg1]

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("ucDataAddr")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_ucDataAddr")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg14]

$C$DW$97	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$97, DW_AT_name("CntOrConent")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_CntOrConent")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_breg20 -15]

;----------------------------------------------------------------------
; 201 | int  eMBRtuDataBuild( UCHAR ucSlaveAddress,UCHAR * pucFrame,UCHAR cmd,U
;     | SHORT ucDataAddr,USHORT CntOrConent ) // Éú³É ·¢ËÍ Ò»Ö¡                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBRtuDataBuild              FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 11 Auto,  0 SOE     *
;***************************************************************

_eMBRtuDataBuild:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -14
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_breg20 -1]

$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("pucFrame")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_breg20 -4]

$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("cmd")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_breg20 -5]

$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("ucDataAddr")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_ucDataAddr")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_breg20 -6]

$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("usCRC16")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_usCRC16")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_breg20 -7]

$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("pucSndBufferCur")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_pucSndBufferCur")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_breg20 -10]

$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("i")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 203 | USHORT          usCRC16;                                               
; 204 |     UCHAR *pucSndBufferCur;                                            
;----------------------------------------------------------------------
        MOV       *-SP[6],AR5           ; [CPU_] |202| 
        MOV       *-SP[5],AH            ; [CPU_] |202| 
        MOV       *-SP[1],AL            ; [CPU_] |202| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 205,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 205 | int i=0;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |205| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 208,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | pucSndBufferCur = ( UCHAR * ) pucFrame;                                
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |208| 
        MOVL      *-SP[10],ACC          ; [CPU_] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 209,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | pucSndBufferCur[i++] = ucSlaveAddress;                                 
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVB      AH,#1                 ; [CPU_] |209| 
        MOV       AL,*-SP[11]           ; [CPU_] |209| 
        MOVZ      AR7,*-SP[1]           ; [CPU_] |209| 
        ADD       AH,AL                 ; [CPU_] |209| 
        MOV       *-SP[11],AH           ; [CPU_] |209| 
        MOV       ACC,AL                ; [CPU_] |209| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |209| 
        MOVL      XAR4,ACC              ; [CPU_] |209| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |209| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 210,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | pucSndBufferCur[i++] = cmd;                                            
; 211 |     //-- Êý¾ÝµØÖ· ---------                                            
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |210| 
        MOV       AL,*-SP[11]           ; [CPU_] |210| 
        MOVZ      AR7,*-SP[5]           ; [CPU_] |210| 
        ADD       AH,AL                 ; [CPU_] |210| 
        MOV       *-SP[11],AH           ; [CPU_] |210| 
        MOV       ACC,AL                ; [CPU_] |210| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |210| 
        MOVL      XAR4,ACC              ; [CPU_] |210| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 212,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | pucSndBufferCur[i++] = ( unsigned char )( ucDataAddr >> 8 ); // HIGH 8 
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |212| 
        MOV       AL,*-SP[11]           ; [CPU_] |212| 
        ADD       AH,AL                 ; [CPU_] |212| 
        MOV       *-SP[11],AH           ; [CPU_] |212| 
        MOV       ACC,AL                ; [CPU_] |212| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |212| 
        MOVL      XAR4,ACC              ; [CPU_] |212| 
        MOV       AL,*-SP[6]            ; [CPU_] |212| 
        LSR       AL,8                  ; [CPU_] |212| 
        MOV       *+XAR4[0],AL          ; [CPU_] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 213,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | pucSndBufferCur[i++] = ( unsigned char )( ucDataAddr & 0xFF ); // LOW 8
;     |                                                                        
; 214 |     //---- Êý¾Ý³¤¶È(¶Á) »ò Êý¾Ý ÄÚÈÝ(Ð´)                               
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |213| 
        MOV       AL,*-SP[11]           ; [CPU_] |213| 
        ADD       AH,AL                 ; [CPU_] |213| 
        MOV       *-SP[11],AH           ; [CPU_] |213| 
        MOV       ACC,AL                ; [CPU_] |213| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |213| 
        MOVL      XAR4,ACC              ; [CPU_] |213| 
        MOV       AL,*-SP[6]            ; [CPU_] |213| 
        ANDB      AL,#0xff              ; [CPU_] |213| 
        MOV       *+XAR4[0],AL          ; [CPU_] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 215,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 215 | pucSndBufferCur[i++] = ( unsigned char )( CntOrConent >> 8 ); // HIGH 8
;     |   ¶Á£º Êý¾Ý³¤¶È£¬ Ð´£ºÊý¾ÝÄÚÈÝ                                         
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |215| 
        MOV       AL,*-SP[11]           ; [CPU_] |215| 
        ADD       AH,AL                 ; [CPU_] |215| 
        MOV       *-SP[11],AH           ; [CPU_] |215| 
        MOV       ACC,AL                ; [CPU_] |215| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |215| 
        MOVL      XAR4,ACC              ; [CPU_] |215| 
        MOV       AL,*-SP[15]           ; [CPU_] |215| 
        LSR       AL,8                  ; [CPU_] |215| 
        MOV       *+XAR4[0],AL          ; [CPU_] |215| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 216,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | pucSndBufferCur[i++] = ( unsigned char )( CntOrConent & 0xFF ); // LOW
;     | 8                                                                      
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |216| 
        MOV       AL,*-SP[11]           ; [CPU_] |216| 
        ADD       AH,AL                 ; [CPU_] |216| 
        MOV       *-SP[11],AH           ; [CPU_] |216| 
        MOV       ACC,AL                ; [CPU_] |216| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |216| 
        MOVL      XAR4,ACC              ; [CPU_] |216| 
        MOV       AL,*-SP[15]           ; [CPU_] |216| 
        ANDB      AL,#0xff              ; [CPU_] |216| 
        MOV       *+XAR4[0],AL          ; [CPU_] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 219,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | usCRC16 = crc16(  pucSndBufferCur, i );                                
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[10]         ; [CPU_] |219| 
        MOV       AL,*-SP[11]           ; [CPU_] |219| 
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_name("_crc16")
	.dwattr $C$DW$105, DW_AT_TI_call

        LCR       #_crc16               ; [CPU_] |219| 
        ; call occurs [#_crc16] ; [] |219| 
        MOV       *-SP[7],AL            ; [CPU_] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 220,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | pucSndBufferCur[i++] = ( UCHAR )( usCRC16 & 0xFF );                    
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |220| 
        MOV       AL,*-SP[11]           ; [CPU_] |220| 
        SETC      SXM                   ; [CPU_] 
        ADD       AH,AL                 ; [CPU_] |220| 
        MOV       *-SP[11],AH           ; [CPU_] |220| 
        MOV       ACC,AL                ; [CPU_] |220| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |220| 
        MOVL      XAR4,ACC              ; [CPU_] |220| 
        MOV       AL,*-SP[7]            ; [CPU_] |220| 
        ANDB      AL,#0xff              ; [CPU_] |220| 
        MOV       *+XAR4[0],AL          ; [CPU_] |220| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 221,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | pucSndBufferCur[i++] = ( UCHAR )( usCRC16 >> 8 );                      
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |221| 
        MOV       AL,*-SP[11]           ; [CPU_] |221| 
        ADD       AH,AL                 ; [CPU_] |221| 
        MOV       *-SP[11],AH           ; [CPU_] |221| 
        MOV       ACC,AL                ; [CPU_] |221| 
        ADDL      ACC,*-SP[10]          ; [CPU_] |221| 
        MOVL      XAR4,ACC              ; [CPU_] |221| 
        MOV       AL,*-SP[7]            ; [CPU_] |221| 
        LSR       AL,8                  ; [CPU_] |221| 
        MOV       *+XAR4[0],AL          ; [CPU_] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 223,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |223| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 224,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$92, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$92, DW_AT_TI_end_line(0xe0)
	.dwattr $C$DW$92, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$92

	.sect	".text"
	.clink
	.global	_eMBRtuRecoderBuild

$C$DW$107	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$107, DW_AT_name("eMBRtuRecoderBuild")
	.dwattr $C$DW$107, DW_AT_low_pc(_eMBRtuRecoderBuild)
	.dwattr $C$DW$107, DW_AT_high_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_eMBRtuRecoderBuild")
	.dwattr $C$DW$107, DW_AT_external
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$107, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$107, DW_AT_TI_begin_line(0xe3)
	.dwattr $C$DW$107, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$107, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 228,column 1,is_stmt,address _eMBRtuRecoderBuild,isa 0

	.dwfde $C$DW$CIE, _eMBRtuRecoderBuild
$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg0]

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("pucFrame")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg12]

$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("recoderno")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg1]

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_name("recoderlen")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_recoderlen")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_breg20 -19]

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_name("pStr")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg14]

$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("bWrite")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_bWrite")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_breg20 -20]

;----------------------------------------------------------------------
; 227 | int  eMBRtuRecoderBuild( UCHAR ucSlaveAddress,UCHAR * pucFrame,USHORT r
;     | ecoderno,USHORT recoderlen,const USHORT *pStr ,int bWrite) // Éú³É  ¶àÊ
;     | ý¾Ý Ò»Ö¡                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBRtuRecoderBuild           FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 15 Auto,  0 SOE     *
;***************************************************************

_eMBRtuRecoderBuild:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -18
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -1]

$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("pucFrame")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_breg20 -4]

$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("recoderno")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_recoderno")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_breg20 -5]

$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("pStr")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_breg20 -8]

$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("usCRC16")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_usCRC16")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_breg20 -9]

$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("pucSndBufferCur")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_pucSndBufferCur")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_breg20 -12]

$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("i")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_breg20 -13]

$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("j")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_breg20 -14]

$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("cnt")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_breg20 -15]

;----------------------------------------------------------------------
; 229 | USHORT          usCRC16;                                               
; 230 |     UCHAR *pucSndBufferCur;                                            
;----------------------------------------------------------------------
        MOV       *-SP[5],AH            ; [CPU_] |228| 
        MOV       *-SP[1],AL            ; [CPU_] |228| 
        MOVL      *-SP[8],XAR5          ; [CPU_] |228| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |228| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 231,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | int i=0,j=0,cnt;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[13],#0           ; [CPU_] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 231,column 11,is_stmt,isa 0
        MOV       *-SP[14],#0           ; [CPU_] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 233,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | if(recoderno > 66 ) { ESTOP0; recoderno = 66; }                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |233| 
        CMPB      AL,#66                ; [CPU_] |233| 
        B         $C$L8,LOS             ; [CPU_] |233| 
        ; branchcc occurs ; [] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 233,column 24,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 233,column 32,is_stmt,isa 0
        MOVB      *-SP[5],#66,UNC       ; [CPU_] |233| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 234 | if(recoderlen > 140 ) { ESTOP0; recoderlen = 140; }                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[19]           ; [CPU_] |234| 
        CMPB      AL,#140               ; [CPU_] |234| 
        B         $C$L9,LOS             ; [CPU_] |234| 
        ; branchcc occurs ; [] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 234,column 26,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 234,column 34,is_stmt,isa 0
        MOVB      *-SP[19],#140,UNC     ; [CPU_] |234| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 236,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | pucSndBufferCur = ( UCHAR * ) pucFrame;                                
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |236| 
        MOVL      *-SP[12],ACC          ; [CPU_] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 237,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | pucSndBufferCur[i++] = ucSlaveAddress; // addr                         
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       AL,*-SP[13]           ; [CPU_] |237| 
        MOVB      AH,#1                 ; [CPU_] |237| 
        MOVZ      AR7,*-SP[1]           ; [CPU_] |237| 
        ADD       AH,AL                 ; [CPU_] |237| 
        MOV       *-SP[13],AH           ; [CPU_] |237| 
        MOV       ACC,AL                ; [CPU_] |237| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |237| 
        MOVL      XAR4,ACC              ; [CPU_] |237| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 238,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | if(bWrite)  pucSndBufferCur[i++] = 0x15;    // Ð´  0x15                
;----------------------------------------------------------------------
        MOV       AL,*-SP[20]           ; [CPU_] |238| 
        B         $C$L10,EQ             ; [CPU_] |238| 
        ; branchcc occurs ; [] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 238,column 16,is_stmt,isa 0
        MOV       AL,*-SP[13]           ; [CPU_] |238| 
        MOVB      AH,#1                 ; [CPU_] |238| 
        ADD       AH,AL                 ; [CPU_] |238| 
        MOV       *-SP[13],AH           ; [CPU_] |238| 
        MOV       ACC,AL                ; [CPU_] |238| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |238| 
        MOVL      XAR4,ACC              ; [CPU_] |238| 
        MOVB      *+XAR4[0],#21,UNC     ; [CPU_] |238| 
        B         $C$L11,UNC            ; [CPU_] |238| 
        ; branch occurs ; [] |238| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 239,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 239 | else                pucSndBufferCur[i++] = 0x14;    // ¶Á  0x14        
; 240 | //---- Êý¾Ý³¤¶È ---- Ð´£º7+Cnt*2, ¶Á: 7+2 ----                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |239| 
        MOVB      AH,#1                 ; [CPU_] |239| 
        ADD       AH,AL                 ; [CPU_] |239| 
        MOV       *-SP[13],AH           ; [CPU_] |239| 
        MOV       ACC,AL                ; [CPU_] |239| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |239| 
        MOVL      XAR4,ACC              ; [CPU_] |239| 
        MOVB      *+XAR4[0],#20,UNC     ; [CPU_] |239| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 241,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | if(bWrite)  cnt = 7 + recoderlen*2 ; // Ð´                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[20]           ; [CPU_] |241| 
        B         $C$L12,EQ             ; [CPU_] |241| 
        ; branchcc occurs ; [] |241| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 241,column 16,is_stmt,isa 0
        MOV       ACC,*-SP[19] << #1    ; [CPU_] |241| 
        ADDB      AL,#7                 ; [CPU_] |241| 
        MOV       *-SP[15],AL           ; [CPU_] |241| 
        B         $C$L13,UNC            ; [CPU_] |241| 
        ; branch occurs ; [] |241| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 242,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | else                cnt = 7;        // 7 +2 ¶Á                         
;----------------------------------------------------------------------
        MOVB      *-SP[15],#7,UNC       ; [CPU_] |242| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 243,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | pucSndBufferCur[i++] = cnt;                                            
; 244 | //------ ²Î¿¼ ÀàÐÍ ---06-------------                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |243| 
        MOVB      AH,#1                 ; [CPU_] |243| 
        MOVZ      AR7,*-SP[15]          ; [CPU_] |243| 
        ADD       AH,AL                 ; [CPU_] |243| 
        MOV       *-SP[13],AH           ; [CPU_] |243| 
        MOV       ACC,AL                ; [CPU_] |243| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |243| 
        MOVL      XAR4,ACC              ; [CPU_] |243| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |243| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 245,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | pucSndBufferCur[i++] = 0x06;                                           
; 246 | //-------ÎÄ¼þºÅ ---- 01 ---------                                      
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |245| 
        MOV       AL,*-SP[13]           ; [CPU_] |245| 
        ADD       AH,AL                 ; [CPU_] |245| 
        MOV       *-SP[13],AH           ; [CPU_] |245| 
        MOV       ACC,AL                ; [CPU_] |245| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |245| 
        MOVL      XAR4,ACC              ; [CPU_] |245| 
        MOVB      *+XAR4[0],#6,UNC      ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 247,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | pucSndBufferCur[i++] = 0x00;                                           
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |247| 
        MOV       AL,*-SP[13]           ; [CPU_] |247| 
        ADD       AH,AL                 ; [CPU_] |247| 
        MOV       *-SP[13],AH           ; [CPU_] |247| 
        MOV       ACC,AL                ; [CPU_] |247| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |247| 
        MOVL      XAR4,ACC              ; [CPU_] |247| 
        MOV       *+XAR4[0],#0          ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 248,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | pucSndBufferCur[i++] = 0x01;                                           
; 249 | //------- ¼ÆÂ¼ºÅ -----recoderno --------                               
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |248| 
        MOV       AL,*-SP[13]           ; [CPU_] |248| 
        ADD       AH,AL                 ; [CPU_] |248| 
        MOV       *-SP[13],AH           ; [CPU_] |248| 
        MOV       ACC,AL                ; [CPU_] |248| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |248| 
        MOVL      XAR4,ACC              ; [CPU_] |248| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 250,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | pucSndBufferCur[i++] = ( unsigned char )( recoderno >> 8 ); // HIGH 8  
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |250| 
        MOV       AL,*-SP[13]           ; [CPU_] |250| 
        ADD       AH,AL                 ; [CPU_] |250| 
        MOV       *-SP[13],AH           ; [CPU_] |250| 
        MOV       ACC,AL                ; [CPU_] |250| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |250| 
        MOVL      XAR4,ACC              ; [CPU_] |250| 
        MOV       AL,*-SP[5]            ; [CPU_] |250| 
        LSR       AL,8                  ; [CPU_] |250| 
        MOV       *+XAR4[0],AL          ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 251,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | pucSndBufferCur[i++] = ( unsigned char )( recoderno & 0xFF ); // LOW 8 
; 252 | //-------¼ÆÂ¼³¤¶È -----recoderlen-----------                           
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |251| 
        MOV       AL,*-SP[13]           ; [CPU_] |251| 
        ADD       AH,AL                 ; [CPU_] |251| 
        MOV       *-SP[13],AH           ; [CPU_] |251| 
        MOV       ACC,AL                ; [CPU_] |251| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |251| 
        MOVL      XAR4,ACC              ; [CPU_] |251| 
        MOV       AL,*-SP[5]            ; [CPU_] |251| 
        ANDB      AL,#0xff              ; [CPU_] |251| 
        MOV       *+XAR4[0],AL          ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 253,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | pucSndBufferCur[i++] = ( unsigned char )( recoderlen >> 8 ); // HIGH 8 
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |253| 
        MOV       AL,*-SP[13]           ; [CPU_] |253| 
        ADD       AH,AL                 ; [CPU_] |253| 
        MOV       *-SP[13],AH           ; [CPU_] |253| 
        MOV       ACC,AL                ; [CPU_] |253| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |253| 
        MOVL      XAR4,ACC              ; [CPU_] |253| 
        MOV       AL,*-SP[19]           ; [CPU_] |253| 
        LSR       AL,8                  ; [CPU_] |253| 
        MOV       *+XAR4[0],AL          ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 254,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | pucSndBufferCur[i++] = ( unsigned char )( recoderlen & 0xFF ); // LOW 8
; 255 | //----- ¼ÆÂ¼Êý¾Ý -----pStr------------------------                     
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |254| 
        MOV       AL,*-SP[13]           ; [CPU_] |254| 
        ADD       AH,AL                 ; [CPU_] |254| 
        MOV       *-SP[13],AH           ; [CPU_] |254| 
        MOV       ACC,AL                ; [CPU_] |254| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |254| 
        MOVL      XAR4,ACC              ; [CPU_] |254| 
        MOV       AL,*-SP[19]           ; [CPU_] |254| 
        ANDB      AL,#0xff              ; [CPU_] |254| 
        MOV       *+XAR4[0],AL          ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 256,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | if(bWrite){                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[20]           ; [CPU_] |256| 
        B         $C$L16,EQ             ; [CPU_] |256| 
        ; branchcc occurs ; [] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 257,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | for(j=0;j<recoderlen;j++)                                              
;----------------------------------------------------------------------
        MOV       *-SP[14],#0           ; [CPU_] |257| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L15,UNC            ; [CPU_] |257| 
        ; branch occurs ; [] |257| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 259,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | pucSndBufferCur[i++] = ( unsigned char )(( pStr[j] >> 8 ) & 0xFF); // H
;     | IGH 8                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,*-SP[13]          ; [CPU_] |259| 
        MOVB      AH,#1                 ; [CPU_] |259| 
        MOVX      TL,*-SP[14]           ; [CPU_] |259| 
        ADD       AH,AR4                ; [CPU_] |259| 
        MOV       *-SP[13],AH           ; [CPU_] |259| 
        MOV       ACC,AR4               ; [CPU_] |259| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |259| 
        MOVL      XAR7,ACC              ; [CPU_] |259| 
        MOVL      ACC,XT                ; [CPU_] |259| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |259| 
        MOVL      XAR4,ACC              ; [CPU_] |259| 
        AND       AL,*+XAR4[0],#0xff00  ; [CPU_] |259| 
        MOVL      XAR4,XAR7             ; [CPU_] |259| 
        LSR       AL,8                  ; [CPU_] |259| 
        MOV       *+XAR4[0],AL          ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 260,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | pucSndBufferCur[i++] = ( unsigned char )( pStr[j] & 0xFF ); // LOW 8   
;----------------------------------------------------------------------
        MOVZ      AR4,*-SP[13]          ; [CPU_] |260| 
        MOVB      AH,#1                 ; [CPU_] |260| 
        ADD       AH,AR4                ; [CPU_] |260| 
        MOVX      TL,*-SP[14]           ; [CPU_] |260| 
        MOV       *-SP[13],AH           ; [CPU_] |260| 
        MOV       ACC,AR4               ; [CPU_] |260| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |260| 
        MOVL      XAR7,ACC              ; [CPU_] |260| 
        MOVL      ACC,XT                ; [CPU_] |260| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |260| 
        MOVL      XAR4,ACC              ; [CPU_] |260| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |260| 
        MOVL      XAR4,XAR7             ; [CPU_] |260| 
        ANDB      AL,#0xff              ; [CPU_] |260| 
        MOV       *+XAR4[0],AL          ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 257,column 24,is_stmt,isa 0
        INC       *-SP[14]              ; [CPU_] |257| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 257,column 11,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] |257| 
        CMP       AL,*-SP[14]           ; [CPU_] |257| 
        B         $C$L14,HI             ; [CPU_] |257| 
        ; branchcc occurs ; [] |257| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 264,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | usCRC16 = crc16(  pucSndBufferCur, i );                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |264| 
        MOVL      XAR4,*-SP[12]         ; [CPU_] |264| 
        SPM       #0                    ; [CPU_] 
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_crc16")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_crc16               ; [CPU_] |264| 
        ; call occurs [#_crc16] ; [] |264| 
        MOV       *-SP[9],AL            ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 265,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | pucSndBufferCur[i++] = ( UCHAR )( usCRC16 & 0xFF );                    
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |265| 
        SETC      SXM                   ; [CPU_] 
        MOV       AL,*-SP[13]           ; [CPU_] |265| 
        ADD       AH,AL                 ; [CPU_] |265| 
        MOV       *-SP[13],AH           ; [CPU_] |265| 
        MOV       ACC,AL                ; [CPU_] |265| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |265| 
        MOVL      XAR4,ACC              ; [CPU_] |265| 
        MOV       AL,*-SP[9]            ; [CPU_] |265| 
        ANDB      AL,#0xff              ; [CPU_] |265| 
        MOV       *+XAR4[0],AL          ; [CPU_] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 266,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | pucSndBufferCur[i++] = ( UCHAR )( usCRC16 >> 8 );                      
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |266| 
        MOV       AL,*-SP[13]           ; [CPU_] |266| 
        ADD       AH,AL                 ; [CPU_] |266| 
        MOV       *-SP[13],AH           ; [CPU_] |266| 
        MOV       ACC,AL                ; [CPU_] |266| 
        ADDL      ACC,*-SP[12]          ; [CPU_] |266| 
        MOVL      XAR4,ACC              ; [CPU_] |266| 
        MOV       AL,*-SP[9]            ; [CPU_] |266| 
        LSR       AL,8                  ; [CPU_] |266| 
        MOV       *+XAR4[0],AL          ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 268,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 269,column 1,is_stmt,isa 0
        SUBB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$107, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$107, DW_AT_TI_end_line(0x10d)
	.dwattr $C$DW$107, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$107

	.sect	".text"
	.clink
	.global	_eMBRTUSend

$C$DW$125	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$125, DW_AT_name("eMBRTUSend")
	.dwattr $C$DW$125, DW_AT_low_pc(_eMBRTUSend)
	.dwattr $C$DW$125, DW_AT_high_pc(0x00)
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_eMBRTUSend")
	.dwattr $C$DW$125, DW_AT_external
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$125, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$125, DW_AT_TI_begin_line(0x10f)
	.dwattr $C$DW$125, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$125, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 272,column 1,is_stmt,address _eMBRTUSend,isa 0

	.dwfde $C$DW$CIE, _eMBRTUSend
$C$DW$126	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$126, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg0]

$C$DW$127	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$127, DW_AT_name("pucFrame")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg12]

$C$DW$128	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$128, DW_AT_name("cmd")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg1]

$C$DW$129	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$129, DW_AT_name("ucDataAddr")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_ucDataAddr")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg14]

$C$DW$130	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$130, DW_AT_name("CntOrConent")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_CntOrConent")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_breg20 -13]

;----------------------------------------------------------------------
; 271 | eMBErrorCode  eMBRTUSend( UCHAR ucSlaveAddress,UCHAR * pucFrame,UCHAR c
;     | md,USHORT ucDataAddr,USHORT CntOrConent ) // CntOrConent ½â¶Á¡£  ¶Á£º Ê
;     | ý¾Ý³¤¶È£¬ Ð´£ºÊý¾ÝÄÚÈÝ  ·¢ËÍÒ»Ö¡ ÃüÁî                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBRTUSend                   FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_eMBRTUSend:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$131	.dwtag  DW_TAG_variable
	.dwattr $C$DW$131, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_breg20 -3]

$C$DW$132	.dwtag  DW_TAG_variable
	.dwattr $C$DW$132, DW_AT_name("pucFrame")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_breg20 -6]

$C$DW$133	.dwtag  DW_TAG_variable
	.dwattr $C$DW$133, DW_AT_name("cmd")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_breg20 -7]

$C$DW$134	.dwtag  DW_TAG_variable
	.dwattr $C$DW$134, DW_AT_name("ucDataAddr")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_ucDataAddr")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_breg20 -8]

$C$DW$135	.dwtag  DW_TAG_variable
	.dwattr $C$DW$135, DW_AT_name("uLen")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_uLen")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_breg20 -9]

;----------------------------------------------------------------------
; 273 | int uLen;                                                              
; 274 | //const USHORT *pStr;                                                  
;----------------------------------------------------------------------
        MOV       *-SP[8],AR5           ; [CPU_] |272| 
        MOV       *-SP[7],AH            ; [CPU_] |272| 
        MOV       *-SP[3],AL            ; [CPU_] |272| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | if(eRcvState != STATE_RX_IDLE)  // ·Ç¿ÕÏÐÔò µÈ 10ms                    
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOV       AL,@_eRcvState        ; [CPU_] |276| 
        CMPB      AL,#1                 ; [CPU_] |276| 
        B         $C$L17,EQ             ; [CPU_] |276| 
        ; branchcc occurs ; [] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 278,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | OSTimeDly(5);   // 10ms µÈ´ý                                           
;----------------------------------------------------------------------
        MOVB      ACC,#5                ; [CPU_] |278| 
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_name("_OSTimeDly")
	.dwattr $C$DW$136, DW_AT_TI_call

        LCR       #_OSTimeDly           ; [CPU_] |278| 
        ; call occurs [#_OSTimeDly] ; [] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 279,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | if(eRcvState != STATE_RX_IDLE){ // ·Ç¿ÕÏÐÔò ³ö´í·µ»Ø                   
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOV       AL,@_eRcvState        ; [CPU_] |279| 
        CMPB      AL,#1                 ; [CPU_] |279| 
        B         $C$L17,EQ             ; [CPU_] |279| 
        ; branchcc occurs ; [] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 280,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | ssprintf("\n485_txIO_err ");                                           
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |280| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |280| 
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_name("_ssprintf")
	.dwattr $C$DW$137, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |280| 
        ; call occurs [#_ssprintf] ; [] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 281,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | return MB_EIO; // scic ´®¿Ú ³ö´í                                       
; 284 | //----- Éú³É ·¢ËÍÖ¡ -------------                                      
;----------------------------------------------------------------------
        MOVB      AL,#11                ; [CPU_] |281| 
        B         $C$L20,UNC            ; [CPU_] |281| 
        ; branch occurs ; [] |281| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 285,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | uLen = eMBRtuDataBuild(ucSlaveAddress,pucFrame,cmd,ucDataAddr,CntOrCone
;     | nt);  //CntOrConent ½â¶Á¡£  ¶Á£º Êý¾Ý³¤¶È£¬ Ð´£ºÊý¾ÝÄÚÈÝ Éú³É ·¢ËÍÃüÁî 
; 287 | // ÏÈÉè ±êÖ¾,. ÒòÎªÖÐ¶Ï¿ÉÄÜÏÈ·¢Éú . ·¢Íêºó  ÓÉ xMBRTUTransmitFSM ÉèÎª S
;     | TATE_TX_XMIT,ÒÔ±ã ½ÓÊÕÊý¾Ý ÓÐÐ§. ÎÞÆäËü ÓÃ´¦                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |285| 
        MOV       *-SP[1],AL            ; [CPU_] |285| 
        MOVL      XAR4,*-SP[6]          ; [CPU_] |285| 
        MOVZ      AR5,*-SP[8]           ; [CPU_] |285| 
        MOV       AH,*-SP[7]            ; [CPU_] |285| 
        MOV       AL,*-SP[3]            ; [CPU_] |285| 
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_name("_eMBRtuDataBuild")
	.dwattr $C$DW$138, DW_AT_TI_call

        LCR       #_eMBRtuDataBuild     ; [CPU_] |285| 
        ; call occurs [#_eMBRtuDataBuild] ; [] |285| 
        MOV       *-SP[9],AL            ; [CPU_] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 288,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | eSndState = STATE_TX_XMIT;                  // ·¢Íêºó  ÓÉ xMBRTUTransmi
;     | tFSM ÉèÎª STATE_TX_XMIT , ½ÓÊÕÊý¾Ý ÓÐÐ§.                               
; 290 |     //------ ·¢ËÍ Êý¾Ý ---------------                                 
;----------------------------------------------------------------------
        MOVW      DP,#_eSndState        ; [CPU_U] 
        MOVB      @_eSndState,#1,UNC    ; [CPU_] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | eMBWritePortSCIC((char *)pucFrame,uLen); // ·¢ËÍ¡£ 485 Ð´ ´®¿Ú         
; 294 | //------×î¶àµÈ 160ms À´½ÓÊÕ Êý¾Ý . -Éè³¬Ê±,  µÈ´ý ÐÅºÅ --------------  
; 295 | {       INT8U os_err;                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |291| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("_eMBWritePortSCIC")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #_eMBWritePortSCIC    ; [CPU_] |291| 
        ; call occurs [#_eMBWritePortSCIC] ; [] |291| 

$C$DW$140	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_high_pc(0x00)
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("os_err")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 296,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | OSSemSet (_485RevSem,0,&os_err);  // ÐÅºÅ ÏÈ Çå 0                      
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |296| 
        MOVW      DP,#__485RevSem       ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |296| 
        SUBB      XAR5,#10              ; [CPU_U] |296| 
        MOVL      XAR4,@__485RevSem     ; [CPU_] |296| 
        MOVZ      AR5,AR5               ; [CPU_] |296| 
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_name("_OSSemSet")
	.dwattr $C$DW$142, DW_AT_TI_call

        LCR       #_OSSemSet            ; [CPU_] |296| 
        ; call occurs [#_OSSemSet] ; [] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 297,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | OSSemPend(_485RevSem,100,&os_err); // µÈ´ý ÐÅºÅÁ¿ 200ms                
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |297| 
        MOVW      DP,#__485RevSem       ; [CPU_U] 
        MOVB      ACC,#100              ; [CPU_] |297| 
        SUBB      XAR5,#10              ; [CPU_U] |297| 
        MOVL      XAR4,@__485RevSem     ; [CPU_] |297| 
        MOVZ      AR5,AR5               ; [CPU_] |297| 
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("_OSSemPend")
	.dwattr $C$DW$143, DW_AT_TI_call

        LCR       #_OSSemPend           ; [CPU_] |297| 
        ; call occurs [#_OSSemPend] ; [] |297| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 298,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | if(os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NONE ) // ·Ç³¬Ê±       
;----------------------------------------------------------------------
        MOV       AL,*-SP[10]           ; [CPU_] |298| 
        CMPB      AL,#10                ; [CPU_] |298| 
        B         $C$L18,EQ             ; [CPU_] |298| 
        ; branchcc occurs ; [] |298| 
        CMPB      AL,#0                 ; [CPU_] |298| 
        B         $C$L18,EQ             ; [CPU_] |298| 
        ; branchcc occurs ; [] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 300,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | OSprintf("\nMBSem_pend:",os_err); // ÏÔÊ¾³ö´íÂë                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[10]           ; [CPU_] |300| 
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |300| 
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_OSprintf")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |300| 
        ; call occurs [#_OSprintf] ; [] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 301,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | return MB_WAITERR;      // ÉèÖÃ µÈ´ý±êÖ¾Ê±³ö´í                         
; 303 | //------- ³¬Ê±¼ì²â ----------                                          
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |301| 
        B         $C$L20,UNC            ; [CPU_] |301| 
        ; branch occurs ; [] |301| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 304,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | if(os_err == OS_ERR_TIMEOUT)                                           
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |304| 
        B         $C$L19,NEQ            ; [CPU_] |304| 
        ; branchcc occurs ; [] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 306,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | eRcvState = STATE_RX_IDLE;      // ³¬Ê± »Ö¸´ Îª ¿ÕÏÐ                   
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOVB      @_eRcvState,#1,UNC    ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 307,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | return MB_READTIMEOUT;          // 485 ³¬Ê±                            
; 309 | //----- Õý³£·µ»Ø ----------                                            
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |307| 
        B         $C$L20,UNC            ; [CPU_] |307| 
        ; branch occurs ; [] |307| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 310,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | return MB_ENOERR;                                                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |310| 
        B         $C$L20,UNC            ; [CPU_] |310| 
        ; branch occurs ; [] |310| 
	.dwendtag $C$DW$140

$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 313,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$125, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$125, DW_AT_TI_end_line(0x139)
	.dwattr $C$DW$125, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$125

	.sect	".text"
	.clink
	.global	_xMBRTUReceiveFSM

$C$DW$146	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$146, DW_AT_name("xMBRTUReceiveFSM")
	.dwattr $C$DW$146, DW_AT_low_pc(_xMBRTUReceiveFSM)
	.dwattr $C$DW$146, DW_AT_high_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_xMBRTUReceiveFSM")
	.dwattr $C$DW$146, DW_AT_external
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$146, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$146, DW_AT_TI_begin_line(0x13e)
	.dwattr $C$DW$146, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$146, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 319,column 1,is_stmt,address _xMBRTUReceiveFSM,isa 0

	.dwfde $C$DW$CIE, _xMBRTUReceiveFSM
;----------------------------------------------------------------------
; 318 | BOOL  xMBRTUReceiveFSM( void ) // 485  ÓÉ sci ½ÓÊÕÖÐ¶Ïµ÷ÓÃ¡£ ÉèÖÃ 10ms
;     | ½ÓÊÕ³¬Ê±, ÈôÎÞÊý¾Ý Ôò ²úÉú¶¨Ê±ÖÐ¶Ï´¦Àí ½ÓÊÕÊý¾Ý.  sci ½ÓÊÕÖÐ¶Ïµ÷ÓÃ , ¹ý
;     | ³Ì                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBRTUReceiveFSM             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_xMBRTUReceiveFSM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$147	.dwtag  DW_TAG_variable
	.dwattr $C$DW$147, DW_AT_name("xTaskNeedSwitch")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_xTaskNeedSwitch")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_breg20 -3]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 320,column 28,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | BOOL   xTaskNeedSwitch = FALSE;                                        
; 322 | assert( eSndState == STATE_TX_IDLE );                                  
; 324 |     //--- ³ö´í ×´Ì¬ ÅÐ¶Ï ---------                                     
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 325,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | switch ( eRcvState )// ½ÓÊÕ×´Ì¬                                        
; 327 | case STATE_RX_INIT: // ³õÊ¼×´Ì¬ Ôò ¿ª¶¨Ê±Æ÷ 1800us                     
; 328 | case STATE_RX_ERROR: // ½ÓÊÕ ³ö´í Ôò ¿ª¶¨Ê±Æ÷                          
; 329 | case STATE_RX_IDLE: // ½ÓÊÕ¿ÕÏÐ Ôò ucRTUBuf[1] ÎªÆðÊ¼µØÖ· , Éè Îª½ÓÊÕ×´
;     | Ì¬ , ²¢¿ª¶¨Ê±Æ÷                                                        
; 330 |     break;                                                             
; 332 | case STATE_RX_RCV: // ½ÓÊÕ×´Ì¬ Èô Ð¡ÓÚ ×î´ó½ÓÊÕÊý Ôò ±£´æ½ÓÊÕµÄ ×Ö·û ,
;     | ÔÙ´Î¿ª ¶¨Ê±Æ÷                                                          
;----------------------------------------------------------------------
        B         $C$L22,UNC            ; [CPU_] |325| 
        ; branch occurs ; [] |325| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 333,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | if( End1No >= MB_SER_PDU_SIZE_MAX )                                    
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        CMP       @_End1No,#256         ; [CPU_] |333| 
        B         $C$L23,LT             ; [CPU_] |333| 
        ; branchcc occurs ; [] |333| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 335,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | eRcvState = STATE_RX_ERROR; // ½ÓÊÕ³ö´í                                
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOVB      @_eRcvState,#3,UNC    ; [CPU_] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 337,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | break;                                                                 
; 338 | default:                                                               
; 339 |         break;                                                         
; 341 | //--- ÉèÖÃ ¶¨Ê± ´¦Àí ÖÐ¶Ï --------------                               
;----------------------------------------------------------------------
        B         $C$L23,UNC            ; [CPU_] |337| 
        ; branch occurs ; [] |337| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 325,column 5,is_stmt,isa 0
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOV       AL,@_eRcvState        ; [CPU_] |325| 
        B         $C$L23,EQ             ; [CPU_] |325| 
        ; branchcc occurs ; [] |325| 
        CMPB      AL,#1                 ; [CPU_] |325| 
        B         $C$L23,EQ             ; [CPU_] |325| 
        ; branchcc occurs ; [] |325| 
        CMPB      AL,#2                 ; [CPU_] |325| 
        B         $C$L21,EQ             ; [CPU_] |325| 
        ; branchcc occurs ; [] |325| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 342,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback); 
;----------------------------------------------------------------------
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       AL,@_ModbusDataTimer  ; [CPU_] |342| 
        MOVL      XAR4,@_ModbusDataTimer_callback ; [CPU_] |342| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_MDelAlarm")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_MDelAlarm           ; [CPU_] |342| 
        ; call occurs [#_MDelAlarm] ; [] |342| 
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       @_ModbusDataTimer,AL  ; [CPU_] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 343,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | ModbusDataTimer = MSetAlarm(xMBRTURevDataDeal,12,0,&ModbusDataTimer_cal
;     | lback);  // 12ms ºó µ÷ÓÃ xMBRTURevDataDeal ´¦ÀíÀíÊý¾Ý                  
; 344 | //vMBPortTimersEnable(  ); //Éè 10ms ¶¨Ê±Æ÷ .                          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |343| 
        MOVL      XAR4,#_xMBRTURevDataDeal ; [CPU_U] |343| 
        MOVL      XAR5,#_ModbusDataTimer_callback ; [CPU_U] |343| 
        MOVL      *-SP[2],ACC           ; [CPU_] |343| 
        MOVB      ACC,#12               ; [CPU_] |343| 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_MSetAlarm")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_MSetAlarm           ; [CPU_] |343| 
        ; call occurs [#_MSetAlarm] ; [] |343| 
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       @_ModbusDataTimer,AL  ; [CPU_] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 345,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | return xTaskNeedSwitch;                                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 346,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$146, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$146, DW_AT_TI_end_line(0x15a)
	.dwattr $C$DW$146, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$146

	.sect	".text"
	.clink
	.global	_xMBRTUTransmitFSM

$C$DW$151	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$151, DW_AT_name("xMBRTUTransmitFSM")
	.dwattr $C$DW$151, DW_AT_low_pc(_xMBRTUTransmitFSM)
	.dwattr $C$DW$151, DW_AT_high_pc(0x00)
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_xMBRTUTransmitFSM")
	.dwattr $C$DW$151, DW_AT_external
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$151, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$151, DW_AT_TI_begin_line(0x15c)
	.dwattr $C$DW$151, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$151, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 349,column 1,is_stmt,address _xMBRTUTransmitFSM,isa 0

	.dwfde $C$DW$CIE, _xMBRTUTransmitFSM
;----------------------------------------------------------------------
; 348 | BOOL  xMBRTUTransmitFSM( void ) // Éè½ÓÊÕÓÐÐ§×´Ì¬,  ¹¦ÄÜ£ºÖ»Éè STATE_TX
;     | _IDLE ¡£ ÓÉ·¢ËÍÖÐ¶Ï µ÷ÓÃ , ·¢Íê»á¹Ø±Õ ÖÐ¶Ï                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBRTUTransmitFSM            FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_xMBRTUTransmitFSM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$152	.dwtag  DW_TAG_variable
	.dwattr $C$DW$152, DW_AT_name("xNeedPoll")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_xNeedPoll")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_breg20 -3]

$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("cpu_sr")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_breg20 -4]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 350,column 31,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | BOOL            xNeedPoll = FALSE;                                     
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 351,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | CPU_SR_ALLOC();                                                        
; 353 | assert( eRcvState == STATE_RX_IDLE ); // È·±£ ½ÓÊÕ×´Ì¬Îª ¿ÕÏÐ, ·ñÔò³ö´í
;     |                                                                        
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 355,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | switch ( eSndState )  // ¸ù¾Ý ·¢ËÍ×´Ì¬ Ìø×ª                            
; 357 | case STATE_TX_IDLE: // ·¢ËÍ  ¿ÕÏÐ  Ôò ¼¤»î ½ÓÊÕ ÖÐ¶Ï                   
; 358 |     break;                                                             
; 360 | case STATE_TX_XMIT: // ·¢ËÍÍê³É , Îª½ÓÊÕ×¼±¸                           
;----------------------------------------------------------------------
        B         $C$L25,UNC            ; [CPU_] |355| 
        ; branch occurs ; [] |355| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 361,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |361| 
        ; call occurs [#_CPU_SR_Save] ; [] |361| 
        MOV       *-SP[4],AL            ; [CPU_] |361| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 362,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 362 | End1No = Head1No = 0; // ½ÓÊÕ Çå 0                                     
;----------------------------------------------------------------------
        MOVW      DP,#_Head1No          ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |362| 
        MOV       @_Head1No,AL          ; [CPU_] |362| 
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       @_End1No,AL           ; [CPU_] |362| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 363,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 363 | eRcvState = STATE_RX_RCV; //  Éè Îª ½ÓÊÕ×´Ì¬ , ½ÓÊÕÊý¾Ý ÓÐÓÃ           
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOVB      @_eRcvState,#2,UNC    ; [CPU_] |363| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 364,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 364 | eSndState = STATE_TX_IDLE; // ÉèÎª  ¿ÕÏÐ ×´Ì¬                          
;----------------------------------------------------------------------
        MOV       @_eSndState,#0        ; [CPU_] |364| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 365,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | EnableInterrupt;                                                       
; 366 | //----- ÉèÖÃ ½Ó ÊÕÊý¾Ý ´¦Àí                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |365| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |365| 
        ; call occurs [#_CPU_SR_Restore] ; [] |365| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 367,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 367 | ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback); 
;----------------------------------------------------------------------
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       AL,@_ModbusDataTimer  ; [CPU_] |367| 
        MOVL      XAR4,@_ModbusDataTimer_callback ; [CPU_] |367| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_MDelAlarm")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_MDelAlarm           ; [CPU_] |367| 
        ; call occurs [#_MDelAlarm] ; [] |367| 
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       @_ModbusDataTimer,AL  ; [CPU_] |367| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 368,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | ModbusDataTimer = MSetAlarm(xMBRTURevDataDeal,15,0,&ModbusDataTimer_cal
;     | lback); // 15ms ºó µ÷ÓÃ pxMBPortCBDataDeal ´¦ÀíÀíÊý¾Ý                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |368| 
        MOVL      XAR4,#_xMBRTURevDataDeal ; [CPU_U] |368| 
        MOVL      XAR5,#_ModbusDataTimer_callback ; [CPU_U] |368| 
        MOVL      *-SP[2],ACC           ; [CPU_] |368| 
        MOVB      ACC,#15               ; [CPU_] |368| 
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_MSetAlarm")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_MSetAlarm           ; [CPU_] |368| 
        ; call occurs [#_MSetAlarm] ; [] |368| 
        MOVW      DP,#_ModbusDataTimer  ; [CPU_U] 
        MOV       @_ModbusDataTimer,AL  ; [CPU_] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 370,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | break;                                                                 
; 371 | default:                                                               
; 372 |         break;                                                         
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |370| 
        ; branch occurs ; [] |370| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 355,column 5,is_stmt,isa 0
        MOVW      DP,#_eSndState        ; [CPU_U] 
        MOV       AL,@_eSndState        ; [CPU_] |355| 
        B         $C$L26,EQ             ; [CPU_] |355| 
        ; branchcc occurs ; [] |355| 
        CMPB      AL,#1                 ; [CPU_] |355| 
        B         $C$L24,EQ             ; [CPU_] |355| 
        ; branchcc occurs ; [] |355| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 375,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | return xNeedPoll;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |375| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 376,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$151, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$151, DW_AT_TI_end_line(0x178)
	.dwattr $C$DW$151, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$151

	.sect	".text"
	.clink
	.global	_xMBRTURevDataDeal

$C$DW$159	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$159, DW_AT_name("xMBRTURevDataDeal")
	.dwattr $C$DW$159, DW_AT_low_pc(_xMBRTURevDataDeal)
	.dwattr $C$DW$159, DW_AT_high_pc(0x00)
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_xMBRTURevDataDeal")
	.dwattr $C$DW$159, DW_AT_external
	.dwattr $C$DW$159, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$159, DW_AT_TI_begin_line(0x17b)
	.dwattr $C$DW$159, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$159, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 380,column 1,is_stmt,address _xMBRTURevDataDeal,isa 0

	.dwfde $C$DW$CIE, _xMBRTURevDataDeal
;----------------------------------------------------------------------
; 379 | void xMBRTURevDataDeal( void ) //¹¦ÄÜ: ÉèÖÃ ¾ÍÐ÷¡¢½ÓÊÕÍê³É ÊÂ¼þ, ²¢¹Ø¶¨
;     | Ê±Æ÷. Éè ½ÓÊÕ¿ÕÏÐ ×´Ì¬. ÓÉ¶¨Ê±ÖÐ¶Ïµ÷ÓÃ,  RTU ³¬Ê±´¦Àí                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBRTURevDataDeal            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_xMBRTURevDataDeal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("errCode")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_breg20 -1]

$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("cpu_sr")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 382,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | eMBErrorCode errCode = MB_ENOERR;                                      
; 383 | //int len;                                                             
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |382| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 387,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | switch ( eRcvState ) // ÓÉ½ÓÊÕ×´Ì¬ »¯Îª ÊÂ¼þ                           
; 389 | case STATE_RX_INIT: // ³õÊ¼»¯×´Ì¬                                      
;----------------------------------------------------------------------
        B         $C$L29,UNC            ; [CPU_] |387| 
        ; branch occurs ; [] |387| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 390,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 390 | eRcvState = STATE_RX_IDLE;      // ÉèÎª¿ÕÏÐ ×´Ì¬                       
;----------------------------------------------------------------------
        MOVB      @_eRcvState,#1,UNC    ; [CPU_] |390| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 391,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | break;                                                                 
; 392 | case STATE_RX_RCV: // ½ÓÊÕ×´Ì¬  ³¬Ê± ÔòÉèÖÃ ½ÓÊÕÍê³É                   
;----------------------------------------------------------------------
        B         $C$L30,UNC            ; [CPU_] |391| 
        ; branch occurs ; [] |391| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 393,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | errCode = MBusRevData_main();   // È¡½ÓÊÕÊý¾Ý , ²¢´¦Àí                 
;----------------------------------------------------------------------
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_MBusRevData_main")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_MBusRevData_main    ; [CPU_] |393| 
        ; call occurs [#_MBusRevData_main] ; [] |393| 
        MOV       *-SP[1],AL            ; [CPU_] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 394,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | MBerrShow("\nRCV:",errCode);    // ÏÔÊ¾ ³ö´íÂë                         
; 395 | //xMBPortEventPost( EV_FRAME_RECEIVED ); //  ½ÓÊÕ Íê³É ÊÂ¼þ (³¬Ê±ÉèÖÃ) 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |394| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_MBerrShow")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_MBerrShow           ; [CPU_] |394| 
        ; call occurs [#_MBerrShow] ; [] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 396,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | break;                                                                 
; 397 | case STATE_RX_ERROR: // ½ÓÊÕ³ö´í , ÎÞÊÂ¼þ                              
; 398 | break;                                                                 
; 399 | default: // ÆäËü×´Ì¬                                                   
; 400 | assert( ( eRcvState == STATE_RX_INIT ) ||                              
; 401 |         ( eRcvState == STATE_RX_RCV ) || ( eRcvState == STATE_RX_ERROR
;     | ) );                                                                   
; 402 |         break;                                                         
; 405 | //----- ¹Ø 10ms ³¬Ê± ----------                                        
;----------------------------------------------------------------------
        B         $C$L30,UNC            ; [CPU_] |396| 
        ; branch occurs ; [] |396| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 387,column 5,is_stmt,isa 0
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOV       AL,@_eRcvState        ; [CPU_] |387| 
        B         $C$L27,EQ             ; [CPU_] |387| 
        ; branchcc occurs ; [] |387| 
        CMPB      AL,#2                 ; [CPU_] |387| 
        B         $C$L28,EQ             ; [CPU_] |387| 
        ; branchcc occurs ; [] |387| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 406,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | vMBPortTimersDisable(  ); // ¹Ø±Õ 10ms ³¬Ê±                            
; 408 |     //----- ÇåÀí  ----------                                           
;----------------------------------------------------------------------
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_vMBPortTimersDisable")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_vMBPortTimersDisable ; [CPU_] |406| 
        ; call occurs [#_vMBPortTimersDisable] ; [] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |409| 
        ; call occurs [#_CPU_SR_Save] ; [] |409| 
        MOV       *-SP[2],AL            ; [CPU_] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 410,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | eRcvState = STATE_RX_IDLE;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_eRcvState        ; [CPU_U] 
        MOVB      @_eRcvState,#1,UNC    ; [CPU_] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 411,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | Head1No = End1No = 0;                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |411| 
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       @_End1No,AL           ; [CPU_] |411| 
        MOVW      DP,#_Head1No          ; [CPU_U] 
        MOV       @_Head1No,AL          ; [CPU_] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 412,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 412 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |412| 
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |412| 
        ; call occurs [#_CPU_SR_Restore] ; [] |412| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c",line 414,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$159, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/rtu/mbrtu.c")
	.dwattr $C$DW$159, DW_AT_TI_end_line(0x19e)
	.dwattr $C$DW$159, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$159

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," SIZE_MIN,%s ",10,0
	.align	2
$C$FSL2:	.string	10," CRC_ERR,%s ",10,0
	.align	2
$C$FSL3:	.string	10,"485_txIO_err ",0
	.align	2
$C$FSL4:	.string	10,"MBSem_pend:",0
	.align	2
$C$FSL5:	.string	10,"RCV:",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ssprintf
	.global	_OSprintf
	.global	_OSTimeDly
	.global	_eMBWritePortSCIC
	.global	_MBerrShow
	.global	_ScicRxBuf
	.global	_CPU_SR_Restore
	.global	_OSSemSet
	.global	_OSSemPend
	.global	_End1No
	.global	_Head1No
	.global	_xMBPortSerialInit
	.global	_MBusRevData_main
	.global	_MDelAlarm
	.global	_MSetAlarm
	.global	_CPU_SR_Save
	.global	__485RevSem
	.global	_memcpy

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$24	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$168	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$168, DW_AT_name("MB_PAR_NONE")
	.dwattr $C$DW$168, DW_AT_const_value(0x00)

$C$DW$169	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$169, DW_AT_name("MB_PAR_ODD")
	.dwattr $C$DW$169, DW_AT_const_value(0x01)

$C$DW$170	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$170, DW_AT_name("MB_PAR_EVEN")
	.dwattr $C$DW$170, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$24

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("eMBParity")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$26	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$171	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$171, DW_AT_name("MB_ENOERR")
	.dwattr $C$DW$171, DW_AT_const_value(0x00)

$C$DW$172	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$172, DW_AT_name("MB_ILLEGAL_FUNCTION")
	.dwattr $C$DW$172, DW_AT_const_value(0x01)

$C$DW$173	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$173, DW_AT_name("MB_ADDRESS_DEFFERENT")
	.dwattr $C$DW$173, DW_AT_const_value(0x02)

$C$DW$174	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$174, DW_AT_name("MB_CMD_DEFFERENT")
	.dwattr $C$DW$174, DW_AT_const_value(0x03)

$C$DW$175	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$175, DW_AT_name("MB_DATA_TOOLONG")
	.dwattr $C$DW$175, DW_AT_const_value(0x04)

$C$DW$176	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$176, DW_AT_name("MB_DATA_TOOSHORT")
	.dwattr $C$DW$176, DW_AT_const_value(0x05)

$C$DW$177	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$177, DW_AT_name("MB_WRITE_ERR")
	.dwattr $C$DW$177, DW_AT_const_value(0x06)

$C$DW$178	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$178, DW_AT_name("MB_ENOREG")
	.dwattr $C$DW$178, DW_AT_const_value(0x07)

$C$DW$179	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$179, DW_AT_name("MB_EINVAL")
	.dwattr $C$DW$179, DW_AT_const_value(0x08)

$C$DW$180	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$180, DW_AT_name("MB_EPORTERR")
	.dwattr $C$DW$180, DW_AT_const_value(0x09)

$C$DW$181	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$181, DW_AT_name("MB_ENORES")
	.dwattr $C$DW$181, DW_AT_const_value(0x0a)

$C$DW$182	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$182, DW_AT_name("MB_EIO")
	.dwattr $C$DW$182, DW_AT_const_value(0x0b)

$C$DW$183	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$183, DW_AT_name("MB_EILLSTATE")
	.dwattr $C$DW$183, DW_AT_const_value(0x0c)

$C$DW$184	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$184, DW_AT_name("MB_ETIMEDOUT")
	.dwattr $C$DW$184, DW_AT_const_value(0x0d)

$C$DW$185	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$185, DW_AT_name("MB_READTIMEOUT")
	.dwattr $C$DW$185, DW_AT_const_value(0x0e)

$C$DW$186	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$186, DW_AT_name("MB_WAITERR")
	.dwattr $C$DW$186, DW_AT_const_value(0x0f)

$C$DW$187	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$187, DW_AT_name("MB_MOTORNOERR")
	.dwattr $C$DW$187, DW_AT_const_value(0x10)

	.dwendtag $C$DW$T$26

$C$DW$T$27	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$27, DW_AT_name("eMBErrorCode")
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)


$C$DW$T$39	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$188	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$188, DW_AT_name("STATE_TX_IDLE")
	.dwattr $C$DW$188, DW_AT_const_value(0x00)

$C$DW$189	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$189, DW_AT_name("STATE_TX_XMIT")
	.dwattr $C$DW$189, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$39

$C$DW$T$40	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$40, DW_AT_name("eMBSndState")
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$T$40, DW_AT_language(DW_LANG_C)

$C$DW$190	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$40)

$C$DW$T$41	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$190)


$C$DW$T$42	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$191	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$191, DW_AT_name("STATE_RX_INIT")
	.dwattr $C$DW$191, DW_AT_const_value(0x00)

$C$DW$192	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$192, DW_AT_name("STATE_RX_IDLE")
	.dwattr $C$DW$192, DW_AT_const_value(0x01)

$C$DW$193	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$193, DW_AT_name("STATE_RX_RCV")
	.dwattr $C$DW$193, DW_AT_const_value(0x02)

$C$DW$194	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$194, DW_AT_name("STATE_RX_ERROR")
	.dwattr $C$DW$194, DW_AT_const_value(0x03)

	.dwendtag $C$DW$T$42

$C$DW$T$43	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$43, DW_AT_name("eMBRcvState")
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)

$C$DW$195	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$43)

$C$DW$T$44	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$195)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$196	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$2)

$C$DW$T$45	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$196)

$C$DW$T$46	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$T$46, DW_AT_address_class(0x20)


$C$DW$T$52	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$52

$C$DW$T$53	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_address_class(0x20)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("timeCallback_x")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$55, DW_AT_address_class(0x20)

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
$C$DW$197	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$197, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$22

$C$DW$T$59	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$59, DW_AT_address_class(0x20)

$C$DW$T$30	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$30, DW_AT_name("UCHAR")
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$30, DW_AT_language(DW_LANG_C)

$C$DW$T$33	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$33, DW_AT_address_class(0x20)

$C$DW$T$34	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$34, DW_AT_address_class(0x20)


$C$DW$T$78	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$78, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x12c)
$C$DW$198	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$198, DW_AT_upper_bound(0x12b)

	.dwendtag $C$DW$T$78

$C$DW$T$79	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$79, DW_AT_address_class(0x20)


$C$DW$T$80	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)
$C$DW$199	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$80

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

$C$DW$T$48	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$48, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$48, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$48, DW_AT_language(DW_LANG_C)

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("INT16U")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("USHORT")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)

$C$DW$200	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$35)

$C$DW$T$89	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$200)

$C$DW$T$90	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$T$90, DW_AT_address_class(0x20)

$C$DW$T$36	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$36, DW_AT_address_class(0x20)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$201	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$11)

$C$DW$T$96	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$96, DW_AT_type(*$C$DW$201)


$C$DW$T$97	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$97, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$T$97, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x10)
$C$DW$202	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$202, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$97

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("INT32U")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("U32")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("ULONG")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)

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

$C$DW$T$99	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$99, DW_AT_name("BOOL")
	.dwattr $C$DW$T$99, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$99, DW_AT_language(DW_LANG_C)

$C$DW$T$67	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$67, DW_AT_address_class(0x20)

$C$DW$203	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$5)

$C$DW$T$70	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$70, DW_AT_type(*$C$DW$203)

$C$DW$T$71	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$T$71, DW_AT_address_class(0x20)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("os_event")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x08)
$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$204, DW_AT_name("OSEventType")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_OSEventType")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$205, DW_AT_name("OSEventPtr")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_OSEventPtr")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$206, DW_AT_name("OSEventCnt")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_OSEventCnt")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$207, DW_AT_name("OSEventGrp")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_OSEventGrp")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$208, DW_AT_name("OSEventTbl")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_OSEventTbl")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("OS_EVENT")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

$C$DW$T$57	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$T$57, DW_AT_address_class(0x20)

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

$C$DW$209	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$209, DW_AT_name("AL")
	.dwattr $C$DW$209, DW_AT_location[DW_OP_reg0]

$C$DW$210	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$210, DW_AT_name("AH")
	.dwattr $C$DW$210, DW_AT_location[DW_OP_reg1]

$C$DW$211	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$211, DW_AT_name("PL")
	.dwattr $C$DW$211, DW_AT_location[DW_OP_reg2]

$C$DW$212	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$212, DW_AT_name("PH")
	.dwattr $C$DW$212, DW_AT_location[DW_OP_reg3]

$C$DW$213	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$213, DW_AT_name("SP")
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg20]

$C$DW$214	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$214, DW_AT_name("XT")
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg21]

$C$DW$215	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$215, DW_AT_name("T")
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg22]

$C$DW$216	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$216, DW_AT_name("ST0")
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg23]

$C$DW$217	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$217, DW_AT_name("ST1")
	.dwattr $C$DW$217, DW_AT_location[DW_OP_reg24]

$C$DW$218	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$218, DW_AT_name("PC")
	.dwattr $C$DW$218, DW_AT_location[DW_OP_reg25]

$C$DW$219	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$219, DW_AT_name("RPC")
	.dwattr $C$DW$219, DW_AT_location[DW_OP_reg26]

$C$DW$220	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$220, DW_AT_name("FP")
	.dwattr $C$DW$220, DW_AT_location[DW_OP_reg28]

$C$DW$221	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$221, DW_AT_name("DP")
	.dwattr $C$DW$221, DW_AT_location[DW_OP_reg29]

$C$DW$222	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$222, DW_AT_name("SXM")
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg30]

$C$DW$223	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$223, DW_AT_name("PM")
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg31]

$C$DW$224	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$224, DW_AT_name("OVM")
	.dwattr $C$DW$224, DW_AT_location[DW_OP_regx 0x20]

$C$DW$225	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$225, DW_AT_name("PAGE0")
	.dwattr $C$DW$225, DW_AT_location[DW_OP_regx 0x21]

$C$DW$226	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$226, DW_AT_name("AMODE")
	.dwattr $C$DW$226, DW_AT_location[DW_OP_regx 0x22]

$C$DW$227	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$227, DW_AT_name("INTM")
	.dwattr $C$DW$227, DW_AT_location[DW_OP_regx 0x23]

$C$DW$228	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$228, DW_AT_name("IFR")
	.dwattr $C$DW$228, DW_AT_location[DW_OP_regx 0x24]

$C$DW$229	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$229, DW_AT_name("IER")
	.dwattr $C$DW$229, DW_AT_location[DW_OP_regx 0x25]

$C$DW$230	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$230, DW_AT_name("V")
	.dwattr $C$DW$230, DW_AT_location[DW_OP_regx 0x26]

$C$DW$231	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$231, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$231, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$232, DW_AT_name("VOL")
	.dwattr $C$DW$232, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$233, DW_AT_name("AR0")
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg4]

$C$DW$234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$234, DW_AT_name("XAR0")
	.dwattr $C$DW$234, DW_AT_location[DW_OP_reg5]

$C$DW$235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$235, DW_AT_name("AR1")
	.dwattr $C$DW$235, DW_AT_location[DW_OP_reg6]

$C$DW$236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$236, DW_AT_name("XAR1")
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg7]

$C$DW$237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$237, DW_AT_name("AR2")
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg8]

$C$DW$238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$238, DW_AT_name("XAR2")
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg9]

$C$DW$239	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$239, DW_AT_name("AR3")
	.dwattr $C$DW$239, DW_AT_location[DW_OP_reg10]

$C$DW$240	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$240, DW_AT_name("XAR3")
	.dwattr $C$DW$240, DW_AT_location[DW_OP_reg11]

$C$DW$241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$241, DW_AT_name("AR4")
	.dwattr $C$DW$241, DW_AT_location[DW_OP_reg12]

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("XAR4")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg13]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("AR5")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg14]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("XAR5")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_reg15]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("AR6")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg16]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("XAR6")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg17]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("AR7")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg18]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("XAR7")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg19]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("R0HL")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("R0H")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("R1HL")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("R1H")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_regx 0x30]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("R2HL")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_regx 0x33]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("R2H")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_regx 0x34]

$C$DW$255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$255, DW_AT_name("R3HL")
	.dwattr $C$DW$255, DW_AT_location[DW_OP_regx 0x37]

$C$DW$256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$256, DW_AT_name("R3H")
	.dwattr $C$DW$256, DW_AT_location[DW_OP_regx 0x38]

$C$DW$257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$257, DW_AT_name("R4HL")
	.dwattr $C$DW$257, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$258, DW_AT_name("R4H")
	.dwattr $C$DW$258, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$259, DW_AT_name("R5HL")
	.dwattr $C$DW$259, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("R5H")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_regx 0x40]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("R6HL")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_regx 0x43]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("R6H")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_regx 0x44]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("R7HL")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_regx 0x47]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("R7H")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_regx 0x48]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("RBL")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_regx 0x49]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("RB")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("STFL")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_regx 0x27]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("STF")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_regx 0x28]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

