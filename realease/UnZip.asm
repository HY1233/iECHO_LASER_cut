;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("../UnZip.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_lastCodecnt+0,32
	.bits	0,16			; _lastCodecnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_zip_bit_last+0,32
	.bits	0,16			; _zip_bit_last @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_FillFileBytesCnt+0,32
	.bits	0,16			; _FillFileBytesCnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_UnZipbEOF+0,32
	.bits	0,16			; _UnZipbEOF @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_zip_bit+0,32
	.bits	0,16			; _zip_bit @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bZipFileReceive+0,32
	.bits	0,16			; _bZipFileReceive @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Savefilechar+0,32
	.bits	_SaveFileChar_Page,32		; _Savefilechar @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_lastChar2Bytes+0,32
	.bits	0,16			; _lastChar2Bytes[0] @ 0
	.bits	0,16			; _lastChar2Bytes[1] @ 16
$C$IR_1:	.set	2

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_zip_cc_last+0,32
	.bits	0,32			; _zip_cc_last @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_CopyFileString+0,32
	.bits	_CopyFileString_Page,32		; _CopyFileString @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_zip_cc+0,32
	.bits	0,32			; _zip_cc @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_2,16
	.field  	_zipHead+0,32
	.bits	0,16			; _zipHead._lastPackage @ 0
	.bits	0,16			; _zipHead._libMod @ 16
	.bits	0,16			; _zipHead._HLIT @ 32
	.bits	0,16			; _zipHead._HDIST @ 48
	.bits	0,16			; _zipHead._HCLEN @ 64
$C$IR_2:	.set	5

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_3,16
	.field  	_ZipFrameData+0,32
	.bits	0,16			; _ZipFrameData._bUsed @ 0
	.space	16
	.bits	0,32			; _ZipFrameData._str_buf @ 32
	.bits	0,16			; _ZipFrameData._strlenx @ 64
	.bits	0,16			; _ZipFrameData._bExpand @ 80
$C$IR_3:	.set	6


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("SaveFileChar_Page")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_SaveFileChar_Page")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$5)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("CopyFileString_Page")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CopyFileString_Page")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$10)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$3


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("SaveFileChar_Q")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_SaveFileChar_Q")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$5)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("CopyFileString_ByByte")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_CopyFileString_ByByte")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$10)

$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$8


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("ClearDataAndMoveZipQueue")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_ClearDataAndMoveZipQueue")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$11


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("printf")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$45)

	.dwendtag $C$DW$13


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("OSTimeDly")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_OSTimeDly")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$48)

	.dwendtag $C$DW$15


$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("SaveFileByByte")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_SaveFileByByte")
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$5)

	.dwendtag $C$DW$17


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("CopyFileString_Q")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_CopyFileString_Q")
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$10)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$19

	.global	_lastCodecnt
_lastCodecnt:	.usect	".ebss",1,1,0
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("lastCodecnt")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_lastCodecnt")
	.dwattr $C$DW$22, DW_AT_location[DW_OP_addr _lastCodecnt]
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$22, DW_AT_external

	.global	_zip_bit_last
_zip_bit_last:	.usect	".ebss",1,1,0
$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("zip_bit_last")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_zip_bit_last")
	.dwattr $C$DW$23, DW_AT_location[DW_OP_addr _zip_bit_last]
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$23, DW_AT_external

	.global	_FillFileBytesCnt
_FillFileBytesCnt:	.usect	".ebss",1,1,0
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("FillFileBytesCnt")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_FillFileBytesCnt")
	.dwattr $C$DW$24, DW_AT_location[DW_OP_addr _FillFileBytesCnt]
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$24, DW_AT_external

	.global	_UnZipbEOF
_UnZipbEOF:	.usect	".ebss",1,1,0
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("UnZipbEOF")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_UnZipbEOF")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_addr _UnZipbEOF]
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_external

	.global	_zip_bit
_zip_bit:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("zip_bit")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_zip_bit")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _zip_bit]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_external


$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("SetSem_Flg")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_SetSem_Flg")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external
$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$63)

	.dwendtag $C$DW$27


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("HPGLFull")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_HPGLFull")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
	.dwendtag $C$DW$29


$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("IsSaveFileChar_Q")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_IsSaveFileChar_Q")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external
	.dwendtag $C$DW$30

	.global	_bZipFileReceive
_bZipFileReceive:	.usect	".ebss",1,1,0
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("bZipFileReceive")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_bZipFileReceive")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_addr _bZipFileReceive]
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_external

$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("FileBytes_All")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_FileBytes_All")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$32, DW_AT_declaration
	.dwattr $C$DW$32, DW_AT_external

	.global	_Savefilechar
_Savefilechar:	.usect	".ebss",2,1,1
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("Savefilechar")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_Savefilechar")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _Savefilechar]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$33, DW_AT_external

	.global	_lastChar2Bytes
_lastChar2Bytes:	.usect	".ebss",2,1,0
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("lastChar2Bytes")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_lastChar2Bytes")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_addr _lastChar2Bytes]
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$34, DW_AT_external

	.global	_zip_cc_last
_zip_cc_last:	.usect	".ebss",2,1,1
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("zip_cc_last")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_zip_cc_last")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_addr _zip_cc_last]
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$35, DW_AT_external

	.global	_CopyFileString
_CopyFileString:	.usect	".ebss",2,1,1
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("CopyFileString")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_CopyFileString")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_addr _CopyFileString]
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$36, DW_AT_external

	.global	_zip_cc
_zip_cc:	.usect	".ebss",2,1,1
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("zip_cc")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_zip_cc")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_addr _zip_cc]
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$37, DW_AT_external

	.global	_zipHead
_zipHead:	.usect	".ebss",5,1,0
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("zipHead")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_zipHead")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_addr _zipHead]
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$38, DW_AT_external

	.global	_ZipFrameData
_ZipFrameData:	.usect	".ebss",6,1,1
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("ZipFrameData")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_ZipFrameData")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_addr _ZipFrameData]
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$39, DW_AT_external

	.global	_MarkVal
	.sect	".econst:.string:_MarkVal"
	.clink
	.align	1
_MarkVal:
	.bits	0,16			; _MarkVal[0] @ 0
	.bits	1,16			; _MarkVal[1] @ 16
	.bits	3,16			; _MarkVal[2] @ 32
	.bits	7,16			; _MarkVal[3] @ 48
	.bits	15,16			; _MarkVal[4] @ 64
	.bits	31,16			; _MarkVal[5] @ 80
	.bits	63,16			; _MarkVal[6] @ 96
	.bits	127,16			; _MarkVal[7] @ 112
	.bits	255,16			; _MarkVal[8] @ 128

$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("MarkVal")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_MarkVal")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_addr _MarkVal]
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$40, DW_AT_external

	.global	_WideValList
	.sect	".econst:_WideValList"
	.clink
	.align	1
_WideValList:
	.bits	3,16			; _WideValList[0] @ 0
	.bits	4,16			; _WideValList[1] @ 16
	.bits	5,16			; _WideValList[2] @ 32
	.bits	6,16			; _WideValList[3] @ 48
	.bits	7,16			; _WideValList[4] @ 64
	.bits	8,16			; _WideValList[5] @ 80
	.bits	9,16			; _WideValList[6] @ 96
	.bits	10,16			; _WideValList[7] @ 112
	.bits	11,16			; _WideValList[8] @ 128
	.bits	13,16			; _WideValList[9] @ 144
	.bits	15,16			; _WideValList[10] @ 160
	.bits	17,16			; _WideValList[11] @ 176
	.bits	19,16			; _WideValList[12] @ 192
	.bits	23,16			; _WideValList[13] @ 208
	.bits	27,16			; _WideValList[14] @ 224
	.bits	31,16			; _WideValList[15] @ 240
	.bits	35,16			; _WideValList[16] @ 256
	.bits	43,16			; _WideValList[17] @ 272
	.bits	51,16			; _WideValList[18] @ 288
	.bits	59,16			; _WideValList[19] @ 304
	.bits	67,16			; _WideValList[20] @ 320
	.bits	83,16			; _WideValList[21] @ 336
	.bits	99,16			; _WideValList[22] @ 352
	.bits	115,16			; _WideValList[23] @ 368
	.bits	131,16			; _WideValList[24] @ 384
	.bits	163,16			; _WideValList[25] @ 400
	.bits	195,16			; _WideValList[26] @ 416
	.bits	227,16			; _WideValList[27] @ 432
	.bits	258,16			; _WideValList[28] @ 448

$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("WideValList")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_WideValList")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_addr _WideValList]
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$41, DW_AT_external

	.global	_WideBitList
	.sect	".econst:.string:_WideBitList"
	.clink
	.align	1
_WideBitList:
	.bits	0,16			; _WideBitList[0] @ 0
	.bits	0,16			; _WideBitList[1] @ 16
	.bits	0,16			; _WideBitList[2] @ 32
	.bits	0,16			; _WideBitList[3] @ 48
	.bits	0,16			; _WideBitList[4] @ 64
	.bits	0,16			; _WideBitList[5] @ 80
	.bits	0,16			; _WideBitList[6] @ 96
	.bits	0,16			; _WideBitList[7] @ 112
	.bits	1,16			; _WideBitList[8] @ 128
	.bits	1,16			; _WideBitList[9] @ 144
	.bits	1,16			; _WideBitList[10] @ 160
	.bits	1,16			; _WideBitList[11] @ 176
	.bits	2,16			; _WideBitList[12] @ 192
	.bits	2,16			; _WideBitList[13] @ 208
	.bits	2,16			; _WideBitList[14] @ 224
	.bits	2,16			; _WideBitList[15] @ 240
	.bits	3,16			; _WideBitList[16] @ 256
	.bits	3,16			; _WideBitList[17] @ 272
	.bits	3,16			; _WideBitList[18] @ 288
	.bits	3,16			; _WideBitList[19] @ 304
	.bits	4,16			; _WideBitList[20] @ 320
	.bits	4,16			; _WideBitList[21] @ 336
	.bits	4,16			; _WideBitList[22] @ 352
	.bits	4,16			; _WideBitList[23] @ 368
	.bits	5,16			; _WideBitList[24] @ 384
	.bits	5,16			; _WideBitList[25] @ 400
	.bits	5,16			; _WideBitList[26] @ 416
	.bits	5,16			; _WideBitList[27] @ 432
	.bits	0,16			; _WideBitList[28] @ 448

$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("WideBitList")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_WideBitList")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _WideBitList]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$42, DW_AT_external

	.global	_DistValList
	.sect	".econst:_DistValList"
	.clink
	.align	1
_DistValList:
	.bits	1,16			; _DistValList[0] @ 0
	.bits	2,16			; _DistValList[1] @ 16
	.bits	3,16			; _DistValList[2] @ 32
	.bits	4,16			; _DistValList[3] @ 48
	.bits	5,16			; _DistValList[4] @ 64
	.bits	7,16			; _DistValList[5] @ 80
	.bits	9,16			; _DistValList[6] @ 96
	.bits	13,16			; _DistValList[7] @ 112
	.bits	17,16			; _DistValList[8] @ 128
	.bits	25,16			; _DistValList[9] @ 144
	.bits	33,16			; _DistValList[10] @ 160
	.bits	49,16			; _DistValList[11] @ 176
	.bits	65,16			; _DistValList[12] @ 192
	.bits	97,16			; _DistValList[13] @ 208
	.bits	129,16			; _DistValList[14] @ 224
	.bits	193,16			; _DistValList[15] @ 240
	.bits	257,16			; _DistValList[16] @ 256
	.bits	385,16			; _DistValList[17] @ 272
	.bits	513,16			; _DistValList[18] @ 288
	.bits	769,16			; _DistValList[19] @ 304
	.bits	1025,16			; _DistValList[20] @ 320
	.bits	1537,16			; _DistValList[21] @ 336
	.bits	2049,16			; _DistValList[22] @ 352
	.bits	3073,16			; _DistValList[23] @ 368
	.bits	4097,16			; _DistValList[24] @ 384
	.bits	6145,16			; _DistValList[25] @ 400
	.bits	8193,16			; _DistValList[26] @ 416
	.bits	12289,16			; _DistValList[27] @ 432
	.bits	16385,16			; _DistValList[28] @ 448
	.bits	24577,16			; _DistValList[29] @ 464

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("DistValList")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_DistValList")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _DistValList]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$43, DW_AT_external

	.global	_DistBitList
	.sect	".econst:.string:_DistBitList"
	.clink
	.align	1
_DistBitList:
	.bits	0,16			; _DistBitList[0] @ 0
	.bits	0,16			; _DistBitList[1] @ 16
	.bits	0,16			; _DistBitList[2] @ 32
	.bits	0,16			; _DistBitList[3] @ 48
	.bits	1,16			; _DistBitList[4] @ 64
	.bits	1,16			; _DistBitList[5] @ 80
	.bits	2,16			; _DistBitList[6] @ 96
	.bits	2,16			; _DistBitList[7] @ 112
	.bits	3,16			; _DistBitList[8] @ 128
	.bits	3,16			; _DistBitList[9] @ 144
	.bits	4,16			; _DistBitList[10] @ 160
	.bits	4,16			; _DistBitList[11] @ 176
	.bits	5,16			; _DistBitList[12] @ 192
	.bits	5,16			; _DistBitList[13] @ 208
	.bits	6,16			; _DistBitList[14] @ 224
	.bits	6,16			; _DistBitList[15] @ 240
	.bits	7,16			; _DistBitList[16] @ 256
	.bits	7,16			; _DistBitList[17] @ 272
	.bits	8,16			; _DistBitList[18] @ 288
	.bits	8,16			; _DistBitList[19] @ 304
	.bits	9,16			; _DistBitList[20] @ 320
	.bits	9,16			; _DistBitList[21] @ 336
	.bits	10,16			; _DistBitList[22] @ 352
	.bits	10,16			; _DistBitList[23] @ 368
	.bits	11,16			; _DistBitList[24] @ 384
	.bits	11,16			; _DistBitList[25] @ 400
	.bits	12,16			; _DistBitList[26] @ 416
	.bits	12,16			; _DistBitList[27] @ 432
	.bits	13,16			; _DistBitList[28] @ 448
	.bits	13,16			; _DistBitList[29] @ 464

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("DistBitList")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_DistBitList")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_addr _DistBitList]
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$44, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/UnZip.if F:/iECHO_LASER_cut/realease/UnZip.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\389682 
	.sect	".text"
	.clink
	.global	_HeadZipInCode

$C$DW$45	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$45, DW_AT_name("HeadZipInCode")
	.dwattr $C$DW$45, DW_AT_low_pc(_HeadZipInCode)
	.dwattr $C$DW$45, DW_AT_high_pc(0x00)
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_HeadZipInCode")
	.dwattr $C$DW$45, DW_AT_external
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$45, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$45, DW_AT_TI_begin_line(0x80)
	.dwattr $C$DW$45, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$45, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 129,column 1,is_stmt,address _HeadZipInCode,isa 0

	.dwfde $C$DW$CIE, _HeadZipInCode
$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_name("strx")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 128 | int HeadZipInCode(const unsigned char *strx)                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HeadZipInCode                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_HeadZipInCode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR0   assigned to _strx
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("strx")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg4]

;* AR6   assigned to _i
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("i")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg16]

;* T     assigned to _j
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("j")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 130 | int i ,j;                                                              
; 132 | //------ Îª½âÂë×¼±¸ -----------                                        
;----------------------------------------------------------------------
        MOVL      XAR0,XAR4             ; [CPU_] |129| 
	.dwpsn	file "../UnZip.c",line 133,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | i = 0;j=0; zip_bit = 0;                                                
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |133| 
        MOVW      DP,#_zip_bit          ; [CPU_U] 
        MOV       @_zip_bit,AR6         ; [CPU_] |133| 
	.dwpsn	file "../UnZip.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | lastCodecnt = 0;  // ÉÏÖ¡ Êý¾ÝÇå 0                                     
;----------------------------------------------------------------------
        MOV       @_lastCodecnt,#0      ; [CPU_] |134| 
	.dwpsn	file "../UnZip.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | lastChar2Bytes[0] = 0;                                                 
;----------------------------------------------------------------------
        MOV       @_lastChar2Bytes,#0   ; [CPU_] |135| 
	.dwpsn	file "../UnZip.c",line 136,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | lastChar2Bytes[1] = 0;                                                 
; 138 | //----- ³õÊ¼ zip_cc ---------                                          
;----------------------------------------------------------------------
        MOV       @_lastChar2Bytes+1,#0 ; [CPU_] |136| 
	.dwpsn	file "../UnZip.c",line 139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | zip_cc = ( (strx[i++] &0x7F) | ((strx[i++] &0x7F)<<7));                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |139| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |139| 
        MOVZ      AR7,AL                ; [CPU_] |139| 
        MOVL      ACC,XAR0              ; [CPU_] |139| 
        ADD       ACC,AR6               ; [CPU_] |139| 
        MOVL      XAR4,ACC              ; [CPU_] |139| 
        MOV       PL,#1                 ; [CPU_] |139| 
        MOVZ      AR6,AR7               ; [CPU_] |139| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |139| 
        ANDB      AL,#0x7f              ; [CPU_] |139| 
        MOVZ      AR7,AL                ; [CPU_] |139| 
        MOV       AL,PL                 ; [CPU_] |139| 
        ADD       AL,AR6                ; [CPU_] |139| 
        MOV       PL,AL                 ; [CPU_] |139| 
        MOVL      ACC,XAR0              ; [CPU_] |139| 
        ADD       ACC,AR6               ; [CPU_] |139| 
        MOVL      XAR4,ACC              ; [CPU_] |139| 
        MOVZ      AR6,PL                ; [CPU_] |139| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |139| 
        ANDB      AL,#0x7f              ; [CPU_] |139| 
        LSL       AL,7                  ; [CPU_] |139| 
        OR        AL,AR7                ; [CPU_] |139| 
        MOVU      ACC,AL                ; [CPU_] |139| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |139| 
	.dwpsn	file "../UnZip.c",line 140,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | zip_bit = 14;                                                          
;----------------------------------------------------------------------
        MOVB      @_zip_bit,#14,UNC     ; [CPU_] |140| 
	.dwpsn	file "../UnZip.c",line 141,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | zip_cc_last     = zip_cc;                                              
;----------------------------------------------------------------------
        MOVL      @_zip_cc_last,ACC     ; [CPU_] |141| 
	.dwpsn	file "../UnZip.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | zip_bit_last    = zip_bit;                                             
; 144 | //------È¡Êý -----------------                                         
; 145 | j = 1;  // È¡ 1 bit                                                    
;----------------------------------------------------------------------
        MOV       AL,@_zip_bit          ; [CPU_] |142| 
        MOV       @_zip_bit_last,AL     ; [CPU_] |142| 
	.dwpsn	file "../UnZip.c",line 146,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | zipHead.lastPackage = (zip_cc & MarkVal[j]);    //  È¡ j ¸ö bits       
;----------------------------------------------------------------------
        MOVL      XAR5,#_MarkVal        ; [CPU_U] |146| 
        MOV       T,#1                  ; [CPU_] |146| 
        MOVL      ACC,XAR5              ; [CPU_] |146| 
        ADD       ACC,T                 ; [CPU_] |146| 
        MOVL      XAR5,ACC              ; [CPU_] |146| 
        MOV       AL,@_zip_cc           ; [CPU_] |146| 
        AND       AL,*+XAR5[0]          ; [CPU_] |146| 
        MOV       @_zipHead,AL          ; [CPU_] |146| 
	.dwpsn	file "../UnZip.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |147| 
        LSRL      ACC,T                 ; [CPU_] |147| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |147| 
	.dwpsn	file "../UnZip.c",line 148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | zip_bit -= j;                                                          
; 150 | j = 2;  // È¡ 2 bit                                                    
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |148| 
	.dwpsn	file "../UnZip.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | zipHead.libMod = (zip_cc & MarkVal[j]); //  È¡ j ¸ö bits               
;----------------------------------------------------------------------
        MOV       T,#2                  ; [CPU_] |151| 
        MOVL      XAR5,#_MarkVal        ; [CPU_U] |151| 
        MOVL      ACC,XAR5              ; [CPU_] |151| 
        ADD       ACC,T                 ; [CPU_] |151| 
        MOVL      XAR5,ACC              ; [CPU_] |151| 
        MOV       AL,@_zip_cc           ; [CPU_] |151| 
        AND       AL,*+XAR5[0]          ; [CPU_] |151| 
        MOV       @_zipHead+1,AL        ; [CPU_] |151| 
	.dwpsn	file "../UnZip.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |152| 
        LSRL      ACC,T                 ; [CPU_] |152| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |152| 
	.dwpsn	file "../UnZip.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | zip_bit -= j;                                                          
; 154 | //------- HLIT ----------------                                        
; 155 | j = 5;  // È¡ 5 bit                                                    
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |153| 
	.dwpsn	file "../UnZip.c",line 156,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | zipHead.HLIT = (zip_cc & MarkVal[j]);   //  È¡ j ¸ö bits               
;----------------------------------------------------------------------
        MOV       T,#5                  ; [CPU_] |156| 
        MOVL      XAR5,#_MarkVal        ; [CPU_U] |156| 
        MOVL      ACC,XAR5              ; [CPU_] |156| 
        ADD       ACC,T                 ; [CPU_] |156| 
        MOVL      XAR5,ACC              ; [CPU_] |156| 
        MOV       AL,@_zip_cc           ; [CPU_] |156| 
        AND       AL,*+XAR5[0]          ; [CPU_] |156| 
        MOV       @_zipHead+2,AL        ; [CPU_] |156| 
	.dwpsn	file "../UnZip.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |157| 
        LSRL      ACC,T                 ; [CPU_] |157| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |157| 
	.dwpsn	file "../UnZip.c",line 158,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | zip_bit -= j;                                                          
; 159 | //if(zip_bit != 8)  ESTOP0;     // DEBUG                               
; 161 | //------- HDIST ----------------                                       
; 162 | j = 5;  // È¡ 5 bit                                                    
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |158| 
	.dwpsn	file "../UnZip.c",line 163,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | zipHead.HDIST = (zip_cc & MarkVal[j]);  //  È¡ j ¸ö bits               
