;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:45 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_lineAllcnt+0,32
	.bits	0,16			; _lineAllcnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_pEEpromTemp+0,32
	.bits	_HpglCurve,32		; _pEEpromTemp @ 0

$C$DW$1	.dwtag  DW_TAG_variable
	.dwattr $C$DW$1, DW_AT_name("SciaReceiveDataBuf1")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_SciaReceiveDataBuf1")
	.dwattr $C$DW$1, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$50)

	.dwendtag $C$DW$2

$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("SciaReceiveDataBuf3")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_SciaReceiveDataBuf3")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external

$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("SciaReceiveDataBuf2")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_SciaReceiveDataBuf2")
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external

	.global	_lineAllcnt
_lineAllcnt:	.usect	".ebss",1,1,0
$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("lineAllcnt")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_lineAllcnt")
	.dwattr $C$DW$6, DW_AT_location[DW_OP_addr _lineAllcnt]
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$6, DW_AT_external


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("SetSem_Flg")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_SetSem_Flg")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$73)

	.dwendtag $C$DW$7


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
	.dwendtag $C$DW$9

	.global	_pEEpromTemp
_pEEpromTemp:	.usect	".ebss",2,1,1
$C$DW$10	.dwtag  DW_TAG_variable
	.dwattr $C$DW$10, DW_AT_name("pEEpromTemp")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_pEEpromTemp")
	.dwattr $C$DW$10, DW_AT_location[DW_OP_addr _pEEpromTemp]
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$10, DW_AT_external


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("memset")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_memset")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$3)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$10)

$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$46)

	.dwendtag $C$DW$11

$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("SciaRx_NotFile_cmd")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_SciaRx_NotFile_cmd")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external

	.global	_Curve_pQ_v
_Curve_pQ_v:	.usect	".ebss",10,1,1
$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("Curve_pQ_v")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_Curve_pQ_v")
	.dwattr $C$DW$16, DW_AT_location[DW_OP_addr _Curve_pQ_v]
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$16, DW_AT_external

	.global	_FirstCurveLine
_FirstCurveLine:	.usect	".ebss",42,1,1
$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("FirstCurveLine")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_FirstCurveLine")
	.dwattr $C$DW$17, DW_AT_location[DW_OP_addr _FirstCurveLine]
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$17, DW_AT_external

	.global	_HpglCurve
_HpglCurve:	.usect	"HpglCommandCode",19800,1,1
$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("HpglCurve")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_HpglCurve")
	.dwattr $C$DW$18, DW_AT_location[DW_OP_addr _HpglCurve]
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$18, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/QueueClass.if F:/iECHO_LASER_cut/realease/QueueClass.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\109162 
	.sect	".text"
	.clink
	.global	_Curve_pQ_ini

$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("Curve_pQ_ini")
	.dwattr $C$DW$19, DW_AT_low_pc(_Curve_pQ_ini)
	.dwattr $C$DW$19, DW_AT_high_pc(0x00)
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_Curve_pQ_ini")
	.dwattr $C$DW$19, DW_AT_external
	.dwattr $C$DW$19, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$19, DW_AT_TI_begin_line(0x4b)
	.dwattr $C$DW$19, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$19, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 76,column 1,is_stmt,address _Curve_pQ_ini,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_ini
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_name("m_pQ")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  75 | void Curve_pQ_ini(PHPGLLINECURVE m_pQ)                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_ini                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_ini:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("m_pQ")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 77,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  77 | m_pQ->m_pPos=1;                                                        
;----------------------------------------------------------------------
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 78,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  78 | m_pQ->m_nMaxElements=HPGLMAXSRAMSIZE; //535                            
;----------------------------------------------------------------------
        MOV       *+XAR4[1],#1095       ; [CPU_] |78| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 79,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  79 | m_pQ->m_pEnd=1;                                                        
;----------------------------------------------------------------------
        MOVB      *+XAR4[2],#1,UNC      ; [CPU_] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 80,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  80 | m_pQ->m_pHead=1;                                                       
;----------------------------------------------------------------------
        MOVB      *+XAR4[3],#1,UNC      ; [CPU_] |80| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 81,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  81 | m_pQ->m_pElements=HpglCurve;    //取曲线起始点                   
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |81| 
        MOVL      XAR5,#_HpglCurve      ; [CPU_U] |81| 
        MOVL      *+XAR4[AR0],XAR5      ; [CPU_] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 82,column 1,is_stmt,isa 0
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$19, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$19, DW_AT_TI_end_line(0x52)
	.dwattr $C$DW$19, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$19

	.sect	".text"
	.clink
	.global	_GetCurve1MaxLen

$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("GetCurve1MaxLen")
	.dwattr $C$DW$23, DW_AT_low_pc(_GetCurve1MaxLen)
	.dwattr $C$DW$23, DW_AT_high_pc(0x00)
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_GetCurve1MaxLen")
	.dwattr $C$DW$23, DW_AT_external
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$23, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$23, DW_AT_TI_begin_line(0x57)
	.dwattr $C$DW$23, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$23, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 88,column 1,is_stmt,address _GetCurve1MaxLen,isa 0

	.dwfde $C$DW$CIE, _GetCurve1MaxLen
;----------------------------------------------------------------------
;  87 | int GetCurve1MaxLen(void)                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCurve1MaxLen              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetCurve1MaxLen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 89,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | return INSERTMAXSIZE;                                                  
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 90,column 1,is_stmt,isa 0
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$23, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$23, DW_AT_TI_end_line(0x5a)
	.dwattr $C$DW$23, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$23

	.sect	".text"
	.clink
	.global	_GetQueueBlockEmptyLen

$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("GetQueueBlockEmptyLen")
	.dwattr $C$DW$25, DW_AT_low_pc(_GetQueueBlockEmptyLen)
	.dwattr $C$DW$25, DW_AT_high_pc(0x00)
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_GetQueueBlockEmptyLen")
	.dwattr $C$DW$25, DW_AT_external
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$25, DW_AT_TI_begin_line(0x5b)
	.dwattr $C$DW$25, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$25, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 92,column 1,is_stmt,address _GetQueueBlockEmptyLen,isa 0

	.dwfde $C$DW$CIE, _GetQueueBlockEmptyLen
$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_name("m_pQ")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  91 | int GetQueueBlockEmptyLen(PHPGLLINECURVE m_pQ)  // 取队列块空下�
;     | �度                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueBlockEmptyLen        FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueBlockEmptyLen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("m_pQ")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$27, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 93,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | return (HPGLMAXSRAMSIZE_LARGE - m_pQ->m_pEnd); //返回 空块长度   
;----------------------------------------------------------------------
        MOV       AL,#1100              ; [CPU_] |93| 
        SUB       AL,*+XAR4[2]          ; [CPU_] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 94,column 1,is_stmt,isa 0
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$25, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$25, DW_AT_TI_end_line(0x5e)
	.dwattr $C$DW$25, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$25

	.sect	".text"
	.clink
	.global	_GetQueueBlockEmptyHeadID

$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("GetQueueBlockEmptyHeadID")
	.dwattr $C$DW$29, DW_AT_low_pc(_GetQueueBlockEmptyHeadID)
	.dwattr $C$DW$29, DW_AT_high_pc(0x00)
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_GetQueueBlockEmptyHeadID")
	.dwattr $C$DW$29, DW_AT_external
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$29, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$29, DW_AT_TI_begin_line(0x5f)
	.dwattr $C$DW$29, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$29, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 96,column 1,is_stmt,address _GetQueueBlockEmptyHeadID,isa 0

	.dwfde $C$DW$CIE, _GetQueueBlockEmptyHeadID
$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_name("m_pQ")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  95 | psHpglLine GetQueueBlockEmptyHeadID(PHPGLLINECURVE m_pQ) // 取空块�
;     | �首地址                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueBlockEmptyHeadID     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueBlockEmptyHeadID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("m_pQ")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _sg
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("sg")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  97 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 98,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | sg=&(m_pQ->m_pElements[m_pQ->m_pEnd]);                                 
;----------------------------------------------------------------------
        MOV       T,*+XAR4[2]           ; [CPU_] |98| 
        MOVB      XAR0,#8               ; [CPU_] |98| 
        MPYB      ACC,T,#18             ; [CPU_] |98| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |98| 
        MOVL      XAR4,ACC              ; [CPU_] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 99,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | return sg;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 100,column 1,is_stmt,isa 0
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$29, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$29, DW_AT_TI_end_line(0x64)
	.dwattr $C$DW$29, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$29

	.sect	".text"
	.clink
	.global	_GetQueueBlockHeadID

$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("GetQueueBlockHeadID")
	.dwattr $C$DW$34, DW_AT_low_pc(_GetQueueBlockHeadID)
	.dwattr $C$DW$34, DW_AT_high_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_GetQueueBlockHeadID")
	.dwattr $C$DW$34, DW_AT_external
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$34, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$34, DW_AT_TI_begin_line(0x6c)
	.dwattr $C$DW$34, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$34, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 109,column 1,is_stmt,address _GetQueueBlockHeadID,isa 0

	.dwfde $C$DW$CIE, _GetQueueBlockHeadID
$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_name("m_pQ")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 108 | psHpglLine GetQueueBlockHeadID(PHPGLLINECURVE m_pQ) // 取块的首地�
;     | ��                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueBlockHeadID          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueBlockHeadID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("m_pQ")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _sg
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("sg")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 110 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 111,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | sg=&(m_pQ->m_pElements[m_pQ->m_pHead]);                                
;----------------------------------------------------------------------
        MOV       T,*+XAR4[3]           ; [CPU_] |111| 
        MOVB      XAR0,#8               ; [CPU_] |111| 
        MPYB      ACC,T,#18             ; [CPU_] |111| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |111| 
        MOVL      XAR4,ACC              ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | return sg;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 113,column 1,is_stmt,isa 0
$C$DW$38	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$38, DW_AT_low_pc(0x00)
	.dwattr $C$DW$38, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$34, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$34, DW_AT_TI_end_line(0x71)
	.dwattr $C$DW$34, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$34

	.sect	".text"
	.clink
	.global	_GetQueueBlockZeroHeadID

$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("GetQueueBlockZeroHeadID")
	.dwattr $C$DW$39, DW_AT_low_pc(_GetQueueBlockZeroHeadID)
	.dwattr $C$DW$39, DW_AT_high_pc(0x00)
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_GetQueueBlockZeroHeadID")
	.dwattr $C$DW$39, DW_AT_external
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$39, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$39, DW_AT_TI_begin_line(0x72)
	.dwattr $C$DW$39, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$39, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 115,column 1,is_stmt,address _GetQueueBlockZeroHeadID,isa 0

	.dwfde $C$DW$CIE, _GetQueueBlockZeroHeadID
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_name("m_pQ")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 114 | psHpglLine GetQueueBlockZeroHeadID(PHPGLLINECURVE m_pQ) // 取 绝对�
;     | �地址 ( 0 地 址)                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueBlockZeroHeadID      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueBlockZeroHeadID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("m_pQ")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _sg
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("sg")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 116 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 117,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | sg=&(m_pQ->m_pElements[0]);                                            
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |117| 
        MOVL      XAR4,*+XAR4[AR0]      ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | return sg;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 119,column 1,is_stmt,isa 0
$C$DW$43	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$43, DW_AT_low_pc(0x00)
	.dwattr $C$DW$43, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$39, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$39, DW_AT_TI_end_line(0x77)
	.dwattr $C$DW$39, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$39

	.sect	".text"
	.clink
	.global	_Curve_pQ_m_Append