;----------------------------------------------------------------------
        MOVL      XAR5,#_MarkVal        ; [CPU_U] |163| 
        MOVL      ACC,XAR5              ; [CPU_] |163| 
        ADD       ACC,T                 ; [CPU_] |163| 
        MOVL      XAR5,ACC              ; [CPU_] |163| 
        MOV       AL,@_zip_cc           ; [CPU_] |163| 
        AND       AL,*+XAR5[0]          ; [CPU_] |163| 
        MOV       @_zipHead+3,AL        ; [CPU_] |163| 
	.dwpsn	file "../UnZip.c",line 164,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |164| 
        LSRL      ACC,T                 ; [CPU_] |164| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |164| 
	.dwpsn	file "../UnZip.c",line 165,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | zip_bit -= j;                                                          
; 167 | //------- HCLEN ----------------                                       
; 168 | //i += GetCombinZip8_bytes(&strx[i]); // È¡ÏÂÒ»µ¥Ôª7Î»,8bitÖµÔÚ zip_ccÖ
;     | Ð, zip_cc1 ÎªÊ£ÏÂµÄÎ»                                                  
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |165| 
	.dwpsn	file "../UnZip.c",line 169,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 169 | zip_cc = ( zip_cc  | ((strx[i++] & 0x7F)<< zip_bit));                  
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |169| 
        ADD       AL,AR6                ; [CPU_] |169| 
        MOVZ      AR7,AL                ; [CPU_] |169| 
        MOVL      ACC,XAR0              ; [CPU_] |169| 
        ADD       ACC,AR6               ; [CPU_] |169| 
        MOVL      XAR4,ACC              ; [CPU_] |169| 
        MOV       T,@_zip_bit           ; [CPU_] |169| 
        MOVZ      AR6,AR7               ; [CPU_] |169| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |169| 
        ANDB      AL,#0x7f              ; [CPU_] |169| 
        LSL       AL,T                  ; [CPU_] |169| 
        MOVU      ACC,AL                ; [CPU_] |169| 
        OR        @_zip_cc,AL           ; [CPU_] |169| 
        OR        @_zip_cc+1,AH         ; [CPU_] |169| 
	.dwpsn	file "../UnZip.c",line 170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | zip_bit += 7;                                                          
;----------------------------------------------------------------------
        ADD       @_zip_bit,#7          ; [CPU_] |170| 
	.dwpsn	file "../UnZip.c",line 171,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | zip_cc_last     = zip_cc;                                              
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |171| 
        MOVL      @_zip_cc_last,ACC     ; [CPU_] |171| 
	.dwpsn	file "../UnZip.c",line 172,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | zip_bit_last    = zip_bit;                                             
; 174 | j = 4;  // È¡ 1 bit                                                    
;----------------------------------------------------------------------
        MOV       AL,@_zip_bit          ; [CPU_] |172| 
        MOV       @_zip_bit_last,AL     ; [CPU_] |172| 
	.dwpsn	file "../UnZip.c",line 175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | zipHead.HCLEN |= ((zip_cc & MarkVal[j]));       //  È¡ j ¸ö bits       
;----------------------------------------------------------------------
        MOV       T,#4                  ; [CPU_] |175| 
        MOVL      XAR4,#_MarkVal        ; [CPU_U] |175| 
        MOVL      ACC,XAR4              ; [CPU_] |175| 
        ADD       ACC,T                 ; [CPU_] |175| 
        MOVL      XAR4,ACC              ; [CPU_] |175| 
        MOV       AL,@_zip_cc           ; [CPU_] |175| 
        AND       AL,*+XAR4[0]          ; [CPU_] |175| 
        OR        @_zipHead+4,AL        ; [CPU_] |175| 
	.dwpsn	file "../UnZip.c",line 176,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |176| 
        LSRL      ACC,T                 ; [CPU_] |176| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |176| 
	.dwpsn	file "../UnZip.c",line 177,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | zip_bit -= j;                                                          
; 178 | //--------------------------------                                     
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |177| 
	.dwpsn	file "../UnZip.c",line 179,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | zipHead.HLIT    += 257;                                                
;----------------------------------------------------------------------
        ADD       @_zipHead+2,#257      ; [CPU_] |179| 
	.dwpsn	file "../UnZip.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | zipHead.HDIST   += 1;                                                  
;----------------------------------------------------------------------
        INC       @_zipHead+3           ; [CPU_] |180| 
	.dwpsn	file "../UnZip.c",line 181,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | zipHead.HCLEN   += 4;                                                  
;----------------------------------------------------------------------
        ADD       @_zipHead+4,#4        ; [CPU_] |181| 
	.dwpsn	file "../UnZip.c",line 182,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |182| 
	.dwpsn	file "../UnZip.c",line 183,column 1,is_stmt,isa 0
$C$DW$50	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$50, DW_AT_low_pc(0x00)
	.dwattr $C$DW$50, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$45, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$45, DW_AT_TI_end_line(0xb7)
	.dwattr $C$DW$45, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$45

	.sect	".text"
	.clink
	.global	_resumZipbit

$C$DW$51	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$51, DW_AT_name("resumZipbit")
	.dwattr $C$DW$51, DW_AT_low_pc(_resumZipbit)
	.dwattr $C$DW$51, DW_AT_high_pc(0x00)
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_resumZipbit")
	.dwattr $C$DW$51, DW_AT_external
	.dwattr $C$DW$51, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$51, DW_AT_TI_begin_line(0xbd)
	.dwattr $C$DW$51, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$51, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 190,column 1,is_stmt,address _resumZipbit,isa 0

	.dwfde $C$DW$CIE, _resumZipbit
;----------------------------------------------------------------------
; 189 | void resumZipbit()                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _resumZipbit                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_resumZipbit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../UnZip.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | zip_cc  = zip_cc_last;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_zip_cc_last      ; [CPU_U] 
        MOVL      ACC,@_zip_cc_last     ; [CPU_] |191| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |191| 
	.dwpsn	file "../UnZip.c",line 192,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | zip_bit = zip_bit_last;                                                
;----------------------------------------------------------------------
        MOV       AL,@_zip_bit_last     ; [CPU_] |192| 
        MOV       @_zip_bit,AL          ; [CPU_] |192| 
	.dwpsn	file "../UnZip.c",line 193,column 1,is_stmt,isa 0
$C$DW$52	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$52, DW_AT_low_pc(0x00)
	.dwattr $C$DW$52, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$51, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$51, DW_AT_TI_end_line(0xc1)
	.dwattr $C$DW$51, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$51

	.sect	".text"
	.clink
	.global	_GetZipBitValue

$C$DW$53	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$53, DW_AT_name("GetZipBitValue")
	.dwattr $C$DW$53, DW_AT_low_pc(_GetZipBitValue)
	.dwattr $C$DW$53, DW_AT_high_pc(0x00)
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_GetZipBitValue")
	.dwattr $C$DW$53, DW_AT_external
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$53, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$53, DW_AT_TI_begin_line(0xc3)
	.dwattr $C$DW$53, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$53, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 196,column 1,is_stmt,address _GetZipBitValue,isa 0

	.dwfde $C$DW$CIE, _GetZipBitValue
$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_name("str1")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_str1")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg12]

$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_name("bits")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_bits")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg0]

$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_name("bitVal")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_bitVal")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 195 | U16 GetZipBitValue(const unsigned char *str1, int bits,U16 *bitVal) //
;     | È¡ bits ¸öÎ»µÄÖµ                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetZipBitValue               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetZipBitValue:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR7   assigned to _bits
$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("bits")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_bits")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _bitVal
$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("bitVal")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_bitVal")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_reg14]

;* PL    assigned to _i
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("i")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg2]

;* T     assigned to _j
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("j")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg22]

;* AR6   assigned to _k
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("k")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_k")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _val
$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("val")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg18]

        MOVZ      AR7,AL                ; [CPU_] |196| 
	.dwpsn	file "../UnZip.c",line 197,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | int i = 0,j,k;                                                         
; 198 | //int len;                                                             
; 199 | U16 val = 0;                                                           
;----------------------------------------------------------------------
        MOV       PL,#0                 ; [CPU_] |197| 
	.dwpsn	file "../UnZip.c",line 201,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 201 | zip_cc_last     = zip_cc;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_zip_cc           ; [CPU_U] 
        MOVL      ACC,@_zip_cc          ; [CPU_] |201| 
        MOVL      @_zip_cc_last,ACC     ; [CPU_] |201| 
	.dwpsn	file "../UnZip.c",line 202,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | zip_bit_last    = zip_bit;                                             
; 203 | //------ ±£´æ Ô­Ê¼Î»ÖÃ ------------                                    
; 204 | //if(bits >= 13) { ESTOP0; bits = 13; } // ³ö´í                        
; 205 | //-----È¡Êý ---zip_bit ÎªÒÑÓÃÎ»Êý--------                              
;----------------------------------------------------------------------
        MOV       AL,@_zip_bit          ; [CPU_] |202| 
        MOV       @_zip_bit_last,AL     ; [CPU_] |202| 
	.dwpsn	file "../UnZip.c",line 206,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 206 | while(zip_bit < 16){                                                   
;----------------------------------------------------------------------
        MOV       AH,@_zip_bit          ; [CPU_] |206| 
        CMPB      AH,#16                ; [CPU_] |206| 
        B         $C$L2,GEQ             ; [CPU_] |206| 
        ; branchcc occurs ; [] |206| 
        SETC      SXM                   ; [CPU_] 
$C$L1:    
	.dwpsn	file "../UnZip.c",line 207,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | zip_cc  |=  ((U32)(str1[i++] &0x7F)<<zip_bit);                         
;----------------------------------------------------------------------
        MOV       PH,PL                 ; [CPU_] |207| 
        MOV       PL,#1                 ; [CPU_] |207| 
        MOV       AH,PL                 ; [CPU_] |207| 
        ADD       AH,PH                 ; [CPU_] |207| 
        MOV       PL,AH                 ; [CPU_] |207| 
        MOVL      ACC,XAR4              ; [CPU_] |207| 
        ADD       ACC,PH                ; [CPU_] |207| 
        MOVL      XAR6,ACC              ; [CPU_] |207| 
        MOV       T,@_zip_bit           ; [CPU_] |207| 
        MOV       AH,*+XAR6[0]          ; [CPU_] |207| 
        ANDB      AH,#0x7f              ; [CPU_] |207| 
        MOVU      ACC,AH                ; [CPU_] |207| 
        LSLL      ACC,T                 ; [CPU_] |207| 
        OR        @_zip_cc,AL           ; [CPU_] |207| 
        OR        @_zip_cc+1,AH         ; [CPU_] |207| 
	.dwpsn	file "../UnZip.c",line 208,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | zip_bit += 7;                                                          
;----------------------------------------------------------------------
        ADD       @_zip_bit,#7          ; [CPU_] |208| 
	.dwpsn	file "../UnZip.c",line 209,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | zip_cc_last     = zip_cc;                                              
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |209| 
        MOVL      @_zip_cc_last,ACC     ; [CPU_] |209| 
	.dwpsn	file "../UnZip.c",line 210,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | zip_bit_last    = zip_bit;                                             
; 212 | //------°´Î»È¡Öµ-------                                                
; 213 | //len = 8-zip_bit;      // Ê£ÏÂ bits Î»                                
;----------------------------------------------------------------------
        MOV       AL,@_zip_bit          ; [CPU_] |210| 
        MOV       @_zip_bit_last,AL     ; [CPU_] |210| 
	.dwpsn	file "../UnZip.c",line 206,column 8,is_stmt,isa 0
        MOV       AH,@_zip_bit          ; [CPU_] |206| 
        CMPB      AH,#16                ; [CPU_] |206| 
        B         $C$L1,LT              ; [CPU_] |206| 
        ; branchcc occurs ; [] |206| 
$C$L2:    
	.dwpsn	file "../UnZip.c",line 214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | if(zip_bit >= bits)     { j = bits ; k = 0; }   // È¡  bit Î»          
;----------------------------------------------------------------------
        MOV       AH,AR7                ; [CPU_] 
        CMP       AH,@_zip_bit          ; [CPU_] |214| 
        B         $C$L3,LEQ             ; [CPU_] |214| 
        ; branchcc occurs ; [] |214| 
	.dwpsn	file "../UnZip.c",line 215,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 215 | else                                    { j = zip_bit;  k = bits-zip_bi
;     | t; }                                                                   
;----------------------------------------------------------------------
        MOV       T,@_zip_bit           ; [CPU_] |215| 
	.dwpsn	file "../UnZip.c",line 215,column 27,is_stmt,isa 0
        SUB       AH,@_zip_bit          ; [CPU_] |215| 
        MOVZ      AR6,AH                ; [CPU_] |215| 
        B         $C$L4,UNC             ; [CPU_] |215| 
        ; branch occurs ; [] |215| 
$C$L3:    
	.dwpsn	file "../UnZip.c",line 214,column 25,is_stmt,isa 0
        MOV       T,AR7                 ; [CPU_] |214| 
	.dwpsn	file "../UnZip.c",line 214,column 36,is_stmt,isa 0
        MOVB      XAR6,#0               ; [CPU_] |214| 
$C$L4:    
	.dwpsn	file "../UnZip.c",line 216,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | val = (zip_cc & MarkVal[j]);    //  È¡ j ¸ö bits                       
;----------------------------------------------------------------------
        MOVL      XAR4,#_MarkVal        ; [CPU_U] |216| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |216| 
        ADD       ACC,T                 ; [CPU_] |216| 
        MOVL      XAR4,ACC              ; [CPU_] |216| 
        MOV       AL,@_zip_cc           ; [CPU_] |216| 
        AND       AL,*+XAR4[0]          ; [CPU_] |216| 
        MOVZ      AR7,AL                ; [CPU_] |216| 
	.dwpsn	file "../UnZip.c",line 217,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | zip_cc >>= j;                                                          
;----------------------------------------------------------------------
        MOVL      ACC,@_zip_cc          ; [CPU_] |217| 
        LSRL      ACC,T                 ; [CPU_] |217| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |217| 
	.dwpsn	file "../UnZip.c",line 218,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | zip_bit -= j;                                                          
; 220 | //------ È¡ Î´¹» µÄÎ» -----------                                      
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] 
        SUB       @_zip_bit,AH          ; [CPU_] |218| 
	.dwpsn	file "../UnZip.c",line 221,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | if(k != 0)      // »¹ÓÐ bit Î´È¡                                       
;----------------------------------------------------------------------
        MOV       AH,AR6                ; [CPU_] 
        B         $C$L5,EQ              ; [CPU_] |221| 
        ; branchcc occurs ; [] |221| 
	.dwpsn	file "../UnZip.c",line 223,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | ESTOP0; // ³ö´í £¬Ò»°ã ²»»áµ½´Ë                                        
; 224 | //              return -1;                                             
; 225 | //              //----ÔÙ´ÎÈ¡Êý Î»-- ¿ÉÄÜ³ö´í  -----------------        
; 226 | //              zip_cc = ( zip_cc | ((str1[i++] &0x7F)<<zip_bit));     
; 227 | //              zip_bit += 7;                                          
; 228 | //              zip_cc_last     = zip_cc;                              
; 229 | //              zip_bit_last    = zip_bit;                             
; 230 | //              //----------------------------                         
; 231 | //              val1 = ((zip_cc & MarkVal[k])<<j);      //  È¡ j ¸ö bit
;     | s                                                                      
; 232 | //              val |= val1;                                           
; 233 | //              zip_cc >>= k;                                          
; 234 | //              zip_bit -= k;                                          
;----------------------------------------------------------------------
 ESTOP0
$C$L5:    
	.dwpsn	file "../UnZip.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | *bitVal = val;                                                         
;----------------------------------------------------------------------
        MOV       *+XAR5[0],AR7         ; [CPU_] |236| 
	.dwpsn	file "../UnZip.c",line 237,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] |237| 
	.dwpsn	file "../UnZip.c",line 239,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$63	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$63, DW_AT_low_pc(0x00)
	.dwattr $C$DW$63, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$53, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$53, DW_AT_TI_end_line(0xef)
	.dwattr $C$DW$53, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$53

	.sect	".text"
	.clink
	.global	_ZipSQ_Generate

$C$DW$64	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$64, DW_AT_name("ZipSQ_Generate")
	.dwattr $C$DW$64, DW_AT_low_pc(_ZipSQ_Generate)
	.dwattr $C$DW$64, DW_AT_high_pc(0x00)
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_ZipSQ_Generate")
	.dwattr $C$DW$64, DW_AT_external
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$64, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$64, DW_AT_TI_begin_line(0xf1)
	.dwattr $C$DW$64, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$64, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "../UnZip.c",line 242,column 1,is_stmt,address _ZipSQ_Generate,isa 0

	.dwfde $C$DW$CIE, _ZipSQ_Generate
$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_name("strx")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg12]

$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_name("litLen")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_litLen")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg0]

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("sqx")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 241 | int ZipSQ_Generate(const unsigned char *strx,int litLen,U16 *sqx ) // c
;     | cl                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ZipSQ_Generate               FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 19 Auto,  6 SOE     *
;***************************************************************

_ZipSQ_Generate:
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
        ADDB      SP,#20                ; [CPU_U] 
	.dwcfi	cfa_offset, -28
;* AR0   assigned to _litLen
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("litLen")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_litLen")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg4]

;* AR1   assigned to _sqx
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("sqx")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _i
$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("i")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _j
$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("j")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg8]

$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("tmp")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_breg20 -19]

        MOV32     R0H,XAR4              ; [CPU_] |242| 
        MOVZ      AR0,AL                ; [CPU_] |242| 
        MOVL      XAR1,XAR5             ; [CPU_] |242| 
	.dwpsn	file "../UnZip.c",line 243,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | int i = 0,j;                                                           
; 244 | char tmp[19];                                                          
; 246 | //------ È¡Öµ µ½ SQ_ccl ÖÐ----------                                   
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |243| 
	.dwpsn	file "../UnZip.c",line 247,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | for(j=0;j<litLen;j++)                                                  
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |247| 
        CMP       AL,AR2                ; [CPU_] |247| 
        B         $C$L7,LEQ             ; [CPU_] |247| 
        ; branchcc occurs ; [] |247| 
$C$L6:    
	.dwpsn	file "../UnZip.c",line 249,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | i += GetZipBitValue(&strx[i],3,(U16 *)&tmp[j]); // È¡ 3 Î»             
; 251 | //----- ²¹Æë Êý¾Ý ------------                                         
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |249| 
        MOV32     ACC,R0H               ; [CPU_] |249| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR3               ; [CPU_] |249| 
        SUBB      XAR5,#19              ; [CPU_U] |249| 
        MOVL      XAR4,ACC              ; [CPU_] |249| 
        MOVU      ACC,AR5               ; [CPU_] |249| 
        ADD       ACC,AR2               ; [CPU_] |249| 
        MOVL      XAR5,ACC              ; [CPU_] |249| 
        MOVB      AL,#3                 ; [CPU_] |249| 
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |249| 
        ; call occurs [#_GetZipBitValue] ; [] |249| 
        ADD       AR3,AL                ; [CPU_] |249| 
	.dwpsn	file "../UnZip.c",line 247,column 10,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |247| 
        MOV       AL,AR0                ; [CPU_] |247| 
        CMP       AL,AR2                ; [CPU_] |247| 
        B         $C$L6,GT              ; [CPU_] |247| 
        ; branchcc occurs ; [] |247| 
$C$L7:    
	.dwpsn	file "../UnZip.c",line 252,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | for(;j<19;j++)                                                         
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMPB      AL,#19                ; [CPU_] |252| 
        B         $C$L9,GEQ             ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
        SETC      SXM                   ; [CPU_] 
$C$L8:    
	.dwpsn	file "../UnZip.c",line 254,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | tmp[j] = 0;                                                            
; 256 | //------½»»»Î»ÖÃ ---------------                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |254| 
        SUBB      XAR4,#19              ; [CPU_U] |254| 
        MOVU      ACC,AR4               ; [CPU_] |254| 
        ADD       ACC,AR2               ; [CPU_] |254| 
        MOVL      XAR4,ACC              ; [CPU_] |254| 
        MOV       *+XAR4[0],#0          ; [CPU_] |254| 
	.dwpsn	file "../UnZip.c",line 252,column 12,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |252| 
        MOV       AL,AR2                ; [CPU_] |252| 
        CMPB      AL,#19                ; [CPU_] |252| 
        B         $C$L8,LT              ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
$C$L9:    
	.dwpsn	file "../UnZip.c",line 257,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |257| 
	.dwpsn	file "../UnZip.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | sqx[16] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |258| 
        MOVZ      AR4,SP                ; [CPU_] |258| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR2                ; [CPU_] |258| 
        MOVZ      AR6,AL                ; [CPU_] |258| 
        SUBB      XAR4,#19              ; [CPU_U] |258| 
        MOVU      ACC,AR4               ; [CPU_] |258| 
        ADD       ACC,AR2               ; [CPU_] |258| 
        MOVL      XAR7,ACC              ; [CPU_] |258| 
        MOVB      XAR0,#16              ; [CPU_] |258| 
        MOVZ      AR2,AR6               ; [CPU_] |258| 
        MOV       AL,*XAR7              ; [CPU_] |258| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |258| 
	.dwpsn	file "../UnZip.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | sqx[17] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |259| 
        MOVB      AL,#1                 ; [CPU_] |259| 
        ADD       AL,AR2                ; [CPU_] |259| 
        SUBB      XAR4,#19              ; [CPU_U] |259| 
        MOVZ      AR6,AL                ; [CPU_] |259| 
        MOVU      ACC,AR4               ; [CPU_] |259| 
        ADD       ACC,AR2               ; [CPU_] |259| 
        MOVL      XAR7,ACC              ; [CPU_] |259| 
        MOVB      XAR0,#17              ; [CPU_] |259| 
        MOVZ      AR2,AR6               ; [CPU_] |259| 
        MOV       AL,*XAR7              ; [CPU_] |259| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |259| 
	.dwpsn	file "../UnZip.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | sqx[18] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |260| 
        MOVB      AL,#1                 ; [CPU_] |260| 
        ADD       AL,AR2                ; [CPU_] |260| 
        SUBB      XAR4,#19              ; [CPU_U] |260| 
        MOVZ      AR6,AL                ; [CPU_] |260| 
        MOVU      ACC,AR4               ; [CPU_] |260| 
        ADD       ACC,AR2               ; [CPU_] |260| 
        MOVL      XAR7,ACC              ; [CPU_] |260| 
        MOVB      XAR0,#18              ; [CPU_] |260| 
        MOVZ      AR2,AR6               ; [CPU_] |260| 
        MOV       AL,*XAR7              ; [CPU_] |260| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |260| 
	.dwpsn	file "../UnZip.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | sqx[0]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |261| 
        MOVB      AL,#1                 ; [CPU_] |261| 
        ADD       AL,AR2                ; [CPU_] |261| 
        SUBB      XAR4,#19              ; [CPU_U] |261| 
        MOVZ      AR6,AL                ; [CPU_] |261| 
        MOVU      ACC,AR4               ; [CPU_] |261| 
        ADD       ACC,AR2               ; [CPU_] |261| 
        MOVL      XAR7,ACC              ; [CPU_] |261| 
        MOVZ      AR2,AR6               ; [CPU_] |261| 
        MOV       AL,*XAR7              ; [CPU_] |261| 
        MOV       *+XAR1[0],AL          ; [CPU_] |261| 
	.dwpsn	file "../UnZip.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | sqx[8]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |262| 
        MOVB      AL,#1                 ; [CPU_] |262| 
        ADD       AL,AR2                ; [CPU_] |262| 
        SUBB      XAR4,#19              ; [CPU_U] |262| 
        MOVZ      AR6,AL                ; [CPU_] |262| 
        MOVU      ACC,AR4               ; [CPU_] |262| 
        ADD       ACC,AR2               ; [CPU_] |262| 
        MOVL      XAR7,ACC              ; [CPU_] |262| 
        MOVB      XAR0,#8               ; [CPU_] |262| 
        MOVZ      AR2,AR6               ; [CPU_] |262| 
        MOV       AL,*XAR7              ; [CPU_] |262| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |262| 
	.dwpsn	file "../UnZip.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | sqx[7]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |263| 
        MOVB      AL,#1                 ; [CPU_] |263| 
        ADD       AL,AR2                ; [CPU_] |263| 
        SUBB      XAR4,#19              ; [CPU_U] |263| 
        MOVZ      AR6,AL                ; [CPU_] |263| 
        MOVU      ACC,AR4               ; [CPU_] |263| 
        ADD       ACC,AR2               ; [CPU_] |263| 
        MOVL      XAR7,ACC              ; [CPU_] |263| 
        MOVZ      AR2,AR6               ; [CPU_] |263| 
        MOV       AL,*XAR7              ; [CPU_] |263| 
        MOV       *+XAR1[7],AL          ; [CPU_] |263| 
	.dwpsn	file "../UnZip.c",line 264,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | sqx[9]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |264| 
        MOVB      AL,#1                 ; [CPU_] |264| 
        ADD       AL,AR2                ; [CPU_] |264| 
        SUBB      XAR4,#19              ; [CPU_U] |264| 
        MOVZ      AR6,AL                ; [CPU_] |264| 
        MOVU      ACC,AR4               ; [CPU_] |264| 
        ADD       ACC,AR2               ; [CPU_] |264| 
        MOVL      XAR7,ACC              ; [CPU_] |264| 
        MOVB      XAR0,#9               ; [CPU_] |264| 
        MOVZ      AR2,AR6               ; [CPU_] |264| 
        MOV       AL,*XAR7              ; [CPU_] |264| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |264| 
	.dwpsn	file "../UnZip.c",line 265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | sqx[6]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |265| 
        MOVB      AL,#1                 ; [CPU_] |265| 
        ADD       AL,AR2                ; [CPU_] |265| 
        SUBB      XAR4,#19              ; [CPU_U] |265| 
        MOVZ      AR6,AL                ; [CPU_] |265| 
        MOVU      ACC,AR4               ; [CPU_] |265| 
        ADD       ACC,AR2               ; [CPU_] |265| 
        MOVL      XAR7,ACC              ; [CPU_] |265| 
        MOVZ      AR2,AR6               ; [CPU_] |265| 
        MOV       AL,*XAR7              ; [CPU_] |265| 
        MOV       *+XAR1[6],AL          ; [CPU_] |265| 
	.dwpsn	file "../UnZip.c",line 266,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | sqx[10] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |266| 
        MOVB      AL,#1                 ; [CPU_] |266| 
        ADD       AL,AR2                ; [CPU_] |266| 
        SUBB      XAR4,#19              ; [CPU_U] |266| 
        MOVZ      AR6,AL                ; [CPU_] |266| 
        MOVU      ACC,AR4               ; [CPU_] |266| 
        ADD       ACC,AR2               ; [CPU_] |266| 
        MOVL      XAR7,ACC              ; [CPU_] |266| 
        MOVB      XAR0,#10              ; [CPU_] |266| 
        MOVZ      AR2,AR6               ; [CPU_] |266| 
        MOV       AL,*XAR7              ; [CPU_] |266| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |266| 
	.dwpsn	file "../UnZip.c",line 267,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | sqx[5]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |267| 
        MOVB      AL,#1                 ; [CPU_] |267| 
        ADD       AL,AR2                ; [CPU_] |267| 
        SUBB      XAR4,#19              ; [CPU_U] |267| 
        MOVZ      AR6,AL                ; [CPU_] |267| 
        MOVU      ACC,AR4               ; [CPU_] |267| 
        ADD       ACC,AR2               ; [CPU_] |267| 
        MOVL      XAR7,ACC              ; [CPU_] |267| 
        MOVZ      AR2,AR6               ; [CPU_] |267| 
        MOV       AL,*XAR7              ; [CPU_] |267| 
        MOV       *+XAR1[5],AL          ; [CPU_] |267| 
	.dwpsn	file "../UnZip.c",line 268,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | sqx[11] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |268| 
        MOVB      AL,#1                 ; [CPU_] |268| 
        ADD       AL,AR2                ; [CPU_] |268| 
        SUBB      XAR4,#19              ; [CPU_U] |268| 
        MOVZ      AR6,AL                ; [CPU_] |268| 
        MOVU      ACC,AR4               ; [CPU_] |268| 
        ADD       ACC,AR2               ; [CPU_] |268| 
        MOVL      XAR7,ACC              ; [CPU_] |268| 
        MOVB      XAR0,#11              ; [CPU_] |268| 
        MOVZ      AR2,AR6               ; [CPU_] |268| 
        MOV       AL,*XAR7              ; [CPU_] |268| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |268| 
	.dwpsn	file "../UnZip.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | sqx[4]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |269| 
        MOVB      AL,#1                 ; [CPU_] |269| 
        ADD       AL,AR2                ; [CPU_] |269| 
        SUBB      XAR4,#19              ; [CPU_U] |269| 
        MOVZ      AR6,AL                ; [CPU_] |269| 
        MOVU      ACC,AR4               ; [CPU_] |269| 
        ADD       ACC,AR2               ; [CPU_] |269| 
        MOVL      XAR7,ACC              ; [CPU_] |269| 
        MOVZ      AR2,AR6               ; [CPU_] |269| 
        MOV       AL,*XAR7              ; [CPU_] |269| 
        MOV       *+XAR1[4],AL          ; [CPU_] |269| 
	.dwpsn	file "../UnZip.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | sqx[12] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |270| 
        MOVB      AL,#1                 ; [CPU_] |270| 
        ADD       AL,AR2                ; [CPU_] |270| 
        SUBB      XAR4,#19              ; [CPU_U] |270| 
        MOVZ      AR6,AL                ; [CPU_] |270| 
        MOVU      ACC,AR4               ; [CPU_] |270| 
        ADD       ACC,AR2               ; [CPU_] |270| 
        MOVL      XAR7,ACC              ; [CPU_] |270| 
        MOVB      XAR0,#12              ; [CPU_] |270| 
        MOVZ      AR2,AR6               ; [CPU_] |270| 
        MOV       AL,*XAR7              ; [CPU_] |270| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |270| 
	.dwpsn	file "../UnZip.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | sqx[3]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |271| 
        MOVB      AL,#1                 ; [CPU_] |271| 
        ADD       AL,AR2                ; [CPU_] |271| 
        SUBB      XAR4,#19              ; [CPU_U] |271| 
        MOVZ      AR6,AL                ; [CPU_] |271| 
        MOVU      ACC,AR4               ; [CPU_] |271| 
        ADD       ACC,AR2               ; [CPU_] |271| 
        MOVL      XAR7,ACC              ; [CPU_] |271| 
        MOVZ      AR2,AR6               ; [CPU_] |271| 
        MOV       AL,*XAR7              ; [CPU_] |271| 
        MOV       *+XAR1[3],AL          ; [CPU_] |271| 
	.dwpsn	file "../UnZip.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | sqx[13] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |272| 
        MOVB      AL,#1                 ; [CPU_] |272| 
        ADD       AL,AR2                ; [CPU_] |272| 
        SUBB      XAR4,#19              ; [CPU_U] |272| 
        MOVZ      AR6,AL                ; [CPU_] |272| 
        MOVU      ACC,AR4               ; [CPU_] |272| 
        ADD       ACC,AR2               ; [CPU_] |272| 
        MOVL      XAR7,ACC              ; [CPU_] |272| 
        MOVB      XAR0,#13              ; [CPU_] |272| 
        MOVZ      AR2,AR6               ; [CPU_] |272| 
        MOV       AL,*XAR7              ; [CPU_] |272| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |272| 
	.dwpsn	file "../UnZip.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | sqx[2]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |273| 
        MOVB      AL,#1                 ; [CPU_] |273| 
        ADD       AL,AR2                ; [CPU_] |273| 
        SUBB      XAR4,#19              ; [CPU_U] |273| 
        MOVZ      AR6,AL                ; [CPU_] |273| 
        MOVU      ACC,AR4               ; [CPU_] |273| 
        ADD       ACC,AR2               ; [CPU_] |273| 
        MOVL      XAR7,ACC              ; [CPU_] |273| 
        MOVZ      AR2,AR6               ; [CPU_] |273| 
        MOV       AL,*XAR7              ; [CPU_] |273| 
        MOV       *+XAR1[2],AL          ; [CPU_] |273| 
	.dwpsn	file "../UnZip.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | sqx[14] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |274| 
        MOVB      AL,#1                 ; [CPU_] |274| 
        ADD       AL,AR2                ; [CPU_] |274| 
        SUBB      XAR4,#19              ; [CPU_U] |274| 
        MOVZ      AR6,AL                ; [CPU_] |274| 
        MOVU      ACC,AR4               ; [CPU_] |274| 
        ADD       ACC,AR2               ; [CPU_] |274| 
        MOVL      XAR7,ACC              ; [CPU_] |274| 
        MOVB      XAR0,#14              ; [CPU_] |274| 
        MOVZ      AR2,AR6               ; [CPU_] |274| 
        MOV       AL,*XAR7              ; [CPU_] |274| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |274| 
	.dwpsn	file "../UnZip.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | sqx[1]  = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |275| 
        MOVB      AL,#1                 ; [CPU_] |275| 
        ADD       AL,AR2                ; [CPU_] |275| 
        SUBB      XAR4,#19              ; [CPU_U] |275| 
        MOVZ      AR6,AL                ; [CPU_] |275| 
        MOVU      ACC,AR4               ; [CPU_] |275| 
        ADD       ACC,AR2               ; [CPU_] |275| 
        MOVL      XAR7,ACC              ; [CPU_] |275| 
        MOVZ      AR2,AR6               ; [CPU_] |275| 
        MOV       AL,*XAR7              ; [CPU_] |275| 
        MOV       *+XAR1[1],AL          ; [CPU_] |275| 
	.dwpsn	file "../UnZip.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | sqx[15] = tmp[j++];                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |276| 
        SUBB      XAR4,#19              ; [CPU_U] |276| 
        MOVU      ACC,AR4               ; [CPU_] |276| 
        ADD       ACC,AR2               ; [CPU_] |276| 
        MOVL      XAR7,ACC              ; [CPU_] |276| 
        MOVB      XAR0,#15              ; [CPU_] |276| 
        MOV       AL,*XAR7              ; [CPU_] |276| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |276| 
	.dwpsn	file "../UnZip.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] |277| 
	.dwpsn	file "../UnZip.c",line 278,column 1,is_stmt,isa 0
        SUBB      SP,#20                ; [CPU_U] 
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
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$64, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$64, DW_AT_TI_end_line(0x116)
	.dwattr $C$DW$64, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$64

	.sect	".text"
	.clink
	.global	_ZipHuffman_Generate

$C$DW$75	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$75, DW_AT_name("ZipHuffman_Generate")
	.dwattr $C$DW$75, DW_AT_low_pc(_ZipHuffman_Generate)
	.dwattr $C$DW$75, DW_AT_high_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_ZipHuffman_Generate")
	.dwattr $C$DW$75, DW_AT_external
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$75, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$75, DW_AT_TI_begin_line(0x118)
	.dwattr $C$DW$75, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$75, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../UnZip.c",line 281,column 1,is_stmt,address _ZipHuffman_Generate,isa 0

	.dwfde $C$DW$CIE, _ZipHuffman_Generate
$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_name("sqx")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg12]

$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_name("SQlen")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_SQlen")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg0]

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("pccl")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 280 | int ZipHuffman_Generate(const unsigned char *sqx,int SQlen, ZIP_Huffman
;     |  *pccl) // ccl  *phuffman  ´® SQ                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ZipHuffman_Generate          FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  6 SOE     *
;***************************************************************

_ZipHuffman_Generate:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR3   assigned to _SQlen
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("SQlen")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_SQlen")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg10]

;* AR5   assigned to _pccl
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("pccl")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg14]

;* AR7   assigned to _i
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("i")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg18]

;* PH    assigned to _j
$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("j")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg3]

;* AR2   assigned to _cntmax
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("cntmax")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_cntmax")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg8]

;* AL    assigned to _x
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("x")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg0]

$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("kmax")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_kmax")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_breg20 -2]

$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("bitsmax")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_bitsmax")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_breg20 -3]

;* AR1   assigned to _phuffman
$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("phuffman")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_phuffman")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg6]

;* AR0   assigned to _kval
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("kval")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_kval")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg4]

;* PL    assigned to _kval_rev
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("kval_rev")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_kval_rev")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$89, DW_AT_location[DW_OP_reg2]

$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("cnt")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_breg20 -1]

;----------------------------------------------------------------------
; 282 | volatile int cnt;                                                      
;----------------------------------------------------------------------
        MOVZ      AR3,AL                ; [CPU_] |281| 
	.dwpsn	file "../UnZip.c",line 283,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | int i=0,j,cntmax=0,x;                                                  
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |283| 
	.dwpsn	file "../UnZip.c",line 284,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | U16 kmax = 1;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[2],#1            ; [CPU_] |284| 
	.dwpsn	file "../UnZip.c",line 285,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | int bitsmax = 1;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[3],#1            ; [CPU_] |285| 
	.dwpsn	file "../UnZip.c",line 286,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | Huffman_code *phuffman = pccl->pHuffman;                               
;----------------------------------------------------------------------
        MOVL      XAR1,*+XAR5[2]        ; [CPU_] |286| 
	.dwpsn	file "../UnZip.c",line 287,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | U16 kval = 0,kval_rev;                                                 
; 289 | //------Í³¼Æ ¸öÊý --------------                                       
; 290 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |287| 
	.dwpsn	file "../UnZip.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | cnt = 0;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |291| 
	.dwpsn	file "../UnZip.c",line 292,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | for(i=0;i<SQlen;i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |292| 
        MOV       AL,AR3                ; [CPU_] |292| 
        CMP       AL,AR7                ; [CPU_] |292| 
        B         $C$L12,LEQ            ; [CPU_] |292| 
        ; branchcc occurs ; [] |292| 
        SETC      SXM                   ; [CPU_] 
$C$L10:    
	.dwpsn	file "../UnZip.c",line 294,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | if(sqx[i] != 0){                                                       
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |294| 
        ADD       ACC,AR7               ; [CPU_] |294| 
        MOVL      XAR6,ACC              ; [CPU_] |294| 
        MOV       AH,*+XAR6[0]          ; [CPU_] |294| 
        B         $C$L11,EQ             ; [CPU_] |294| 
        ; branchcc occurs ; [] |294| 
	.dwpsn	file "../UnZip.c",line 295,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | cntmax++;                                                              
;----------------------------------------------------------------------
        ADDB      XAR2,#1               ; [CPU_] |295| 
	.dwpsn	file "../UnZip.c",line 296,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | bitsmax = max(bitsmax,sqx[i]);                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |296| 
        ADD       ACC,AR7               ; [CPU_] |296| 
        MOVL      XAR6,ACC              ; [CPU_] |296| 
        MOV       AH,*-SP[3]            ; [CPU_] |296| 
        CMP       AH,*+XAR6[0]          ; [CPU_] |296| 
        B         $C$L11,HI             ; [CPU_] |296| 
        ; branchcc occurs ; [] |296| 
        MOVL      ACC,XAR4              ; [CPU_] |296| 
        ADD       ACC,AR7               ; [CPU_] |296| 
        MOVL      XAR6,ACC              ; [CPU_] |296| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |296| 
        MOV       *-SP[3],AL            ; [CPU_] |296| 
$C$L11:    
	.dwpsn	file "../UnZip.c",line 292,column 10,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |292| 
        MOV       AL,AR3                ; [CPU_] |292| 
        CMP       AL,AR7                ; [CPU_] |292| 
        B         $C$L10,GT             ; [CPU_] |292| 
        ; branchcc occurs ; [] |292| 
$C$L12:    
	.dwpsn	file "../UnZip.c",line 299,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | pccl->maxHuf_cnt = cntmax;                                             
;----------------------------------------------------------------------
        MOV       *+XAR5[1],AR2         ; [CPU_] |299| 
	.dwpsn	file "../UnZip.c",line 300,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | for(j=1;j<=bitsmax;j++)         // bits Î»                             
;----------------------------------------------------------------------
        MOV       PH,#1                 ; [CPU_] |300| 
        MOV       AH,*-SP[3]            ; [CPU_] |300| 
        CMP       AH,PH                 ; [CPU_] |300| 
        B         $C$L21,LT             ; [CPU_] |300| 
        ; branchcc occurs ; [] |300| 
$C$L13:    
	.dwpsn	file "../UnZip.c",line 302,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | kval <<= 1;     // Ôö¼ÓÒ»Î»                                            
;----------------------------------------------------------------------
        MOV       AH,AR0                ; [CPU_] 
        LSL       AH,1                  ; [CPU_] |302| 
        MOVZ      AR0,AH                ; [CPU_] |302| 
	.dwpsn	file "../UnZip.c",line 303,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | kmax <<= 1;                                                            
;----------------------------------------------------------------------
        MOV       AH,*-SP[2]            ; [CPU_] 
        LSL       AH,1                  ; [CPU_] |303| 
        MOV       *-SP[2],AH            ; [CPU_] |303| 
	.dwpsn	file "../UnZip.c",line 304,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | for(i=0;i<SQlen;i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |304| 
        MOV       AL,AR3                ; [CPU_] |304| 
        CMP       AL,AR7                ; [CPU_] |304| 
        B         $C$L20,LEQ            ; [CPU_] |304| 
        ; branchcc occurs ; [] |304| 
$C$L14:    
	.dwpsn	file "../UnZip.c",line 306,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | if(sqx[i] == j)  // ±àÂë                                               
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |306| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR7               ; [CPU_] |306| 
        MOVL      XAR6,ACC              ; [CPU_] |306| 
        MOVZ      AR6,*+XAR6[0]         ; [CPU_] |306| 
        MOVU      ACC,PH                ; [CPU_] |306| 
        CMPL      ACC,XAR6              ; [CPU_] |306| 
        B         $C$L19,NEQ            ; [CPU_] |306| 
        ; branchcc occurs ; [] |306| 
	.dwpsn	file "../UnZip.c",line 308,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | if(kval >= kmax)        { ESTOP0; return ZIPENCODE_ERR;}               
;----------------------------------------------------------------------
        MOV       AH,*-SP[2]            ; [CPU_] 
        CMP       AH,AR0                ; [CPU_] |308| 
        B         $C$L15,HI             ; [CPU_] |308| 
        ; branchcc occurs ; [] |308| 
	.dwpsn	file "../UnZip.c",line 308,column 24,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 308,column 32,is_stmt,isa 0
        MOVB      AL,#208               ; [CPU_] |308| 
        B         $C$L23,UNC            ; [CPU_] |308| 
        ; branch occurs ; [] |308| 
$C$L15:    
	.dwpsn	file "../UnZip.c",line 309,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | pccl->maxHufBitdeep = j;        // ±£´æ×î´ó Éî¶È                       
;----------------------------------------------------------------------
        MOVH      *+XAR5[0],P           ; [CPU_] |309| 
	.dwpsn	file "../UnZip.c",line 310,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | phuffman[cnt].code_val = i;                                            
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << 1      ; [CPU_] |310| 
        ADDL      ACC,XAR1              ; [CPU_] |310| 
        MOVL      XAR6,ACC              ; [CPU_] |310| 
        MOV       *+XAR6[1],AR7         ; [CPU_] |310| 
	.dwpsn	file "../UnZip.c",line 311,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | phuffman[cnt].hucode.bit.wide = j;                                     
; 313 | //phuffman[cnt].hucode.bit.code = kval;                                
; 314 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << 1      ; [CPU_] |311| 
        ADDL      ACC,XAR1              ; [CPU_] |311| 
        MOVL      XAR6,ACC              ; [CPU_] |311| 
        AND       AH,*+XAR6[0],#0x0fff  ; [CPU_] |311| 
        MOV       PL,AH                 ; [CPU_] |311| 
        MOV       ACC,PH << #12         ; [CPU_] |311| 
        OR        AL,PL                 ; [CPU_] |311| 
        MOV       *+XAR6[0],AL          ; [CPU_] |311| 
	.dwpsn	file "../UnZip.c",line 315,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | kval_rev = 0;                                                          
;----------------------------------------------------------------------
        MOV       PL,#0                 ; [CPU_] |315| 
	.dwpsn	file "../UnZip.c",line 316,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | for(x=0;x<j;x++)                                                       
;----------------------------------------------------------------------
        MOV       AH,PH                 ; [CPU_] |316| 
        MOVB      XAR6,#0               ; [CPU_] |316| 
        MOV       AL,AR6                ; [CPU_] |316| 
        CMP       AH,AR6                ; [CPU_] |316| 
        B         $C$L18,LEQ            ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
$C$L16:    
	.dwpsn	file "../UnZip.c",line 318,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 318 | kval_rev <<= 1;                                                        
;----------------------------------------------------------------------
        MOV       AH,PL                 ; [CPU_] 
        LSL       AH,1                  ; [CPU_] |318| 
        MOV       PL,AH                 ; [CPU_] |318| 
	.dwpsn	file "../UnZip.c",line 319,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 319 | if((kval & (1<<x)))     kval_rev |= 0x01;                              
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |319| 
        MOVB      AH,#1                 ; [CPU_] |319| 
        LSL       AH,T                  ; [CPU_] |319| 
        AND       AH,AR0                ; [CPU_] |319| 
        B         $C$L17,EQ             ; [CPU_] |319| 
        ; branchcc occurs ; [] |319| 
	.dwpsn	file "../UnZip.c",line 319,column 26,is_stmt,isa 0
        MOV       AH,PL                 ; [CPU_] 
        ORB       AH,#0x01              ; [CPU_] |319| 
        MOV       PL,AH                 ; [CPU_] |319| 
$C$L17:    
	.dwpsn	file "../UnZip.c",line 316,column 13,is_stmt,isa 0
        ADDB      AL,#1                 ; [CPU_] |316| 
        MOVZ      AR6,AL                ; [CPU_] |316| 
        MOV       AH,PH                 ; [CPU_] |316| 
        CMP       AH,AR6                ; [CPU_] |316| 
        B         $C$L16,GT             ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
$C$L18:    
	.dwpsn	file "../UnZip.c",line 321,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 321 | phuffman[cnt].hucode.bit.code = kval_rev;                              
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,*-SP[1] << 1      ; [CPU_] |321| 
        ADDL      ACC,XAR1              ; [CPU_] |321| 
        MOVL      XAR6,ACC              ; [CPU_] |321| 
        AND       AH,PL,#0x0fff         ; [CPU_] |321| 
        AND       AL,*+XAR6[0],#0xf000  ; [CPU_] |321| 
        OR        AH,AL                 ; [CPU_] |321| 
        MOV       *+XAR6[0],AH          ; [CPU_] |321| 
	.dwpsn	file "../UnZip.c",line 322,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 322 | kval++;                                                                
;----------------------------------------------------------------------
        ADDB      XAR0,#1               ; [CPU_] |322| 
	.dwpsn	file "../UnZip.c",line 323,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | cnt++;                                                                 
;----------------------------------------------------------------------
        INC       *-SP[1]               ; [CPU_] |323| 
	.dwpsn	file "../UnZip.c",line 324,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 324 | if(cnt >= cntmax) break;                                               
;----------------------------------------------------------------------
        MOV       AH,AR2                ; [CPU_] 
        CMP       AH,*-SP[1]            ; [CPU_] |324| 
        B         $C$L20,LEQ            ; [CPU_] |324| 
        ; branchcc occurs ; [] |324| 
$C$L19:    
	.dwpsn	file "../UnZip.c",line 304,column 11,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |304| 
        MOV       AL,AR3                ; [CPU_] |304| 
        CMP       AL,AR7                ; [CPU_] |304| 
        B         $C$L14,GT             ; [CPU_] |304| 
        ; branchcc occurs ; [] |304| 
$C$L20:    
	.dwpsn	file "../UnZip.c",line 327,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | if(cnt >= cntmax) break;                                               
;----------------------------------------------------------------------
        MOV       AH,AR2                ; [CPU_] 
        CMP       AH,*-SP[1]            ; [CPU_] |327| 
        B         $C$L21,LEQ            ; [CPU_] |327| 
        ; branchcc occurs ; [] |327| 
	.dwpsn	file "../UnZip.c",line 300,column 10,is_stmt,isa 0
        MOV       AL,PH                 ; [CPU_] 
        MOV       AH,*-SP[3]            ; [CPU_] |300| 
        ADDB      AL,#1                 ; [CPU_] |300| 
        MOV       PH,AL                 ; [CPU_] |300| 
        CMP       AH,PH                 ; [CPU_] |300| 
        B         $C$L13,GEQ            ; [CPU_] |300| 
        ; branchcc occurs ; [] |300| 
$C$L21:    
	.dwpsn	file "../UnZip.c",line 329,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | if(cnt != cntmax) { ESTOP0; return ZIPENCODE_ERR;} // Í³¼ÆÓë Êµ¼Ê ²»Ò»Ö
;     | Â                                                                      
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMP       AL,*-SP[1]            ; [CPU_] |329| 
        B         $C$L22,EQ             ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
	.dwpsn	file "../UnZip.c",line 329,column 22,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 329,column 30,is_stmt,isa 0
        MOVB      AL,#208               ; [CPU_] |329| 
        B         $C$L23,UNC            ; [CPU_] |329| 
        ; branch occurs ; [] |329| 
$C$L22:    
	.dwpsn	file "../UnZip.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |330| 
$C$L23:    
	.dwpsn	file "../UnZip.c",line 331,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
        SPM       #0                    ; [CPU_] 
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$75, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$75, DW_AT_TI_end_line(0x14b)
	.dwattr $C$DW$75, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$75

	.sect	".text"
	.clink
	.global	_FillSQxbySQ_kcode

$C$DW$92	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$92, DW_AT_name("FillSQxbySQ_kcode")
	.dwattr $C$DW$92, DW_AT_low_pc(_FillSQxbySQ_kcode)
	.dwattr $C$DW$92, DW_AT_high_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_FillSQxbySQ_kcode")
	.dwattr $C$DW$92, DW_AT_external
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$92, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$92, DW_AT_TI_begin_line(0x14d)
	.dwattr $C$DW$92, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$92, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "../UnZip.c",line 334,column 1,is_stmt,address _FillSQxbySQ_kcode,isa 0

	.dwfde $C$DW$CIE, _FillSQxbySQ_kcode
$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("strx")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg12]

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("pHuffcode")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_pHuffcode")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg14]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("sqx")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_breg20 -12]

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("Out_index")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_Out_index")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 333 | int FillSQxbySQ_kcode(const unsigned char *strx,const Huffman_code *pHu
;     | ffcode, U16 *sqx,int *Out_index) //¸ù¾Ý kcode Ìî³ä SQx                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FillSQxbySQ_kcode            FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  6 SOE     *
;***************************************************************

_FillSQxbySQ_kcode:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR4   assigned to _strx
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("strx")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pHuffcode
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("pHuffcode")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_pHuffcode")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg14]

;* AR1   assigned to _Out_index
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("Out_index")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_Out_index")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _i
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("i")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg8]