$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("Curve_pQ_m_Append")
	.dwattr $C$DW$44, DW_AT_low_pc(_Curve_pQ_m_Append)
	.dwattr $C$DW$44, DW_AT_high_pc(0x00)
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_Curve_pQ_m_Append")
	.dwattr $C$DW$44, DW_AT_external
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$44, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$44, DW_AT_TI_begin_line(0x7b)
	.dwattr $C$DW$44, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$44, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 124,column 1,is_stmt,address _Curve_pQ_m_Append,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_m_Append
$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_name("pElement")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg12]

$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_name("m_pQ")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg14]

$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_name("linecnt")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_linecnt")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 123 | BOOL Curve_pQ_m_Append(pHpglLine  pElement,PHPGLLINECURVE m_pQ, int lin
;     | ecnt) //含圆弧 F_AA, 注: pHpglLine 一定不能为 psHpglLine      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_m_Append            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_Curve_pQ_m_Append:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pElement
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("pElement")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _m_pQ
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("m_pQ")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg14]

;* AL    assigned to _linecnt
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("linecnt")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_linecnt")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 125 | //pHpglLine  pElement1;                                                
; 126 | //int bPF;                                                             
; 128 | //--------------------------------                                     
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 129,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | if(lineAllcnt >= MaxMotionCodeNo )      return  FALSE;  // 无内存直
;     | 接返回                                                              
;----------------------------------------------------------------------
        MOVW      DP,#_lineAllcnt       ; [CPU_U] 
        CMP       @_lineAllcnt,#1110    ; [CPU_] |129| 
        B         $C$L1,LT              ; [CPU_] |129| 
        ; branchcc occurs ; [] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 129,column 38,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |129| 
        B         $C$L4,UNC             ; [CPU_] |129| 
        ; branch occurs ; [] |129| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 130,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | if(m_pQ->m_pEnd >= m_pQ->m_nMaxElements) return FALSE;  // 无内存直
;     | 接返回                                                              
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[1]          ; [CPU_] |130| 
        CMP       AH,*+XAR5[2]          ; [CPU_] |130| 
        B         $C$L2,GT              ; [CPU_] |130| 
        ; branchcc occurs ; [] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 130,column 44,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | //-------- 加入 ---------                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |130| 
        B         $C$L4,UNC             ; [CPU_] |130| 
        ; branch occurs ; [] |130| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 133,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | lineAllcnt += linecnt;  // 解码后需要的内存                    
; 134 | //bPF = 0;                                                             
; 135 | //----- 首点 只 Pos 有意义, 其它无效 -----------------       
;----------------------------------------------------------------------
        ADD       @_lineAllcnt,AL       ; [CPU_] |133| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 136,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | if(m_pQ->m_pEnd == m_pQ->m_pHead )      //空 首点 只 Pos 有意义,
;     |  其它无效                                                          
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[3]          ; [CPU_] |136| 
        CMP       AL,*+XAR5[2]          ; [CPU_] |136| 
        B         $C$L3,NEQ             ; [CPU_] |136| 
        ; branchcc occurs ; [] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 138,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | lineAllcnt += 4;                // 首点多加 4 点, 预留分线空�
;     | ��                                                                     
;----------------------------------------------------------------------
        ADD       @_lineAllcnt,#4       ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 139,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | m_pQ->m_pElements[m_pQ->m_pEnd].nCommandID      = pElement->nCommandID;
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |139| 
        MOVB      XAR0,#8               ; [CPU_] |139| 
        MOVL      XAR7,XAR4             ; [CPU_] |139| 
        MPYB      ACC,T,#18             ; [CPU_] |139| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |139| 
        MOVL      XAR6,ACC              ; [CPU_] |139| 
        MOV       AL,*XAR7              ; [CPU_] |139| 
        MOVL      XAR4,XAR7             ; [CPU_] |139| 
        MOV       *+XAR6[0],AL          ; [CPU_] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 140,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | m_pQ->m_pElements[m_pQ->m_pEnd].SpNum           = pElement->SpNum;     
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |140| 
        MOVB      XAR0,#8               ; [CPU_] |140| 
        MOVZ      AR7,*+XAR4[1]         ; [CPU_] |140| 
        MPYB      ACC,T,#18             ; [CPU_] |140| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |140| 
        MOVL      XAR6,ACC              ; [CPU_] |140| 
        MOV       *+XAR6[1],AR7         ; [CPU_] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 141,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | m_pQ->m_pElements[m_pQ->m_pEnd].Pos                     = pElement->las
;     | tPos;    //effect 首点                                               
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |141| 
        MOVB      XAR0,#8               ; [CPU_] |141| 
        MOVL      XAR7,XAR4             ; [CPU_] |141| 
        MPYB      ACC,T,#18             ; [CPU_] |141| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |141| 
        ADDB      ACC,#2                ; [CPU_] |141| 
        MOVL      XAR6,ACC              ; [CPU_] |141| 
        ADDB      XAR7,#4               ; [CPU_] |141| 
        RPT       #3
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 142,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | m_pQ->m_pElements[m_pQ->m_pEnd].anglet          = pElement->angle0;
;     |          //effect 首角                                               
; 143 | //m_pQ->m_pElements[m_pQ->m_pEnd].Axis3Vel      = pElement->vel;
;     |          //以 r 用作速度 effect                                   
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |142| 
        MOVB      XAR0,#12              ; [CPU_] |142| 
        MOVB      XAR1,#8               ; [CPU_] |142| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |142| 
        MPYB      ACC,T,#18             ; [CPU_] |142| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |142| 
        MOVL      XAR6,ACC              ; [CPU_] |142| 
        MOVL      *+XAR6[6],XAR7        ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 144,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | m_pQ->m_pElements[m_pQ->m_pEnd].r                       = pElement->r;
;     |   // r 用作速度                                                    
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |144| 
        MOVB      XAR0,#24              ; [CPU_] |144| 
        MPYB      ACC,T,#18             ; [CPU_] |144| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |144| 
        MOVB      XAR0,#8               ; [CPU_] |144| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |144| 
        MOVL      XAR6,ACC              ; [CPU_] |144| 
        MOVB      XAR1,#10              ; [CPU_] |144| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |144| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 145,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | m_pQ->m_pElements[m_pQ->m_pEnd].angle           = pElement->angle; //�
;     | �向 角                                                               
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |145| 
        MOVB      XAR0,#26              ; [CPU_] |145| 
        MPYB      ACC,T,#18             ; [CPU_] |145| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |145| 
        MOVB      XAR0,#8               ; [CPU_] |145| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |145| 
        MOVL      XAR6,ACC              ; [CPU_] |145| 
        MOVB      XAR1,#12              ; [CPU_] |145| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 146,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | m_pQ->m_pElements[m_pQ->m_pEnd].arcs            = pElement->arcs;
;     |  // 长度,                                                            
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |146| 
        MOVB      XAR0,#28              ; [CPU_] |146| 
        MPYB      ACC,T,#18             ; [CPU_] |146| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |146| 
        MOVB      XAR0,#8               ; [CPU_] |146| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |146| 
        MOVL      XAR6,ACC              ; [CPU_] |146| 
        MOVB      XAR1,#14              ; [CPU_] |146| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |146| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 147,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | m_pQ->m_pElements[m_pQ->m_pEnd].laserPwr        = pElement->laserPwr;  
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |147| 
        MOVB      XAR1,#8               ; [CPU_] |147| 
        MOVL      XAR7,XAR4             ; [CPU_] |147| 
        MPYB      ACC,T,#18             ; [CPU_] |147| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |147| 
        MOVL      XAR6,ACC              ; [CPU_] |147| 
        ADDB      XAR7,#39              ; [CPU_] |147| 
        MOVB      XAR0,#16              ; [CPU_] |147| 
        MOV       AL,*XAR7              ; [CPU_] |147| 
        MOV       *+XAR6[AR0],AL        ; [CPU_] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 148,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | m_pQ->m_pElements[m_pQ->m_pEnd].Fun_V           = 0;    //pElement->dv;
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |148| 
        MOVB      XAR1,#8               ; [CPU_] |148| 
        MPYB      ACC,T,#18             ; [CPU_] |148| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |148| 
        MOVL      XAR6,ACC              ; [CPU_] |148| 
        MOVB      XAR0,#17              ; [CPU_] |148| 
        MOV       *+XAR6[AR0],#0        ; [CPU_] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 150,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | m_pQ->Hpglacc = pElement->acc;          //effect                       
;----------------------------------------------------------------------
        MOVB      XAR0,#36              ; [CPU_] |150| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |150| 
        MOVL      *+XAR5[6],ACC         ; [CPU_] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 151,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | m_pQ->Hpglvel = pElement->vel;          //effect                       
;----------------------------------------------------------------------
        MOVB      XAR0,#34              ; [CPU_] |151| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |151| 
        MOVL      *+XAR5[4],ACC         ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 152,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | FirstCurveLine  = *pElement;            //保存首点                 
;----------------------------------------------------------------------
        MOVL      XAR7,XAR4             ; [CPU_] |152| 
        MOVL      XAR6,#_FirstCurveLine ; [CPU_U] |152| 
        RPT       #41
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 153,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | m_pQ->m_pEnd++;                                                        
; 155 | //------- 本线终点 , 含 刀眼 -----------------                  
;----------------------------------------------------------------------
        INC       *+XAR5[2]             ; [CPU_] |153| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 156,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | m_pQ->m_pElements[m_pQ->m_pEnd].nCommandID      = pElement->nCommandID;
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |156| 
        MOVB      XAR0,#8               ; [CPU_] |156| 
        MOVL      XAR7,XAR4             ; [CPU_] |156| 
        MPYB      ACC,T,#18             ; [CPU_] |156| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |156| 
        MOVL      XAR6,ACC              ; [CPU_] |156| 
        MOV       AL,*XAR7              ; [CPU_] |156| 
        MOVL      XAR4,XAR7             ; [CPU_] |156| 
        MOV       *+XAR6[0],AL          ; [CPU_] |156| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 157,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | m_pQ->m_pElements[m_pQ->m_pEnd].SpNum           = pElement->SpNum;     
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |157| 
        MOVB      XAR0,#8               ; [CPU_] |157| 
        MOVZ      AR7,*+XAR4[1]         ; [CPU_] |157| 
        MPYB      ACC,T,#18             ; [CPU_] |157| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |157| 
        MOVL      XAR6,ACC              ; [CPU_] |157| 
        MOV       *+XAR6[1],AR7         ; [CPU_] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 158,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | m_pQ->m_pElements[m_pQ->m_pEnd].Pos                     = pElement->Pos
;     | ;                                                                      
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |158| 
        MOVB      XAR0,#8               ; [CPU_] |158| 
        MPYB      ACC,T,#18             ; [CPU_] |158| 
        MOVL      XAR7,XAR4             ; [CPU_] |158| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |158| 
        ADDB      ACC,#2                ; [CPU_] |158| 
        MOVL      XAR6,ACC              ; [CPU_] |158| 
        ADDB      XAR7,#8               ; [CPU_] |158| 
        RPT       #3
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 159,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | m_pQ->m_pElements[m_pQ->m_pEnd].anglet          = pElement->anglet;    
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |159| 
        MOVB      XAR0,#14              ; [CPU_] |159| 
        MOVB      XAR1,#8               ; [CPU_] |159| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |159| 
        MPYB      ACC,T,#18             ; [CPU_] |159| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |159| 
        MOVL      XAR6,ACC              ; [CPU_] |159| 
        MOVL      *+XAR6[6],XAR7        ; [CPU_] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 160,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | m_pQ->m_pElements[m_pQ->m_pEnd].r                       = pElement->r;