;* AR5   assigned to _j1
$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("j1")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_j1")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _sqxIndex
$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("sqxIndex")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg4]

$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("kcode")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_kcode")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_breg20 -1]

;* AR3   assigned to _kval
$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("kval")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_kval")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg10]

        MOV32     R0H,*-SP[12]          ; [CPU_] |334| 
        MOVL      XAR1,*-SP[14]         ; [CPU_] |334| 
	.dwpsn	file "../UnZip.c",line 335,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | int i = 0,j1=0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |335| 
	.dwpsn	file "../UnZip.c",line 336,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | int sqxIndex = 0;       // *psqxIndex;                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |336| 
	.dwpsn	file "../UnZip.c",line 337,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | U16 kcode       = pHuffcode->hucode.bit.code ;                         
;----------------------------------------------------------------------
        AND       AL,*+XAR5[0],#0x0fff  ; [CPU_] |337| 
        MOV       *-SP[1],AL            ; [CPU_] |337| 
	.dwpsn	file "../UnZip.c",line 338,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 338 | U16 kval        = pHuffcode->code_val ;                                
; 339 | //int *psqxIndex;                                                      
;----------------------------------------------------------------------
        MOVZ      AR3,*+XAR5[1]         ; [CPU_] |338| 
	.dwpsn	file "../UnZip.c",line 341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | switch(kval)                                                           
; 343 | case 16:        // Ç°×ÖÖØ¸´, 3+kcode                                   
; 344 |         kval = *(sqx-1); //[sqxIndex-1]; // È¡Ç°Ãæ×Ö·ûÂë               
; 345 |         i += GetZipBitValue(&strx[i],2,&kcode); // È¡ 2 Î»             
; 346 |         for(j1=0;j1<(kcode+3);j1++){                                   
; 347 |                 sqx[sqxIndex++] = kval;                                
; 349 |         break;                                                         
; 350 | case 17:  // 0 ÖØ¸´                                                    
; 351 |         //kval = 0; // 0×Ö·û                                           
; 352 |         i += GetZipBitValue(&strx[i],3,&kcode); // È¡ 3 Î»             
; 353 |         for(j1=0;j1<(kcode+3);j1++){                                   
; 354 |                 sqx[sqxIndex++] = 0;                                   
; 356 |         break;                                                         
; 357 | case 18:  // 0 ÖØ¸´                                                    
; 358 |         //kval = 0; // 0×Ö·û                                           
; 359 |         i += GetZipBitValue(&strx[i],7,&kcode); // È¡ 7 Î»             
; 360 |         for(j1=0;j1<(kcode+11);j1++){                                  
; 361 |                 sqx[sqxIndex++] = 0;                                   
; 363 |         break;                                                         
; 364 | default:                                                               
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] |341| 
        CMPB      AL,#16                ; [CPU_] |341| 
        B         $C$L28,EQ             ; [CPU_] |341| 
        ; branchcc occurs ; [] |341| 
        CMPB      AL,#17                ; [CPU_] |341| 
        B         $C$L26,EQ             ; [CPU_] |341| 
        ; branchcc occurs ; [] |341| 
        CMPB      AL,#18                ; [CPU_] |341| 
        B         $C$L24,EQ             ; [CPU_] |341| 
        ; branchcc occurs ; [] |341| 
	.dwpsn	file "../UnZip.c",line 365,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | sqx[sqxIndex++] = kval;                                                
;----------------------------------------------------------------------
        MOVZ      AR6,AR0               ; [CPU_] |365| 
        MOVB      AL,#1                 ; [CPU_] |365| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |365| 
        MOVZ      AR0,AL                ; [CPU_] |365| 
        MOV32     ACC,R0H               ; [CPU_] |365| 
        ADD       ACC,AR6               ; [CPU_] |365| 
        MOVL      XAR4,ACC              ; [CPU_] |365| 
        MOV       *+XAR4[0],AR3         ; [CPU_] |365| 
	.dwpsn	file "../UnZip.c",line 366,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L31,UNC            ; [CPU_] |366| 
        ; branch occurs ; [] |366| 
$C$L24:    
	.dwpsn	file "../UnZip.c",line 359,column 3,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |359| 
        MOVL      ACC,XAR4              ; [CPU_] |359| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR2               ; [CPU_] |359| 
        SUBB      XAR5,#1               ; [CPU_U] |359| 
        MOVL      XAR4,ACC              ; [CPU_] |359| 
        MOVZ      AR5,AR5               ; [CPU_] |359| 
        MOVB      AL,#7                 ; [CPU_] |359| 
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$105, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |359| 
        ; call occurs [#_GetZipBitValue] ; [] |359| 
        ADD       AR2,AL                ; [CPU_] |359| 
	.dwpsn	file "../UnZip.c",line 360,column 7,is_stmt,isa 0
        SETC      SXM                   ; [CPU_] 
        MOVB      XAR5,#0               ; [CPU_] |360| 
$C$L25:    
	.dwpsn	file "../UnZip.c",line 363,column 3,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |363| 
        ADDB      AL,#11                ; [CPU_] |363| 
        CMP       AL,AR5                ; [CPU_] |363| 
        B         $C$L31,LOS            ; [CPU_] |363| 
        ; branchcc occurs ; [] |363| 
	.dwpsn	file "../UnZip.c",line 361,column 4,is_stmt,isa 0
        MOVZ      AR6,AR0               ; [CPU_] |361| 
        MOVB      AL,#1                 ; [CPU_] |361| 
        ADD       AL,AR6                ; [CPU_] |361| 
        MOVZ      AR0,AL                ; [CPU_] |361| 
        MOV32     ACC,R0H               ; [CPU_] |361| 
        ADD       ACC,AR6               ; [CPU_] |361| 
        MOVL      XAR4,ACC              ; [CPU_] |361| 
        MOV       *+XAR4[0],#0          ; [CPU_] |361| 
	.dwpsn	file "../UnZip.c",line 360,column 26,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |360| 
        B         $C$L25,UNC            ; [CPU_] |360| 
        ; branch occurs ; [] |360| 
$C$L26:    
	.dwpsn	file "../UnZip.c",line 352,column 3,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |352| 
        MOVL      ACC,XAR4              ; [CPU_] |352| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR2               ; [CPU_] |352| 
        SUBB      XAR5,#1               ; [CPU_U] |352| 
        MOVL      XAR4,ACC              ; [CPU_] |352| 
        MOVZ      AR5,AR5               ; [CPU_] |352| 
        MOVB      AL,#3                 ; [CPU_] |352| 
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$106, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |352| 
        ; call occurs [#_GetZipBitValue] ; [] |352| 
        ADD       AR2,AL                ; [CPU_] |352| 
	.dwpsn	file "../UnZip.c",line 353,column 7,is_stmt,isa 0
        SETC      SXM                   ; [CPU_] 
        MOVB      XAR5,#0               ; [CPU_] |353| 
$C$L27:    
	.dwpsn	file "../UnZip.c",line 356,column 3,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |356| 
        ADDB      AL,#3                 ; [CPU_] |356| 
        CMP       AL,AR5                ; [CPU_] |356| 
        B         $C$L31,LOS            ; [CPU_] |356| 
        ; branchcc occurs ; [] |356| 
	.dwpsn	file "../UnZip.c",line 354,column 4,is_stmt,isa 0
        MOVZ      AR6,AR0               ; [CPU_] |354| 
        MOVB      AL,#1                 ; [CPU_] |354| 
        ADD       AL,AR6                ; [CPU_] |354| 
        MOVZ      AR0,AL                ; [CPU_] |354| 
        MOV32     ACC,R0H               ; [CPU_] |354| 
        ADD       ACC,AR6               ; [CPU_] |354| 
        MOVL      XAR4,ACC              ; [CPU_] |354| 
        MOV       *+XAR4[0],#0          ; [CPU_] |354| 
	.dwpsn	file "../UnZip.c",line 353,column 25,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |353| 
        B         $C$L27,UNC            ; [CPU_] |353| 
        ; branch occurs ; [] |353| 
$C$L28:    
	.dwpsn	file "../UnZip.c",line 344,column 3,is_stmt,isa 0
        MOV32     XAR5,R0H              ; [CPU_] |344| 
        SUBB      XAR5,#1               ; [CPU_] |344| 
        MOVZ      AR3,*+XAR5[0]         ; [CPU_] |344| 
	.dwpsn	file "../UnZip.c",line 345,column 3,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |345| 
        MOVL      ACC,XAR4              ; [CPU_] |345| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR2               ; [CPU_] |345| 
        SUBB      XAR5,#1               ; [CPU_U] |345| 
        MOVL      XAR4,ACC              ; [CPU_] |345| 
        MOVZ      AR5,AR5               ; [CPU_] |345| 
        MOVB      AL,#2                 ; [CPU_] |345| 
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$107, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |345| 
        ; call occurs [#_GetZipBitValue] ; [] |345| 
        ADD       AR2,AL                ; [CPU_] |345| 
	.dwpsn	file "../UnZip.c",line 346,column 7,is_stmt,isa 0
        MOVB      XAR5,#0               ; [CPU_] |346| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L30,UNC            ; [CPU_] |346| 
        ; branch occurs ; [] |346| 
$C$L29:    
	.dwpsn	file "../UnZip.c",line 347,column 4,is_stmt,isa 0
        MOVZ      AR6,AR0               ; [CPU_] |347| 
        MOVB      AL,#1                 ; [CPU_] |347| 
        ADD       AL,AR6                ; [CPU_] |347| 
        MOVZ      AR0,AL                ; [CPU_] |347| 
        MOV32     ACC,R0H               ; [CPU_] |347| 
        ADD       ACC,AR6               ; [CPU_] |347| 
        MOVL      XAR4,ACC              ; [CPU_] |347| 
        MOV       *+XAR4[0],AR3         ; [CPU_] |347| 
	.dwpsn	file "../UnZip.c",line 346,column 25,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |346| 
$C$L30:    
	.dwpsn	file "../UnZip.c",line 349,column 3,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |349| 
        ADDB      AL,#3                 ; [CPU_] |349| 
        CMP       AL,AR5                ; [CPU_] |349| 
        B         $C$L29,HI             ; [CPU_] |349| 
        ; branchcc occurs ; [] |349| 
$C$L31:    
	.dwpsn	file "../UnZip.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | *Out_index += sqxIndex;                                                
;----------------------------------------------------------------------
        MOV       AL,AR0                ; [CPU_] 
        ADD       *+XAR1[0],AL          ; [CPU_] |368| 
	.dwpsn	file "../UnZip.c",line 369,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |369| 
	.dwpsn	file "../UnZip.c",line 370,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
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
$C$DW$108	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$108, DW_AT_low_pc(0x00)
	.dwattr $C$DW$108, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$92, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$92, DW_AT_TI_end_line(0x172)
	.dwattr $C$DW$92, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$92

	.sect	".text"
	.clink
	.global	_FindTreeCode

$C$DW$109	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$109, DW_AT_name("FindTreeCode")
	.dwattr $C$DW$109, DW_AT_low_pc(_FindTreeCode)
	.dwattr $C$DW$109, DW_AT_high_pc(0x00)
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_FindTreeCode")
	.dwattr $C$DW$109, DW_AT_external
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$109, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$109, DW_AT_TI_begin_line(0x174)
	.dwattr $C$DW$109, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$109, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 373,column 1,is_stmt,address _FindTreeCode,isa 0

	.dwfde $C$DW$CIE, _FindTreeCode
$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("pccl")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg12]

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_name("kbits")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_kbits")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg0]

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_name("maxindex")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_maxindex")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg1]

$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("kcode")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_kcode")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 372 | int FindTreeCode(const ZIP_Huffman *pccl,int kbits,int maxindex,int kco
;     | de)                                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FindTreeCode                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FindTreeCode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _pccl
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("pccl")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg12]

;* PH    assigned to _kbits
$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("kbits")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_kbits")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _maxindex
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("maxindex")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_maxindex")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg2]

;* AR5   assigned to _kcode
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("kcode")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_kcode")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _huffindex
$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("huffindex")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_huffindex")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_reg16]

;* AR0   assigned to _bFind
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("bFind")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_bFind")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg4]

;----------------------------------------------------------------------
; 374 | int huffindex   = 0;                                                   
;----------------------------------------------------------------------
        MOV       PH,AL                 ; [CPU_] |373| 
        MOV       PL,AH                 ; [CPU_] |373| 
	.dwpsn	file "../UnZip.c",line 375,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | int bFind               = 0;                                           
; 377 | //------- ÕÒÏàÍ¬Î» bits µÄ index -------------------                   
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |375| 
	.dwpsn	file "../UnZip.c",line 378,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 378 | for(huffindex=0;huffindex<maxindex;huffindex++)                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |378| 
        CMP       AH,AR6                ; [CPU_] |378| 
        B         $C$L34,LEQ            ; [CPU_] |378| 
        ; branchcc occurs ; [] |378| 
        SETC      SXM                   ; [CPU_] 
$C$L32:    
	.dwpsn	file "../UnZip.c",line 380,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 380 | if( pccl->pHuffman[huffindex].hucode.bit.wide == kbits){               
;----------------------------------------------------------------------
        MOV       ACC,AR6 << 1          ; [CPU_] |380| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |380| 
        MOVL      XAR7,ACC              ; [CPU_] |380| 
        AND       AL,*+XAR7[0],#0xf000  ; [CPU_] |380| 
        LSR       AL,12                 ; [CPU_] |380| 
        CMP       AL,PH                 ; [CPU_] |380| 
        B         $C$L33,EQ             ; [CPU_] |380| 
        ; branchcc occurs ; [] |380| 
	.dwpsn	file "../UnZip.c",line 378,column 18,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |378| 
        MOV       AH,PL                 ; [CPU_] |378| 
        CMP       AH,AR6                ; [CPU_] |378| 
        B         $C$L32,GT             ; [CPU_] |378| 
        ; branchcc occurs ; [] |378| 
        B         $C$L34,UNC            ; [CPU_] |378| 
        ; branch occurs ; [] |378| 
$C$L33:    
	.dwpsn	file "../UnZip.c",line 381,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | bFind = 1;                                                             
; 382 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#1               ; [CPU_] |381| 
$C$L34:    
	.dwpsn	file "../UnZip.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | if(!bFind) return -1;   // Î´ÕÒµ½                                      
;----------------------------------------------------------------------
        MOV       AL,AR0                ; [CPU_] 
        B         $C$L35,NEQ            ; [CPU_] |385| 
        ; branchcc occurs ; [] |385| 
	.dwpsn	file "../UnZip.c",line 385,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | //------ ÕÒ ÏàÍ¬ Âëcode µÄ index --------------------                  
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |385| 
        B         $C$L39,UNC            ; [CPU_] |385| 
        ; branch occurs ; [] |385| 
$C$L35:    
	.dwpsn	file "../UnZip.c",line 388,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | for( ;huffindex<maxindex;huffindex++) // °´ bits Î»ÊýÕÒ£¬°´ cntmax ¸ö È
;     | «³ÌÕÒ                                                                  
;----------------------------------------------------------------------
        MOV       AH,PL                 ; [CPU_] 
        CMP       AH,AR6                ; [CPU_] |388| 
        B         $C$L38,LEQ            ; [CPU_] |388| 
        ; branchcc occurs ; [] |388| 
        SETC      SXM                   ; [CPU_] 
$C$L36:    
	.dwpsn	file "../UnZip.c",line 390,column 59,is_stmt,isa 0
;----------------------------------------------------------------------
; 390 | if( pccl->pHuffman[huffindex].hucode.bit.wide != kbits) break;         
;----------------------------------------------------------------------
        MOV       ACC,AR6 << 1          ; [CPU_] |390| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |390| 
        MOVL      XAR7,ACC              ; [CPU_] |390| 
        AND       AL,*+XAR7[0],#0xf000  ; [CPU_] |390| 
        LSR       AL,12                 ; [CPU_] |390| 
        CMP       AL,PH                 ; [CPU_] |390| 
        B         $C$L38,NEQ            ; [CPU_] |390| 
        ; branchcc occurs ; [] |390| 
	.dwpsn	file "../UnZip.c",line 391,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | if(pccl->pHuffman[huffindex].hucode.bit.code == kcode) return huffindex
;     | ;        // ·µ»ØÐòºÅ                                                   
;----------------------------------------------------------------------
        MOV       ACC,AR6 << 1          ; [CPU_] |391| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |391| 
        MOVL      XAR7,ACC              ; [CPU_] |391| 
        AND       AL,*+XAR7[0],#0x0fff  ; [CPU_] |391| 
        CMP       AL,AR5                ; [CPU_] |391| 
        B         $C$L37,NEQ            ; [CPU_] |391| 
        ; branchcc occurs ; [] |391| 
	.dwpsn	file "../UnZip.c",line 391,column 58,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] |391| 
        B         $C$L39,UNC            ; [CPU_] |391| 
        ; branch occurs ; [] |391| 
$C$L37:    
	.dwpsn	file "../UnZip.c",line 388,column 8,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |388| 
        MOV       AH,PL                 ; [CPU_] |388| 
        CMP       AH,AR6                ; [CPU_] |388| 
        B         $C$L36,GT             ; [CPU_] |388| 
        ; branchcc occurs ; [] |388| 
$C$L38:    
	.dwpsn	file "../UnZip.c",line 393,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | return -1;  // Î´ÕÒµ½                                                  
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |393| 
$C$L39:    
	.dwpsn	file "../UnZip.c",line 394,column 1,is_stmt,isa 0
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$109, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$109, DW_AT_TI_end_line(0x18a)
	.dwattr $C$DW$109, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$109

	.sect	".text"
	.clink
	.global	_FindCodeByCLx

$C$DW$121	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$121, DW_AT_name("FindCodeByCLx")
	.dwattr $C$DW$121, DW_AT_low_pc(_FindCodeByCLx)
	.dwattr $C$DW$121, DW_AT_high_pc(0x00)
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_FindCodeByCLx")
	.dwattr $C$DW$121, DW_AT_external
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$121, DW_AT_TI_begin_line(0x18d)
	.dwattr $C$DW$121, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$121, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "../UnZip.c",line 398,column 1,is_stmt,address _FindCodeByCLx,isa 0

	.dwfde $C$DW$CIE, _FindCodeByCLx
$C$DW$122	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$122, DW_AT_name("str2")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_str2")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg12]

$C$DW$123	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$123, DW_AT_name("pccl")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg14]

$C$DW$124	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$124, DW_AT_name("sqxIndex")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 397 | int FindCodeByCLx(const unsigned char *str2,const ZIP_Huffman *pccl,int
;     |  *sqxIndex)                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FindCodeByCLx                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  6 SOE     *
;***************************************************************

_FindCodeByCLx:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR1   assigned to _pccl
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("pccl")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _sqxIndex
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("sqxIndex")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _currentHuffbitno
$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("currentHuffbitno")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_currentHuffbitno")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg8]

;* AL    assigned to _CCL_index
$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("CCL_index")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_CCL_index")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg0]

$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("kcode")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_kcode")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_breg20 -1]

$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("i")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_breg20 -2]

        MOV32     R0H,XAR4              ; [CPU_] |398| 
        MOVL      XAR1,XAR5             ; [CPU_] |398| 
        MOVL      XAR3,*-SP[12]         ; [CPU_] |398| 
	.dwpsn	file "../UnZip.c",line 399,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 399 | volatile int i=0;                                                      