;     |  // r 用作速度                                                     
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |160| 
        MOVB      XAR0,#24              ; [CPU_] |160| 
        MPYB      ACC,T,#18             ; [CPU_] |160| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |160| 
        MOVB      XAR0,#8               ; [CPU_] |160| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |160| 
        MOVL      XAR6,ACC              ; [CPU_] |160| 
        MOVB      XAR1,#10              ; [CPU_] |160| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 161,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | m_pQ->m_pElements[m_pQ->m_pEnd].angle           = pElement->angle; // �
;     | ��心角 + 方向                                                      
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |161| 
        MOVB      XAR0,#26              ; [CPU_] |161| 
        MPYB      ACC,T,#18             ; [CPU_] |161| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |161| 
        MOVB      XAR0,#8               ; [CPU_] |161| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |161| 
        MOVL      XAR6,ACC              ; [CPU_] |161| 
        MOVB      XAR1,#12              ; [CPU_] |161| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 162,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | m_pQ->m_pElements[m_pQ->m_pEnd].arcs            = pElement->arcs;
;     |  // 长度, F_CA 表示周长                                          
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |162| 
        MOVB      XAR0,#28              ; [CPU_] |162| 
        MPYB      ACC,T,#18             ; [CPU_] |162| 
        MOVL      XAR7,*+XAR4[AR0]      ; [CPU_] |162| 
        MOVB      XAR0,#8               ; [CPU_] |162| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |162| 
        MOVL      XAR6,ACC              ; [CPU_] |162| 
        MOVB      XAR1,#14              ; [CPU_] |162| 
        MOVL      *+XAR6[AR1],XAR7      ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 163,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | m_pQ->m_pElements[m_pQ->m_pEnd].laserPwr        = pElement->laserPwr;  
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |163| 
        MOVB      XAR1,#8               ; [CPU_] |163| 
        MOVL      XAR7,XAR4             ; [CPU_] |163| 
        MPYB      ACC,T,#18             ; [CPU_] |163| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |163| 
        MOVL      XAR6,ACC              ; [CPU_] |163| 
        ADDB      XAR7,#39              ; [CPU_] |163| 
        MOVB      XAR0,#16              ; [CPU_] |163| 
        MOV       AL,*XAR7              ; [CPU_] |163| 
        MOV       *+XAR6[AR0],AL        ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 164,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | m_pQ->m_pElements[m_pQ->m_pEnd].Fun_V           = pElement->funpara; //
;     |  功能值                                                             
; 165 | //------- 弧圆 终点 -----------------------------------            
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |164| 
        MOVL      XAR7,XAR4             ; [CPU_] |164| 
        MOVB      XAR1,#8               ; [CPU_] |164| 
        MPYB      ACC,T,#18             ; [CPU_] |164| 
        ADDL      ACC,*+XAR5[AR1]       ; [CPU_] |164| 
        MOVL      XAR4,ACC              ; [CPU_] |164| 
        ADDB      XAR7,#40              ; [CPU_] |164| 
        MOVB      XAR0,#17              ; [CPU_] |164| 
        MOV       AL,*XAR7              ; [CPU_] |164| 
        MOV       *+XAR4[AR0],AL        ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 167,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | m_pQ->m_pEnd++;                                                        
;----------------------------------------------------------------------
        INC       *+XAR5[2]             ; [CPU_] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 170,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | return TRUE;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |170| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 171,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$44, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$44, DW_AT_TI_end_line(0xab)
	.dwattr $C$DW$44, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$44

	.sect	".text"
	.clink
	.global	_Curve_pQ_m_AppendA

$C$DW$52	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$52, DW_AT_name("Curve_pQ_m_AppendA")
	.dwattr $C$DW$52, DW_AT_low_pc(_Curve_pQ_m_AppendA)
	.dwattr $C$DW$52, DW_AT_high_pc(0x00)
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_Curve_pQ_m_AppendA")
	.dwattr $C$DW$52, DW_AT_external
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$52, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$52, DW_AT_TI_begin_line(0xb0)
	.dwattr $C$DW$52, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$52, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 177,column 1,is_stmt,address _Curve_pQ_m_AppendA,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_m_AppendA
$C$DW$53	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$53, DW_AT_name("pElement")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg12]

$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_name("m_pQ")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg14]

$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_name("linecnt")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_linecnt")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 176 | BOOL Curve_pQ_m_AppendA(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int  li
;     | necnt) // 插入首点。  注: pHpglLine 一定不能为 psHpglLine   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_m_AppendA           FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_m_AppendA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _pElement
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("pElement")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | lineAllcnt = 0;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_lineAllcnt       ; [CPU_U] 
        MOV       @_lineAllcnt,#0       ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | if(pElement->nCommandID == F_AA)                                       
;----------------------------------------------------------------------
        MOV       AH,*+XAR4[0]          ; [CPU_] |180| 
        CMPB      AH,#4                 ; [CPU_] |180| 
        B         $C$L5,NEQ             ; [CPU_] |180| 
        ; branchcc occurs ; [] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 182,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | linecnt = 5;    //  弧 则设为最大                                
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |182| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | return (Curve_pQ_m_Append(pElement,m_pQ,linecnt));                     
;----------------------------------------------------------------------
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_Curve_pQ_m_Append")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_Curve_pQ_m_Append   ; [CPU_] |184| 
        ; call occurs [#_Curve_pQ_m_Append] ; [] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 185,column 1,is_stmt,isa 0
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$52, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$52, DW_AT_TI_end_line(0xb9)
	.dwattr $C$DW$52, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$52

	.sect	".text"
	.clink
	.global	_FetchCurve_binLastPoint

$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("FetchCurve_binLastPoint")
	.dwattr $C$DW$59, DW_AT_low_pc(_FetchCurve_binLastPoint)
	.dwattr $C$DW$59, DW_AT_high_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_FetchCurve_binLastPoint")
	.dwattr $C$DW$59, DW_AT_external
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$59, DW_AT_TI_begin_line(0xbb)
	.dwattr $C$DW$59, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$59, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 188,column 1,is_stmt,address _FetchCurve_binLastPoint,isa 0

	.dwfde $C$DW$CIE, _FetchCurve_binLastPoint
$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_name("pLine")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_pLine")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg12]

$C$DW$61	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$61, DW_AT_name("m_pQ")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 187 | BOOL FetchCurve_binLastPoint(pHpglLine  pLine,PHPGLLINECURVE m_pQ) //�
;     | �: pHpglLine 一定不能为 psHpglLine                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FetchCurve_binLastPoint      FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_FetchCurve_binLastPoint:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pLine
$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("pLine")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_pLine")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _m_pQ
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("m_pQ")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg14]

;* AR2   assigned to _bFlag
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("bFlag")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_bFlag")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg8]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 189,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | int bFlag = TRUE;                                                      
;----------------------------------------------------------------------
        MOVB      XAR2,#1               ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 190,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | if(m_pQ->m_pEnd < 3) { ESTOP0; m_pQ->m_pEnd = 3; bFlag = FALSE; }
;     |  // 出错 ERROR                                                       
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[2]          ; [CPU_] |190| 
        CMPB      AH,#3                 ; [CPU_] |190| 
        B         $C$L6,GEQ             ; [CPU_] |190| 
        ; branchcc occurs ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 190,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | //-------- 其它 线 ------------------                               
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 190,column 34,is_stmt,isa 0
        MOVB      *+XAR5[2],#3,UNC      ; [CPU_] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 190,column 52,is_stmt,isa 0
        MOVB      XAR2,#0               ; [CPU_] |190| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 193,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | pLine->lastPos = m_pQ->m_pElements[m_pQ->m_pEnd-2].Pos;                
; 194 | if(m_pQ->m_pEnd == 3)   //首 点 角 空走 到位                    
;----------------------------------------------------------------------
        MOV       T,*+XAR5[2]           ; [CPU_] |193| 
        MOVB      XAR0,#8               ; [CPU_] |193| 
        MPYB      P,T,#18               ; [CPU_] |193| 
        MOVL      XAR6,XAR4             ; [CPU_] |193| 
        MOVL      ACC,P                 ; [CPU_] |193| 
        SUBB      ACC,#36               ; [CPU_] |193| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |193| 
        ADDB      ACC,#2                ; [CPU_] |193| 
        MOVL      XAR7,ACC              ; [CPU_] |193| 
        ADDB      XAR6,#4               ; [CPU_] |193| 
        RPT       #3
||     PREAD     *XAR6++,*XAR7         ; [CPU_] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 195,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 195 | pLine->angle0  = m_pQ->m_pElements[m_pQ->m_pEnd-1].anglet;  // 取  上
;     |  点 角 即可 ，首 点 角 空走 到位                           
; 196 | else                                                                   
; 197 | pLine->angle0  = m_pQ->m_pElements[m_pQ->m_pEnd-2].anglet; // 取 合 �
;     | �� 前 的 点 角                                                     
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[2]          ; [CPU_] |195| 
        CMPB      AH,#3                 ; [CPU_] |195| 
        B         $C$L7,NEQ             ; [CPU_] |195| 
        ; branchcc occurs ; [] |195| 
        MOV       T,*+XAR5[2]           ; [CPU_] |195| 
        MOVB      XAR0,#8               ; [CPU_] |195| 
        MPYB      P,T,#18               ; [CPU_] |195| 
        MOVL      ACC,P                 ; [CPU_] |195| 
        SUBB      ACC,#18               ; [CPU_] |195| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |195| 
        MOVL      XAR5,ACC              ; [CPU_] |195| 
        MOVL      ACC,*+XAR5[6]         ; [CPU_] |195| 
        B         $C$L8,UNC             ; [CPU_] |195| 
        ; branch occurs ; [] |195| 
$C$L7:    
        MOV       T,*+XAR5[2]           ; [CPU_] |195| 
        MOVB      XAR0,#8               ; [CPU_] |195| 
        MPYB      P,T,#18               ; [CPU_] |195| 
        MOVL      ACC,P                 ; [CPU_] |195| 
        SUBB      ACC,#36               ; [CPU_] |195| 
        ADDL      ACC,*+XAR5[AR0]       ; [CPU_] |195| 
        MOVL      XAR5,ACC              ; [CPU_] |195| 
        MOVL      ACC,*+XAR5[6]         ; [CPU_] |195| 
$C$L8:    
        MOVB      XAR0,#12              ; [CPU_] |195| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 200,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | return bFlag;                                                          
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |200| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 201,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$59, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$59, DW_AT_TI_end_line(0xc9)
	.dwattr $C$DW$59, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$59

	.sect	"RamFuncs"
	.clink
	.global	_Curve_pQ_Remove

$C$DW$66	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$66, DW_AT_name("Curve_pQ_Remove")
	.dwattr $C$DW$66, DW_AT_low_pc(_Curve_pQ_Remove)
	.dwattr $C$DW$66, DW_AT_high_pc(0x00)
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_Curve_pQ_Remove")
	.dwattr $C$DW$66, DW_AT_external
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$66, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$66, DW_AT_TI_begin_line(0xdc)
	.dwattr $C$DW$66, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$66, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 221,column 1,is_stmt,address _Curve_pQ_Remove,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_Remove
$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("m_pQ")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 220 | sHpglLine *Curve_pQ_Remove(PHPGLLINECURVE m_pQ)                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_Remove              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_Remove:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("m_pQ")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pElement
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("pElement")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg16]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 222,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 222 | sHpglLine  *pElement = 0L;                                             
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |222| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 223,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | if(m_pQ->m_pEnd == m_pQ->m_pHead) { return pElement;}                  
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |223| 
        CMP       AL,*+XAR4[2]          ; [CPU_] |223| 
        B         $C$L9,EQ              ; [CPU_] |223| 
        ; branchcc occurs ; [] |223| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 223,column 38,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | //pxline.hpglvel = HpglCurveVel[m_pQ->m_pHead];                        
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 225,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | pElement = &m_pQ->m_pElements[m_pQ->m_pHead++];                        
;----------------------------------------------------------------------
        MOV       T,*+XAR4[3]           ; [CPU_] |225| 
        MOVB      AL,#1                 ; [CPU_] |225| 
        MOVB      XAR0,#8               ; [CPU_] |225| 
        ADD       AL,T                  ; [CPU_] |225| 
        MOV       *+XAR4[3],AL          ; [CPU_] |225| 
        MPYB      ACC,T,#18             ; [CPU_] |225| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |225| 
        MOVL      XAR6,ACC              ; [CPU_] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 226,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | m_pQ->m_pPos = m_pQ->m_pHead;                                          
; 227 | // *pxline.pLine = pElement;                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |226| 
        MOV       *+XAR4[0],AL          ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 228,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | return pElement;                                                       
;----------------------------------------------------------------------
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 229,column 1,is_stmt,isa 0
        MOVL      XAR4,XAR6             ; [CPU_] |228| 
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$66, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$66, DW_AT_TI_end_line(0xe5)
	.dwattr $C$DW$66, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$66

	.sect	".text"
	.clink
	.global	_Curve_pQ_RemoveHead

$C$DW$71	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$71, DW_AT_name("Curve_pQ_RemoveHead")
	.dwattr $C$DW$71, DW_AT_low_pc(_Curve_pQ_RemoveHead)
	.dwattr $C$DW$71, DW_AT_high_pc(0x00)
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_Curve_pQ_RemoveHead")
	.dwattr $C$DW$71, DW_AT_external
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$71, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$71, DW_AT_TI_begin_line(0xf3)
	.dwattr $C$DW$71, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$71, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 244,column 1,is_stmt,address _Curve_pQ_RemoveHead,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_RemoveHead
$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_name("m_pQ")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 243 | psHpglLine Curve_pQ_RemoveHead(PHPGLLINECURVE m_pQ) // 取对应的 hpg
;     | l限速点                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_RemoveHead          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_RemoveHead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("m_pQ")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pElement
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("pElement")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg16]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 245,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | psHpglLine  pElement = 0L;                                             
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | if(m_pQ->m_pEnd == m_pQ->m_pHead) { return pElement; }                 
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |246| 
        CMP       AL,*+XAR4[2]          ; [CPU_] |246| 
        B         $C$L10,EQ             ; [CPU_] |246| 
        ; branchcc occurs ; [] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 246,column 38,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | //pxline.hpglvel = 0.0;                                                
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | pElement = &m_pQ->m_pElements[m_pQ->m_pHead++];                        
;----------------------------------------------------------------------
        MOV       T,*+XAR4[3]           ; [CPU_] |248| 
        MOVB      AL,#1                 ; [CPU_] |248| 
        MOVB      XAR0,#8               ; [CPU_] |248| 
        ADD       AL,T                  ; [CPU_] |248| 
        MOV       *+XAR4[3],AL          ; [CPU_] |248| 
        MPYB      ACC,T,#18             ; [CPU_] |248| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |248| 
        MOVL      XAR6,ACC              ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | m_pQ->m_pPos = m_pQ->m_pHead;                                          
; 250 | // *pxline.pLine = pElement;                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |249| 
        MOV       *+XAR4[0],AL          ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | return pElement;                                                       
;----------------------------------------------------------------------
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 252,column 1,is_stmt,isa 0
        MOVL      XAR4,XAR6             ; [CPU_] |251| 
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$71, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$71, DW_AT_TI_end_line(0xfc)
	.dwattr $C$DW$71, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$71

	.sect	".text"
	.clink
	.global	_Curve_pQ_Insert

$C$DW$76	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$76, DW_AT_name("Curve_pQ_Insert")
	.dwattr $C$DW$76, DW_AT_low_pc(_Curve_pQ_Insert)
	.dwattr $C$DW$76, DW_AT_high_pc(0x00)
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_Curve_pQ_Insert")
	.dwattr $C$DW$76, DW_AT_external
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$76, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$76, DW_AT_TI_begin_line(0xff)
	.dwattr $C$DW$76, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$76, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 256,column 1,is_stmt,address _Curve_pQ_Insert,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_Insert
$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_name("m_pQ")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg12]

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("pp")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_pp")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 255 | psHpglLine Curve_pQ_Insert(PHPGLLINECURVE m_pQ, psHpglLine pp) // 在 �
;     | �� 尾 加 入 一 点                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_Insert              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_Insert:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("m_pQ")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _pp
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("pp")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_pp")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg18]

;* AL    assigned to _pElement
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("pElement")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 257 | psHpglLine  pElement;                                                  
;----------------------------------------------------------------------
        MOVL      XAR7,XAR5             ; [CPU_] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | pElement = &m_pQ->m_pElements[m_pQ->m_pEnd++];                         
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |258| 
        MOV       T,*+XAR4[2]           ; [CPU_] |258| 
        MOVB      XAR0,#8               ; [CPU_] |258| 
        ADD       AL,T                  ; [CPU_] |258| 
        MOV       *+XAR4[2],AL          ; [CPU_] |258| 
        MPYB      ACC,T,#18             ; [CPU_] |258| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | *pElement = *pp;  //save                                               
;----------------------------------------------------------------------
        MOVL      XAR5,ACC              ; [CPU_] |259| 
        RPT       #17
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | return pElement;                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,ACC              ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 262,column 1,is_stmt,isa 0
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$76, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$76, DW_AT_TI_end_line(0x106)
	.dwattr $C$DW$76, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$76

	.sect	".text"
	.clink
	.global	_Curve_pQ_InsertHead

$C$DW$83	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$83, DW_AT_name("Curve_pQ_InsertHead")
	.dwattr $C$DW$83, DW_AT_low_pc(_Curve_pQ_InsertHead)
	.dwattr $C$DW$83, DW_AT_high_pc(0x00)
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_Curve_pQ_InsertHead")
	.dwattr $C$DW$83, DW_AT_external
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$83, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$83, DW_AT_TI_begin_line(0x109)
	.dwattr $C$DW$83, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$83, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 266,column 1,is_stmt,address _Curve_pQ_InsertHead,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_InsertHead
$C$DW$84	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$84, DW_AT_name("m_pQ")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg12]

$C$DW$85	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$85, DW_AT_name("pp")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_pp")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 265 | psHpglLine Curve_pQ_InsertHead(PHPGLLINECURVE m_pQ, psHpglLine pp) // �
;     | �� 线 首 加 入 一 点                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_InsertHead          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_InsertHead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("m_pQ")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _pp
$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("pp")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_pp")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg18]

;* AL    assigned to _pElement
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("pElement")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 267 | psHpglLine  pElement;                                                  
;----------------------------------------------------------------------
        MOVL      XAR7,XAR5             ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 268,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | if(m_pQ->m_pHead > 0) m_pQ->m_pHead--;                                 
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |268| 
        B         $C$L11,LEQ            ; [CPU_] |268| 
        ; branchcc occurs ; [] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 268,column 24,is_stmt,isa 0
        DEC       *+XAR4[3]             ; [CPU_] |268| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | pElement = &m_pQ->m_pElements[m_pQ->m_pHead];                          
;----------------------------------------------------------------------
        MOV       T,*+XAR4[3]           ; [CPU_] |269| 
        MOVB      XAR0,#8               ; [CPU_] |269| 
        MPYB      ACC,T,#18             ; [CPU_] |269| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | *pElement = *pp;  //save                                               
;----------------------------------------------------------------------
        MOVL      XAR5,ACC              ; [CPU_] |270| 
        RPT       #17
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | return pElement;                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,ACC              ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 272,column 1,is_stmt,isa 0
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$83, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$83, DW_AT_TI_end_line(0x110)
	.dwattr $C$DW$83, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$83

	.sect	"RamFuncs"
	.clink
	.global	_Get_pQ_Next

$C$DW$90	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$90, DW_AT_name("Get_pQ_Next")
	.dwattr $C$DW$90, DW_AT_low_pc(_Get_pQ_Next)
	.dwattr $C$DW$90, DW_AT_high_pc(0x00)
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_Get_pQ_Next")
	.dwattr $C$DW$90, DW_AT_external
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$90, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$90, DW_AT_TI_begin_line(0x114)
	.dwattr $C$DW$90, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$90, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 277,column 1,is_stmt,address _Get_pQ_Next,isa 0

	.dwfde $C$DW$CIE, _Get_pQ_Next
$C$DW$91	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$91, DW_AT_name("m_pQ")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 276 | psHpglLine Get_pQ_Next(PHPGLLINECURVE m_pQ)                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Get_pQ_Next                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Get_pQ_Next:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("m_pQ")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _pElement
$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("pElement")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_pElement")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 278 | psHpglLine  pElement;                                                  
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | if(m_pQ->m_pEnd == m_pQ->m_pHead) return 0;                            
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |279| 
        CMP       AL,*+XAR4[2]          ; [CPU_] |279| 
        B         $C$L12,NEQ            ; [CPU_] |279| 
        ; branchcc occurs ; [] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 279,column 36,is_stmt,isa 0
        MOVB      XAR4,#0               ; [CPU_] |279| 
        B         $C$L13,UNC            ; [CPU_] |279| 
        ; branch occurs ; [] |279| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 280,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | pElement = &m_pQ->m_pElements[m_pQ->m_pHead];                          
;----------------------------------------------------------------------
        MOV       T,*+XAR4[3]           ; [CPU_] |280| 
        MOVB      XAR0,#8               ; [CPU_] |280| 
        MPYB      ACC,T,#18             ; [CPU_] |280| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |280| 
        MOVL      XAR4,ACC              ; [CPU_] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 281,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | return pElement;                                                       
;----------------------------------------------------------------------
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 282,column 1,is_stmt,isa 0
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$90, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$90, DW_AT_TI_end_line(0x11a)
	.dwattr $C$DW$90, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$90

	.sect	".text"
	.clink
	.global	_Curve_pQ_Clear

$C$DW$95	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$95, DW_AT_name("Curve_pQ_Clear")
	.dwattr $C$DW$95, DW_AT_low_pc(_Curve_pQ_Clear)
	.dwattr $C$DW$95, DW_AT_high_pc(0x00)
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_Curve_pQ_Clear")
	.dwattr $C$DW$95, DW_AT_external
	.dwattr $C$DW$95, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$95, DW_AT_TI_begin_line(0x127)
	.dwattr $C$DW$95, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$95, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 296,column 1,is_stmt,address _Curve_pQ_Clear,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_Clear
$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("m_pQ")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 295 | void Curve_pQ_Clear(PHPGLLINECURVE m_pQ)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_Clear               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_Clear:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("m_pQ")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 297,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | m_pQ->m_pPos=1;                                                        
;----------------------------------------------------------------------
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |297| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 298,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | m_pQ->m_pEnd=1;                                                        
;----------------------------------------------------------------------
        MOVB      *+XAR4[2],#1,UNC      ; [CPU_] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 299,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | m_pQ->m_pHead=1;                                                       
;----------------------------------------------------------------------
        MOVB      *+XAR4[3],#1,UNC      ; [CPU_] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | m_pQ->m_pElements=HpglCurve;    //取曲线起始点                   
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |300| 
        MOVL      XAR5,#_HpglCurve      ; [CPU_U] |300| 
        MOVL      *+XAR4[AR0],XAR5      ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 301,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | lineAllcnt  = 0;        // 长度清 0                                 