; 400 | int currentHuffbitno,CCL_index ;                                       
; 401 | U16 kcode;                                                             
; 402 | //const unsigned char *str4;                                           
; 403 | //volatile int cc = *str2;                                             
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |399| 
	.dwpsn	file "../UnZip.c",line 406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | if(pccl->maxHufBitdeep > 13) {  ESTOP0;  return -1;}    // > 10bits Ôò
;     | Ê§°Ü;    // ³ö´í                                                       
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[0]          ; [CPU_] |406| 
        CMPB      AL,#13                ; [CPU_] |406| 
        B         $C$L40,LOS            ; [CPU_] |406| 
        ; branchcc occurs ; [] |406| 
	.dwpsn	file "../UnZip.c",line 406,column 34,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 406,column 43,is_stmt,isa 0
        MOV       AL,#-1                ; [CPU_] |406| 
        B         $C$L44,UNC            ; [CPU_] |406| 
        ; branch occurs ; [] |406| 
$C$L40:    
	.dwpsn	file "../UnZip.c",line 407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | currentHuffbitno = pccl->pHuffman[0].hucode.bit.wide;   // ´Ó×îÐ¡Âë ³¤¿
;     | ªÊ¼                                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,*+XAR1[2]        ; [CPU_] |407| 
        AND       AL,*+XAR4[0],#0xf000  ; [CPU_] |407| 
        LSR       AL,12                 ; [CPU_] |407| 
        MOVZ      AR2,AL                ; [CPU_] |407| 
	.dwpsn	file "../UnZip.c",line 408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 408 | for(;currentHuffbitno <= pccl->maxHufBitdeep; currentHuffbitno++ ) // ´
;     | Ó×îµÍÎ» ÕÒµ½ ×î¸ßÎ»µÄ ±àÂë                                             
; 410 |         //ESTOP0;                                                      
; 411 |         i += GetZipBitValue(&str2[i],currentHuffbitno,&kcode);  // È¡ c
;     | urrentHuffbitno Î» µÄ code                                             
; 412 |         CCL_index = FindTreeCode(pccl,currentHuffbitno,pccl->maxHuf_cnt
;     | ,kcode);//ÔÚ CCL ÖÐÕÒ kcode µÄ Huffman index                           
; 413 |         //ESTOP0;                                                      
; 414 |         if(CCL_index != -1)     // ÕÒµ½ ¶ÔÓ¦µÄÐòºÅ                     
; 416 |                 *sqxIndex = CCL_index;                                 
; 417 |                 return i;                                              
; 418 |         }else{  // Î´ÕÒµ½                                              
;----------------------------------------------------------------------
        B         $C$L42,UNC            ; [CPU_] |408| 
        ; branch occurs ; [] |408| 
$C$L41:    
	.dwpsn	file "../UnZip.c",line 419,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | resumZipbit();  // »¹Ô­                                                
;----------------------------------------------------------------------
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_resumZipbit")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_resumZipbit         ; [CPU_] |419| 
        ; call occurs [#_resumZipbit] ; [] |419| 
	.dwpsn	file "../UnZip.c",line 408,column 48,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |408| 
$C$L42:    
	.dwpsn	file "../UnZip.c",line 408,column 7,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] 
        CMP       AL,*+XAR1[0]          ; [CPU_] |408| 
        B         $C$L43,LOS            ; [CPU_] |408| 
        ; branchcc occurs ; [] |408| 
	.dwpsn	file "../UnZip.c",line 423,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 423 | return -1;      // Ê§°Ü                                                
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |423| 
        B         $C$L44,UNC            ; [CPU_] |423| 
        ; branch occurs ; [] |423| 
$C$L43:    
	.dwpsn	file "../UnZip.c",line 411,column 3,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |411| 
        MOV32     ACC,R0H               ; [CPU_] |411| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,*-SP[2]           ; [CPU_] |411| 
        SUBB      XAR5,#1               ; [CPU_U] |411| 
        MOVL      XAR4,ACC              ; [CPU_] |411| 
        MOVZ      AR5,AR5               ; [CPU_] |411| 
        MOV       AL,AR2                ; [CPU_] |411| 
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |411| 
        ; call occurs [#_GetZipBitValue] ; [] |411| 
        ADD       *-SP[2],AL            ; [CPU_] |411| 
	.dwpsn	file "../UnZip.c",line 412,column 3,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] |412| 
        MOVL      XAR4,XAR1             ; [CPU_] |412| 
        MOVZ      AR5,*-SP[1]           ; [CPU_] |412| 
        MOV       AH,*+XAR1[1]          ; [CPU_] |412| 
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_name("_FindTreeCode")
	.dwattr $C$DW$133, DW_AT_TI_call

        LCR       #_FindTreeCode        ; [CPU_] |412| 
        ; call occurs [#_FindTreeCode] ; [] |412| 
        CMP       AL,#-1                ; [CPU_] |412| 
        B         $C$L41,EQ             ; [CPU_] |412| 
        ; branchcc occurs ; [] |412| 
	.dwpsn	file "../UnZip.c",line 416,column 4,is_stmt,isa 0
        MOV       *+XAR3[0],AL          ; [CPU_] |416| 
	.dwpsn	file "../UnZip.c",line 417,column 4,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |417| 
$C$L44:    
	.dwpsn	file "../UnZip.c",line 424,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
        SPM       #0                    ; [CPU_] 
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$121, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$121, DW_AT_TI_end_line(0x1a8)
	.dwattr $C$DW$121, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$121

	.sect	".text"
	.clink
	.global	_FindCodeByCCLandFilltoSQx

$C$DW$135	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$135, DW_AT_name("FindCodeByCCLandFilltoSQx")
	.dwattr $C$DW$135, DW_AT_low_pc(_FindCodeByCCLandFilltoSQx)
	.dwattr $C$DW$135, DW_AT_high_pc(0x00)
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_FindCodeByCCLandFilltoSQx")
	.dwattr $C$DW$135, DW_AT_external
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$135, DW_AT_TI_begin_line(0x1ac)
	.dwattr $C$DW$135, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$135, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "../UnZip.c",line 429,column 1,is_stmt,address _FindCodeByCCLandFilltoSQx,isa 0

	.dwfde $C$DW$CIE, _FindCodeByCCLandFilltoSQx
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("str3")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_str3")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg12]

$C$DW$137	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$137, DW_AT_name("pccl")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg14]

$C$DW$138	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$138, DW_AT_name("sqx")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -16]

$C$DW$139	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$139, DW_AT_name("sqxIndex")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_breg20 -18]

;----------------------------------------------------------------------
; 428 | int FindCodeByCCLandFilltoSQx(const unsigned char *str3,const ZIP_Huffm
;     | an *pccl,U16 *sqx,int *sqxIndex)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FindCodeByCCLandFilltoSQx    FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  1 Auto,  6 SOE     *
;***************************************************************

_FindCodeByCCLandFilltoSQx:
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
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* AR2   assigned to _pccl
$C$DW$140	.dwtag  DW_TAG_variable
	.dwattr $C$DW$140, DW_AT_name("pccl")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _sqxIndex
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("sqxIndex")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _i
$C$DW$142	.dwtag  DW_TAG_variable
	.dwattr $C$DW$142, DW_AT_name("i")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _nRet
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("nRet")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg0]

$C$DW$144	.dwtag  DW_TAG_variable
	.dwattr $C$DW$144, DW_AT_name("CCL_index")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_CCL_index")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_breg20 -5]

;----------------------------------------------------------------------
; 430 | int i=0,nRet=0;                                                        
; 431 | int CCL_index ;                                                        
;----------------------------------------------------------------------
        MOV32     R1H,XAR4              ; [CPU_] |429| 
        MOVL      XAR2,XAR5             ; [CPU_] |429| 
        MOV32     R2H,*-SP[16]          ; [CPU_] |429| 
        MOVL      XAR3,*-SP[18]         ; [CPU_] |429| 
	.dwpsn	file "../UnZip.c",line 433,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 433 | nRet = FindCodeByCLx(&str3[0],pccl,&CCL_index);//´Ó strx ´®ÖÐ Í¨¹ýpccl
;     | ÕÒÒ»¸ö¶ÔÓ¦Âë code µÄÐòºÅ                                               
; 434 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |433| 
        SUBB      XAR4,#5               ; [CPU_U] |433| 
        MOVU      ACC,AR4               ; [CPU_] |433| 
        MOVL      *-SP[2],ACC           ; [CPU_] |433| 
        MOV32     XAR4,R1H              ; [CPU_] |433| 
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_FindCodeByCLx")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_FindCodeByCLx       ; [CPU_] |433| 
        ; call occurs [#_FindCodeByCLx] ; [] |433| 
        CMP       AL,#-1                ; [CPU_] |433| 
        B         $C$L45,NEQ            ; [CPU_] |433| 
        ; branchcc occurs ; [] |433| 
	.dwpsn	file "../UnZip.c",line 435,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 435 | if(nRet == -1)  return -1;      // ·µ»Ø Ê§°Ü                           
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |435| 
        B         $C$L46,UNC            ; [CPU_] |435| 
        ; branch occurs ; [] |435| 
$C$L45:    
	.dwpsn	file "../UnZip.c",line 436,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 436 | i = nRet;                                                              
; 437 | // Ìî³ä Êý¾Ý                                                           
; 438 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |436| 
	.dwpsn	file "../UnZip.c",line 439,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 439 | i += FillSQxbySQ_kcode(&str3[i],&pccl->pHuffman[CCL_index],&sqx[*sqxInd
;     | ex],sqxIndex); // ¸ù¾Ý CCL ÐòºÅ Ìî³ä SQx                               
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV32     ACC,R2H               ; [CPU_] |439| 
        ADD       ACC,*+XAR3[0]         ; [CPU_] |439| 
        MOVL      *-SP[2],ACC           ; [CPU_] |439| 
        MOVL      *-SP[4],XAR3          ; [CPU_] |439| 
        MOV32     ACC,R1H               ; [CPU_] |439| 
        ADD       ACC,AR1               ; [CPU_] |439| 
        MOVL      XAR4,ACC              ; [CPU_] |439| 
        MOV       ACC,*-SP[5] << 1      ; [CPU_] |439| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |439| 
        MOVL      XAR5,ACC              ; [CPU_] |439| 
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_FillSQxbySQ_kcode")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_FillSQxbySQ_kcode   ; [CPU_] |439| 
        ; call occurs [#_FillSQxbySQ_kcode] ; [] |439| 
        ADD       AR1,AL                ; [CPU_] |439| 
	.dwpsn	file "../UnZip.c",line 441,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 441 | return i;       // ·µ»Ø ÒÑÓÃ bits Öµ                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |441| 
$C$L46:    
	.dwpsn	file "../UnZip.c",line 442,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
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
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$135, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$135, DW_AT_TI_end_line(0x1ba)
	.dwattr $C$DW$135, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$135

	.sect	".text"
	.clink
	.global	_ZipSQx_Generate

$C$DW$148	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$148, DW_AT_name("ZipSQx_Generate")
	.dwattr $C$DW$148, DW_AT_low_pc(_ZipSQx_Generate)
	.dwattr $C$DW$148, DW_AT_high_pc(0x00)
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_ZipSQx_Generate")
	.dwattr $C$DW$148, DW_AT_external
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$148, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$148, DW_AT_TI_begin_line(0x1bc)
	.dwattr $C$DW$148, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$148, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "../UnZip.c",line 445,column 1,is_stmt,address _ZipSQx_Generate,isa 0

	.dwfde $C$DW$CIE, _ZipSQx_Generate
$C$DW$149	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$149, DW_AT_name("strx")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg12]

$C$DW$150	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$150, DW_AT_name("pccl")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_reg14]

$C$DW$151	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$151, DW_AT_name("DistLen")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_DistLen")
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg0]

$C$DW$152	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$152, DW_AT_name("sqx")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_sqx")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_breg20 -16]

;----------------------------------------------------------------------
; 444 | int ZipSQx_Generate(const unsigned char *strx, const ZIP_Huffman *pccl,
;     | U16 DistLen, U16 *sqx) // ccl ´® SQ                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ZipSQx_Generate              FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  2 Auto,  6 SOE     *
;***************************************************************

_ZipSQx_Generate:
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
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* AR3   assigned to _strx
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("strx")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _pccl
$C$DW$154	.dwtag  DW_TAG_variable
	.dwattr $C$DW$154, DW_AT_name("pccl")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_pccl")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _DistLen
$C$DW$155	.dwtag  DW_TAG_variable
	.dwattr $C$DW$155, DW_AT_name("DistLen")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_DistLen")
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg6]

$C$DW$156	.dwtag  DW_TAG_variable
	.dwattr $C$DW$156, DW_AT_name("sqxIndex")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_sqxIndex")
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$156, DW_AT_location[DW_OP_breg20 -5]

;* AL    assigned to _sumBitx
$C$DW$157	.dwtag  DW_TAG_variable
	.dwattr $C$DW$157, DW_AT_name("sumBitx")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_sumBitx")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg0]

$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("i")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_breg20 -6]

        MOVZ      AR1,AL                ; [CPU_] |445| 
        MOVL      XAR2,XAR5             ; [CPU_] |445| 
        MOVL      XAR3,XAR4             ; [CPU_] |445| 
        MOV32     R3H,*-SP[16]          ; [CPU_] |445| 
	.dwpsn	file "../UnZip.c",line 446,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 446 | volatile int i = 0;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[6],#0            ; [CPU_] |446| 
	.dwpsn	file "../UnZip.c",line 447,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | int sqxIndex=0,sumBitx=0;                                              
; 449 | //------ È¡Öµ µ½ SQ1_CL1 ÖÐ----------                                  
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |447| 
	.dwpsn	file "../UnZip.c",line 450,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | sqxIndex = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |450| 
	.dwpsn	file "../UnZip.c",line 451,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 451 | if(pccl->pHuffman[0].hucode.bit.wide < 1) { ESTOP0; return ZIPENCODE_ER
;     | R;} // Ð¡ÓÚ 1 Î» ³ö´í                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,*+XAR2[2]        ; [CPU_] |451| 
        AND       AL,*+XAR4[0],#0xf000  ; [CPU_] |451| 
        B         $C$L47,NEQ            ; [CPU_] |451| 
        ; branchcc occurs ; [] |451| 
	.dwpsn	file "../UnZip.c",line 451,column 46,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | do{                                                                    
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "../UnZip.c",line 451,column 54,is_stmt,isa 0
        MOVB      AL,#208               ; [CPU_] |451| 
        B         $C$L50,UNC            ; [CPU_] |451| 
        ; branch occurs ; [] |451| 
$C$L47:    
	.dwpsn	file "../UnZip.c",line 453,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 453 | sumBitx = FindCodeByCCLandFilltoSQx(&strx[i],pccl,sqx,&sqxIndex); //Ê¹Ó
;     | ÃÓÎ³Ì¡£ ·µ»ØÒÑÓÃµôµÄbits Êý¡£´Ó strx ´®ÖÐ Í¨¹ý CCL ÕÒÒ»¸ö¶ÔÓ¦Âë code ²¢
;     | ½âÂë Ìî³äµ½ SQxÖÐ,                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |453| 
        MOV32     *-SP[2],R3H           ; [CPU_] |453| 
        SUBB      XAR4,#5               ; [CPU_U] |453| 
        MOVZ      AR6,AR4               ; [CPU_] |453| 
        MOVL      ACC,XAR3              ; [CPU_] |453| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR5,XAR2             ; [CPU_] |453| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |453| 
        ADD       ACC,*-SP[6]           ; [CPU_] |453| 
        MOVL      XAR4,ACC              ; [CPU_] |453| 
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_FindCodeByCCLandFilltoSQx")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_FindCodeByCCLandFilltoSQx ; [CPU_] |453| 
        ; call occurs [#_FindCodeByCCLandFilltoSQx] ; [] |453| 
        CMP       AL,#-1                ; [CPU_] |453| 
        B         $C$L48,NEQ            ; [CPU_] |453| 
        ; branchcc occurs ; [] |453| 
	.dwpsn	file "../UnZip.c",line 454,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | if(sumBitx == -1)  { ESTOP0; return -1; } //ZIPENCODE_ERR; ÔÚ CCL Î´µ½¶
;     | ÔÓ¦µÄÂë£¬·µ»Ø ³ö´í                                                     
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "../UnZip.c",line 454,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
; 455 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |454| 
        B         $C$L50,UNC            ; [CPU_] |454| 
        ; branch occurs ; [] |454| 
$C$L48:    
	.dwpsn	file "../UnZip.c",line 456,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 456 | i += sumBitx;                                                          
;----------------------------------------------------------------------
        ADD       *-SP[6],AL            ; [CPU_] |456| 
	.dwpsn	file "../UnZip.c",line 457,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 457 | }while(sqxIndex < DistLen);                                            
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMP       AL,*-SP[5]            ; [CPU_] |457| 
        B         $C$L47,HI             ; [CPU_] |457| 
        ; branchcc occurs ; [] |457| 
	.dwpsn	file "../UnZip.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | if(sqxIndex != DistLen) { ESTOP0; return -1;} // ZIPENCODE_ERR;³¤¶È²»µÈ
;     |  Ôò³ö´í                                                                
;----------------------------------------------------------------------
        MOVZ      AR6,*-SP[5]           ; [CPU_] |458| 
        MOVU      ACC,AR1               ; [CPU_] |458| 
        CMPL      ACC,XAR6              ; [CPU_] |458| 
        B         $C$L49,EQ             ; [CPU_] |458| 
        ; branchcc occurs ; [] |458| 
	.dwpsn	file "../UnZip.c",line 458,column 28,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 458,column 36,is_stmt,isa 0
        MOV       AL,#-1                ; [CPU_] |458| 
        B         $C$L50,UNC            ; [CPU_] |458| 
        ; branch occurs ; [] |458| 
$C$L49:    
	.dwpsn	file "../UnZip.c",line 459,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 459 | return i; // ·µ»ØËù×Ö·û bitÊý                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |459| 
$C$L50:    
	.dwpsn	file "../UnZip.c",line 460,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
        SPM       #0                    ; [CPU_] 
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$148, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$148, DW_AT_TI_end_line(0x1cc)
	.dwattr $C$DW$148, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$148

	.sect	".text"
	.clink
	.global	_UncodeZipDistVal

$C$DW$161	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$161, DW_AT_name("UncodeZipDistVal")
	.dwattr $C$DW$161, DW_AT_low_pc(_UncodeZipDistVal)
	.dwattr $C$DW$161, DW_AT_high_pc(0x00)
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_UncodeZipDistVal")
	.dwattr $C$DW$161, DW_AT_external
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$161, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$161, DW_AT_TI_begin_line(0x1eb)
	.dwattr $C$DW$161, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$161, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "../UnZip.c",line 492,column 1,is_stmt,address _UncodeZipDistVal,isa 0

	.dwfde $C$DW$CIE, _UncodeZipDistVal
$C$DW$162	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$162, DW_AT_name("strx")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg12]

$C$DW$163	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$163, DW_AT_name("index")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg0]

$C$DW$164	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$164, DW_AT_name("value")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 491 | int UncodeZipDistVal(const unsigned char *strx,U16 index, U16 *value ) 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipDistVal             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  2 SOE     *
;***************************************************************

_UncodeZipDistVal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR0   assigned to _index
$C$DW$165	.dwtag  DW_TAG_variable
	.dwattr $C$DW$165, DW_AT_name("index")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg4]