;----------------------------------------------------------------------
        MOVW      DP,#_lineAllcnt       ; [CPU_U] 
        MOV       @_lineAllcnt,#0       ; [CPU_] |301| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 302,column 1,is_stmt,isa 0
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$95, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$95, DW_AT_TI_end_line(0x12e)
	.dwattr $C$DW$95, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$95

	.sect	".text"
	.clink
	.global	_Curve_pQ_IsEmpty

$C$DW$99	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$99, DW_AT_name("Curve_pQ_IsEmpty")
	.dwattr $C$DW$99, DW_AT_low_pc(_Curve_pQ_IsEmpty)
	.dwattr $C$DW$99, DW_AT_high_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_Curve_pQ_IsEmpty")
	.dwattr $C$DW$99, DW_AT_external
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$99, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$99, DW_AT_TI_begin_line(0x133)
	.dwattr $C$DW$99, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$99, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 308,column 1,is_stmt,address _Curve_pQ_IsEmpty,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_IsEmpty
$C$DW$100	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$100, DW_AT_name("m_pQ")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 307 | BOOL Curve_pQ_IsEmpty(PHPGLLINECURVE m_pQ)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_IsEmpty             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_IsEmpty:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("m_pQ")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 309,column 34,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | if(m_pQ->m_pHead==m_pQ->m_pEnd) return TRUE;                           
; 310 | else                            return FALSE;                          
;----------------------------------------------------------------------
        MOV       AH,*+XAR4[2]          ; [CPU_] |309| 
        MOVB      AL,#0                 ; [CPU_] |309| 
        CMP       AH,*+XAR4[3]          ; [CPU_] |309| 
        B         $C$L14,NEQ            ; [CPU_] |309| 
        ; branchcc occurs ; [] |309| 
        MOVB      AL,#1                 ; [CPU_] |309| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 311,column 1,is_stmt,isa 0
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$99, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$99, DW_AT_TI_end_line(0x137)
	.dwattr $C$DW$99, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$99

	.sect	".text"
	.clink
	.global	_Curve_pQ_GetNextID

$C$DW$103	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$103, DW_AT_name("Curve_pQ_GetNextID")
	.dwattr $C$DW$103, DW_AT_low_pc(_Curve_pQ_GetNextID)
	.dwattr $C$DW$103, DW_AT_high_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_Curve_pQ_GetNextID")
	.dwattr $C$DW$103, DW_AT_external
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$103, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$103, DW_AT_TI_begin_line(0x14b)
	.dwattr $C$DW$103, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$103, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 332,column 1,is_stmt,address _Curve_pQ_GetNextID,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_GetNextID
$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_name("m_pQ")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 331 | psHpglLine Curve_pQ_GetNextID(PHPGLLINECURVE m_pQ)
;     |          //取当前指针,并序号加1                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_GetNextID           FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_GetNextID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("m_pQ")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _sg
$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("sg")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 333 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 335,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);                                 
;----------------------------------------------------------------------
        MOV       T,*+XAR4[0]           ; [CPU_] |335| 
        MOVB      XAR0,#8               ; [CPU_] |335| 
        MPYB      ACC,T,#18             ; [CPU_] |335| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |335| 
        MOVL      XAR6,ACC              ; [CPU_] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | if(m_pQ->m_pPos < m_pQ->m_pEnd)                                        
; 337 |         m_pQ->m_pPos++;                                                
; 338 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[2]          ; [CPU_] |336| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |336| 
        B         $C$L15,GT             ; [CPU_] |336| 
        ; branchcc occurs ; [] |336| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 339,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | m_pQ->m_pPos = m_pQ->m_pEnd;                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[2]          ; [CPU_] |339| 
        MOV       *+XAR4[0],AL          ; [CPU_] |339| 
        B         $C$L16,UNC            ; [CPU_] |339| 
        ; branch occurs ; [] |339| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 337,column 3,is_stmt,isa 0
        INC       *+XAR4[0]             ; [CPU_] |337| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | return  sg;                                                            
;----------------------------------------------------------------------
        MOVL      XAR4,XAR6             ; [CPU_] |340| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 341,column 1,is_stmt,isa 0
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$103, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$103, DW_AT_TI_end_line(0x155)
	.dwattr $C$DW$103, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$103

	.sect	".text"
	.clink
	.global	_Curve_pQ_GetPreID

$C$DW$108	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$108, DW_AT_name("Curve_pQ_GetPreID")
	.dwattr $C$DW$108, DW_AT_low_pc(_Curve_pQ_GetPreID)
	.dwattr $C$DW$108, DW_AT_high_pc(0x00)
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_Curve_pQ_GetPreID")
	.dwattr $C$DW$108, DW_AT_external
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$108, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$108, DW_AT_TI_begin_line(0x157)
	.dwattr $C$DW$108, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$108, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 344,column 1,is_stmt,address _Curve_pQ_GetPreID,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_GetPreID
$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("m_pQ")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 343 | psHpglLine Curve_pQ_GetPreID(PHPGLLINECURVE m_pQ)                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_GetPreID            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_GetPreID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("m_pQ")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _sg
$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("sg")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 345 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 347,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);                                 
;----------------------------------------------------------------------
        MOV       T,*+XAR4[0]           ; [CPU_] |347| 
        MOVB      XAR0,#8               ; [CPU_] |347| 
        MPYB      ACC,T,#18             ; [CPU_] |347| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |347| 
        MOVL      XAR6,ACC              ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 348,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | if(m_pQ->m_pPos > m_pQ->m_pHead)                                       
; 349 |         m_pQ->m_pPos--;                                                
; 350 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |348| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |348| 
        B         $C$L17,LT             ; [CPU_] |348| 
        ; branchcc occurs ; [] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 351,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | m_pQ->m_pPos = m_pQ->m_pHead;                                          
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |351| 
        MOV       *+XAR4[0],AL          ; [CPU_] |351| 
        B         $C$L18,UNC            ; [CPU_] |351| 
        ; branch occurs ; [] |351| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 349,column 3,is_stmt,isa 0
        DEC       *+XAR4[0]             ; [CPU_] |349| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | return  sg;                                                            
;----------------------------------------------------------------------
        MOVL      XAR4,XAR6             ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 353,column 1,is_stmt,isa 0
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$108, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$108, DW_AT_TI_end_line(0x161)
	.dwattr $C$DW$108, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$108

	.sect	".text"
	.clink
	.global	_Curve_pQ_SetPos

$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("Curve_pQ_SetPos")
	.dwattr $C$DW$113, DW_AT_low_pc(_Curve_pQ_SetPos)
	.dwattr $C$DW$113, DW_AT_high_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_Curve_pQ_SetPos")
	.dwattr $C$DW$113, DW_AT_external
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$113, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$113, DW_AT_TI_begin_line(0x164)
	.dwattr $C$DW$113, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$113, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 357,column 1,is_stmt,address _Curve_pQ_SetPos,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_SetPos
$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_name("bHead")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_bHead")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg0]

$C$DW$115	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$115, DW_AT_name("m_pQ")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 356 | int  Curve_pQ_SetPos(BOOL bHead,PHPGLLINECURVE m_pQ)
;     |  //设置操作指针赶                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_SetPos              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_SetPos:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bHead
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("bHead")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_bHead")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg0]

;* AR4   assigned to _m_pQ
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("m_pQ")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 358,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | if(bHead) m_pQ->m_pPos=m_pQ->m_pHead;                                  
; 359 | else      m_pQ->m_pPos=m_pQ->m_pEnd;                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |358| 
        B         $C$L19,EQ             ; [CPU_] |358| 
        ; branchcc occurs ; [] |358| 
        MOV       AL,*+XAR4[3]          ; [CPU_] |358| 
        B         $C$L20,UNC            ; [CPU_] |358| 
        ; branch occurs ; [] |358| 
$C$L19:    
        MOV       AL,*+XAR4[2]          ; [CPU_] |358| 
$C$L20:    
        MOV       *+XAR4[0],AL          ; [CPU_] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | return  m_pQ->m_pPos;                           //返回当前指针   
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |360| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 361,column 1,is_stmt,isa 0
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$113, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$113, DW_AT_TI_end_line(0x169)
	.dwattr $C$DW$113, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$113

	.sect	"RamFuncs"
	.clink
	.global	_Curve_pQ_GetQueueLen

$C$DW$119	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$119, DW_AT_name("Curve_pQ_GetQueueLen")
	.dwattr $C$DW$119, DW_AT_low_pc(_Curve_pQ_GetQueueLen)
	.dwattr $C$DW$119, DW_AT_high_pc(0x00)
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_Curve_pQ_GetQueueLen")
	.dwattr $C$DW$119, DW_AT_external
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$119, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$119, DW_AT_TI_begin_line(0x16b)
	.dwattr $C$DW$119, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$119, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 364,column 1,is_stmt,address _Curve_pQ_GetQueueLen,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_GetQueueLen
$C$DW$120	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$120, DW_AT_name("m_pQ")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 363 | int  Curve_pQ_GetQueueLen(PHPGLLINECURVE m_pQ)  //取已插入的个数
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_GetQueueLen         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_GetQueueLen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("m_pQ")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 365 | int len;                                                               
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | len=m_pQ->m_pEnd-m_pQ->m_pHead;                                        
; 367 | //if(len<0) len = 0;    //                                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[2]          ; [CPU_] |366| 
        SUB       AL,*+XAR4[3]          ; [CPU_] |366| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | return len;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 369,column 1,is_stmt,isa 0
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$119, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$119, DW_AT_TI_end_line(0x171)
	.dwattr $C$DW$119, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$119

	.sect	".text"
	.clink
	.global	_Curve_pQ_GetEndID

$C$DW$123	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$123, DW_AT_name("Curve_pQ_GetEndID")
	.dwattr $C$DW$123, DW_AT_low_pc(_Curve_pQ_GetEndID)
	.dwattr $C$DW$123, DW_AT_high_pc(0x00)
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_Curve_pQ_GetEndID")
	.dwattr $C$DW$123, DW_AT_external
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$123, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$123, DW_AT_TI_begin_line(0x185)
	.dwattr $C$DW$123, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$123, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 390,column 1,is_stmt,address _Curve_pQ_GetEndID,isa 0

	.dwfde $C$DW$CIE, _Curve_pQ_GetEndID
$C$DW$124	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$124, DW_AT_name("m_pQ")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 389 | psHpglLine Curve_pQ_GetEndID(PHPGLLINECURVE m_pQ)                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Curve_pQ_GetEndID            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Curve_pQ_GetEndID:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _m_pQ
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("m_pQ")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_m_pQ")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _sg
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("sg")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_sg")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg12]

;* T     assigned to _sindex
$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("sindex")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_sindex")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 391 | psHpglLine sg;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 392,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | int sindex=m_pQ->m_pEnd;                                               
;----------------------------------------------------------------------
        MOV       T,*+XAR4[2]           ; [CPU_] |392| 
        MOV       AL,T                  ; [CPU_] |392| 
        B         $C$L21,LEQ            ; [CPU_] |392| 
        ; branchcc occurs ; [] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 394,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | if(sindex > 0) sindex--;                                               
;----------------------------------------------------------------------
        ADDB      AL,#-1                ; [CPU_] |394| 
        MOV       T,AL                  ; [CPU_] |394| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 395,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 395 | sg=&(m_pQ->m_pElements[sindex]);                                       
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |395| 
        MPYB      ACC,T,#18             ; [CPU_] |395| 
        ADDL      ACC,*+XAR4[AR0]       ; [CPU_] |395| 
        MOVL      XAR4,ACC              ; [CPU_] |395| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 396,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | return sg;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 397,column 1,is_stmt,isa 0
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$123, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$123, DW_AT_TI_end_line(0x18d)
	.dwattr $C$DW$123, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$123

	.sect	".text"
	.clink
	.global	_key_QUE_CLS