;* AR1   assigned to _value
$C$DW$166	.dwtag  DW_TAG_variable
	.dwattr $C$DW$166, DW_AT_name("value")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _bitcnt
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("bitcnt")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_bitcnt")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _i
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("i")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg16]

;* AR0   assigned to _val1
$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("val1")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_val1")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg4]

$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("val2")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_val2")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_breg20 -1]

        MOVZ      AR0,AL                ; [CPU_] |492| 
        MOVL      XAR1,XAR5             ; [CPU_] |492| 
	.dwpsn	file "../UnZip.c",line 493,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 493 | int bitcnt,i=0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |493| 
	.dwpsn	file "../UnZip.c",line 494,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 494 | U16 val1,val2=0;                                                       
; 496 | //index = pclx->code_val; // È¡ ¼¯ÍÅ Âë                                
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |494| 
	.dwpsn	file "../UnZip.c",line 497,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 497 | if(index > 24)  { ESTOP0;       index = 24; }// È¡ ¼¯ÍÅ Âë             
;----------------------------------------------------------------------
        MOV       AH,AR0                ; [CPU_] 
        CMPB      AH,#24                ; [CPU_] |497| 
        B         $C$L51,LOS            ; [CPU_] |497| 
        ; branchcc occurs ; [] |497| 
	.dwpsn	file "../UnZip.c",line 497,column 20,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 497,column 29,is_stmt,isa 0
        MOVB      XAR0,#24              ; [CPU_] |497| 
$C$L51:    
	.dwpsn	file "../UnZip.c",line 498,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | bitcnt  = DistBitList[index];                                          
;----------------------------------------------------------------------
        MOVL      XAR5,#_DistBitList    ; [CPU_U] |498| 
        MOV       AL,*+XAR5[AR0]        ; [CPU_] |498| 
	.dwpsn	file "../UnZip.c",line 499,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 499 | val1    = DistValList[index];                                          
; 501 | //----- ÔÙÈ¡ bitcnt Î» ºóÏà¼Ó -------------                            
;----------------------------------------------------------------------
        MOVL      XAR5,#_DistValList    ; [CPU_U] |499| 
        MOVZ      AR0,*+XAR5[AR0]       ; [CPU_] |499| 
	.dwpsn	file "../UnZip.c",line 502,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | if(bitcnt != 0){                                                       
;----------------------------------------------------------------------
        B         $C$L52,EQ             ; [CPU_] |502| 
        ; branchcc occurs ; [] |502| 
	.dwpsn	file "../UnZip.c",line 503,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | i = GetZipBitValue(&strx[0],bitcnt,&val2); // È¡ bitcnt Î»             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |503| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR5,#1               ; [CPU_U] |503| 
        MOVZ      AR5,AR5               ; [CPU_] |503| 
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |503| 
        ; call occurs [#_GetZipBitValue] ; [] |503| 
        MOVZ      AR6,AL                ; [CPU_] |503| 
$C$L52:    
	.dwpsn	file "../UnZip.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | *value = val1 + val2;                                                  
;----------------------------------------------------------------------
        MOV       AH,*-SP[1]            ; [CPU_] |505| 
        ADD       AH,AR0                ; [CPU_] |505| 
        MOV       *+XAR1[0],AH          ; [CPU_] |505| 
	.dwpsn	file "../UnZip.c",line 506,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |506| 
	.dwpsn	file "../UnZip.c",line 507,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$161, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$161, DW_AT_TI_end_line(0x1fb)
	.dwattr $C$DW$161, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$161

	.sect	".text"
	.clink
	.global	_UncodeZipWideVal

$C$DW$173	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$173, DW_AT_name("UncodeZipWideVal")
	.dwattr $C$DW$173, DW_AT_low_pc(_UncodeZipWideVal)
	.dwattr $C$DW$173, DW_AT_high_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_UncodeZipWideVal")
	.dwattr $C$DW$173, DW_AT_external
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$173, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$173, DW_AT_TI_begin_line(0x1fd)
	.dwattr $C$DW$173, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$173, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "../UnZip.c",line 510,column 1,is_stmt,address _UncodeZipWideVal,isa 0

	.dwfde $C$DW$CIE, _UncodeZipWideVal
$C$DW$174	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$174, DW_AT_name("strx")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg12]

$C$DW$175	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$175, DW_AT_name("code_index")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_code_index")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg0]

$C$DW$176	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$176, DW_AT_name("value")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 509 | int UncodeZipWideVal(const unsigned char *strx,U16 code_index, U16 *val
;     | ue )                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipWideVal             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  2 SOE     *
;***************************************************************

_UncodeZipWideVal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR0   assigned to _code_index
$C$DW$177	.dwtag  DW_TAG_variable
	.dwattr $C$DW$177, DW_AT_name("code_index")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_code_index")
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$177, DW_AT_location[DW_OP_reg4]

;* AR1   assigned to _value
$C$DW$178	.dwtag  DW_TAG_variable
	.dwattr $C$DW$178, DW_AT_name("value")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$178, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _bitcnt
$C$DW$179	.dwtag  DW_TAG_variable
	.dwattr $C$DW$179, DW_AT_name("bitcnt")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_bitcnt")
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$179, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _i
$C$DW$180	.dwtag  DW_TAG_variable
	.dwattr $C$DW$180, DW_AT_name("i")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_reg16]

;* AR0   assigned to _val1
$C$DW$181	.dwtag  DW_TAG_variable
	.dwattr $C$DW$181, DW_AT_name("val1")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_val1")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg4]

$C$DW$182	.dwtag  DW_TAG_variable
	.dwattr $C$DW$182, DW_AT_name("val2")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_val2")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_breg20 -1]

        MOVZ      AR0,AL                ; [CPU_] |510| 
        MOVL      XAR1,XAR5             ; [CPU_] |510| 
	.dwpsn	file "../UnZip.c",line 511,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 511 | int bitcnt,i=0;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |511| 
	.dwpsn	file "../UnZip.c",line 512,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 512 | U16 val1,val2=0;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |512| 
	.dwpsn	file "../UnZip.c",line 514,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | if(code_index > 28)     { ESTOP0; code_index = 28; }                   
;----------------------------------------------------------------------
        MOV       AH,AR0                ; [CPU_] 
        CMPB      AH,#28                ; [CPU_] |514| 
        B         $C$L53,LOS            ; [CPU_] |514| 
        ; branchcc occurs ; [] |514| 
	.dwpsn	file "../UnZip.c",line 514,column 24,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 514,column 32,is_stmt,isa 0
        MOVB      XAR0,#28              ; [CPU_] |514| 
$C$L53:    
	.dwpsn	file "../UnZip.c",line 515,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 515 | bitcnt  = WideBitList[code_index]; // È¡»¹ÐèÒªÈ¡µÄÎ»Êý                 
;----------------------------------------------------------------------
        MOVL      XAR5,#_WideBitList    ; [CPU_U] |515| 
        MOV       AL,*+XAR5[AR0]        ; [CPU_] |515| 
	.dwpsn	file "../UnZip.c",line 516,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | val1    = WideValList[code_index]; // ÆðÊ¼Öµ                           
; 517 | //----- ÔÙÈ¡ bitcnt Î» ºóÏà¼Ó -------------                            
;----------------------------------------------------------------------
        MOVL      XAR5,#_WideValList    ; [CPU_U] |516| 
        MOVZ      AR0,*+XAR5[AR0]       ; [CPU_] |516| 
	.dwpsn	file "../UnZip.c",line 518,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | if(bitcnt != 0){                                                       
;----------------------------------------------------------------------
        B         $C$L54,EQ             ; [CPU_] |518| 
        ; branchcc occurs ; [] |518| 
	.dwpsn	file "../UnZip.c",line 519,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | i = GetZipBitValue(&strx[0],bitcnt,&val2); // È¡ bitcnt Î»             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |519| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR5,#1               ; [CPU_U] |519| 
        MOVZ      AR5,AR5               ; [CPU_] |519| 
$C$DW$183	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$183, DW_AT_low_pc(0x00)
	.dwattr $C$DW$183, DW_AT_name("_GetZipBitValue")
	.dwattr $C$DW$183, DW_AT_TI_call

        LCR       #_GetZipBitValue      ; [CPU_] |519| 
        ; call occurs [#_GetZipBitValue] ; [] |519| 
        MOVZ      AR6,AL                ; [CPU_] |519| 
$C$L54:    
	.dwpsn	file "../UnZip.c",line 521,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 521 | *value = val1 + val2;                                                  
;----------------------------------------------------------------------
        MOV       AH,*-SP[1]            ; [CPU_] |521| 
        ADD       AH,AR0                ; [CPU_] |521| 
        MOV       *+XAR1[0],AH          ; [CPU_] |521| 
	.dwpsn	file "../UnZip.c",line 522,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 522 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |522| 
	.dwpsn	file "../UnZip.c",line 523,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$173, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$173, DW_AT_TI_end_line(0x20b)
	.dwattr $C$DW$173, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$173

	.sect	".text"
	.clink
	.global	_UncodeZipfile_ACode

$C$DW$185	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$185, DW_AT_name("UncodeZipfile_ACode")
	.dwattr $C$DW$185, DW_AT_low_pc(_UncodeZipfile_ACode)
	.dwattr $C$DW$185, DW_AT_high_pc(0x00)
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$185, DW_AT_external
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$185, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$185, DW_AT_TI_begin_line(0x24a)
	.dwattr $C$DW$185, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$185, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 587,column 1,is_stmt,address _UncodeZipfile_ACode,isa 0

	.dwfde $C$DW$CIE, _UncodeZipfile_ACode
$C$DW$186	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$186, DW_AT_name("strx")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$186, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 586 | int UncodeZipfile_ACode(const unsigned char *strx)      // ÎÄ¼þ½âÂë£¬ ¸
;     | ù¾Ý Zip_CL1½âÂëÎÄ¼þµ½ File ÖÐ                                          
; 588 | //      int  Huffbitno;                                                
; 589 | //      int  CCL_index;                                                
; 590 | //      U16 kcode;                                                     
; 591 | //      volatile int i = 0,j;                                          
; 592 | //                                                                     
; 593 | //      //------------------------------------------------------       
; 594 | //      Huffbitno = Zip_CL1.pHuffman[0].hucode.bit.wide;        // ´Ó×î
;     | Ð¡Âë ³¤¿ªÊ¼                                                            
; 595 | //                                                                     
; 596 | //      //---------------------------------------                      
; 597 | //      for(;Huffbitno <= Zip_CL1.maxHufBitdeep; Huffbitno++ ) // ´Ó×îµ
;     | ÍÎ» ÕÒµ½ ×î¸ßÎ»µÄ ±àÂë                                                 
; 598 | //      {                                                              
; 599 | //              //ESTOP0;                                              
; 600 | //              i += GetZipBitValue(&strx[i],Huffbitno,&kcode);
;     |  // È¡ Huffbitno Î» µÄ code                                            
; 601 | //              CCL_index = FindTreeCode(&Zip_CL1,Huffbitno,Zip_CL1.max
;     | Huf_cnt,kcode);//ÔÚ CCL ÖÐÕÒ kcode µÄ Huffman index                    
; 602 | //              if(CCL_index != -1)     // ÕÒµ½ ¶ÔÓ¦µÄÐòºÅ             
; 603 | //              {                                                      
; 604 | //                      j = FillFilebyCL1code(&strx[i],&Zip_CL1.pHuffma
;     | n[CCL_index]);                                                         
; 605 | //                      if(j < 0 ){ ESTOP0;  return j;   }// ³ö´í »ò½áÊ
;     | ø                                                                      
; 606 | //                      i += j;                                        
; 607 | //                      //ESTOP0;                                      
; 608 | //                      return i;                                      
; 609 | //              }else{  // Î´ÕÒµ½                                      
; 610 | //                      resumZipbit();  // »¹Ô­                        
; 611 | //              }                                                      
; 612 | //      }                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipfile_ACode          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_UncodeZipfile_ACode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../UnZip.c",line 613,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 613 | return -2;      // Î´ÕÒµ½¶ÔÓ¦Âë                                        
;----------------------------------------------------------------------
        MOV       AL,#-2                ; [CPU_] |613| 
	.dwpsn	file "../UnZip.c",line 614,column 1,is_stmt,isa 0
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$185, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$185, DW_AT_TI_end_line(0x266)
	.dwattr $C$DW$185, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$185

	.sect	".text"
	.clink
	.global	_UncodeZipfile_Frame_A

$C$DW$188	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$188, DW_AT_name("UncodeZipfile_Frame_A")
	.dwattr $C$DW$188, DW_AT_low_pc(_UncodeZipfile_Frame_A)
	.dwattr $C$DW$188, DW_AT_high_pc(0x00)
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_UncodeZipfile_Frame_A")
	.dwattr $C$DW$188, DW_AT_external
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$188, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$188, DW_AT_TI_begin_line(0x26d)
	.dwattr $C$DW$188, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$188, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../UnZip.c",line 622,column 1,is_stmt,address _UncodeZipfile_Frame_A,isa 0

	.dwfde $C$DW$CIE, _UncodeZipfile_Frame_A
$C$DW$189	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$189, DW_AT_name("str_buf")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_str_buf")
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$189, DW_AT_location[DW_OP_reg12]

$C$DW$190	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$190, DW_AT_name("strlenx")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_strlenx")
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$190, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 621 | int UncodeZipfile_Frame_A(unsigned char *str_buf,U16 strlenx)   //  ÎÄ¼
;     | þ½âÂë£¬ ¸ù¾Ý Zip_CL1½âÂëÎÄ¼þµ½ File ÖÐ                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipfile_Frame_A        FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  6 SOE     *
;***************************************************************

_UncodeZipfile_Frame_A:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR1   assigned to _str_buf
$C$DW$191	.dwtag  DW_TAG_variable
	.dwattr $C$DW$191, DW_AT_name("str_buf")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_str_buf")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg6]

$C$DW$192	.dwtag  DW_TAG_variable
	.dwattr $C$DW$192, DW_AT_name("strlenx")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_strlenx")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_breg20 -1]

;* AR2   assigned to _j
$C$DW$193	.dwtag  DW_TAG_variable
	.dwattr $C$DW$193, DW_AT_name("j")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _k
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("k")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_k")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg10]

$C$DW$195	.dwtag  DW_TAG_variable
	.dwattr $C$DW$195, DW_AT_name("no")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_breg20 -2]

$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("loopcnt")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_loopcnt")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_breg20 -3]

;* AR1   assigned to _strx
$C$DW$197	.dwtag  DW_TAG_variable
	.dwattr $C$DW$197, DW_AT_name("strx")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg6]

        MOVL      XAR1,XAR4             ; [CPU_] |622| 
        MOV       *-SP[1],AL            ; [CPU_] |622| 
	.dwpsn	file "../UnZip.c",line 623,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 623 | int i=0,j=0,k=0;                                                       
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |623| 
	.dwpsn	file "../UnZip.c",line 624,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | int no = 1;                                                            
; 625 | int loopcnt;                                                           
; 626 | unsigned char *strx;                                                   
; 628 | //--------- ¼ì²â½âÂëÊÇ·ñÍê³É -----------------                         
;----------------------------------------------------------------------
        MOV       *-SP[2],#1            ; [CPU_] |624| 
	.dwpsn	file "../UnZip.c",line 629,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | if(!bZipFileReceive)    return SUCCEED; // ½âÂëÍê³É ÔòÖ±½ÓÍË³ö         
;----------------------------------------------------------------------
        MOVW      DP,#_bZipFileReceive  ; [CPU_U] 
        MOV       AL,@_bZipFileReceive  ; [CPU_] |629| 
        B         $C$L55,NEQ            ; [CPU_] |629| 
        ; branchcc occurs ; [] |629| 
	.dwpsn	file "../UnZip.c",line 629,column 23,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |629| 
        B         $C$L76,UNC            ; [CPU_] |629| 
        ; branch occurs ; [] |629| 
$C$L55:    
	.dwpsn	file "../UnZip.c",line 630,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | if(lastCodecnt > 2)  { ESTOP0; lastCodecnt = 2; } // ×î¶àÊ£ 2 ¸ö       
;----------------------------------------------------------------------
        MOV       AL,@_lastCodecnt      ; [CPU_] |630| 
        CMPB      AL,#2                 ; [CPU_] |630| 
        B         $C$L56,LEQ            ; [CPU_] |630| 
        ; branchcc occurs ; [] |630| 
	.dwpsn	file "../UnZip.c",line 630,column 25,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 630,column 33,is_stmt,isa 0
        MOVB      @_lastCodecnt,#2,UNC  ; [CPU_] |630| 
$C$L56:    
	.dwpsn	file "../UnZip.c",line 631,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | strx = str_buf-lastCodecnt;     // ÐÞ¸ÄÖ¸Õë,´ÓÇ°¶Ë²åÈëÉÏ´Î½âÂëÊ£ÏÂµÄ Êý
;     | ¾Ý                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |631| 
        SETC      SXM                   ; [CPU_] 
        SUB       ACC,@_lastCodecnt     ; [CPU_] |631| 
        MOVL      XAR1,ACC              ; [CPU_] |631| 
	.dwpsn	file "../UnZip.c",line 632,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | if(lastCodecnt > 0) strx[0] = lastChar2Bytes[0];                       
;----------------------------------------------------------------------
        MOV       AL,@_lastCodecnt      ; [CPU_] |632| 
        B         $C$L57,LEQ            ; [CPU_] |632| 
        ; branchcc occurs ; [] |632| 
	.dwpsn	file "../UnZip.c",line 632,column 22,is_stmt,isa 0
        MOV       AL,@_lastChar2Bytes   ; [CPU_] |632| 
        MOV       *+XAR1[0],AL          ; [CPU_] |632| 
$C$L57:    
	.dwpsn	file "../UnZip.c",line 633,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 633 | if(lastCodecnt > 1) strx[1] = lastChar2Bytes[1];                       
;----------------------------------------------------------------------
        MOV       AL,@_lastCodecnt      ; [CPU_] |633| 
        CMPB      AL,#2                 ; [CPU_] |633| 
        B         $C$L58,LT             ; [CPU_] |633| 
        ; branchcc occurs ; [] |633| 
	.dwpsn	file "../UnZip.c",line 633,column 22,is_stmt,isa 0
        MOV       AL,@_lastChar2Bytes+1 ; [CPU_] |633| 
        MOV       *+XAR1[1],AL          ; [CPU_] |633| 
$C$L58:    
	.dwpsn	file "../UnZip.c",line 634,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | strlenx += lastCodecnt; // Ôö¼Ó³¤¶È                                    