$C$DW$129	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$129, DW_AT_name("key_QUE_CLS")
	.dwattr $C$DW$129, DW_AT_low_pc(_key_QUE_CLS)
	.dwattr $C$DW$129, DW_AT_high_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_key_QUE_CLS")
	.dwattr $C$DW$129, DW_AT_external
	.dwattr $C$DW$129, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$129, DW_AT_TI_begin_line(0x236)
	.dwattr $C$DW$129, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$129, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 567,column 1,is_stmt,address _key_QUE_CLS,isa 0

	.dwfde $C$DW$CIE, _key_QUE_CLS
$C$DW$130	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$130, DW_AT_name("queue")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 566 | void key_QUE_CLS(Keyrecqueue * queue)                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _key_QUE_CLS                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_key_QUE_CLS:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _queue
$C$DW$131	.dwtag  DW_TAG_variable
	.dwattr $C$DW$131, DW_AT_name("queue")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 568 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |567| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 570,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |570| 
        ; call occurs [#_CPU_SR_Save] ; [] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 571,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | queue->pHead = queue->pEnd =0 ;                                        
;----------------------------------------------------------------------
        MOVB      AH,#0                 ; [CPU_] |571| 
        MOV       *+XAR1[1],AH          ; [CPU_] |571| 
        MOV       *+XAR1[0],AH          ; [CPU_] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 572,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$133, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |572| 
        ; call occurs [#_CPU_SR_Restore] ; [] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 573,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$129, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$129, DW_AT_TI_end_line(0x23d)
	.dwattr $C$DW$129, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$129

	.sect	".text"
	.clink
	.global	_IsKeyQueueEmpty

$C$DW$135	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$135, DW_AT_name("IsKeyQueueEmpty")
	.dwattr $C$DW$135, DW_AT_low_pc(_IsKeyQueueEmpty)
	.dwattr $C$DW$135, DW_AT_high_pc(0x00)
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_IsKeyQueueEmpty")
	.dwattr $C$DW$135, DW_AT_external
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$135, DW_AT_TI_begin_line(0x23f)
	.dwattr $C$DW$135, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$135, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 576,column 1,is_stmt,address _IsKeyQueueEmpty,isa 0

	.dwfde $C$DW$CIE, _IsKeyQueueEmpty
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("queue")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 575 | bool IsKeyQueueEmpty(Keyrecqueue * queue)                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsKeyQueueEmpty              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsKeyQueueEmpty:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _queue
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("queue")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 577 | if(queue->pHead == queue->pEnd )                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 579,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 579 | return true;                                                           
; 581 | else                                                                   
; 583 | return false;                                                          
;----------------------------------------------------------------------
        MOV       AH,*+XAR4[1]          ; [CPU_] |579| 
        MOVB      AL,#0                 ; [CPU_] |579| 
        CMP       AH,*+XAR4[0]          ; [CPU_] |579| 
        B         $C$L22,NEQ            ; [CPU_] |579| 
        ; branchcc occurs ; [] |579| 
        MOVB      AL,#1                 ; [CPU_] |579| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 585,column 1,is_stmt,isa 0
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$135, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$135, DW_AT_TI_end_line(0x249)
	.dwattr $C$DW$135, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$135

	.sect	".text"
	.clink
	.global	_key_QUE_get

$C$DW$139	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$139, DW_AT_name("key_QUE_get")
	.dwattr $C$DW$139, DW_AT_low_pc(_key_QUE_get)
	.dwattr $C$DW$139, DW_AT_high_pc(0x00)
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_key_QUE_get")
	.dwattr $C$DW$139, DW_AT_external
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$139, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$139, DW_AT_TI_begin_line(0x24d)
	.dwattr $C$DW$139, DW_AT_TI_begin_column(0x09)
	.dwattr $C$DW$139, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 590,column 1,is_stmt,address _key_QUE_get,isa 0

	.dwfde $C$DW$CIE, _key_QUE_get
$C$DW$140	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$140, DW_AT_name("queue")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 589 | ELEMENT key_QUE_get(Keyrecqueue * queue)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _key_QUE_get                  FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_key_QUE_get:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      P,XAR6                ; [CPU_] |590| 
;* AR0   assigned to _queue
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("queue")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg4]

$C$DW$142	.dwtag  DW_TAG_variable
	.dwattr $C$DW$142, DW_AT_name("e")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_e")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 591 | ELEMENT e;                                                             
;----------------------------------------------------------------------
        MOVL      XAR0,XAR4             ; [CPU_] |590| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 593,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | e=queue->value[queue->pHead++];                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |593| 
        MOVB      AL,#1                 ; [CPU_] |593| 
        SETC      SXM                   ; [CPU_] 
        MOV       AH,*+XAR0[0]          ; [CPU_] |593| 
        SUBB      XAR4,#4               ; [CPU_U] |593| 
        ADD       AL,AH                 ; [CPU_] |593| 
        MOVZ      AR4,AR4               ; [CPU_] |593| 
        MOV       *+XAR0[0],AL          ; [CPU_] |593| 
        MOV       ACC,AH << 2           ; [CPU_] |593| 
        ADDL      ACC,XAR0              ; [CPU_] |593| 
        ADDB      ACC,#2                ; [CPU_] |593| 
        MOVL      XAR7,ACC              ; [CPU_] |593| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |593| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 594,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 594 | queue->pHead=queue->pHead%MAXKEYSIZE;                                  
;----------------------------------------------------------------------
        MOVB      AH,#3                 ; [CPU_] |594| 
        MOV       AL,*+XAR0[0]          ; [CPU_] |594| 
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("I$$MOD")
	.dwattr $C$DW$143, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |594| 
        ; call occurs [#I$$MOD] ; [] |594| 
        MOV       *+XAR0[0],AL          ; [CPU_] |594| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 596,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 596 | return e;                                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |596| 
        SUBB      XAR4,#4               ; [CPU_U] |596| 
        MOVZ      AR7,AR4               ; [CPU_] |596| 
        MOVL      ACC,P                 ; [CPU_] 
        B         $C$L23,EQ             ; [CPU_] |596| 
        ; branchcc occurs ; [] |596| 
        MOVL      XAR4,P                ; [CPU_] 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |596| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 598,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$139, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$139, DW_AT_TI_end_line(0x256)
	.dwattr $C$DW$139, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$139

	.sect	".text"
	.clink
	.global	_key_QUE_put

$C$DW$145	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$145, DW_AT_name("key_QUE_put")
	.dwattr $C$DW$145, DW_AT_low_pc(_key_QUE_put)
	.dwattr $C$DW$145, DW_AT_high_pc(0x00)
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_key_QUE_put")
	.dwattr $C$DW$145, DW_AT_external
	.dwattr $C$DW$145, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$145, DW_AT_TI_begin_line(0x259)
	.dwattr $C$DW$145, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$145, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 602,column 1,is_stmt,address _key_QUE_put,isa 0

	.dwfde $C$DW$CIE, _key_QUE_put
$C$DW$146	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$146, DW_AT_name("queue")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg12]

$C$DW$147	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$147, DW_AT_name("e")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_e")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 601 | void key_QUE_put(Keyrecqueue * queue,ELEMENT e)                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _key_QUE_put                  FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_key_QUE_put:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR0   assigned to _queue
$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("queue")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg4]

;* AR7   assigned to _e
$C$DW$149	.dwtag  DW_TAG_variable
	.dwattr $C$DW$149, DW_AT_name("e")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_e")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg18]

$C$DW$150	.dwtag  DW_TAG_variable
	.dwattr $C$DW$150, DW_AT_name("e")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_e")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_breg20 -4]

        MOVZ      AR6,SP                ; [CPU_] |602| 
        MOVL      XAR7,XAR5             ; [CPU_] |602| 
        SUBB      XAR6,#4               ; [CPU_U] |602| 
        MOVZ      AR5,AR6               ; [CPU_] |602| 
        MOVL      XAR0,XAR4             ; [CPU_] |602| 
        RPT       #3
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |602| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 604,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | queue->value[queue->pEnd++]=e;                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |604| 
        MOVB      AL,#1                 ; [CPU_] |604| 
        SETC      SXM                   ; [CPU_] 
        MOV       AH,*+XAR0[1]          ; [CPU_] |604| 
        SUBB      XAR4,#4               ; [CPU_U] |604| 
        ADD       AL,AH                 ; [CPU_] |604| 
        MOVZ      AR7,AR4               ; [CPU_] |604| 
        MOV       *+XAR0[1],AL          ; [CPU_] |604| 
        MOV       ACC,AH << 2           ; [CPU_] |604| 
        ADDL      ACC,XAR0              ; [CPU_] |604| 
        ADDB      ACC,#2                ; [CPU_] |604| 
        MOVL      XAR4,ACC              ; [CPU_] |604| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 605,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 605 | queue->pEnd=queue->pEnd%MAXKEYSIZE;                                    
;----------------------------------------------------------------------
        MOVB      AH,#3                 ; [CPU_] |605| 
        MOV       AL,*+XAR0[1]          ; [CPU_] |605| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("I$$MOD")
	.dwattr $C$DW$151, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |605| 
        ; call occurs [#I$$MOD] ; [] |605| 
        MOV       *+XAR0[1],AL          ; [CPU_] |605| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 606,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 606 | if(queue->pHead == queue->pEnd )                                       
;----------------------------------------------------------------------
        MOV       AL,*+XAR0[1]          ; [CPU_] |606| 
        CMP       AL,*+XAR0[0]          ; [CPU_] |606| 
        B         $C$L24,NEQ            ; [CPU_] |606| 
        ; branchcc occurs ; [] |606| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 608,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 608 | queue->pHead++;                                                        
;----------------------------------------------------------------------
        INC       *+XAR0[0]             ; [CPU_] |608| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 609,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 609 | queue->pHead=queue->pHead%MAXKEYSIZE;                                  
; 611 | //------- 设置 键 标志 ----------                                 
;----------------------------------------------------------------------
        MOVB      AH,#3                 ; [CPU_] |609| 
        MOV       AL,*+XAR0[0]          ; [CPU_] |609| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("I$$MOD")
	.dwattr $C$DW$152, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |609| 
        ; call occurs [#I$$MOD] ; [] |609| 
        MOV       *+XAR0[0],AL          ; [CPU_] |609| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 612,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 612 | SetSem_Flg(0x0800); //Sem_Flg 0x0800                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#2048            ; [CPU_U] |612| 
        MOVL      ACC,XAR4              ; [CPU_] |612| 
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |612| 
        ; call occurs [#_SetSem_Flg] ; [] |612| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 613,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$145, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$145, DW_AT_TI_end_line(0x265)
	.dwattr $C$DW$145, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$145

	.sect	".text"
	.clink
	.global	_Data_QUE_new

$C$DW$155	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$155, DW_AT_name("Data_QUE_new")
	.dwattr $C$DW$155, DW_AT_low_pc(_Data_QUE_new)
	.dwattr $C$DW$155, DW_AT_high_pc(0x00)
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_Data_QUE_new")
	.dwattr $C$DW$155, DW_AT_external
	.dwattr $C$DW$155, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$155, DW_AT_TI_begin_line(0x26e)
	.dwattr $C$DW$155, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$155, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 623,column 1,is_stmt,address _Data_QUE_new,isa 0

	.dwfde $C$DW$CIE, _Data_QUE_new
$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_name("queue")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 622 | void Data_QUE_new(receivebufferqueue * queue)  // scia 文件接收区
;     | 清 0                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Data_QUE_new                 FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_Data_QUE_new:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _queue
$C$DW$157	.dwtag  DW_TAG_variable
	.dwattr $C$DW$157, DW_AT_name("queue")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _cpu_sr
$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("cpu_sr")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 624 | //int i; //j;                                                          
; 625 |      CPU_SR_ALLOC();                                                   
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |623| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 627,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 627 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |627| 
        ; call occurs [#_CPU_SR_Save] ; [] |627| 
        MOVZ      AR1,AL                ; [CPU_] |627| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 628,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | queue->receiveBuf[0].bExpand = 0;                                      
;----------------------------------------------------------------------
        MOV       *+XAR2[6],#0          ; [CPU_] |628| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 629,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | queue->pHead = queue->pEnd =0;                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |629| 
        MOV       *+XAR2[1],AL          ; [CPU_] |629| 
        MOV       *+XAR2[0],AL          ; [CPU_] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 630,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | queue->receiveBuf[0].Data_l = 0;                                       
;----------------------------------------------------------------------
        MOV       *+XAR2[5],#0          ; [CPU_] |630| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 631,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | queue->receiveBuf[0].len = 0;                                          
;----------------------------------------------------------------------
        MOV       *+XAR2[4],#0          ; [CPU_] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 632,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | queue->receiveBuf[0].RecBuf = SciaReceiveDataBuf1;                     
;----------------------------------------------------------------------
        MOVB      XAR0,#10              ; [CPU_] |632| 
        MOVL      XAR4,#_SciaReceiveDataBuf1 ; [CPU_U] |632| 
        MOVL      *+XAR2[AR0],XAR4      ; [CPU_] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 633,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 633 | memset(queue->receiveBuf[0].RecBuf,0,SCIARXBUFSIZE);                   
;----------------------------------------------------------------------
        MOVB      XAR0,#10              ; [CPU_] |633| 
        MOVL      XAR6,#6100            ; [CPU_U] |633| 
        MOVB      XAR5,#0               ; [CPU_] |633| 
        MOVL      ACC,XAR6              ; [CPU_] |633| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |633| 
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_name("_memset")
	.dwattr $C$DW$160, DW_AT_TI_call

        LCR       #_memset              ; [CPU_] |633| 
        ; call occurs [#_memset] ; [] |633| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 634,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | queue->receiveBuf[0].pExtraStr = 0;                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |634| 
        MOVB      ACC,#0                ; [CPU_] |634| 
        MOVL      *+XAR2[AR0],ACC       ; [CPU_] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 636,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | queue->receiveBuf[1].bExpand = 0;                                      
;----------------------------------------------------------------------
        MOVB      XAR0,#16              ; [CPU_] |636| 
        MOV       *+XAR2[AR0],#0        ; [CPU_] |636| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 637,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | queue->receiveBuf[1].Data_l = 0;                                       
;----------------------------------------------------------------------
        MOVB      XAR0,#15              ; [CPU_] |637| 
        MOV       *+XAR2[AR0],#0        ; [CPU_] |637| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 638,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 638 | queue->receiveBuf[1].len = 0;                                          
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |638| 
        MOV       *+XAR2[AR0],#0        ; [CPU_] |638| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 639,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 639 | queue->receiveBuf[1].RecBuf = SciaReceiveDataBuf2;                     
;----------------------------------------------------------------------
        MOVB      XAR0,#20              ; [CPU_] |639| 
        MOVL      XAR4,#_SciaReceiveDataBuf2 ; [CPU_U] |639| 
        MOVL      *+XAR2[AR0],XAR4      ; [CPU_] |639| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 640,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 640 | memset(queue->receiveBuf[1].RecBuf,0,SCIARXBUFSIZE);                   
;----------------------------------------------------------------------
        MOVB      XAR0,#20              ; [CPU_] |640| 
        MOVL      XAR6,#6100            ; [CPU_U] |640| 
        MOVB      XAR5,#0               ; [CPU_] |640| 
        MOVL      ACC,XAR6              ; [CPU_] |640| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |640| 
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_name("_memset")
	.dwattr $C$DW$161, DW_AT_TI_call

        LCR       #_memset              ; [CPU_] |640| 
        ; call occurs [#_memset] ; [] |640| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 641,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 641 | queue->receiveBuf[1].pExtraStr = 0;                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |641| 
        MOVB      ACC,#0                ; [CPU_] |641| 
        MOVL      *+XAR2[AR0],ACC       ; [CPU_] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 643,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | SciaRx_NotFile_cmd.bExpand = 1;                                        
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRx_NotFile_cmd+4 ; [CPU_U] 
        MOVB      @_SciaRx_NotFile_cmd+4,#1,UNC ; [CPU_] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 644,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 644 | SciaRx_NotFile_cmd.pExtraStr = (unsigned char *)0;                     
;----------------------------------------------------------------------
        MOVL      @_SciaRx_NotFile_cmd+6,ACC ; [CPU_] |644| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 645,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 645 | SciaRx_NotFile_cmd.RecBuf = SciaReceiveDataBuf3;  //2500 SciaRx_NotFile
;     | _cmd                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_SciaReceiveDataBuf3 ; [CPU_U] |645| 
        MOVL      @_SciaRx_NotFile_cmd+8,XAR4 ; [CPU_] |645| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 647,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |647| 
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |647| 
        ; call occurs [#_CPU_SR_Restore] ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 648,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$155, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$155, DW_AT_TI_end_line(0x288)
	.dwattr $C$DW$155, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$155

	.sect	".text"
	.clink
	.global	_GetDataFrame

$C$DW$164	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$164, DW_AT_name("GetDataFrame")
	.dwattr $C$DW$164, DW_AT_low_pc(_GetDataFrame)
	.dwattr $C$DW$164, DW_AT_high_pc(0x00)
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_GetDataFrame")
	.dwattr $C$DW$164, DW_AT_external
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$164, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$164, DW_AT_TI_begin_line(0x298)
	.dwattr $C$DW$164, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$164, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 665,column 1,is_stmt,address _GetDataFrame,isa 0

	.dwfde $C$DW$CIE, _GetDataFrame
$C$DW$165	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$165, DW_AT_name("queue")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 664 | bufferqueue * GetDataFrame(receivebufferqueue * queue)  // 不移指针
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetDataFrame                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetDataFrame:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _queue
$C$DW$166	.dwtag  DW_TAG_variable
	.dwattr $C$DW$166, DW_AT_name("queue")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _pbuf
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("pbuf")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_pbuf")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 666,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 666 | bufferqueue *pbuf =  &queue->receiveBuf[queue->pHead];                 
;----------------------------------------------------------------------
        MOV       T,*+XAR4[0]           ; [CPU_] |666| 
        MPYB      ACC,T,#10             ; [CPU_] |666| 
        ADDL      ACC,XAR4              ; [CPU_] |666| 
        ADDB      ACC,#2                ; [CPU_] |666| 
        MOVL      XAR4,ACC              ; [CPU_] |666| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 668,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 668 | if(pbuf->pExtraStr != (unsigned char *)0 && SciaRx_NotFile_cmd.pExtraSt
;     | r != (unsigned char *)0  ) // 两个都不为                          
; 670 |         ESTOP0; // 两个都不为 0， 可能有错误                
; 671 |         //printf(" RecBuf_Both_Full Err. ");                           
; 672 |         return  pbuf;                                                  
; 674 | else if(pbuf->pExtraStr != (unsigned char *)0)                         
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[6]         ; [CPU_] |668| 
        B         $C$L25,EQ             ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
        MOVW      DP,#_SciaRx_NotFile_cmd+6 ; [CPU_U] 
        MOVL      ACC,@_SciaRx_NotFile_cmd+6 ; [CPU_] |668| 
        B         $C$L27,NEQ            ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 676,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 676 | return pbuf;                                                           
; 678 | else if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0 )           
; 680 | return &SciaRx_NotFile_cmd;                                            
; 681 | }else{                                                                 
; 682 | return (bufferqueue *)0;                                               
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[6]         ; [CPU_] |676| 
        B         $C$L28,NEQ            ; [CPU_] |676| 
        ; branchcc occurs ; [] |676| 
        MOVW      DP,#_SciaRx_NotFile_cmd+6 ; [CPU_U] 
        MOVL      ACC,@_SciaRx_NotFile_cmd+6 ; [CPU_] |676| 
        B         $C$L26,EQ             ; [CPU_] |676| 
        ; branchcc occurs ; [] |676| 
        MOVL      XAR4,#_SciaRx_NotFile_cmd ; [CPU_U] |676| 
        B         $C$L28,UNC            ; [CPU_] |676| 
        ; branch occurs ; [] |676| 
$C$L26:    
        MOVB      XAR4,#0               ; [CPU_] |676| 
        B         $C$L28,UNC            ; [CPU_] |676| 
        ; branch occurs ; [] |676| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 670,column 3,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 672,column 3,is_stmt,isa 0
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 684,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$168	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$168, DW_AT_low_pc(0x00)
	.dwattr $C$DW$168, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$164, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$164, DW_AT_TI_end_line(0x2ac)
	.dwattr $C$DW$164, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$164

	.sect	"RamFuncs"
	.clink
	.global	_GetQueueEndPoint

$C$DW$169	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$169, DW_AT_name("GetQueueEndPoint")
	.dwattr $C$DW$169, DW_AT_low_pc(_GetQueueEndPoint)
	.dwattr $C$DW$169, DW_AT_high_pc(0x00)
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_GetQueueEndPoint")
	.dwattr $C$DW$169, DW_AT_external
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$169, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$169, DW_AT_TI_begin_line(0x2af)
	.dwattr $C$DW$169, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$169, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 688,column 1,is_stmt,address _GetQueueEndPoint,isa 0

	.dwfde $C$DW$CIE, _GetQueueEndPoint
$C$DW$170	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$170, DW_AT_name("queue")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 687 | bufferqueue *GetQueueEndPoint(receivebufferqueue * queue)  // 不移指
;     | 针                                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueEndPoint             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueEndPoint:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _queue
$C$DW$171	.dwtag  DW_TAG_variable
	.dwattr $C$DW$171, DW_AT_name("queue")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 689,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 689 | return &queue->receiveBuf[queue->pEnd];                                
;----------------------------------------------------------------------
        MOV       T,*+XAR4[1]           ; [CPU_] |689| 
        MPYB      ACC,T,#10             ; [CPU_] |689| 
        ADDL      ACC,XAR4              ; [CPU_] |689| 
        ADDB      ACC,#2                ; [CPU_] |689| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 690,column 1,is_stmt,isa 0
        MOVL      XAR4,ACC              ; [CPU_] |689| 
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$169, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$169, DW_AT_TI_end_line(0x2b2)
	.dwattr $C$DW$169, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$169

	.sect	"RamFuncs"
	.clink
	.global	_MoveQUEDataP

$C$DW$173	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$173, DW_AT_name("MoveQUEDataP")
	.dwattr $C$DW$173, DW_AT_low_pc(_MoveQUEDataP)
	.dwattr $C$DW$173, DW_AT_high_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_MoveQUEDataP")
	.dwattr $C$DW$173, DW_AT_external
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$173, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$173, DW_AT_TI_begin_line(0x2b7)
	.dwattr $C$DW$173, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$173, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 696,column 1,is_stmt,address _MoveQUEDataP,isa 0

	.dwfde $C$DW$CIE, _MoveQUEDataP
$C$DW$174	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$174, DW_AT_name("queue")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg12]

$C$DW$175	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$175, DW_AT_name("pOld")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_pOld")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 695 | int MoveQUEDataP(receivebufferqueue * queue,int *pOld)                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MoveQUEDataP                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MoveQUEDataP:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR0   assigned to _queue
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("queue")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_queue")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg4]

;* PL    assigned to _pOld
$C$DW$177	.dwtag  DW_TAG_variable
	.dwattr $C$DW$177, DW_AT_name("pOld")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_pOld")
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$177, DW_AT_location[DW_OP_reg2]

        MOVL      XAR0,XAR4             ; [CPU_] |696| 
        MOVL      P,XAR5                ; [CPU_] |696| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 697,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 697 | *pOld = queue->pEnd;                                                   
;----------------------------------------------------------------------
        MOV       AL,*+XAR0[1]          ; [CPU_] |697| 
        MOV       *+XAR5[0],AL          ; [CPU_] |697| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 698,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 698 | queue->pEnd++;                                                         
;----------------------------------------------------------------------
        INC       *+XAR0[1]             ; [CPU_] |698| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 699,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 699 | queue->pEnd=queue->pEnd%DATAMAXKEYSIZE;                                
;----------------------------------------------------------------------
        MOVB      AH,#2                 ; [CPU_] |699| 
        MOV       AL,*+XAR0[1]          ; [CPU_] |699| 
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("I$$MOD")
	.dwattr $C$DW$178, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |699| 
        ; call occurs [#I$$MOD] ; [] |699| 
        MOV       *+XAR0[1],AL          ; [CPU_] |699| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 701,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 701 | if(queue->pHead == queue->pEnd )                                       
;----------------------------------------------------------------------
        MOV       AL,*+XAR0[1]          ; [CPU_] |701| 
        CMP       AL,*+XAR0[0]          ; [CPU_] |701| 
        B         $C$L29,NEQ            ; [CPU_] |701| 
        ; branchcc occurs ; [] |701| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 703,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 703 | queue->pEnd = *pOld; // 恢复                                         
;----------------------------------------------------------------------
        MOVL      XAR7,P                ; [CPU_] 
        MOV       AL,*XAR7              ; [CPU_] |703| 
        MOV       *+XAR0[1],AL          ; [CPU_] |703| 
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 704,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 704 | return FALSE;// 无空间则覆盖以前数据                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |704| 
        B         $C$L30,UNC            ; [CPU_] |704| 
        ; branch occurs ; [] |704| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 706,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 706 | else           return TRUE;                                            
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |706| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/src/QueueClass.c",line 707,column 1,is_stmt,isa 0
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$173, DW_AT_TI_end_file("F:/iECHO_LASER_cut/src/QueueClass.c")
	.dwattr $C$DW$173, DW_AT_TI_end_line(0x2c3)
	.dwattr $C$DW$173, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$173

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_SciaReceiveDataBuf1
	.global	_CPU_SR_Restore
	.global	_SciaReceiveDataBuf3
	.global	_SciaReceiveDataBuf2
	.global	_SetSem_Flg
	.global	_CPU_SR_Save
	.global	_memset
	.global	_SciaRx_NotFile_cmd
	.global	I$$MOD

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("KoryCutter2DPos")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x04)
$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$180, DW_AT_name("LxPos")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_LxPos")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$181, DW_AT_name("LyPos")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_LyPos")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21

$C$DW$T$34	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$34, DW_AT_name("Cutter2DPos")
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("_ELEMENTObj")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x04)
$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$182, DW_AT_name("bType")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_bType")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$183, DW_AT_name("keyvalue")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_keyvalue")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$184, DW_AT_name("handlex")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_handlex")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$185, DW_AT_name("handley")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_handley")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("ELEMENT")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)