; 636 | //-------- Éè¶¨ ±£´æº¯Êý -----------------                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        ADD       AL,@_lastCodecnt      ; [CPU_] |634| 
        MOV       *-SP[1],AL            ; [CPU_] |634| 
	.dwpsn	file "../UnZip.c",line 637,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | if(IsSaveFileChar_Q())  {                                              
; 638 |         Savefilechar = SaveFileChar_Q;          // È·¶¨±£´æ º¯Êý       
; 639 |         CopyFileString = CopyFileString_Q;                             
; 641 | else                                    {                              
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_name("_IsSaveFileChar_Q")
	.dwattr $C$DW$198, DW_AT_TI_call

        LCR       #_IsSaveFileChar_Q    ; [CPU_] |637| 
        ; call occurs [#_IsSaveFileChar_Q] ; [] |637| 
        CMPB      AL,#0                 ; [CPU_] |637| 
        B         $C$L59,NEQ            ; [CPU_] |637| 
        ; branchcc occurs ; [] |637| 
	.dwpsn	file "../UnZip.c",line 642,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 642 | Savefilechar = SaveFileChar_Page;                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#_SaveFileChar_Page ; [CPU_U] |642| 
        MOVW      DP,#_Savefilechar     ; [CPU_U] 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |642| 
	.dwpsn	file "../UnZip.c",line 643,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | CopyFileString = CopyFileString_Page;                                  
; 645 | //---------- for debug ------------                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_CopyFileString_Page ; [CPU_U] |643| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |643| 
        B         $C$L60,UNC            ; [CPU_] |643| 
        ; branch occurs ; [] |643| 
$C$L59:    
	.dwpsn	file "../UnZip.c",line 638,column 3,is_stmt,isa 0
        MOVL      XAR4,#_SaveFileChar_Q ; [CPU_U] |638| 
        MOVW      DP,#_Savefilechar     ; [CPU_U] 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |638| 
	.dwpsn	file "../UnZip.c",line 639,column 3,is_stmt,isa 0
        MOVL      XAR4,#_CopyFileString_Q ; [CPU_U] |639| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |639| 
$C$L60:    
	.dwpsn	file "../UnZip.c",line 646,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | Savefilechar = SaveFileByByte;                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#_SaveFileByByte ; [CPU_U] |646| 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |646| 
	.dwpsn	file "../UnZip.c",line 647,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | CopyFileString = CopyFileString_ByByte;                                
; 648 | //---------- ½âÂë ----------------------                               
;----------------------------------------------------------------------
        MOVL      XAR4,#_CopyFileString_ByByte ; [CPU_U] |647| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |647| 
	.dwpsn	file "../UnZip.c",line 649,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 649 | FillFileBytesCnt = 0; // ±¾´Î ½âÂë ×Ö·û¸öÊýÏÈÇå 0                      
;----------------------------------------------------------------------
        MOV       @_FillFileBytesCnt,#0 ; [CPU_] |649| 
	.dwpsn	file "../UnZip.c",line 650,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 650 | loopcnt = strlenx /20;                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        MOVB      AH,#20                ; [CPU_] |650| 
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("U$$DIV")
	.dwattr $C$DW$199, DW_AT_TI_call

        FFC       XAR7,#U$$DIV          ; [CPU_] |650| 
        ; call occurs [#U$$DIV] ; [] |650| 
        MOV       *-SP[3],AL            ; [CPU_] |650| 
	.dwpsn	file "../UnZip.c",line 651,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 651 | UnZipbEOF = 0;                                                         
;----------------------------------------------------------------------
        MOV       @_UnZipbEOF,#0        ; [CPU_] |651| 
	.dwpsn	file "../UnZip.c",line 652,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 652 | for(k=0;k<loopcnt;k++)                                                 
; 654 |         //-----20 ´Î -------------------------                         
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |652| 
        CMP       AL,AR3                ; [CPU_] |652| 
        B         $C$L66,LEQ            ; [CPU_] |652| 
        ; branchcc occurs ; [] |652| 
$C$L61:    
	.dwpsn	file "../UnZip.c",line 655,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 656 | if(no < 0 || UnZipbEOF ) break;         //1 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |655| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |655| 
        CMPB      AL,#0                 ; [CPU_] |655| 
        MOV       *-SP[2],AL            ; [CPU_] |655| 
        B         $C$L66,LT             ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
        MOVW      DP,#_UnZipbEOF        ; [CPU_U] 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |655| 
        B         $C$L66,NEQ            ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
	.dwpsn	file "../UnZip.c",line 657,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 657 | j += no;                                                               
; 658 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |657| 
	.dwpsn	file "../UnZip.c",line 659,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 660 | if(no < 0 || UnZipbEOF ) break;         //2 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |659| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |659| 
        MOV       *-SP[2],AL            ; [CPU_] |659| 
        CMPB      AL,#0                 ; [CPU_] |659| 
        B         $C$L66,LT             ; [CPU_] |659| 
        ; branchcc occurs ; [] |659| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |659| 
        B         $C$L66,NEQ            ; [CPU_] |659| 
        ; branchcc occurs ; [] |659| 
	.dwpsn	file "../UnZip.c",line 661,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 661 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |661| 
	.dwpsn	file "../UnZip.c",line 662,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 662 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 663 | if(no < 0 || UnZipbEOF ) break;         //3 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |662| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |662| 
        MOV       *-SP[2],AL            ; [CPU_] |662| 
        CMPB      AL,#0                 ; [CPU_] |662| 
        B         $C$L66,LT             ; [CPU_] |662| 
        ; branchcc occurs ; [] |662| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |662| 
        B         $C$L66,NEQ            ; [CPU_] |662| 
        ; branchcc occurs ; [] |662| 
	.dwpsn	file "../UnZip.c",line 664,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 664 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |664| 
	.dwpsn	file "../UnZip.c",line 665,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 666 | if(no < 0 || UnZipbEOF ) break;         //4 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$203, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |665| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |665| 
        MOV       *-SP[2],AL            ; [CPU_] |665| 
        CMPB      AL,#0                 ; [CPU_] |665| 
        B         $C$L66,LT             ; [CPU_] |665| 
        ; branchcc occurs ; [] |665| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |665| 
        B         $C$L66,NEQ            ; [CPU_] |665| 
        ; branchcc occurs ; [] |665| 
	.dwpsn	file "../UnZip.c",line 667,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 667 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |667| 
	.dwpsn	file "../UnZip.c",line 668,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 668 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 669 | if(no < 0 || UnZipbEOF ) break;         //5 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$204	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$204, DW_AT_low_pc(0x00)
	.dwattr $C$DW$204, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$204, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |668| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |668| 
        MOV       *-SP[2],AL            ; [CPU_] |668| 
        CMPB      AL,#0                 ; [CPU_] |668| 
        B         $C$L66,LT             ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |668| 
        B         $C$L66,NEQ            ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
	.dwpsn	file "../UnZip.c",line 670,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 670 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |670| 
	.dwpsn	file "../UnZip.c",line 671,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 671 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 672 | if(no < 0 || UnZipbEOF ) break;         //6 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |671| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |671| 
        MOV       *-SP[2],AL            ; [CPU_] |671| 
        CMPB      AL,#0                 ; [CPU_] |671| 
        B         $C$L66,LT             ; [CPU_] |671| 
        ; branchcc occurs ; [] |671| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |671| 
        B         $C$L66,NEQ            ; [CPU_] |671| 
        ; branchcc occurs ; [] |671| 
	.dwpsn	file "../UnZip.c",line 673,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 673 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |673| 
	.dwpsn	file "../UnZip.c",line 674,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 674 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 675 | if(no < 0 || UnZipbEOF ) break;         //7 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$206, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |674| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |674| 
        MOV       *-SP[2],AL            ; [CPU_] |674| 
        CMPB      AL,#0                 ; [CPU_] |674| 
        B         $C$L66,LT             ; [CPU_] |674| 
        ; branchcc occurs ; [] |674| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |674| 
        B         $C$L66,NEQ            ; [CPU_] |674| 
        ; branchcc occurs ; [] |674| 
	.dwpsn	file "../UnZip.c",line 676,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 676 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |676| 
	.dwpsn	file "../UnZip.c",line 677,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 677 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 678 | if(no < 0 || UnZipbEOF ) break;         //8 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$207	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$207, DW_AT_low_pc(0x00)
	.dwattr $C$DW$207, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$207, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |677| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |677| 
        MOV       *-SP[2],AL            ; [CPU_] |677| 
        CMPB      AL,#0                 ; [CPU_] |677| 
        B         $C$L66,LT             ; [CPU_] |677| 
        ; branchcc occurs ; [] |677| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |677| 
        B         $C$L66,NEQ            ; [CPU_] |677| 
        ; branchcc occurs ; [] |677| 
	.dwpsn	file "../UnZip.c",line 679,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 679 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |679| 
	.dwpsn	file "../UnZip.c",line 680,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 680 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 681 | if(no < 0 || UnZipbEOF ) break;         //9 ½âÂë²»³É¹¦ »òÍê³É          
;----------------------------------------------------------------------
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |680| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |680| 
        MOV       *-SP[2],AL            ; [CPU_] |680| 
        CMPB      AL,#0                 ; [CPU_] |680| 
        B         $C$L66,LT             ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |680| 
        B         $C$L66,NEQ            ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
	.dwpsn	file "../UnZip.c",line 682,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 682 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |682| 
	.dwpsn	file "../UnZip.c",line 683,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 683 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 684 | if(no < 0 || UnZipbEOF ) break;         //10 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |683| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |683| 
        MOV       *-SP[2],AL            ; [CPU_] |683| 
        CMPB      AL,#0                 ; [CPU_] |683| 
        B         $C$L66,LT             ; [CPU_] |683| 
        ; branchcc occurs ; [] |683| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |683| 
        B         $C$L66,NEQ            ; [CPU_] |683| 
        ; branchcc occurs ; [] |683| 
	.dwpsn	file "../UnZip.c",line 685,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 685 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |685| 
	.dwpsn	file "../UnZip.c",line 686,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 686 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 687 | if(no < 0 || UnZipbEOF ) break;         //11 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |686| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |686| 
        MOV       *-SP[2],AL            ; [CPU_] |686| 
        CMPB      AL,#0                 ; [CPU_] |686| 
        B         $C$L66,LT             ; [CPU_] |686| 
        ; branchcc occurs ; [] |686| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |686| 
        B         $C$L66,NEQ            ; [CPU_] |686| 
        ; branchcc occurs ; [] |686| 
	.dwpsn	file "../UnZip.c",line 688,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 688 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |688| 
	.dwpsn	file "../UnZip.c",line 689,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 689 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 690 | if(no < 0 || UnZipbEOF ) break;         //12 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$211, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |689| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |689| 
        MOV       *-SP[2],AL            ; [CPU_] |689| 
        CMPB      AL,#0                 ; [CPU_] |689| 
        B         $C$L66,LT             ; [CPU_] |689| 
        ; branchcc occurs ; [] |689| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |689| 
        B         $C$L66,NEQ            ; [CPU_] |689| 
        ; branchcc occurs ; [] |689| 
	.dwpsn	file "../UnZip.c",line 691,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 691 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |691| 
	.dwpsn	file "../UnZip.c",line 692,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 693 | if(no < 0 || UnZipbEOF ) break;         //13 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |692| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |692| 
        MOV       *-SP[2],AL            ; [CPU_] |692| 
        CMPB      AL,#0                 ; [CPU_] |692| 
        B         $C$L66,LT             ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |692| 
        B         $C$L66,NEQ            ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
	.dwpsn	file "../UnZip.c",line 694,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 694 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |694| 
	.dwpsn	file "../UnZip.c",line 695,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 695 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 696 | if(no < 0 || UnZipbEOF ) break;         //14 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$213, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |695| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |695| 
        MOV       *-SP[2],AL            ; [CPU_] |695| 
        CMPB      AL,#0                 ; [CPU_] |695| 
        B         $C$L66,LT             ; [CPU_] |695| 
        ; branchcc occurs ; [] |695| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |695| 
        B         $C$L66,NEQ            ; [CPU_] |695| 
        ; branchcc occurs ; [] |695| 
	.dwpsn	file "../UnZip.c",line 697,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 697 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |697| 
	.dwpsn	file "../UnZip.c",line 698,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 698 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 699 | if(no < 0 || UnZipbEOF ) break;         //15 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$214	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$214, DW_AT_low_pc(0x00)
	.dwattr $C$DW$214, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$214, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |698| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |698| 
        MOV       *-SP[2],AL            ; [CPU_] |698| 
        CMPB      AL,#0                 ; [CPU_] |698| 
        B         $C$L66,LT             ; [CPU_] |698| 
        ; branchcc occurs ; [] |698| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |698| 
        B         $C$L66,NEQ            ; [CPU_] |698| 
        ; branchcc occurs ; [] |698| 
	.dwpsn	file "../UnZip.c",line 700,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 700 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |700| 
	.dwpsn	file "../UnZip.c",line 701,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 701 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 702 | if(no < 0 || UnZipbEOF ) break;         //16 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |701| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |701| 
        MOV       *-SP[2],AL            ; [CPU_] |701| 
        CMPB      AL,#0                 ; [CPU_] |701| 
        B         $C$L66,LT             ; [CPU_] |701| 
        ; branchcc occurs ; [] |701| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |701| 
        B         $C$L66,NEQ            ; [CPU_] |701| 
        ; branchcc occurs ; [] |701| 
	.dwpsn	file "../UnZip.c",line 703,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 703 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |703| 
	.dwpsn	file "../UnZip.c",line 704,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 704 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 705 | if(no < 0 || UnZipbEOF ) break;         //17 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$216, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |704| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |704| 
        MOV       *-SP[2],AL            ; [CPU_] |704| 
        CMPB      AL,#0                 ; [CPU_] |704| 
        B         $C$L66,LT             ; [CPU_] |704| 
        ; branchcc occurs ; [] |704| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |704| 
        B         $C$L66,NEQ            ; [CPU_] |704| 
        ; branchcc occurs ; [] |704| 
	.dwpsn	file "../UnZip.c",line 706,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 706 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |706| 
	.dwpsn	file "../UnZip.c",line 707,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 707 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 708 | if(no < 0 || UnZipbEOF ) break;         //18 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$217	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$217, DW_AT_low_pc(0x00)
	.dwattr $C$DW$217, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$217, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |707| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |707| 
        MOV       *-SP[2],AL            ; [CPU_] |707| 
        CMPB      AL,#0                 ; [CPU_] |707| 
        B         $C$L66,LT             ; [CPU_] |707| 
        ; branchcc occurs ; [] |707| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |707| 
        B         $C$L66,NEQ            ; [CPU_] |707| 
        ; branchcc occurs ; [] |707| 
	.dwpsn	file "../UnZip.c",line 709,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 709 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |709| 
	.dwpsn	file "../UnZip.c",line 710,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 710 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 711 | if(no < 0 || UnZipbEOF ) break;         //19 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |710| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |710| 
        MOV       *-SP[2],AL            ; [CPU_] |710| 
        CMPB      AL,#0                 ; [CPU_] |710| 
        B         $C$L66,LT             ; [CPU_] |710| 
        ; branchcc occurs ; [] |710| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |710| 
        B         $C$L66,NEQ            ; [CPU_] |710| 
        ; branchcc occurs ; [] |710| 
	.dwpsn	file "../UnZip.c",line 712,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 712 | j += no;                                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |712| 
	.dwpsn	file "../UnZip.c",line 713,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 713 | no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý         
; 714 | if(no < 0 || UnZipbEOF ) break;         //20 ½âÂë²»³É¹¦ »òÍê³É         
;----------------------------------------------------------------------
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |713| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |713| 
        MOV       *-SP[2],AL            ; [CPU_] |713| 
        CMPB      AL,#0                 ; [CPU_] |713| 
        B         $C$L66,LT             ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |713| 
        B         $C$L66,NEQ            ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
	.dwpsn	file "../UnZip.c",line 715,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | j += no;                                                               
; 717 | //-------- Éè¶¨ ±£´æº¯Êý -----------------                             
; 718 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |715| 
	.dwpsn	file "../UnZip.c",line 719,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 719 | if(IsSaveFileChar_Q())  {                                              
; 720 |         Savefilechar = SaveFileChar_Q;          // È·¶¨±£´æ º¯Êý       
; 721 |         CopyFileString = CopyFileString_Q;                             
; 723 | else                                    {                              
;----------------------------------------------------------------------
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_IsSaveFileChar_Q")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_IsSaveFileChar_Q    ; [CPU_] |719| 
        ; call occurs [#_IsSaveFileChar_Q] ; [] |719| 
        CMPB      AL,#0                 ; [CPU_] |719| 
        B         $C$L62,NEQ            ; [CPU_] |719| 
        ; branchcc occurs ; [] |719| 
	.dwpsn	file "../UnZip.c",line 724,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 724 | Savefilechar = SaveFileChar_Page;                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#_SaveFileChar_Page ; [CPU_U] |724| 
        MOVW      DP,#_Savefilechar     ; [CPU_U] 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |724| 
	.dwpsn	file "../UnZip.c",line 725,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 725 | CopyFileString = CopyFileString_Page;                                  
; 727 | //---------- for debug ------------                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_CopyFileString_Page ; [CPU_U] |725| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |725| 
        B         $C$L63,UNC            ; [CPU_] |725| 
        ; branch occurs ; [] |725| 
$C$L62:    
	.dwpsn	file "../UnZip.c",line 720,column 4,is_stmt,isa 0
        MOVL      XAR4,#_SaveFileChar_Q ; [CPU_U] |720| 
        MOVW      DP,#_Savefilechar     ; [CPU_U] 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |720| 
	.dwpsn	file "../UnZip.c",line 721,column 4,is_stmt,isa 0
        MOVL      XAR4,#_CopyFileString_Q ; [CPU_U] |721| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |721| 
$C$L63:    
	.dwpsn	file "../UnZip.c",line 728,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 728 | Savefilechar = SaveFileByByte;                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#_SaveFileByByte ; [CPU_U] |728| 
        MOVL      @_Savefilechar,XAR4   ; [CPU_] |728| 
	.dwpsn	file "../UnZip.c",line 729,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 729 | CopyFileString = CopyFileString_ByByte;                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_CopyFileString_ByByte ; [CPU_U] |729| 
        MOVL      @_CopyFileString,XAR4 ; [CPU_] |729| 
	.dwpsn	file "../UnZip.c",line 730,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 730 | while(HPGLFull())       // ¿Õ¼ä²»¹» Ôò  µÈ´ý                           
;----------------------------------------------------------------------
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_HPGLFull")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_HPGLFull            ; [CPU_] |730| 
        ; call occurs [#_HPGLFull] ; [] |730| 
        CMPB      AL,#0                 ; [CPU_] |730| 
        B         $C$L65,EQ             ; [CPU_] |730| 
        ; branchcc occurs ; [] |730| 
$C$L64:    
	.dwpsn	file "../UnZip.c",line 732,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 732 | OSTimeDly(2);   // µÈ 4ms                                              
;----------------------------------------------------------------------
        MOVB      ACC,#2                ; [CPU_] |732| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_OSTimeDly")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_OSTimeDly           ; [CPU_] |732| 
        ; call occurs [#_OSTimeDly] ; [] |732| 
	.dwpsn	file "../UnZip.c",line 730,column 3,is_stmt,isa 0
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_HPGLFull")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_HPGLFull            ; [CPU_] |730| 
        ; call occurs [#_HPGLFull] ; [] |730| 
        CMPB      AL,#0                 ; [CPU_] |730| 
        B         $C$L64,NEQ            ; [CPU_] |730| 
        ; branchcc occurs ; [] |730| 
$C$L65:    
	.dwpsn	file "../UnZip.c",line 652,column 10,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |652| 
        MOV       AL,*-SP[3]            ; [CPU_] |652| 
        CMP       AL,AR3                ; [CPU_] |652| 
        B         $C$L61,GT             ; [CPU_] |652| 
        ; branchcc occurs ; [] |652| 
$C$L66:    
	.dwpsn	file "../UnZip.c",line 736,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | if(no < 0)  { ESTOP0; return ZIPENCODE_ERR;} // ³ö´í                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        B         $C$L67,GEQ            ; [CPU_] |736| 
        ; branchcc occurs ; [] |736| 
	.dwpsn	file "../UnZip.c",line 736,column 16,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 736,column 24,is_stmt,isa 0
        MOVB      AL,#208               ; [CPU_] |736| 
        B         $C$L76,UNC            ; [CPU_] |736| 
        ; branch occurs ; [] |736| 
$C$L67:    
	.dwpsn	file "../UnZip.c",line 737,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | if( UnZipbEOF ) goto EncodeOutloop;     // ½âÂëÍê³É                    
; 738 | //---------------------------------------                              
;----------------------------------------------------------------------
        MOVW      DP,#_UnZipbEOF        ; [CPU_U] 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |737| 
        B         $C$L74,NEQ            ; [CPU_] |737| 
        ; branchcc occurs ; [] |737| 
	.dwpsn	file "../UnZip.c",line 739,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | while(j <= strlenx-2)                                                  
; 741 |         no = UncodeZipfile_ACode(&strx[j]); // ·µ»ØÒÑÍê³É½âÂëµÄ ×Ö·ûÊý 
; 742 |         if(no < 0 || UnZipbEOF ) break;         // ½âÂë²»³É¹¦ »òÍê³É   
;----------------------------------------------------------------------
        B         $C$L69,UNC            ; [CPU_] |739| 
        ; branch occurs ; [] |739| 
$C$L68:    
	.dwpsn	file "../UnZip.c",line 743,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 743 | j += no;                                                               
; 745 | //------- ×ªÒÆÎ²Êý 2bytes--------                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        ADD       AR2,AL                ; [CPU_] |743| 
$C$L69:    
	.dwpsn	file "../UnZip.c",line 739,column 8,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] 
        ADDB      AL,#-2                ; [CPU_] |739| 
        CMP       AL,AR2                ; [CPU_] |739| 
        B         $C$L70,LO             ; [CPU_] |739| 
        ; branchcc occurs ; [] |739| 
	.dwpsn	file "../UnZip.c",line 741,column 3,is_stmt,isa 0
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_UncodeZipfile_ACode")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_UncodeZipfile_ACode ; [CPU_] |741| 
        ; call occurs [#_UncodeZipfile_ACode] ; [] |741| 
        CMPB      AL,#0                 ; [CPU_] |741| 
        MOV       *-SP[2],AL            ; [CPU_] |741| 
        B         $C$L70,LT             ; [CPU_] |741| 
        ; branchcc occurs ; [] |741| 
        MOVW      DP,#_UnZipbEOF        ; [CPU_U] 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |741| 
        B         $C$L68,EQ             ; [CPU_] |741| 
        ; branchcc occurs ; [] |741| 
$C$L70:    
	.dwpsn	file "../UnZip.c",line 746,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 746 | if(no < 0)  { ESTOP0; return ZIPENCODE_ERR;} // ³ö´í                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] 
        B         $C$L71,GEQ            ; [CPU_] |746| 
        ; branchcc occurs ; [] |746| 
	.dwpsn	file "../UnZip.c",line 746,column 16,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "../UnZip.c",line 746,column 24,is_stmt,isa 0
        MOVB      AL,#208               ; [CPU_] |746| 
        B         $C$L76,UNC            ; [CPU_] |746| 
        ; branch occurs ; [] |746| 
$C$L71:    
	.dwpsn	file "../UnZip.c",line 747,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 747 | if(i != strlenx-2)  ESTOP0;                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |623| 
        SUB       AL,*-SP[1]            ; [CPU_] |747| 
        MOVZ      AR6,AL                ; [CPU_] |747| 
        MOVL      XAR4,#65534           ; [CPU_U] |747| 
        MOVL      ACC,XAR4              ; [CPU_] |747| 
        CMPL      ACC,XAR6              ; [CPU_] |747| 
        B         $C$L72,EQ             ; [CPU_] |747| 
        ; branchcc occurs ; [] |747| 
	.dwpsn	file "../UnZip.c",line 747,column 22,is_stmt,isa 0
 ESTOP0
$C$L72:    
	.dwpsn	file "../UnZip.c",line 748,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 748 | lastCodecnt = 0;                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_lastCodecnt      ; [CPU_U] 
        MOV       @_lastCodecnt,#0      ; [CPU_] |748| 
	.dwpsn	file "../UnZip.c",line 749,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 749 | if(j != strlenx)        { lastChar2Bytes[0] = strx[j++]; lastCodecnt++;
;     |  }                                                                     
;----------------------------------------------------------------------
        MOVZ      AR6,AR2               ; [CPU_] |749| 
        MOV       AL,*-SP[1]            ; [CPU_] 
        MOVU      ACC,AL                ; [CPU_] |749| 
        CMPL      ACC,XAR6              ; [CPU_] |749| 
        B         $C$L73,EQ             ; [CPU_] |749| 
        ; branchcc occurs ; [] |749| 
	.dwpsn	file "../UnZip.c",line 749,column 21,is_stmt,isa 0
        MOVZ      AR6,AR2               ; [CPU_] |749| 
        MOVB      AL,#1                 ; [CPU_] |749| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |749| 
        MOVZ      AR2,AL                ; [CPU_] |749| 
        MOVL      ACC,XAR1              ; [CPU_] |749| 
        ADD       ACC,AR6               ; [CPU_] |749| 
        MOVL      XAR7,ACC              ; [CPU_] |749| 
        MOV       AL,*XAR7              ; [CPU_] |749| 
        MOV       @_lastChar2Bytes,AL   ; [CPU_] |749| 
	.dwpsn	file "../UnZip.c",line 749,column 52,is_stmt,isa 0
        INC       @_lastCodecnt         ; [CPU_] |749| 
$C$L73:    
	.dwpsn	file "../UnZip.c",line 750,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 750 | if(j != strlenx)        { lastChar2Bytes[1] = strx[j++]; lastCodecnt++;
;     |  }                                                                     
;----------------------------------------------------------------------
        MOVZ      AR6,AR2               ; [CPU_] |750| 
        MOV       AL,*-SP[1]            ; [CPU_] 
        MOVU      ACC,AL                ; [CPU_] |750| 
        CMPL      ACC,XAR6              ; [CPU_] |750| 
        B         $C$L74,EQ             ; [CPU_] |750| 
        ; branchcc occurs ; [] |750| 
	.dwpsn	file "../UnZip.c",line 750,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 751 | EncodeOutloop:                                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |750| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR2               ; [CPU_] |750| 
        MOVL      XAR7,ACC              ; [CPU_] |750| 
        MOV       AL,*XAR7              ; [CPU_] |750| 
        MOV       @_lastChar2Bytes+1,AL ; [CPU_] |750| 
	.dwpsn	file "../UnZip.c",line 750,column 52,is_stmt,isa 0
        INC       @_lastCodecnt         ; [CPU_] |750| 
$C$L74:    
	.dwpsn	file "../UnZip.c",line 752,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 752 | FileBytes_All += FillFileBytesCnt;                                     
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,@_FillFileBytesCnt ; [CPU_] |752| 
        MOVW      DP,#_FileBytes_All    ; [CPU_U] 
        ADDL      @_FileBytes_All,ACC   ; [CPU_] |752| 
	.dwpsn	file "../UnZip.c",line 753,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 753 | if(UnZipbEOF){  // ½âÂë Íê³É                                           
;----------------------------------------------------------------------
        MOVW      DP,#_UnZipbEOF        ; [CPU_U] 
        MOV       AL,@_UnZipbEOF        ; [CPU_] |753| 
        B         $C$L75,EQ             ; [CPU_] |753| 
        ; branchcc occurs ; [] |753| 
	.dwpsn	file "../UnZip.c",line 754,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 754 | printf(" UnZip_Finish ");                                              
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |754| 
        SPM       #0                    ; [CPU_] 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_printf")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |754| 
        ; call occurs [#_printf] ; [] |754| 
	.dwpsn	file "../UnZip.c",line 755,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 755 | bZipFileReceive = 0;    // ½âÂëÍê³É                                    
;----------------------------------------------------------------------
        MOVW      DP,#_bZipFileReceive  ; [CPU_U] 
        MOV       @_bZipFileReceive,#0  ; [CPU_] |755| 
	.dwpsn	file "../UnZip.c",line 756,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 756 | lastChar2Bytes[0] = 0;                                                 
;----------------------------------------------------------------------
        MOV       @_lastChar2Bytes,#0   ; [CPU_] |756| 
	.dwpsn	file "../UnZip.c",line 757,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 757 | lastChar2Bytes[1] = 0;                                                 
;----------------------------------------------------------------------
        MOV       @_lastChar2Bytes+1,#0 ; [CPU_] |757| 
	.dwpsn	file "../UnZip.c",line 758,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 758 | zip_cc  = zip_cc_last = 0;                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |758| 
        MOVL      @_zip_cc_last,ACC     ; [CPU_] |758| 
        MOVL      @_zip_cc,ACC          ; [CPU_] |758| 
	.dwpsn	file "../UnZip.c",line 759,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 759 | zip_bit = zip_bit_last = 0; // ÒÑÓÃbit Öµ                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |759| 
        MOV       @_zip_bit_last,AL     ; [CPU_] |759| 
        MOV       @_zip_bit,AL          ; [CPU_] |759| 
$C$L75:    
	.dwpsn	file "../UnZip.c",line 762,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 762 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |762| 
$C$L76:    
	.dwpsn	file "../UnZip.c",line 763,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
        SPM       #0                    ; [CPU_] 
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$188, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$188, DW_AT_TI_end_line(0x2fb)
	.dwattr $C$DW$188, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$188

	.sect	".text"
	.clink
	.global	_UncodeZipfile_Frame_Thread

$C$DW$227	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$227, DW_AT_name("UncodeZipfile_Frame_Thread")
	.dwattr $C$DW$227, DW_AT_low_pc(_UncodeZipfile_Frame_Thread)
	.dwattr $C$DW$227, DW_AT_high_pc(0x00)
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_UncodeZipfile_Frame_Thread")
	.dwattr $C$DW$227, DW_AT_external
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$227, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$227, DW_AT_TI_begin_line(0x307)
	.dwattr $C$DW$227, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$227, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../UnZip.c",line 776,column 1,is_stmt,address _UncodeZipfile_Frame_Thread,isa 0

	.dwfde $C$DW$CIE, _UncodeZipfile_Frame_Thread
;----------------------------------------------------------------------
; 775 | int UncodeZipfile_Frame_Thread()        // bExpand Ó°ÏìÖ¸ÕëÒÆ¶¯¡£ ÎÄ¼þ½
;     | âÂë£¬ ¸ù¾Ý Zip_CL1½âÂëÎÄ¼þµ½ File ÖÐ                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipfile_Frame_Thread   FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_UncodeZipfile_Frame_Thread:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _nRet
$C$DW$228	.dwtag  DW_TAG_variable
	.dwattr $C$DW$228, DW_AT_name("nRet")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "../UnZip.c",line 777,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 777 | if(ZipFrameData.bUsed != 1 ) {  return SUCCEED;}        // ÎÞÊý¾ÝÔò·µ»Ø
;----------------------------------------------------------------------
        MOVW      DP,#_ZipFrameData     ; [CPU_U] 
        MOV       AL,@_ZipFrameData     ; [CPU_] |777| 
        CMPB      AL,#1                 ; [CPU_] |777| 
        B         $C$L77,EQ             ; [CPU_] |777| 
        ; branchcc occurs ; [] |777| 
	.dwpsn	file "../UnZip.c",line 777,column 34,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |777| 
        B         $C$L78,UNC            ; [CPU_] |777| 
        ; branch occurs ; [] |777| 
$C$L77:    
	.dwpsn	file "../UnZip.c",line 778,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 778 | int nRet = UncodeZipfile_Frame_A(ZipFrameData.str_buf,ZipFrameData.strl
;     | enx);    // ÎÄ¼þ½âÂë£¬ ¸ù¾Ý Zip_CL1½âÂëÎÄ¼þµ½ File ÖÐ                  
;----------------------------------------------------------------------
        MOVL      XAR4,@_ZipFrameData+2 ; [CPU_] |778| 
        MOV       AL,@_ZipFrameData+4   ; [CPU_] |778| 
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_UncodeZipfile_Frame_A")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_UncodeZipfile_Frame_A ; [CPU_] |778| 
        ; call occurs [#_UncodeZipfile_Frame_A] ; [] |778| 
        MOVZ      AR1,AL                ; [CPU_] |778| 
	.dwpsn	file "../UnZip.c",line 779,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 779 | ClearDataAndMoveZipQueue(ZipFrameData.bExpand);                        
;----------------------------------------------------------------------
        MOVW      DP,#_ZipFrameData+5   ; [CPU_U] 
        MOV       AL,@_ZipFrameData+5   ; [CPU_] |779| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_ClearDataAndMoveZipQueue")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_ClearDataAndMoveZipQueue ; [CPU_] |779| 
        ; call occurs [#_ClearDataAndMoveZipQueue] ; [] |779| 
	.dwpsn	file "../UnZip.c",line 780,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 780 | ZipFrameData.bUsed = -1;                                               
;----------------------------------------------------------------------
        MOVW      DP,#_ZipFrameData     ; [CPU_U] 
        MOV       @_ZipFrameData,#-1    ; [CPU_] |780| 
	.dwpsn	file "../UnZip.c",line 781,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 781 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |781| 
$C$L78:    
	.dwpsn	file "../UnZip.c",line 782,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$227, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$227, DW_AT_TI_end_line(0x30e)
	.dwattr $C$DW$227, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$227

	.sect	".text"
	.clink
	.global	_UncodeZipfile_Frame

$C$DW$232	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$232, DW_AT_name("UncodeZipfile_Frame")
	.dwattr $C$DW$232, DW_AT_low_pc(_UncodeZipfile_Frame)
	.dwattr $C$DW$232, DW_AT_high_pc(0x00)
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_UncodeZipfile_Frame")
	.dwattr $C$DW$232, DW_AT_external
	.dwattr $C$DW$232, DW_AT_TI_begin_file("../UnZip.c")
	.dwattr $C$DW$232, DW_AT_TI_begin_line(0x312)
	.dwattr $C$DW$232, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$232, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../UnZip.c",line 787,column 1,is_stmt,address _UncodeZipfile_Frame,isa 0

	.dwfde $C$DW$CIE, _UncodeZipfile_Frame
$C$DW$233	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$233, DW_AT_name("str_buf")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_str_buf")
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg12]

$C$DW$234	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$234, DW_AT_name("strlenx")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_strlenx")
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_location[DW_OP_reg0]

$C$DW$235	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$235, DW_AT_name("bExpand")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$235, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 786 | void UncodeZipfile_Frame(unsigned char *str_buf,U16 strlenx,int bExpand
;     | )        // bExpand Ó°ÏìÖ¸ÕëÒÆ¶¯¡£  ÎÄ¼þ½âÂë£¬ ¸ù¾Ý Zip_CL1½âÂëÎÄ¼þµ½ F
;     | ile ÖÐ                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _UncodeZipfile_Frame          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_UncodeZipfile_Frame:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _str_buf
$C$DW$236	.dwtag  DW_TAG_variable
	.dwattr $C$DW$236, DW_AT_name("str_buf")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_str_buf")
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _strlenx
$C$DW$237	.dwtag  DW_TAG_variable
	.dwattr $C$DW$237, DW_AT_name("strlenx")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_strlenx")
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg16]

;* AH    assigned to _bExpand
$C$DW$238	.dwtag  DW_TAG_variable
	.dwattr $C$DW$238, DW_AT_name("bExpand")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg1]

        MOVZ      AR6,AL                ; [CPU_] |787| 
	.dwpsn	file "../UnZip.c",line 788,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 788 | ESTOP0;                                                                
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "../UnZip.c",line 789,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 789 | if(ZipFrameData.bUsed == 1)     { ESTOP0; } // ÓÐÊý¾ÝÔò¿ÉÄÜ³ö´í        
;----------------------------------------------------------------------
        MOVW      DP,#_ZipFrameData     ; [CPU_U] 
        MOV       AL,@_ZipFrameData     ; [CPU_] |789| 
        CMPB      AL,#1                 ; [CPU_] |789| 
        B         $C$L79,NEQ            ; [CPU_] |789| 
        ; branchcc occurs ; [] |789| 
	.dwpsn	file "../UnZip.c",line 789,column 32,is_stmt,isa 0
 ESTOP0
$C$L79:    
	.dwpsn	file "../UnZip.c",line 790,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 790 | if(bExpand != 0)        { ESTOP0; } // ¿ÉÄÜ³ö´í                        
;----------------------------------------------------------------------
        CMPB      AH,#0                 ; [CPU_] |790| 
        B         $C$L80,EQ             ; [CPU_] |790| 
        ; branchcc occurs ; [] |790| 
	.dwpsn	file "../UnZip.c",line 790,column 22,is_stmt,isa 0
 ESTOP0
$C$L80:    
	.dwpsn	file "../UnZip.c",line 791,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 791 | ZipFrameData.bUsed = 1;                                                
;----------------------------------------------------------------------
        MOVB      @_ZipFrameData,#1,UNC ; [CPU_] |791| 
	.dwpsn	file "../UnZip.c",line 792,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 792 | ZipFrameData.bExpand = bExpand;                                        
;----------------------------------------------------------------------
        MOV       @_ZipFrameData+5,AH   ; [CPU_] |792| 
	.dwpsn	file "../UnZip.c",line 793,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 793 | ZipFrameData.str_buf = str_buf;                                        
;----------------------------------------------------------------------
        MOVL      @_ZipFrameData+2,XAR4 ; [CPU_] |793| 
	.dwpsn	file "../UnZip.c",line 794,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 794 | ZipFrameData.strlenx = strlenx;                                        
;----------------------------------------------------------------------
        MOV       @_ZipFrameData+4,AR6  ; [CPU_] |794| 
	.dwpsn	file "../UnZip.c",line 795,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 795 | SetSem_Flg(1L<<26);     // ÉèÖÃ Ö¡½âÂë±êÖ¾                             
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
        MOV       ACC,#2048 << 15       ; [CPU_] |795| 
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |795| 
        ; call occurs [#_SetSem_Flg] ; [] |795| 
	.dwpsn	file "../UnZip.c",line 796,column 1,is_stmt,isa 0
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$232, DW_AT_TI_end_file("../UnZip.c")
	.dwattr $C$DW$232, DW_AT_TI_end_line(0x31c)
	.dwattr $C$DW$232, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$232

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" UnZip_Finish ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_SaveFileChar_Page
	.global	_CopyFileString_Page
	.global	_SaveFileChar_Q
	.global	_CopyFileString_ByByte
	.global	_ClearDataAndMoveZipQueue
	.global	_printf
	.global	_OSTimeDly
	.global	_SaveFileByByte
	.global	_CopyFileString_Q
	.global	_SetSem_Flg
	.global	_HPGLFull
	.global	_IsSaveFileChar_Q
	.global	_FileBytes_All
	.global	U$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("_Huffman_code")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x02)
$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$241, DW_AT_name("hucode")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_hucode")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$242, DW_AT_name("code_val")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_code_val")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("Huffman_code")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)

$C$DW$243	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$21)

$C$DW$T$29	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$243)

$C$DW$T$30	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$30, DW_AT_address_class(0x20)

$C$DW$T$22	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_address_class(0x20)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("_ZIP_Huffman")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x04)
$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$244, DW_AT_name("maxHufBitdeep")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_maxHufBitdeep")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$245, DW_AT_name("maxHuf_cnt")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_maxHuf_cnt")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$246, DW_AT_name("pHuffman")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_pHuffman")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("ZIP_Huffman")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)

$C$DW$247	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$35)

$C$DW$T$36	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$247)

$C$DW$T$37	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$T$37, DW_AT_address_class(0x20)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("_ZipHeader")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x05)
$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$248, DW_AT_name("lastPackage")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_lastPackage")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$249, DW_AT_name("libMod")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_libMod")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$250, DW_AT_name("HLIT")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_HLIT")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$251, DW_AT_name("HDIST")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_HDIST")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$252, DW_AT_name("HCLEN")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_HCLEN")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$42	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$42, DW_AT_name("ZipHeader")
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$42, DW_AT_language(DW_LANG_C)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")