$C$DW$T$32	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$T$32, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x0c)
$C$DW$186	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$186, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$32

$C$DW$T$40	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$T$40, DW_AT_address_class(0x20)


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("_HPGLLINECURVE")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x0a)
$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$187, DW_AT_name("m_pPos")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_m_pPos")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$188, DW_AT_name("m_nMaxElements")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_m_nMaxElements")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$189, DW_AT_name("m_pEnd")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_m_pEnd")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$190, DW_AT_name("m_pHead")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_m_pHead")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$191, DW_AT_name("Hpglvel")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_Hpglvel")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$192, DW_AT_name("Hpglacc")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_Hpglacc")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$193, DW_AT_name("m_pElements")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_m_pElements")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25

$C$DW$T$43	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$43, DW_AT_name("HPGLLINECURVE")
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)

$C$DW$T$44	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$44, DW_AT_address_class(0x20)

$C$DW$T$45	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$45, DW_AT_name("PHPGLLINECURVE")
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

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

$C$DW$T$26	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$26, DW_AT_address_class(0x20)


$C$DW$T$59	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)
$C$DW$194	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$59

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

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$61	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$61, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$72	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$72, DW_AT_name("U16")
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)

$C$DW$T$75	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$75, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("I32")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("i32")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$73	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$73, DW_AT_name("U32")
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$73, DW_AT_language(DW_LANG_C)

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("size_t")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)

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


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("_bufferqueue")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x0a)
$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$195, DW_AT_name("cmd")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$196, DW_AT_name("opera")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_opera")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$197, DW_AT_name("len")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$198, DW_AT_name("Data_l")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_Data_l")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$199, DW_AT_name("bExpand")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$200, DW_AT_name("pExtraStr")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_pExtraStr")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$201, DW_AT_name("RecBuf")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_RecBuf")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27

$C$DW$T$28	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$28, DW_AT_name("bufferqueue")
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)


$C$DW$T$29	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x14)
$C$DW$202	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$202, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$29

$C$DW$T$84	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$84, DW_AT_address_class(0x20)


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("_receivebufferqueue")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x16)
$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$203, DW_AT_name("pHead")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_pHead")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$204, DW_AT_name("pEnd")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_pEnd")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$205, DW_AT_name("receiveBuf")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_receiveBuf")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("receivebufferqueue")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

$C$DW$T$57	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$T$57, DW_AT_address_class(0x20)


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("_recqueue")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x0e)
$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$206, DW_AT_name("pHead")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_pHead")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$207, DW_AT_name("pEnd")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_pEnd")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$208, DW_AT_name("value")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33

$C$DW$T$37	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$37, DW_AT_name("Keyrecqueue")
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$37, DW_AT_language(DW_LANG_C)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("kHpglLine")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x2a)
$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$209, DW_AT_name("nCommandID")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$210, DW_AT_name("SpNum")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$211, DW_AT_name("PenSocket")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_PenSocket")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$212, DW_AT_name("BladeIndex")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$213, DW_AT_name("lastPos")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_lastPos")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$214, DW_AT_name("Pos")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_Pos")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$215, DW_AT_name("angle0")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_angle0")
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$216, DW_AT_name("anglet")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_anglet")
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$217, DW_AT_name("dtangle")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_dtangle")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$218, DW_AT_name("TuDu")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_TuDu")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$219, DW_AT_name("centerx")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_centerx")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$220, DW_AT_name("centery")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_centery")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$221, DW_AT_name("r")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_r")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$222, DW_AT_name("angle")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_angle")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$223, DW_AT_name("arcs")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$224, DW_AT_name("Arcangle0")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_Arcangle0")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$225, DW_AT_name("Pointvel")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_Pointvel")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$226, DW_AT_name("vel")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$227, DW_AT_name("acc")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$228, DW_AT_name("bSacc")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$229, DW_AT_name("laserPwr")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_laserPwr")
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x27]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$230, DW_AT_name("funpara")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_funpara")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35

$C$DW$T$88	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$88, DW_AT_name("HpglLine")
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$88, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$64, DW_AT_address_class(0x20)

$C$DW$T$65	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$65, DW_AT_name("pHpglLine")
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$T$65, DW_AT_language(DW_LANG_C)


$C$DW$T$36	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$36, DW_AT_name("short_kHpglLine")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x12)
$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$231, DW_AT_name("nCommandID")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$232, DW_AT_name("SpNum")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$233, DW_AT_name("Pos")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_Pos")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$234, DW_AT_name("anglet")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_anglet")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$235, DW_AT_name("hpglvel")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_hpglvel")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$236, DW_AT_name("r")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_r")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$237, DW_AT_name("angle")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_angle")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$238, DW_AT_name("arcs")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$239, DW_AT_name("laserPwr")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_laserPwr")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$240, DW_AT_name("Fun_V")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_Fun_V")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36

$C$DW$T$23	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$T$23, DW_AT_address_class(0x20)

$C$DW$T$24	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$24, DW_AT_name("psHpglLine")
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)

$C$DW$T$94	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$94, DW_AT_name("sHpglLine")
	.dwattr $C$DW$T$94, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$T$94, DW_AT_language(DW_LANG_C)

$C$DW$T$95	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_address_class(0x20)


$C$DW$T$97	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$97, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$97, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x4d58)
$C$DW$241	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$241, DW_AT_upper_bound(0x44b)

	.dwendtag $C$DW$T$97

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

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("AL")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg0]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("AH")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg1]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("PL")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_reg2]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("PH")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg3]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("SP")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg20]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("XT")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg21]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("T")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg22]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("ST0")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_reg23]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("ST1")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg24]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("PC")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg25]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("RPC")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg26]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("FP")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg28]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("DP")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg29]

$C$DW$255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$255, DW_AT_name("SXM")
	.dwattr $C$DW$255, DW_AT_location[DW_OP_reg30]

$C$DW$256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$256, DW_AT_name("PM")
	.dwattr $C$DW$256, DW_AT_location[DW_OP_reg31]

$C$DW$257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$257, DW_AT_name("OVM")
	.dwattr $C$DW$257, DW_AT_location[DW_OP_regx 0x20]

$C$DW$258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$258, DW_AT_name("PAGE0")
	.dwattr $C$DW$258, DW_AT_location[DW_OP_regx 0x21]

$C$DW$259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$259, DW_AT_name("AMODE")
	.dwattr $C$DW$259, DW_AT_location[DW_OP_regx 0x22]

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("INTM")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_regx 0x23]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("IFR")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_regx 0x24]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("IER")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_regx 0x25]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("V")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_regx 0x26]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("VOL")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("AR0")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_reg4]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("XAR0")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_reg5]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("AR1")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_reg6]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("XAR1")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_reg7]

$C$DW$270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$270, DW_AT_name("AR2")
	.dwattr $C$DW$270, DW_AT_location[DW_OP_reg8]

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("XAR2")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_reg9]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("AR3")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_reg10]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("XAR3")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_reg11]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("AR4")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_reg12]

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("XAR4")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_reg13]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("AR5")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg14]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("XAR5")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg15]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("AR6")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_reg16]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("XAR6")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_reg17]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("AR7")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg18]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("XAR7")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_reg19]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("R0HL")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("R0H")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("R1HL")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$285, DW_AT_name("R1H")
	.dwattr $C$DW$285, DW_AT_location[DW_OP_regx 0x30]

$C$DW$286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$286, DW_AT_name("R2HL")
	.dwattr $C$DW$286, DW_AT_location[DW_OP_regx 0x33]

$C$DW$287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$287, DW_AT_name("R2H")
	.dwattr $C$DW$287, DW_AT_location[DW_OP_regx 0x34]

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("R3HL")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_regx 0x37]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("R3H")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_regx 0x38]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("R4HL")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("R4H")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("R5HL")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("R5H")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_regx 0x40]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("R6HL")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_regx 0x43]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("R6H")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_regx 0x44]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("R7HL")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_regx 0x47]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("R7H")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_regx 0x48]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("RBL")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_regx 0x49]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("RB")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("STFL")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_regx 0x27]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("STF")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_regx 0x28]

$C$DW$302	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$302, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