$C$DW$T$53	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)
$C$DW$253	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$5)

	.dwendtag $C$DW$T$53

$C$DW$T$54	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$54, DW_AT_address_class(0x20)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("_SaveFileChar")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)


$C$DW$T$56	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)
$C$DW$254	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$10)

$C$DW$255	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$T$56

$C$DW$T$57	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$T$57, DW_AT_address_class(0x20)

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("_CopyFileRam")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)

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

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("INT8U")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$256	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$6)

$C$DW$T$65	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$256)

$C$DW$T$66	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$66, DW_AT_address_class(0x20)


$C$DW$T$67	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x1d)
$C$DW$257	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$257, DW_AT_upper_bound(0x1c)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x1e)
$C$DW$258	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$258, DW_AT_upper_bound(0x1d)

	.dwendtag $C$DW$T$68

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

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$69	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$69, DW_AT_address_class(0x20)

$C$DW$259	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$10)

$C$DW$T$91	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$259)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("U16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$260	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$19)

$C$DW$T$99	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$99, DW_AT_type(*$C$DW$260)


$C$DW$T$100	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$100, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x1d)
$C$DW$261	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$261, DW_AT_upper_bound(0x1c)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$101, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$101, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x1e)
$C$DW$262	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$262, DW_AT_upper_bound(0x1d)

	.dwendtag $C$DW$T$101

$C$DW$T$74	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$74, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$48	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$48, DW_AT_name("INT32U")
	.dwattr $C$DW$T$48, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$48, DW_AT_language(DW_LANG_C)

$C$DW$T$63	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$63, DW_AT_name("U32")
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)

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

$C$DW$263	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$5)

$C$DW$T$44	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$263)

$C$DW$T$45	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_address_class(0x20)


$C$DW$T$112	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$112, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$112, DW_AT_byte_size(0x09)
$C$DW$264	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$264, DW_AT_upper_bound(0x08)

	.dwendtag $C$DW$T$112


$C$DW$T$113	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$113, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$113, DW_AT_byte_size(0x02)
$C$DW$265	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$265, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$113


$C$DW$T$114	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$114, DW_AT_byte_size(0x13)
$C$DW$266	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$266, DW_AT_upper_bound(0x12)

	.dwendtag $C$DW$T$114


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("_zipFrame_struct")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x06)
$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$267, DW_AT_name("bUsed")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_bUsed")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$268, DW_AT_name("str_buf")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_str_buf")
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$269, DW_AT_name("strlenx")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_strlenx")
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$270, DW_AT_name("bExpand")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26

$C$DW$T$115	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$115, DW_AT_name("zipFramestruct")
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("huf_code")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$271, DW_AT_name("wide_Code")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_wide_Code")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$272, DW_AT_name("bit")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("huffman_bits")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$273, DW_AT_name("code")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_code")
	.dwattr $C$DW$273, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$273, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$274, DW_AT_name("wide")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_wide")
	.dwattr $C$DW$274, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$274, DW_AT_bit_size(0x04)
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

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

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("AL")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_reg0]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("AH")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg1]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("PL")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg2]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("PH")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_reg3]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("SP")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_reg20]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("XT")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg21]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("T")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_reg22]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("ST0")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_reg23]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("ST1")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_reg24]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("PC")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_reg25]

$C$DW$285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$285, DW_AT_name("RPC")
	.dwattr $C$DW$285, DW_AT_location[DW_OP_reg26]

$C$DW$286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$286, DW_AT_name("FP")
	.dwattr $C$DW$286, DW_AT_location[DW_OP_reg28]

$C$DW$287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$287, DW_AT_name("DP")
	.dwattr $C$DW$287, DW_AT_location[DW_OP_reg29]

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("SXM")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_reg30]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("PM")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_reg31]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("OVM")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_regx 0x20]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("PAGE0")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_regx 0x21]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("AMODE")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_regx 0x22]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("INTM")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_regx 0x23]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("IFR")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_regx 0x24]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("IER")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_regx 0x25]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("V")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_regx 0x26]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("VOL")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("AR0")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg4]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("XAR0")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_reg5]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("AR1")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg6]

$C$DW$302	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$302, DW_AT_name("XAR1")
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg7]

$C$DW$303	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$303, DW_AT_name("AR2")
	.dwattr $C$DW$303, DW_AT_location[DW_OP_reg8]

$C$DW$304	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$304, DW_AT_name("XAR2")
	.dwattr $C$DW$304, DW_AT_location[DW_OP_reg9]

$C$DW$305	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$305, DW_AT_name("AR3")
	.dwattr $C$DW$305, DW_AT_location[DW_OP_reg10]

$C$DW$306	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$306, DW_AT_name("XAR3")
	.dwattr $C$DW$306, DW_AT_location[DW_OP_reg11]

$C$DW$307	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$307, DW_AT_name("AR4")
	.dwattr $C$DW$307, DW_AT_location[DW_OP_reg12]

$C$DW$308	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$308, DW_AT_name("XAR4")
	.dwattr $C$DW$308, DW_AT_location[DW_OP_reg13]

$C$DW$309	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$309, DW_AT_name("AR5")
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg14]

$C$DW$310	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$310, DW_AT_name("XAR5")
	.dwattr $C$DW$310, DW_AT_location[DW_OP_reg15]

$C$DW$311	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$311, DW_AT_name("AR6")
	.dwattr $C$DW$311, DW_AT_location[DW_OP_reg16]

$C$DW$312	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$312, DW_AT_name("XAR6")
	.dwattr $C$DW$312, DW_AT_location[DW_OP_reg17]

$C$DW$313	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$313, DW_AT_name("AR7")
	.dwattr $C$DW$313, DW_AT_location[DW_OP_reg18]

$C$DW$314	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$314, DW_AT_name("XAR7")
	.dwattr $C$DW$314, DW_AT_location[DW_OP_reg19]

$C$DW$315	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$315, DW_AT_name("R0HL")
	.dwattr $C$DW$315, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$316	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$316, DW_AT_name("R0H")
	.dwattr $C$DW$316, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$317	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$317, DW_AT_name("R1HL")
	.dwattr $C$DW$317, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$318	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$318, DW_AT_name("R1H")
	.dwattr $C$DW$318, DW_AT_location[DW_OP_regx 0x30]

$C$DW$319	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$319, DW_AT_name("R2HL")
	.dwattr $C$DW$319, DW_AT_location[DW_OP_regx 0x33]

$C$DW$320	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$320, DW_AT_name("R2H")
	.dwattr $C$DW$320, DW_AT_location[DW_OP_regx 0x34]

$C$DW$321	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$321, DW_AT_name("R3HL")
	.dwattr $C$DW$321, DW_AT_location[DW_OP_regx 0x37]

$C$DW$322	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$322, DW_AT_name("R3H")
	.dwattr $C$DW$322, DW_AT_location[DW_OP_regx 0x38]

$C$DW$323	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$323, DW_AT_name("R4HL")
	.dwattr $C$DW$323, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$324	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$324, DW_AT_name("R4H")
	.dwattr $C$DW$324, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$325	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$325, DW_AT_name("R5HL")
	.dwattr $C$DW$325, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$326	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$326, DW_AT_name("R5H")
	.dwattr $C$DW$326, DW_AT_location[DW_OP_regx 0x40]

$C$DW$327	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$327, DW_AT_name("R6HL")
	.dwattr $C$DW$327, DW_AT_location[DW_OP_regx 0x43]

$C$DW$328	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$328, DW_AT_name("R6H")
	.dwattr $C$DW$328, DW_AT_location[DW_OP_regx 0x44]

$C$DW$329	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$329, DW_AT_name("R7HL")
	.dwattr $C$DW$329, DW_AT_location[DW_OP_regx 0x47]

$C$DW$330	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$330, DW_AT_name("R7H")
	.dwattr $C$DW$330, DW_AT_location[DW_OP_regx 0x48]

$C$DW$331	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$331, DW_AT_name("RBL")
	.dwattr $C$DW$331, DW_AT_location[DW_OP_regx 0x49]

$C$DW$332	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$332, DW_AT_name("RB")
	.dwattr $C$DW$332, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$333	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$333, DW_AT_name("STFL")
	.dwattr $C$DW$333, DW_AT_location[DW_OP_regx 0x27]

$C$DW$334	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$334, DW_AT_name("STF")
	.dwattr $C$DW$334, DW_AT_location[DW_OP_regx 0x28]

$C$DW$335	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$335, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$335, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

