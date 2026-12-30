;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:05 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ssprintf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$110)

$C$DW$3	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("DelAlarm")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_DelAlarm")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)

$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$4


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("canSend")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_canSend")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$71)

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$102)

	.dwendtag $C$DW$7


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("memcmp")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_memcmp")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$114)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$114)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$104)

	.dwendtag $C$DW$10


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("SetAlarm")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$33)

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$13)

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$108)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$13)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$14


$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("memset")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_memset")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external
$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$3)

$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$104)

	.dwendtag $C$DW$20


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("_setODentry")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("__setODentry")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$33)

$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$11)

$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$6)

$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$3)

$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$57)

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$6)

$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$24


$C$DW$32	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$32, DW_AT_name("_getODentry")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("__getODentry")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$32, DW_AT_declaration
	.dwattr $C$DW$32, DW_AT_external
$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$33)

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$11)

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$6)

$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$3)

$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$57)

$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$25)

$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$6)

$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$32


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$33)

$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$11)

$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$57)

$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$76)

	.dwendtag $C$DW$41

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/pdo.if F:/iECHO_LASER_cut/realease/pdo.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\131842 
	.sect	".text"
	.clink
	.global	_buildPDO

$C$DW$46	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$46, DW_AT_name("buildPDO")
	.dwattr $C$DW$46, DW_AT_low_pc(_buildPDO)
	.dwattr $C$DW$46, DW_AT_high_pc(0x00)
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_buildPDO")
	.dwattr $C$DW$46, DW_AT_external
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$46, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$46, DW_AT_TI_begin_line(0x38)
	.dwattr $C$DW$46, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$46, DW_AT_TI_max_frame_size(-34)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 57,column 1,is_stmt,address _buildPDO,isa 0

	.dwfde $C$DW$CIE, _buildPDO
$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_name("d")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg12]

$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_name("numPdo")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_numPdo")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg0]

$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_name("pdo")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
;  56 | UNS8 buildPDO (CO_Data * d, UNS8 numPdo, Message * pdo) // ³¬³ö 8bytes
;     | µÄ»áÎÞÐ§ , Ê¹ÓÃ ¶ÔÏó×Öµä Ìî³ä                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _buildPDO                     FR SIZE:  32           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter, 18 Auto,  8 SOE     *
;***************************************************************

_buildPDO:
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
        ADDB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -34
;* AR4   assigned to _d
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("d")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _numPdo
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("numPdo")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_numPdo")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg18]

;* AR2   assigned to _pdo
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("pdo")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_reg8]

;* AR5   assigned to _TPDO_com
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("TPDO_com")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_TPDO_com")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg14]

;* AR3   assigned to _TPDO_map
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("TPDO_map")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_TPDO_map")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg10]

$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("prp_j")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_prp_j")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_breg20 -19]

$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("offset")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_breg20 -22]

$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("pMappingCount")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_pMappingCount")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_breg20 -24]

$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("dataType")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_breg20 -7]

;* AR4   assigned to _pMappingParameter
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("pMappingParameter")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_pMappingParameter")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _index
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("index")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _Size
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("Size")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_Size")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg6]

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("ByteSize")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_ByteSize")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_breg20 -10]

;* AH    assigned to _subIndex
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("subIndex")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg1]

$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("tmp")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_breg20 -18]

        MOV32     R4H,XAR4              ; [CPU_] |57| 
        MOVZ      AR7,AL                ; [CPU_] |57| 
        MOVL      XAR2,XAR5             ; [CPU_] |57| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 58,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
;  58 | const indextable *TPDO_com = d->objdict + d->firstIndex->PDO_TRS + numP
;     | do;    // Í¨ÐÅ ²ÎÊý                                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |58| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |58| 
        MOVU      ACC,*+XAR5[4]         ; [CPU_] |58| 
        ADDU      ACC,AR7               ; [CPU_] |58| 
        LSL       ACC,2                 ; [CPU_] |58| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |58| 
        MOVL      XAR5,ACC              ; [CPU_] |58| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 59,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | const indextable *TPDO_map = d->objdict + d->firstIndex->PDO_TRS_MAP +
;     | numPdo;// Ó°Éä ²ÎÊý                                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |59| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |59| 
        MOVU      ACC,*+XAR6[5]         ; [CPU_] |59| 
        ADDU      ACC,AR7               ; [CPU_] |59| 
        LSL       ACC,2                 ; [CPU_] |59| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |59| 
        MOVL      XAR3,ACC              ; [CPU_] |59| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 61,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
;  61 | UNS8 prp_j = 0x00;                                                     
;----------------------------------------------------------------------
        MOV       *-SP[19],#0           ; [CPU_] |61| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 62,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
;  62 | UNS32 offset = 0x00000000;                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |62| 
        MOVL      *-SP[22],ACC          ; [CPU_] |62| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 63,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | const UNS8 *pMappingCount = (UNS8 *) TPDO_map->pSubindex[0].pObject; //
;     |  Ó¦ÓÃ²ÎÊý ¸öÊý                                                         
;  64 |       // È¡ cob_id ÌîÈë pdo, ³õÖµÓÉ setNodeId ÊµÏÖ                     
;----------------------------------------------------------------------
        MOVL      XAR4,*+XAR3[0]        ; [CPU_] |63| 
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |63| 
        MOVL      *-SP[24],ACC          ; [CPU_] |63| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 65,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  65 | pdo->cob_id = (UNS16) UNS16_LE(*(UNS32*)TPDO_com->pSubindex[1].pObject
;     | & 0x7FF); // ÌîÈë cob_id                                               
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |65| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |65| 
        MOVL      XAR4,ACC              ; [CPU_] |65| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |65| 
        AND       AL,*+XAR4[0],#0x07ff  ; [CPU_] |65| 
        MOV       *+XAR2[0],AL          ; [CPU_] |65| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 66,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | pdo->rtr = NOT_A_REQUEST; // ÌîÈë rtr , ·ÇÔ¶³Ì                         
;  68 | MSG_WAR (0x3009, "  PDO CobId is : ", *(UNS32 *) TPDO_com->pSubindex[1]
;     | .pObject);                                                             
;  69 | MSG_WAR (0x300D, "  Number of objects mapped : ", *pMappingCount);     
;  71 | do                                                                     
;  73 |     UNS8 dataType;            /* Unused */                             
;----------------------------------------------------------------------
        MOV       *+XAR2[1],#0          ; [CPU_] |66| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 74,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | UNS8 tmp[] = { 0, 0, 0, 0, 0, 0, 0, 0 };  /* temporary space to hold bi
;     | ts */                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |74| 
        SUBB      XAR4,#18              ; [CPU_U] |74| 
        MOVZ      AR4,AR4               ; [CPU_] |74| 
        RPT       #7
||     MOV       *XAR4++,#0            ; [CPU_] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 77,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
;  77 | UNS32 *pMappingParameter =  (UNS32 *) TPDO_map->pSubindex[prp_j + 1].pO
;     | bject;  // È¡Ó°Éä ¶ÔÏó                                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |77| 
        MOV       T,#6                  ; [CPU_] |77| 
        ADD       AL,*-SP[19]           ; [CPU_] |77| 
        MPYXU     ACC,T,AL              ; [CPU_] |77| 
        ADDL      ACC,*+XAR3[0]         ; [CPU_] |77| 
        MOVL      XAR4,ACC              ; [CPU_] |77| 
        MOVL      XAR4,*+XAR4[4]        ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 78,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
;  78 | UNS16 index = (UNS16) ((*pMappingParameter) >> 16);  // ¸ß 16bits Ö÷Ë÷Ò
;     | ý, ÖÐ 8 Î»---×ÓË÷Òý                                                    
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |78| 
        MOVU      ACC,AH                ; [CPU_] |78| 
        MOVZ      AR6,AL                ; [CPU_] |78| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 79,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
;  79 | UNS32 Size = (UNS32) (*pMappingParameter & (UNS32) 0x000000FF);     /*
;     | µÍ8 Î»--- ³¤¶È  , Size in bits */                                      
;  82 | if (Size && ((offset + Size) <= 64)) // ×î¶à 64 bits , ³¬³ö ÔòºöÂÔ     
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |79| 
        MOVB      AH,#0                 ; [CPU_] |79| 
        ANDB      AL,#0xff              ; [CPU_] |79| 
        MOVL      XAR1,ACC              ; [CPU_] |79| 
        TEST      ACC                   ; [CPU_] |79| 
        B         $C$L3,EQ              ; [CPU_] |79| 
        ; branchcc occurs ; [] |79| 
        MOVL      P,XAR1                ; [CPU_] |79| 
        MOVL      ACC,*-SP[22]          ; [CPU_] |79| 
        ADDL      P,ACC                 ; [CPU_] |79| 
        MOVB      ACC,#64               ; [CPU_] |79| 
        CMPL      ACC,P                 ; [CPU_] |79| 
        B         $C$L3,LO              ; [CPU_] |79| 
        ; branchcc occurs ; [] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 84,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
;  84 | UNS32 ByteSize = 1 + ((Size - 1) >> 3);        /* ÆÚ´ý×Ö½ÚÊý,getODentry
;     | ÓÃ,   bit »¯Îª×Ö½ÚÊý, 1->8 => 1 ; 9->16 => 2, ... */                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] 
        CLRC      SXM                   ; [CPU_] 
        SUBB      ACC,#1                ; [CPU_] |84| 
        SFR       ACC,3                 ; [CPU_] |84| 
        ADDB      ACC,#1                ; [CPU_] |84| 
        MOVL      *-SP[10],ACC          ; [CPU_] |84| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 85,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
;  85 | UNS8 subIndex = (UNS8) (((*pMappingParameter) >> (UNS8) 8) & (UNS32) 0x
;     | 000000FF); // È¡ ×ÓË÷Òý                                                
;  87 | MSG_WAR (0x300F, "  got mapping parameter : ", *pMappingParameter);    
;  88 | MSG_WAR (0x3050, "    at index : ", TPDO_map->index);                  
;  89 | MSG_WAR (0x3051, "    sub-index : ", prp_j + 1);                       
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |85| 
        SFR       ACC,8                 ; [CPU_] |85| 
        ANDB      AL,#0xff              ; [CPU_] |85| 
        MOV       AH,AL                 ; [CPU_] |85| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 91,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | if (getODentry (d, index, subIndex, tmp, &ByteSize, &dataType, 0/* È¨ÏÞ
;     |  0=RW */) !=    OD_SUCCESSFUL)                                         
;  92 |   {  // È¡Öµ Î´³É¹¦ Ôò·µ»Ø                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |91| 
        MOVZ      AR5,SP                ; [CPU_] |91| 
        SUBB      XAR4,#10              ; [CPU_U] |91| 
        MOVZ      AR7,AR4               ; [CPU_] |91| 
        SUBB      XAR5,#18              ; [CPU_U] |91| 
        MOVZ      AR4,SP                ; [CPU_] |91| 
        MOV       PH,#0                 ; [CPU_] |91| 
        MOV       AL,AR6                ; [CPU_] |91| 
        MOVZ      AR5,AR5               ; [CPU_] |91| 
        SUBB      XAR4,#7               ; [CPU_U] |91| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |91| 
        MOV       PL,AR4                ; [CPU_] |91| 
        MOVL      *-SP[4],P             ; [CPU_] |91| 
        MOV32     XAR4,R4H              ; [CPU_] |91| 
        MOV       *-SP[5],#0            ; [CPU_] |91| 
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |91| 
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("__getODentry")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #__getODentry         ; [CPU_] |91| 
        ; call occurs [#__getODentry] ; [] |91| 
        TEST      ACC                   ; [CPU_] |91| 
        B         $C$L2,EQ              ; [CPU_] |91| 
        ; branchcc occurs ; [] |91| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 93,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | MSG_ERR (0x1013, " Couldn't find mapped variable at index-subindex-size
;     |  : ",(UNS32) (*pMappingParameter));                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |93| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |93| 
        MOV       *-SP[3],#4115         ; [CPU_] |93| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_ssprintf")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |93| 
        ; call occurs [#_ssprintf] ; [] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 94,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  94 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |94| 
        B         $C$L4,UNC             ; [CPU_] |94| 
        ; branch occurs ; [] |94| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 98,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | CopyBits ((UNS8) Size, ((UNS8 *) tmp), 0, 0, /* bit¸öÊý,Ô´µØÖ·, Ô´ÆðÊ¼Î
;     | », Ð¡¶Ë·½Ê½; Ä¿±êµØÖ· */                                               
;  99 |           (UNS8 *) & pdo->data[offset >> 3], (UNS8)(offset % 8), 0); //
;     | offset bit Î»×ÜÊý, >>3 »¯Îª×Ö½ÚÊý, offset ÆðÊ¼ =0                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[22]           ; [CPU_] 
        MOV       *-SP[1],#0            ; [CPU_] |98| 
        MOVZ      AR4,SP                ; [CPU_] |98| 
        ANDB      AL,#0x07              ; [CPU_] |98| 
        CLRC      SXM                   ; [CPU_] 
        MOV       *-SP[2],AL            ; [CPU_] |98| 
        SUBB      XAR4,#18              ; [CPU_U] |98| 
        MOVL      ACC,*-SP[22]          ; [CPU_] |98| 
        MOVZ      AR4,AR4               ; [CPU_] |98| 
        SFR       ACC,3                 ; [CPU_] |98| 
        MOV       *-SP[3],#0            ; [CPU_] |98| 
        ADDL      ACC,XAR2              ; [CPU_] |98| 
        ADDB      ACC,#3                ; [CPU_] |98| 
        MOVL      XAR5,ACC              ; [CPU_] |98| 
        MOV       AL,AR1                ; [CPU_] |98| 
        MOVB      AH,#0                 ; [CPU_] |98| 
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_CopyBits")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_CopyBits            ; [CPU_] |98| 
        ; call occurs [#_CopyBits] ; [] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 101,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | offset += Size;                                                        
; 103 | prp_j++;                                                               
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[22]          ; [CPU_] 
        ADDL      ACC,XAR1              ; [CPU_] |101| 
        MOVL      *-SP[22],ACC          ; [CPU_] |101| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 105,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | while (prp_j < *pMappingCount);                                        
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[24]         ; [CPU_] |105| 
        INC       *-SP[19]              ; [CPU_] |105| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        CMP       AL,*+XAR4[0]          ; [CPU_] |105| 
        B         $C$L1,LO              ; [CPU_] |105| 
        ; branchcc occurs ; [] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 107,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | pdo->len = (UNS8)(1 + ((offset - 1) >> 3)); //offset ÓÉ bit »¯Îª×Ö½Ú Öµ
;     |                                                                        
; 109 | MSG_WAR (0x3015, "  End scan mapped variable", 0);                     
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[22]          ; [CPU_] 
        CLRC      SXM                   ; [CPU_] 
        SUBB      ACC,#1                ; [CPU_] |107| 
        SFR       ACC,3                 ; [CPU_] |107| 
        ADDB      AL,#1                 ; [CPU_] |107| 
        MOV       *+XAR2[2],AL          ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 111,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |111| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 112,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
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
$C$DW$68	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$46, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$46, DW_AT_TI_end_line(0x70)
	.dwattr $C$DW$46, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$46

	.sect	".text"
	.clink
	.global	_sendPDOrequest

$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("sendPDOrequest")
	.dwattr $C$DW$69, DW_AT_low_pc(_sendPDOrequest)
	.dwattr $C$DW$69, DW_AT_high_pc(0x00)
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_sendPDOrequest")
	.dwattr $C$DW$69, DW_AT_external
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$69, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$69, DW_AT_TI_begin_line(0x7b)
	.dwattr $C$DW$69, DW_AT_TI_begin_column(0x01)
	.dwattr $C$DW$69, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 124,column 1,is_stmt,address _sendPDOrequest,isa 0

	.dwfde $C$DW$CIE, _sendPDOrequest
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_name("d")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg12]

$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_name("RPDOIndex")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_RPDOIndex")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 123 | sendPDOrequest (CO_Data * d, UNS16 RPDOIndex)                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendPDOrequest               FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 11 Auto,  0 SOE     *
;***************************************************************

_sendPDOrequest:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR4   assigned to _d
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("d")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _RPDOIndex
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("RPDOIndex")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_RPDOIndex")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg18]

;* AR7   assigned to _pwCobId
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("pwCobId")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_pwCobId")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _offset
$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("offset")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg16]

;* PL    assigned to _lastIndex
$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("lastIndex")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg2]

$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("pdo")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 125 | UNS16 *pwCobId;                                                        
;----------------------------------------------------------------------
        MOVZ      AR7,AL                ; [CPU_] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 126,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | UNS16 offset = d->firstIndex->PDO_RCV;                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |126| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |126| 
        MOVZ      AR6,*+XAR5[2]         ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 127,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | UNS16 lastIndex = d->lastIndex->PDO_RCV;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |127| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |127| 
        MOV       PL,*+XAR5[2]          ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 129,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | if (!d->CurrentCommunicationState.csPDO)                               
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |129| 
        ADD       ACC,#343 << 4         ; [CPU_] |129| 
        MOVL      XAR5,ACC              ; [CPU_] |129| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |129| 
        B         $C$L5,NEQ             ; [CPU_] |129| 
        ; branchcc occurs ; [] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 131,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | return 0;                                                              
; 138 | MSG_WAR (0x3930, "sendPDOrequest RPDO Index : ", RPDOIndex);           
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |131| 
        B         $C$L7,UNC             ; [CPU_] |131| 
        ; branch occurs ; [] |131| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 140,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | if (offset && RPDOIndex >= 0x1400)                                     
;----------------------------------------------------------------------
        MOV       AH,AR6                ; [CPU_] 
        B         $C$L6,EQ              ; [CPU_] |140| 
        ; branchcc occurs ; [] |140| 
        CMP       AR7,#5120             ; [CPU_] |140| 
        B         $C$L6,LO              ; [CPU_] |140| 
        ; branchcc occurs ; [] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 142,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | offset += RPDOIndex - 0x1400;                                          
;----------------------------------------------------------------------
        ADD       AH,AR7                ; [CPU_] |142| 
        SUB       AH,#5120              ; [CPU_] |142| 
        MOVZ      AR6,AH                ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 143,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 143 | if (offset <= lastIndex)                                               
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        CMP       AL,AR6                ; [CPU_] |143| 
        B         $C$L6,LO              ; [CPU_] |143| 
        ; branchcc occurs ; [] |143| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 146,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | pwCobId = d->objdict[offset].pSubindex[1].pObject;                     
; 148 | MSG_WAR (0x3930, "sendPDOrequest cobId is : ", *pwCobId);              
; 150 |   Message pdo;                                                         
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR6 << 2          ; [CPU_] |146| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |146| 
        MOVL      XAR5,ACC              ; [CPU_] |146| 
        MOVB      ACC,#10               ; [CPU_] |146| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |146| 
        MOVL      XAR5,ACC              ; [CPU_] |146| 
        MOVL      XAR7,*+XAR5[0]        ; [CPU_] |146| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 151,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | pdo.cob_id = UNS16_LE(*pwCobId);                                       
;----------------------------------------------------------------------
        MOV       AL,*XAR7              ; [CPU_] |151| 
        MOV       *-SP[14],AL           ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 152,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | pdo.rtr = REQUEST; // Ô¶³Ì                                             
;----------------------------------------------------------------------
        MOVB      *-SP[13],#1,UNC       ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 153,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | pdo.len = 0;                                                           
; 154 | //                      pdo.timevalue = 0;      // ÎÞ³¬Ê±              
;----------------------------------------------------------------------
        MOV       *-SP[12],#0           ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 155,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | return canSend (d->canHandle, &pdo); // CANa Ê¹ÓÃÊ± Ðè d->canHandle=1,
;     | ·ñÔò CANb, sendPDOrequest, ·¢ËÍÔ¶³Ì PDO, ÎÞ³¬Ê±¿ØÖÆ                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |155| 
        ADD       ACC,#5921 << 0        ; [CPU_] |155| 
        MOVL      XAR4,ACC              ; [CPU_] |155| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |155| 
        MOVZ      AR4,SP                ; [CPU_] |155| 
        SUBB      XAR4,#14              ; [CPU_U] |155| 
        MOVZ      AR4,AR4               ; [CPU_] |155| 
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_canSend")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_canSend             ; [CPU_] |155| 
        ; call occurs [#_canSend] ; [] |155| 
        B         $C$L7,UNC             ; [CPU_] |155| 
        ; branch occurs ; [] |155| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 159,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | MSG_ERR (0x1931, "sendPDOrequest : RPDO Index not found : ", RPDOIndex)
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |159| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |159| 
        MOV       *-SP[3],#6449         ; [CPU_] |159| 
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_ssprintf")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |159| 
        ; call occurs [#_ssprintf] ; [] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 160,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |160| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 161,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$69, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$69, DW_AT_TI_end_line(0xa1)
	.dwattr $C$DW$69, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$69

	.sect	".text"
	.clink
	.global	_proceedPDO

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("proceedPDO")
	.dwattr $C$DW$81, DW_AT_low_pc(_proceedPDO)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_proceedPDO")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0xae)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 175,column 1,is_stmt,address _proceedPDO,isa 0

	.dwfde $C$DW$CIE, _proceedPDO
$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("d")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

$C$DW$83	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$83, DW_AT_name("m")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 174 | UNS8 proceedPDO (CO_Data * d, Message * m) // ½ÓÊÕµ½ PDO ºóµÄ´¦Àí      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _proceedPDO                   FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 20 Auto,  6 SOE     *
;***************************************************************

_proceedPDO:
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
        ADDB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -32
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("d")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_breg20 -20]

;* AR2   assigned to _m
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("m")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _numPdo
$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("numPdo")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_numPdo")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_reg6]

$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("numMap")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_numMap")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_breg20 -15]

$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("pMappingCount")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_pMappingCount")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_breg20 -22]

$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("pMappingParameter")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_pMappingParameter")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$89, DW_AT_location[DW_OP_breg20 -24]

;* AR7   assigned to _wCobId
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("wCobId")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_wCobId")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg18]

;* AR4   assigned to _pwCobId
$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("pwCobId")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_pwCobId")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg12]

;* AR3   assigned to _Size
$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("Size")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_Size")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg10]

$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("offset")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_breg20 -16]

$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("offsetObjdict")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_offsetObjdict")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_breg20 -17]

;* AR6   assigned to _lastIndex
$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("lastIndex")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg16]

;* T     assigned to _nodeindex
$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("nodeindex")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_nodeindex")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg22]

$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("ByteSize")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_ByteSize")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_breg20 -6]

;* AR2   assigned to _EventTimerDuration
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("EventTimerDuration")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_EventTimerDuration")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg8]

$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("tmp")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 176 | UNS8 numPdo;                                                           
; 177 | UNS8 numMap;                  /* Number of the mapped varable */       
; 178 | UNS8 *pMappingCount = NULL;   /* count of mapped objects... */         
; 182 | UNS32 *pMappingParameter = NULL;                                       
; 183 | //UNS8 *pTransmissionType = NULL;       /* pointer to the transmission
;     |   type */                                                              
; 184 | UNS16 wCobId, *pwCobId = NULL;                                         
; 185 | UNS8 Size;                                                             
; 186 | UNS8 offset;                                                           
; 187 | UNS8 status;                                                           
; 188 | UNS32 objDict;                                                         
; 189 | UNS16 offsetObjdict;                                                   
; 190 | UNS16 lastIndex;                                                       
; 191 | UNS8 nodeindex;                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR5             ; [CPU_] |175| 
        MOVL      *-SP[20],XAR4         ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 193,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | status = state2; // ×´Ì¬ 2                                             
; 195 | MSG_WAR (0x3935, "proceedPDO, cobID : ", (UNS16_LE(m->cob_id) & 0x7ff))
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 196,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | offset = 0x00;                                                         
;----------------------------------------------------------------------
        MOV       *-SP[16],#0           ; [CPU_] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 197,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | numPdo = 0;                                                            
; 198 | numMap = 0;                                                            
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 199,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | if ((*m).rtr == NOT_A_REQUEST) // ·ÇÔ¶³Ì                               
;----------------------------------------------------------------------
        MOV       AH,*+XAR2[1]          ; [CPU_] |199| 
        B         $C$L12,NEQ            ; [CPU_] |199| 
        ; branchcc occurs ; [] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 201,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 201 | offsetObjdict = d->firstIndex->PDO_RCV; // 0x1400 , PDO ½ÓÊÕ           
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |201| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |201| 
        MOV       AH,*+XAR5[2]          ; [CPU_] |201| 
        MOV       *-SP[17],AH           ; [CPU_] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 202,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | lastIndex = d->lastIndex->PDO_RCV;                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |202| 
        MOVL      XAR4,*+XAR4[AR0]      ; [CPU_] |202| 
        MOVZ      AR6,*+XAR4[2]         ; [CPU_] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 204,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | if (offsetObjdict) // Æ«ÒÆÁ¿                                           
;----------------------------------------------------------------------
        B         $C$L12,EQ             ; [CPU_] |204| 
        ; branchcc occurs ; [] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 205,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 205 | while (offsetObjdict <= lastIndex)                                     
;----------------------------------------------------------------------
        MOV       AH,AR6                ; [CPU_] 
        CMP       AH,*-SP[17]           ; [CPU_] |205| 
        B         $C$L12,LO             ; [CPU_] |205| 
        ; branchcc occurs ; [] |205| 
        CLRC      SXM                   ; [CPU_] 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 207,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | switch (status)                                                        
; 209 |   case state2: //  ÆÁ ±Î nodeId                                        
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |207| 
        B         $C$L9,EQ              ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
        CMPB      AL,#4                 ; [CPU_] |207| 
        B         $C$L13,EQ             ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
        B         $C$L11,UNC            ; [CPU_] |207| 
        ; branch occurs ; [] |207| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 210,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | pwCobId = d->objdict[offsetObjdict].pSubindex[1].pObject;       // & 0x
;     | 0700L; // cob_id Ö¸Õë                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[20]         ; [CPU_] |210| 
        MOV       AL,*-SP[17]           ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |210| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |210| 
        MOVL      XAR4,ACC              ; [CPU_] |210| 
        MOVB      ACC,#10               ; [CPU_] |210| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |210| 
        MOVL      XAR4,ACC              ; [CPU_] |210| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 211,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 211 | nodeindex = (m->cob_id & 0x3F);                                        
;----------------------------------------------------------------------
        AND       AL,*+XAR2[0],#0x003f  ; [CPU_] |211| 
        MOV       T,AL                  ; [CPU_] |211| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 212,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | wCobId = *pwCobId & 0x0700;                                            
;----------------------------------------------------------------------
        AND       AL,*+XAR4[0],#0x0700  ; [CPU_] |212| 
        MOVZ      AR7,AL                ; [CPU_] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 213,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | if (wCobId == (UNS16_LE(m->cob_id)&0x700) && (nodeindex>0x30 && nodeind
;     | ex <= 0x3A))  //cob_id Ò»ÖÂ Ôò×ª È¡Êý state4, UNS16_LE ¶¨ÒåÎª (v) Óë½ÓÊ
;     | ÕµÄ cob_id Öµ ÏàµÈ                                                     
;----------------------------------------------------------------------
        MOVZ      AR7,AR7               ; [CPU_] |213| 
        AND       AH,*+XAR2[0],#0x0700  ; [CPU_] |213| 
        MOVU      ACC,AH                ; [CPU_] |213| 
        CMPL      ACC,XAR7              ; [CPU_] |213| 
        B         $C$L10,NEQ            ; [CPU_] |213| 
        ; branchcc occurs ; [] |213| 
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#48                ; [CPU_] |213| 
        B         $C$L10,LOS            ; [CPU_] |213| 
        ; branchcc occurs ; [] |213| 
        CMPB      AL,#58                ; [CPU_] |213| 
        B         $C$L10,HI             ; [CPU_] |213| 
        ; branchcc occurs ; [] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 216,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | nodeindex -= 0x31;      // µç»úÐòºÅ                                    
;----------------------------------------------------------------------
        ADDB      AL,#-49               ; [CPU_] |216| 
        MOV       T,AL                  ; [CPU_] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 217,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | status = state4; //  ×ª×´Ì¬ 4                                          
; 218 | MSG_WAR (0x3936, "cobId found at index ",  0x1400 + numPdo);           
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |217| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 219,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | break;                                                                 
; 221 | else                                                                   
; 222 | { // ²»Í¬ Ôò×ª ÏÂÒ»¸ö                                                  
;----------------------------------------------------------------------
        B         $C$L11,UNC            ; [CPU_] |219| 
        ; branch occurs ; [] |219| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 224,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | numPdo++;                                                              
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |224| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 225,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | offsetObjdict++;                                                       
;----------------------------------------------------------------------
        INC       *-SP[17]              ; [CPU_] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 226,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | status = state2; // ÖØÐÂ ×ª×´Ì¬ 2                                      
; 227 | break;                                                                 
; 229 |             // È¡Êý , ÐèÓ°Éä ²ÎÊý                                      
; 230 | case state4:     /* È¡Êý ²¢·µ»Ø ,  Get Mapped Objects Number  */       
; 232 | offsetObjdict = d->firstIndex->PDO_RCV_MAP;  // È¡ Ó°Éä µØÖ·ÁË         
; 233 | lastIndex = d->lastIndex->PDO_RCV_MAP;                                 
; 235 | pMappingCount = (UNS8 *) (d->objdict + offsetObjdict +  numPdo)->pSubin
;     | dex[0].pObject; // pObject Ó°Éä¶ÔÏó, pObject[0] Öµ Îª ¶ÔÏó¸öÊý         
; 236 | numMap = (nodeindex*3); //0; Ó°ÉäÁ¿Æ«ÒÆµØÖ· , 1 ¸ö nodeId ±£´æ 3 ¸ö    
; 237 | while (numMap < *pMappingCount) // *pMappingCount ÎªÓ°Éä×ÜÊý           
; 239 | UNS8 tmp[] = { 0, 0, 0, 0, 0, 0, 0, 0 };                               
; 240 | UNS32 ByteSize;                                                        
; 241 |                     // È¡Ó°Éä²ÎÊý µØÖ·                                 
; 242 | pMappingParameter = (UNS32 *)(d->objdict + offsetObjdict + numPdo)->pSu
;     | bindex[numMap + 1].pObject; // È¡¶ÔÏó pObject[1] µØÖ· , Öµ Îª Ó°Éä Ë÷Òý
;     | + ×ÓË÷Òý                                                               
; 243 | if (pMappingParameter == NULL) // 0 ±íÊ¾ Î´ÆôÓÃ, ÎÞ Ôò·µ»Ø             
; 245 |     MSG_ERR (0x1937, "Couldn't get mapping parameter : ", numMap + 1); 
; 246 |     return 0xFF;                                                       
; 252 | Size = (UNS8) (*pMappingParameter & (UNS32) 0x000000FF); // bit Î»Êý   
; 255 | if (Size && ((offset + Size) <= (m->len << 3))) // ÒÔ bits ±È½Ï , offse
;     | t ÎªÒÑÈ¡Êý¾ÝÎ»                                                         
; 258 |     CopyBits (Size, (UNS8 *) & m->data[offset >> 3],offset % 8, 0, ((UN
;     | S8 *) tmp), 0, 0);                                                     
; 260 |     ByteSize = (UNS32)(1 + ((Size - 1) >> 3)); // »¯Îª bytes           
; 262 |                             //setODentry »áµ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º
;     | ¯Êý                                                                    
; 263 |     objDict = setODentry (d, (UNS16)((*pMappingParameter) >> 16), (UNS8
;     | ) (((*pMappingParameter) >> 8) & 0xFF), tmp, &ByteSize, 0); // ¿ÉÄÜ µ÷Ó
;     | Ã CallbackList ÖÐ µÄ»Øµ÷º¯Êý                                           
; 264 |     if (objDict != OD_SUCCESSFUL) // ²»³É¹¦ÔòÏÔÊ¾³ö´íÂë , ·µ»Ø 0xFF    
; 266 |         MSG_ERR (0x1938, "error accessing to the mapped var : ", numMap
;     |  + 1);                                                                 
; 267 |         MSG_WAR (0x2939, "         Mapped at index : ", (*pMappingParam
;     | eter) >> 16);                                                          
; 268 |         MSG_WAR (0x2940, "                subindex : ",((*pMappingParam
;     | eter) >> 8) & 0xFF);                                                   
; 269 |         return 0xFF;                                                   
; 271 |     MSG_WAR (0x3942, "Variable updated by PDO cobid : ",  UNS16_LE(m->c
;     | ob_id));                                                               
; 272 |     MSG_WAR (0x3943, "         Mapped at index : ", (*pMappingParameter
;     | ) >> 16);                                                              
; 273 |     MSG_WAR (0x3944, "                subindex : ",((*pMappingParameter
;     | ) >> 8) & 0xFF);                                                       
; 274 |     offset += Size;                                                    
; 276 | numMap++;                                                              
; 278 | if (d->RxPDO_EventTimers) // ÎÞ PDO ½ÓÊÕ³¬Ê±Ê±ÖÓ,  Ö¸Õë·Ç¿Õ Ôò ´¦Àí ½ÓÊ
;     | Õ³¬Ê±,  ÓÐ»Øµ÷º¯Êý ¾ä±ú                                                
; 280 | TIMEVAL EventTimerDuration = *(UNS16 *)d->objdict[offsetObjdict].pSubin
;     | dex[5].pObject; // È¡³¬Ê±Ê±¼ä                                          
; 281 | if(EventTimerDuration) //ms, Ê±¼ä ²»Îª 0, ÔòÉ¾³ý ÉÏ´Î³¬Ê± ¾¯±¨, ÖØÐÂÉèÖ
;     | Ã ±¾´Î±¨¾¯Ê±¼ä                                                         
; 283 |     DelAlarm (d->RxPDO_EventTimers[numPdo],d->canHandle); // É¾³ý ±¾´Î¾
;     | ¯±¨                                                                    
; 284 |     d->RxPDO_EventTimers[numPdo] =  SetAlarm (d, numPdo, d->RxPDO_Event
;     | Timers_Handler, MS_TO_TIMEVAL (EventTimerDuration), 0); /* RxPDO ÉèÖÃ µ
;     | ¥´Î RxPDO_EventTimers_Handler ±¨¾¯, Ê±¼ä, µ¥´Î */                      
; 287 | return 0; // ·µ»Ø 0                                                    
; 291 | // Ô¶³Ì PDO ÔÝÊ± ²»Ö§³Ö                                                
; 292 | //else if ((*m).rtr == REQUEST) // Ô¶³Ì PDO , ¼ì²âÊÇ·ñ ÐèÓ¦´ð ·¢ËÍ     
; 293 | //      /* Ô¶³Ì, end if Requete */                                     
; 294 | //                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |226| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 205,column 16,is_stmt,isa 0
        MOV       AH,AR6                ; [CPU_] 
        CMP       AH,*-SP[17]           ; [CPU_] |205| 
        B         $C$L8,HIS             ; [CPU_] |205| 
        ; branchcc occurs ; [] |205| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 295,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |295| 
        B         $C$L20,UNC            ; [CPU_] |295| 
        ; branch occurs ; [] |295| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 232,column 17,is_stmt,isa 0
        MOVL      XAR4,*-SP[20]         ; [CPU_] |232| 
        MOVB      XAR0,#12              ; [CPU_] |232| 
        MOVL      XAR4,*+XAR4[AR0]      ; [CPU_] |232| 
        MOV       AL,*+XAR4[3]          ; [CPU_] |232| 
        MOV       *-SP[17],AL           ; [CPU_] |232| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 235,column 17,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOVZ      AR6,*-SP[17]          ; [CPU_] |235| 
        MOV       ACC,AR1 << 2          ; [CPU_] |235| 
        MOVL      XAR7,ACC              ; [CPU_] |235| 
        MOVL      XAR4,*-SP[20]         ; [CPU_] |235| 
        MOV       ACC,AR6 << 2          ; [CPU_] |235| 
        ADDL      ACC,XAR7              ; [CPU_] |235| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |235| 
        MOVL      XAR4,ACC              ; [CPU_] |235| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |235| 
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |235| 
        MOVL      *-SP[22],ACC          ; [CPU_] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 236,column 17,is_stmt,isa 0
        MPYB      ACC,T,#3              ; [CPU_] |236| 
        MOV       *-SP[15],AL           ; [CPU_] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 237,column 17,is_stmt,isa 0
        B         $C$L18,UNC            ; [CPU_] |237| 
        ; branch occurs ; [] |237| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 239,column 32,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |239| 
        SUBB      XAR4,#14              ; [CPU_U] |239| 
        MOVZ      AR4,AR4               ; [CPU_] |239| 
        RPT       #7
||     MOV       *XAR4++,#0            ; [CPU_] |239| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 242,column 21,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOVZ      AR6,*-SP[17]          ; [CPU_] |242| 
        MOV       ACC,AR1 << 2          ; [CPU_] |242| 
        MOVL      XAR7,ACC              ; [CPU_] |242| 
        MOVL      XAR4,*-SP[20]         ; [CPU_] |242| 
        MOV       ACC,AR6 << 2          ; [CPU_] |242| 
        ADDL      ACC,XAR7              ; [CPU_] |242| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |242| 
        MOVL      XAR4,ACC              ; [CPU_] |242| 
        MOVB      AL,#1                 ; [CPU_] |242| 
        ADD       AL,*-SP[15]           ; [CPU_] |242| 
        MOVZ      AR6,AL                ; [CPU_] |242| 
        MOV       T,#6                  ; [CPU_] |242| 
        MPYXU     P,T,AR6               ; [CPU_] |242| 
        MOVL      ACC,P                 ; [CPU_] |242| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |242| 
        MOVL      XAR4,ACC              ; [CPU_] |242| 
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |242| 
        MOVL      *-SP[24],ACC          ; [CPU_] |242| 
        B         $C$L15,NEQ            ; [CPU_] |242| 
        ; branchcc occurs ; [] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 245,column 25,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |245| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |245| 
        MOV       *-SP[3],#6455         ; [CPU_] |245| 
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_name("_ssprintf")
	.dwattr $C$DW$100, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |245| 
        ; call occurs [#_ssprintf] ; [] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 246,column 25,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |246| 
        B         $C$L20,UNC            ; [CPU_] |246| 
        ; branch occurs ; [] |246| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 252,column 21,is_stmt,isa 0
        MOVL      XAR4,*-SP[24]         ; [CPU_] 
        AND       AL,*+XAR4[0],#0x00ff  ; [CPU_] |252| 
        MOVZ      AR3,AL                ; [CPU_] |252| 
        B         $C$L17,EQ             ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
        MOV       ACC,*+XAR2[2] << #3   ; [CPU_] |252| 
        MOV       AH,AR3                ; [CPU_] |252| 
        ADD       AH,*-SP[16]           ; [CPU_] |252| 
        MOVZ      AR6,AH                ; [CPU_] |252| 
        CMP       AL,AR6                ; [CPU_] |252| 
        B         $C$L17,LO             ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 258,column 25,is_stmt,isa 0
        MOV       AL,*-SP[16]           ; [CPU_] |258| 
        MOVZ      AR5,SP                ; [CPU_] |258| 
        LSR       AL,3                  ; [CPU_] |258| 
        MOVZ      AR6,AL                ; [CPU_] |258| 
        MOVL      ACC,XAR2              ; [CPU_] |258| 
        SUBB      XAR5,#14              ; [CPU_U] |258| 
        ADDU      ACC,AR6               ; [CPU_] |258| 
        MOVZ      AR5,AR5               ; [CPU_] |258| 
        MOVL      XAR4,ACC              ; [CPU_] |258| 
        MOV       AH,*-SP[16]           ; [CPU_] |258| 
        MOV       *-SP[1],#0            ; [CPU_] |258| 
        MOV       AL,AR3                ; [CPU_] |258| 
        MOV       *-SP[2],#0            ; [CPU_] |258| 
        ANDB      AH,#7                 ; [CPU_] |258| 
        MOV       *-SP[3],#0            ; [CPU_] |258| 
        ADDB      XAR4,#3               ; [CPU_] |258| 
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_name("_CopyBits")
	.dwattr $C$DW$101, DW_AT_TI_call

        LCR       #_CopyBits            ; [CPU_] |258| 
        ; call occurs [#_CopyBits] ; [] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 260,column 25,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] 
        ADDB      AL,#-1                ; [CPU_] |260| 
        LSR       AL,3                  ; [CPU_] |260| 
        ADDB      AL,#1                 ; [CPU_] |260| 
        MOVU      ACC,AL                ; [CPU_] |260| 
        MOVL      *-SP[6],ACC           ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 263,column 25,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |263| 
        MOVZ      AR5,SP                ; [CPU_] |263| 
        SUBB      XAR4,#6               ; [CPU_U] |263| 
        MOVU      ACC,AR4               ; [CPU_] |263| 
        MOVL      *-SP[2],ACC           ; [CPU_] |263| 
        MOV       *-SP[3],#0            ; [CPU_] |263| 
        MOVB      *-SP[4],#1,UNC        ; [CPU_] |263| 
        MOVL      XAR4,*-SP[24]         ; [CPU_] |263| 
        SUBB      XAR5,#14              ; [CPU_U] |263| 
        CLRC      SXM                   ; [CPU_] 
        MOVZ      AR5,AR5               ; [CPU_] |263| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |263| 
        MOVU      ACC,AH                ; [CPU_] |263| 
        MOVZ      AR6,AL                ; [CPU_] |263| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |263| 
        SFR       ACC,8                 ; [CPU_] |263| 
        ANDB      AL,#0xff              ; [CPU_] |263| 
        MOV       AH,AL                 ; [CPU_] |263| 
        MOVL      XAR4,*-SP[20]         ; [CPU_] |263| 
        MOV       AL,AR6                ; [CPU_] |263| 
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_name("__setODentry")
	.dwattr $C$DW$102, DW_AT_TI_call

        LCR       #__setODentry         ; [CPU_] |263| 
        ; call occurs [#__setODentry] ; [] |263| 
        TEST      ACC                   ; [CPU_] |263| 
        B         $C$L16,EQ             ; [CPU_] |263| 
        ; branchcc occurs ; [] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 266,column 29,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |266| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |266| 
        MOV       *-SP[3],#6456         ; [CPU_] |266| 
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_name("_ssprintf")
	.dwattr $C$DW$103, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |266| 
        ; call occurs [#_ssprintf] ; [] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 269,column 29,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |269| 
        B         $C$L20,UNC            ; [CPU_] |269| 
        ; branch occurs ; [] |269| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 274,column 25,is_stmt,isa 0
        MOV       AL,*-SP[16]           ; [CPU_] 
        ADD       AL,AR3                ; [CPU_] |274| 
        MOV       *-SP[16],AL           ; [CPU_] |274| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 276,column 21,is_stmt,isa 0
        INC       *-SP[15]              ; [CPU_] |276| 
        MOV       AL,*-SP[15]           ; [CPU_] 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 237,column 24,is_stmt,isa 0
        MOVL      XAR4,*-SP[22]         ; [CPU_] 
        CMP       AL,*+XAR4[0]          ; [CPU_] |237| 
        B         $C$L14,LO             ; [CPU_] |237| 
        ; branchcc occurs ; [] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 278,column 17,is_stmt,isa 0
        MOVL      XAR4,*-SP[20]         ; [CPU_] 
        MOVL      ACC,*+XAR4[6]         ; [CPU_] |278| 
        B         $C$L19,EQ             ; [CPU_] |278| 
        ; branchcc occurs ; [] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 280,column 48,is_stmt,isa 0
        MOVL      XAR4,*-SP[20]         ; [CPU_] |280| 
        MOV       AL,*-SP[17]           ; [CPU_] 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |280| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |280| 
        MOVL      XAR4,ACC              ; [CPU_] |280| 
        MOVB      ACC,#34               ; [CPU_] |280| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |280| 
        MOVL      XAR4,ACC              ; [CPU_] |280| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |280| 
        MOVZ      AR2,*+XAR4[0]         ; [CPU_] |280| 
        MOV       AL,AR2                ; [CPU_] |280| 
        B         $C$L19,EQ             ; [CPU_] |280| 
        ; branchcc occurs ; [] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 283,column 25,is_stmt,isa 0
        MOVL      XAR3,*-SP[20]         ; [CPU_] 
        MOVL      XAR5,*+XAR3[6]        ; [CPU_] |283| 
        MOVL      ACC,XAR3              ; [CPU_] |283| 
        ADD       ACC,#5921 << 0        ; [CPU_] |283| 
        MOVL      XAR4,ACC              ; [CPU_] |283| 
        MOV       AL,*+XAR5[AR1]        ; [CPU_] |283| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |283| 
$C$DW$104	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$104, DW_AT_low_pc(0x00)
	.dwattr $C$DW$104, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$104, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |283| 
        ; call occurs [#_DelAlarm] ; [] |283| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 284,column 25,is_stmt,isa 0
        MOV       T,#1000               ; [CPU_] |284| 
        MOVB      XAR0,#8               ; [CPU_] |284| 
        MOVB      XAR6,#0               ; [CPU_] |284| 
        MPYXU     P,T,AR2               ; [CPU_] |284| 
        MOVU      ACC,AR1               ; [CPU_] |284| 
        MOVL      *-SP[2],P             ; [CPU_] |284| 
        MOVL      XAR4,XAR3             ; [CPU_] |284| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |284| 
        MOVL      XAR5,*+XAR3[AR0]      ; [CPU_] |284| 
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$105, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |284| 
        ; call occurs [#_SetAlarm] ; [] |284| 
        MOVL      XAR4,*+XAR3[6]        ; [CPU_] |284| 
        MOV       *+XAR4[AR1],AL        ; [CPU_] |284| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 287,column 17,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |287| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 296,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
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
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0x128)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

	.sect	".text"
	.clink
	.global	_CopyBits

$C$DW$107	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$107, DW_AT_name("CopyBits")
	.dwattr $C$DW$107, DW_AT_low_pc(_CopyBits)
	.dwattr $C$DW$107, DW_AT_high_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_CopyBits")
	.dwattr $C$DW$107, DW_AT_external
	.dwattr $C$DW$107, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$107, DW_AT_TI_begin_line(0x136)
	.dwattr $C$DW$107, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$107, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 313,column 1,is_stmt,address _CopyBits,isa 0

	.dwfde $C$DW$CIE, _CopyBits
$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("NbBits")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_NbBits")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg0]

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("SrcByteIndex")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_SrcByteIndex")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg12]

$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("SrcBitIndex")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_SrcBitIndex")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg1]

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_name("SrcBigEndian")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_SrcBigEndian")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_breg20 -9]

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_name("DestByteIndex")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_DestByteIndex")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg14]

$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("DestBitIndex")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_DestBitIndex")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_breg20 -10]

$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_name("DestBigEndian")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_DestBigEndian")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 310 | void CopyBits (UNS8 NbBits, UNS8 * SrcByteIndex, UNS8 SrcBitIndex, /* b
;     | it¸öÊý,Ô´µØÖ·, Ô´ÆðÊ¼Î» */                                             
; 311 | UNS8 SrcBigEndian, UNS8 * DestByteIndex, UNS8 DestBitIndex,            
; 312 | UNS8 DestBigEndian)                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CopyBits                     FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_CopyBits:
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
;* AR6   assigned to _NbBits
$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("NbBits")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_NbBits")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _SrcByteIndex
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("SrcByteIndex")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_SrcByteIndex")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg12]

;* PH    assigned to _SrcBitIndex
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("SrcBitIndex")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_SrcBitIndex")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg3]

;* AR0   assigned to _SrcBigEndian
$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("SrcBigEndian")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_SrcBigEndian")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_reg4]

;* AR5   assigned to _DestByteIndex
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("DestByteIndex")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_DestByteIndex")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg14]

;* PL    assigned to _DestBitIndex
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("DestBitIndex")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_DestBitIndex")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _DestBigEndian
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("DestBigEndian")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_DestBigEndian")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg18]

;* AR2   assigned to _Vect
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("Vect")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_Vect")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _Aligned
$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("Aligned")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_Aligned")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _BoudaryLimit
$C$DW$124	.dwtag  DW_TAG_variable
	.dwattr $C$DW$124, DW_AT_name("BoudaryLimit")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_BoudaryLimit")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg8]

;* AR2   assigned to _BitsToCopy
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("BitsToCopy")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_BitsToCopy")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg8]

;* AH    assigned to _Mask
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("Mask")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_Mask")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg1]

;* AL    assigned to _Filtered
$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("Filtered")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_Filtered")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 316 | // boundaries from LSB to MSB.                                         
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |313| 
        MOV       PH,AH                 ; [CPU_] |313| 
        MOVZ      AR7,*-SP[11]          ; [CPU_] |313| 
        MOV       PL,*-SP[10]           ; [CPU_] |313| 
        MOVZ      AR0,*-SP[9]           ; [CPU_] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 317,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | while (NbBits > 0)                                                     
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |317| 
        B         $C$L31,EQ             ; [CPU_] |317| 
        ; branchcc occurs ; [] |317| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 320,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | INTEGER8 Vect = DestBitIndex - SrcBitIndex; // È¡ bit Î»²î             
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        SUB       AL,PH                 ; [CPU_] |320| 
        MOVZ      AR2,AL                ; [CPU_] |320| 
        B         $C$L22,GT             ; [CPU_] |320| 
        ; branchcc occurs ; [] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 323,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | UNS8 Aligned =                                                         
; 324 |   Vect > 0 ? *SrcByteIndex << Vect : *SrcByteIndex >> -Vect; // Ô´ÄÚÈÝ
;     | ÒÆÎ» Vect Î», Óë Ä¿±êÎ» ¶ÔÆë                                           
;----------------------------------------------------------------------
        NEG       AL                    ; [CPU_] |323| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |323| 
        MOV       T,AL                  ; [CPU_] |323| 
        LSR       AH,T                  ; [CPU_] |323| 
        MOVZ      AR3,AH                ; [CPU_] |323| 
        B         $C$L23,UNC            ; [CPU_] |323| 
        ; branch occurs ; [] |323| 
$C$L22:    
        MOV       AL,*+XAR4[0]          ; [CPU_] |323| 
        MOV       T,AR2                 ; [CPU_] |323| 
        LSL       AL,T                  ; [CPU_] |323| 
        MOVZ      AR3,AL                ; [CPU_] |323| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 327,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | UNS8 BoudaryLimit = (Vect > 0 ? 8 - DestBitIndex : 8 - SrcBitIndex); //
;     |  ¼ÆËã nByte ¿É¿½ÈëµÄ bit Êý                                            
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L24,LEQ            ; [CPU_] |327| 
        ; branchcc occurs ; [] |327| 
        MOVB      AL,#8                 ; [CPU_] |327| 
        SUB       AL,PL                 ; [CPU_] |327| 
        MOVZ      AR2,AL                ; [CPU_] |327| 
        B         $C$L25,UNC            ; [CPU_] |327| 
        ; branch occurs ; [] |327| 
$C$L24:    
        MOVB      AL,#8                 ; [CPU_] |327| 
        SUB       AL,PH                 ; [CPU_] |327| 
        MOVZ      AR2,AL                ; [CPU_] |327| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 328,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | UNS8 BitsToCopy = BoudaryLimit > NbBits ? NbBits : BoudaryLimit; // È¡¿
;     | ½±´ µÄ bit ¸öÊý                                                        
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        CMP       AL,AR2                ; [CPU_] |328| 
        B         $C$L26,HIS            ; [CPU_] |328| 
        ; branchcc occurs ; [] |328| 
        MOVZ      AR2,AR6               ; [CPU_] 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 331,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 331 | UNS8 Mask = /* ¿½±´Î» Çå0 , ÆäËüÎ»ÖÃ 1  */                             
; 332 |   ((0xff << (DestBitIndex + BitsToCopy)/* ×îµÍ DestBitIndex+BitsToCopy
;     | ¸ö bit ±äÎª 0,ÆäËüÎª 1 */) |                                           
; 333 |    (0xff >> (8 - DestBitIndex)/* ×îµÍ DestBitIndex bit ±äÎª 1, ÆäËüÎª0
;     | */));                                                                  
;----------------------------------------------------------------------
        MOV       T,AR2                 ; [CPU_] |331| 
        MOV       AL,PL                 ; [CPU_] |331| 
        MOV       AH,PL                 ; [CPU_] |331| 
        ADD       T,AL                  ; [CPU_] |331| 
        MOVB      AL,#255               ; [CPU_] |331| 
        LSL       AL,T                  ; [CPU_] |331| 
        MOV       T,#8                  ; [CPU_] |331| 
        SUB       T,AH                  ; [CPU_] |331| 
        MOVB      AH,#255               ; [CPU_] |331| 
        LSR       AH,T                  ; [CPU_] |331| 
        OR        AH,AL                 ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 336,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | UNS8 Filtered = Aligned & ~Mask; /* Ô´ÆäËüÎ»Çå 0 , Ö»±£Áô ¿½±´Î» */    
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |336| 
        NOT       AL                    ; [CPU_] |336| 
        AND       AL,AR3                ; [CPU_] |336| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 339,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | *DestByteIndex &= Mask;  /* Ä¿±ê¿½±´Î» Çå 0  */                        
;----------------------------------------------------------------------
        AND       *+XAR5[0],AH          ; [CPU_] |339| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 342,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | *DestByteIndex |= Filtered; /* ½«Ô´ ¿½±´µ½ Ä¿±ê ÖÐ */                  
;----------------------------------------------------------------------
        OR        *+XAR5[0],AL          ; [CPU_] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 345,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | if ((SrcBitIndex += BitsToCopy) > 7)      /* cross boundary ? */       
;----------------------------------------------------------------------
        MOV       AH,PH                 ; [CPU_] 
        ADD       AH,AR2                ; [CPU_] |345| 
        MOV       PH,AH                 ; [CPU_] |345| 
        CMPB      AH,#7                 ; [CPU_] |345| 
        B         $C$L28,LOS            ; [CPU_] |345| 
        ; branchcc occurs ; [] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 347,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | SrcBitIndex = 0;      /* First bit */                                  
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 348,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | SrcByteIndex += (SrcBigEndian ? -1 : 1);      /* Next byte */          
;----------------------------------------------------------------------
        MOV       AL,AR0                ; [CPU_] 
        B         $C$L27,EQ             ; [CPU_] |348| 
        ; branchcc occurs ; [] |348| 
        SUBB      XAR4,#1               ; [CPU_] |348| 
        B         $C$L28,UNC            ; [CPU_] |348| 
        ; branch occurs ; [] |348| 
$C$L27:    
        ADDB      XAR4,#1               ; [CPU_] |348| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 353,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | if ((DestBitIndex += BitsToCopy) > 7)                                  
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        ADD       AL,AR2                ; [CPU_] |353| 
        CMPB      AL,#7                 ; [CPU_] |353| 
        MOV       PL,AL                 ; [CPU_] |353| 
        B         $C$L30,LOS            ; [CPU_] |353| 
        ; branchcc occurs ; [] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 355,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | DestBitIndex = 0;     /* First bit */                                  
;----------------------------------------------------------------------
        MOV       PL,#0                 ; [CPU_] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 356,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | DestByteIndex += (DestBigEndian ? -1 : 1);    /* Next byte */          
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        B         $C$L29,EQ             ; [CPU_] |356| 
        ; branchcc occurs ; [] |356| 
        SUBB      XAR5,#1               ; [CPU_] |356| 
        B         $C$L30,UNC            ; [CPU_] |356| 
        ; branch occurs ; [] |356| 
$C$L29:    
        ADDB      XAR5,#1               ; [CPU_] |356| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 360,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | NbBits -= BitsToCopy;                                                  
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        SUB       AL,AR2                ; [CPU_] |360| 
        MOVZ      AR6,AL                ; [CPU_] |360| 
        B         $C$L21,NEQ            ; [CPU_] |360| 
        ; branchcc occurs ; [] |360| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 363,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$107, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$107, DW_AT_TI_end_line(0x16b)
	.dwattr $C$DW$107, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$107

	.sect	".text"
	.clink

$C$DW$129	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$129, DW_AT_name("sendPdo")
	.dwattr $C$DW$129, DW_AT_low_pc(_sendPdo)
	.dwattr $C$DW$129, DW_AT_high_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_sendPdo")
	.dwattr $C$DW$129, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$129, DW_AT_TI_begin_line(0x16d)
	.dwattr $C$DW$129, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$129, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 366,column 1,is_stmt,address _sendPdo,isa 0

	.dwfde $C$DW$CIE, _sendPdo
$C$DW$130	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$130, DW_AT_name("d")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg12]

$C$DW$131	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$131, DW_AT_name("pdoNum")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg0]

$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_name("pdo")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 365 | static void sendPdo(CO_Data * d, UNS32 pdoNum, Message * pdo) // ·¢ËÍ P
;     | DO                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendPdo                      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_sendPdo:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$133	.dwtag  DW_TAG_variable
	.dwattr $C$DW$133, DW_AT_name("d")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pdoNum
$C$DW$134	.dwtag  DW_TAG_variable
	.dwattr $C$DW$134, DW_AT_name("pdoNum")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _pdo
$C$DW$135	.dwtag  DW_TAG_variable
	.dwattr $C$DW$135, DW_AT_name("pdo")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg18]

        MOVL      XAR6,ACC              ; [CPU_] |366| 
        MOVL      XAR7,XAR5             ; [CPU_] |366| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 368,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | d->PDO_status[pdoNum].last_message = *pdo; // ±£´æ ÉÏ´Î ÐÅÏ¢ÖÐ, Áô×öÒ»´
;     | ÎµÄ±È½Ï                                                                
; 369 | MSG_WAR (0x396D, "sendPDO cobId :", UNS16_LE(pdo->cob_id));            
; 370 | MSG_WAR (0x396E, "     Nb octets  : ", pdo->len);                      
;----------------------------------------------------------------------
        MOVB      ACC,#14               ; [CPU_] |368| 
        MOVL      XT,ACC                ; [CPU_] |368| 
        IMPYL     ACC,XT,XAR6           ; [CPU_] |368| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |368| 
        ADDB      ACC,#3                ; [CPU_] |368| 
        MOVL      XAR5,ACC              ; [CPU_] |368| 
        RPT       #10
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 372,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 372 | canSend (d->canHandle, pdo);  // CANa Ê¹ÓÃÊ± Ðè d->canHandle=1, ·ñÔò CA
;     | Nb, ÓÉ sendPdo ¿ØÖÆ ³¬Ê±  »ò SYNC ÒýÆð                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |372| 
        ADD       ACC,#5921 << 0        ; [CPU_] |372| 
        MOVL      XAR4,ACC              ; [CPU_] |372| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |372| 
        MOVL      XAR4,XAR7             ; [CPU_] |372| 
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_name("_canSend")
	.dwattr $C$DW$136, DW_AT_TI_call

        LCR       #_canSend             ; [CPU_] |372| 
        ; call occurs [#_canSend] ; [] |372| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 373,column 1,is_stmt,isa 0
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$129, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$129, DW_AT_TI_end_line(0x175)
	.dwattr $C$DW$129, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$129

	.sect	".text"
	.clink
	.global	_sendPDOevent

$C$DW$138	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$138, DW_AT_name("sendPDOevent")
	.dwattr $C$DW$138, DW_AT_low_pc(_sendPDOevent)
	.dwattr $C$DW$138, DW_AT_high_pc(0x00)
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_sendPDOevent")
	.dwattr $C$DW$138, DW_AT_external
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$138, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$138, DW_AT_TI_begin_line(0x181)
	.dwattr $C$DW$138, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$138, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 386,column 1,is_stmt,address _sendPDOevent,isa 0

	.dwfde $C$DW$CIE, _sendPDOevent
$C$DW$139	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$139, DW_AT_name("d")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 385 | UNS8 sendPDOevent (CO_Data * d) //·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ  PDO (·ÇÍ¬²½ PDO)  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendPDOevent                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_sendPDOevent:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 388,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | return _sendPDOevent (d, 0);  //  0--- ÊÂ¼þ »ò ÖÜÆÚ  PDO , Ìõ¼þ²»Âú×ã ²
;     | »·¢ËÍ, 0 ±íÊ¾ ·Ç Í¬²½, 1 ±íÊ¾Í¬²½                                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |388| 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("__sendPDOevent")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #__sendPDOevent       ; [CPU_] |388| 
        ; call occurs [#__sendPDOevent] ; [] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 389,column 1,is_stmt,isa 0
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$138, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$138, DW_AT_TI_end_line(0x185)
	.dwattr $C$DW$138, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$138

	.sect	".text"
	.clink
	.global	_sendOnePDOevent

$C$DW$142	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$142, DW_AT_name("sendOnePDOevent")
	.dwattr $C$DW$142, DW_AT_low_pc(_sendOnePDOevent)
	.dwattr $C$DW$142, DW_AT_high_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_sendOnePDOevent")
	.dwattr $C$DW$142, DW_AT_external
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$142, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$142, DW_AT_TI_begin_line(0x188)
	.dwattr $C$DW$142, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$142, DW_AT_TI_max_frame_size(-24)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 393,column 1,is_stmt,address _sendOnePDOevent,isa 0

	.dwfde $C$DW$CIE, _sendOnePDOevent
$C$DW$143	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$143, DW_AT_name("d")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg12]

$C$DW$144	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$144, DW_AT_name("pdoNum")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 392 | UNS8 sendOnePDOevent (CO_Data * d, UNS8 pdoNum) // ÊÂ¼þ »ò ÖÜÆÚ PDO,  Ï
;     | ÈÉè ³¬Ê±ºó ÔÙ·¢ËÍ, ÊÂ¼þ ´¥·¢                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendOnePDOevent              FR SIZE:  22           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 12 Auto,  6 SOE     *
;***************************************************************

_sendOnePDOevent:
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
        ADDB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -24
;* AR2   assigned to _d
$C$DW$145	.dwtag  DW_TAG_variable
	.dwattr $C$DW$145, DW_AT_name("d")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _pdoNum
$C$DW$146	.dwtag  DW_TAG_variable
	.dwattr $C$DW$146, DW_AT_name("pdoNum")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _offsetObjdict
$C$DW$147	.dwtag  DW_TAG_variable
	.dwattr $C$DW$147, DW_AT_name("offsetObjdict")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_offsetObjdict")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg10]

$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("EventTimerDuration")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_EventTimerDuration")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_breg20 -16]

;* AR3   assigned to _InhibitTimerDuration
$C$DW$149	.dwtag  DW_TAG_variable
	.dwattr $C$DW$149, DW_AT_name("InhibitTimerDuration")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_InhibitTimerDuration")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg10]

$C$DW$150	.dwtag  DW_TAG_variable
	.dwattr $C$DW$150, DW_AT_name("pdo")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_breg20 -15]

;----------------------------------------------------------------------
; 394 | UNS16 offsetObjdict;                                                   
; 395 | Message pdo;                                                           
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |393| 
        MOVZ      AR1,AL                ; [CPU_] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 396,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | if (!d->CurrentCommunicationState.csPDO || /* ²»ÔÊÐí »ò ÔÚ½ûÖ¹Ê±¼ä Ôò·µ
;     | »Ø 0 */                                                                
; 397 |     (d->PDO_status[pdoNum].transmit_type_parameter & PDO_INHIBITED /*
;     | transmit_type_parameter bit0==1 ²»·¢ËÍ */))                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |396| 
        ADD       ACC,#343 << 4         ; [CPU_] |396| 
        MOVL      XAR4,ACC              ; [CPU_] |396| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |396| 
        B         $C$L32,EQ             ; [CPU_] |396| 
        ; branchcc occurs ; [] |396| 
        MOVB      AL,#14                ; [CPU_] |396| 
        MOV       T,AR1                 ; [CPU_] |396| 
        MPYU      ACC,T,AL              ; [CPU_] |396| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |396| 
        MOVL      XAR4,ACC              ; [CPU_] |396| 
        TBIT      *+XAR4[0],#0          ; [CPU_] |396| 
        B         $C$L33,NTC            ; [CPU_] |396| 
        ; branchcc occurs ; [] |396| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 399,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 399 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |399| 
        B         $C$L38,UNC            ; [CPU_] |399| 
        ; branch occurs ; [] |399| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 402,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 402 | offsetObjdict = (UNS16) (d->firstIndex->PDO_TRS + pdoNum); // È¡Í¨ÐÅ ²Î
;     | Êý Æ«ÒÆÁ¿                                                              
; 404 | MSG_WAR (0x3968, "  PDO is on EVENT. Trans type : ", *((UNS8 *) d->objd
;     | ict[offsetObjdict].pSubindex[2].pObject));                             
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |402| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |402| 
        MOV       AH,*+XAR4[4]          ; [CPU_] |402| 
        ADD       AH,AR1                ; [CPU_] |402| 
        MOVZ      AR3,AH                ; [CPU_] |402| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 406,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | memset(&pdo, 0, sizeof(pdo));                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |406| 
        SUBB      XAR4,#15              ; [CPU_U] |406| 
        MOVZ      AR4,AR4               ; [CPU_] |406| 
        RPT       #10
||     MOV       *XAR4++,#0            ; [CPU_] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 407,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | if (buildPDO (d, pdoNum, &pdo)) // ´´½¨ pdo                            
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |407| 
        MOV       AL,AR1                ; [CPU_] 
        MOVL      XAR4,XAR2             ; [CPU_] |407| 
        SUBB      XAR5,#15              ; [CPU_U] |407| 
        MOVZ      AR5,AR5               ; [CPU_] |407| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_buildPDO")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_buildPDO            ; [CPU_] |407| 
        ; call occurs [#_buildPDO] ; [] |407| 
        CMPB      AL,#0                 ; [CPU_] |407| 
        B         $C$L34,EQ             ; [CPU_] |407| 
        ; branchcc occurs ; [] |407| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 409,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | MSG_ERR (0x3907, " Couldn't build TPDO number : ", pdoNum);  // ²»³É¹¦
;     | Ôò·µ»Ø 0                                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |409| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |409| 
        MOV       *-SP[3],#14599        ; [CPU_] |409| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_ssprintf")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |409| 
        ; call occurs [#_ssprintf] ; [] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 410,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | return 0;                                                              
; 412 | // Ê±¼äµ½ µ« PDO ÄÚÈÝÎ´±ä Ôò²»·¢·¢, Ö±½Ó·µ»Ø , ÓÉÓÚ PDOEventTimerAlarm
;     | ¶¨Ê±»á Çå cob_id, Òò´Ë ÄÚÈÝ ²»Í¬ ¶ø·¢ËÍ                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |410| 
        B         $C$L38,UNC            ; [CPU_] |410| 
        ; branch occurs ; [] |410| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 414,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | if (d->PDO_status[pdoNum].last_message.cob_id == pdo.cob_id            
; 415 |     && d->PDO_status[pdoNum].last_message.len == pdo.len               
; 416 |     && memcmp(d->PDO_status[pdoNum].last_message.data, pdo.data, 8) ==
;     | 0                                                                      
; 417 |   )                                                                    
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |414| 
        MOV       T,AR1                 ; [CPU_] |414| 
        MPYU      ACC,T,AL              ; [CPU_] |414| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |414| 
        MOVL      XAR4,ACC              ; [CPU_] |414| 
        MOVZ      AR6,*+XAR4[3]         ; [CPU_] |414| 
        MOVU      ACC,*-SP[15]          ; [CPU_] |414| 
        CMPL      ACC,XAR6              ; [CPU_] |414| 
        B         $C$L35,NEQ            ; [CPU_] |414| 
        ; branchcc occurs ; [] |414| 
        MOVB      AL,#14                ; [CPU_] |414| 
        MPYU      ACC,T,AL              ; [CPU_] |414| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |414| 
        MOVL      XAR4,ACC              ; [CPU_] |414| 
        MOVZ      AR6,*+XAR4[5]         ; [CPU_] |414| 
        MOVU      ACC,*-SP[13]          ; [CPU_] |414| 
        CMPL      ACC,XAR6              ; [CPU_] |414| 
        B         $C$L35,NEQ            ; [CPU_] |414| 
        ; branchcc occurs ; [] |414| 
        MOVZ      AR5,SP                ; [CPU_] |414| 
        MOVB      AL,#14                ; [CPU_] |414| 
        MPYU      ACC,T,AL              ; [CPU_] |414| 
        SUBB      XAR5,#12              ; [CPU_U] |414| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |414| 
        MOVZ      AR5,AR5               ; [CPU_] |414| 
        ADDB      ACC,#6                ; [CPU_] |414| 
        MOVL      XAR4,ACC              ; [CPU_] |414| 
        MOVB      ACC,#8                ; [CPU_] |414| 
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_memcmp")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_memcmp              ; [CPU_] |414| 
        ; call occurs [#_memcmp] ; [] |414| 
        CMPB      AL,#0                 ; [CPU_] |414| 
        B         $C$L35,NEQ            ; [CPU_] |414| 
        ; branchcc occurs ; [] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 420,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | return 0;                                                              
; 422 | else // Êý¾Ý ²»Í¬, Ðè PDO ´«ËÍ ,ÏÈÉè ¶¨Ê± µ÷ÓÃ »Øµ÷º¯Êý , È»ºó·¢ËÍ     
; 425 | TIMEVAL EventTimerDuration;                                            
; 426 | TIMEVAL InhibitTimerDuration;                                          
; 428 | MSG_WAR (0x306A, "Changes TPDO number : ", pdoNum);                    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |420| 
        B         $C$L38,UNC            ; [CPU_] |420| 
        ; branch occurs ; [] |420| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 430,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 430 | EventTimerDuration = *(UNS16 *) d->objdict[offsetObjdict].pSubindex[5].
;     | pObject;   /* ¶¨Ê±´¥·¢Ê±¼ä */                                          
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR3 << 2          ; [CPU_] |430| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |430| 
        MOVL      XAR4,ACC              ; [CPU_] |430| 
        MOVB      ACC,#34               ; [CPU_] |430| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |430| 
        MOVL      XAR4,ACC              ; [CPU_] |430| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |430| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |430| 
        MOV       *-SP[16],AL           ; [CPU_] |430| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 431,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 431 | InhibitTimerDuration = *(UNS16 *) d->objdict[offsetObjdict].pSubindex[3
;     | ].pObject; /* Éú²ú ½ûÖ¹ Ô¼Êø Ê±¼ä */                                   
;----------------------------------------------------------------------
        MOV       ACC,AR3 << 2          ; [CPU_] |431| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |431| 
        MOVL      XAR4,ACC              ; [CPU_] |431| 
        MOVB      ACC,#22               ; [CPU_] |431| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |431| 
        MOVL      XAR4,ACC              ; [CPU_] |431| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |431| 
        MOVZ      AR3,*+XAR4[0]         ; [CPU_] |431| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 434,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | if (EventTimerDuration) /* PDO ·¢ËÍ, ¶¨Ê±´¥·¢ PDO, Ôò³¬Ê±±¨¾¯  */      
;----------------------------------------------------------------------
        MOV       AL,*-SP[16]           ; [CPU_] 
        B         $C$L36,EQ             ; [CPU_] |434| 
        ; branchcc occurs ; [] |434| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 436,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 436 | DelAlarm (d->PDO_status[pdoNum].event_timer,d->canHandle); // É¾³ý ±¾´Î
;     | ¾¯±¨                                                                   
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |436| 
        MOV       T,AR1                 ; [CPU_] |436| 
        MPYU      ACC,T,AL              ; [CPU_] |436| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |436| 
        MOVL      XAR4,ACC              ; [CPU_] |436| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |436| 
        MOVL      ACC,XAR2              ; [CPU_] |436| 
        ADD       ACC,#5921 << 0        ; [CPU_] |436| 
        MOVL      XAR4,ACC              ; [CPU_] |436| 
        MOV       AL,AR6                ; [CPU_] |436| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |436| 
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |436| 
        ; call occurs [#_DelAlarm] ; [] |436| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 437,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 437 | d->PDO_status[pdoNum].event_timer = SetAlarm (d, pdoNum, &PDOEventTimer
;     | Alarm,MS_TO_TIMEVAL (EventTimerDuration), 0);/* Éè ¶¨Ê± ·¢ËÍ  PDOEventT
;     | imerAlarm »Øµ÷º¯Êý  */                                                 
;----------------------------------------------------------------------
        MOV       T,#1000               ; [CPU_] |437| 
        MOV       AL,*-SP[16]           ; [CPU_] |437| 
        MOVB      XAR6,#0               ; [CPU_] |437| 
        MOVL      XAR4,XAR2             ; [CPU_] |437| 
        MOVL      XAR5,#_PDOEventTimerAlarm ; [CPU_U] |437| 
        MPYXU     ACC,T,AL              ; [CPU_] |437| 
        MOVL      *-SP[2],ACC           ; [CPU_] |437| 
        MOVU      ACC,AR1               ; [CPU_] |437| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |437| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |437| 
        ; call occurs [#_SetAlarm] ; [] |437| 
        MOV       T,AR1                 ; [CPU_] |437| 
        MOVZ      AR6,AL                ; [CPU_] |437| 
        MOVB      AL,#14                ; [CPU_] |437| 
        MPYU      P,T,AL                ; [CPU_] |437| 
        MOVL      ACC,P                 ; [CPU_] |437| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |437| 
        MOVL      XAR4,ACC              ; [CPU_] |437| 
        MOV       *+XAR4[1],AR6         ; [CPU_] |437| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 441,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 441 | if (InhibitTimerDuration) /* PDO ·¢ËÍ,  Ê±¼äÔ¼Êø µÄ PDO, ·¢ËÍ ÊÂ¼þ »ò Ö
;     | ÜÆÚ PDO, ²¢ ÉèÖÃ³¬Ê± Óë »Øµ÷ º¯Êý  */                                  
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] 
        B         $C$L37,EQ             ; [CPU_] |441| 
        ; branchcc occurs ; [] |441| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 443,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 443 | DelAlarm (d->PDO_status[pdoNum].inhibit_timer,d->canHandle);// É¾³ý ±¾´
;     | Î¾¯±¨                                                                  
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |443| 
        MOV       T,AR1                 ; [CPU_] |443| 
        MPYU      ACC,T,AL              ; [CPU_] |443| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |443| 
        MOVL      XAR4,ACC              ; [CPU_] |443| 
        MOVZ      AR6,*+XAR4[2]         ; [CPU_] |443| 
        MOVL      ACC,XAR2              ; [CPU_] |443| 
        ADD       ACC,#5921 << 0        ; [CPU_] |443| 
        MOVL      XAR4,ACC              ; [CPU_] |443| 
        MOV       AL,AR6                ; [CPU_] |443| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |443| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |443| 
        ; call occurs [#_DelAlarm] ; [] |443| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 444,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 444 | d->PDO_status[pdoNum].inhibit_timer = SetAlarm (d, pdoNum, &PDOInhibitT
;     | imerAlarm,  US_TO_TIMEVAL (InhibitTimerDuration * 100), 0);/* ÉèÖÃ µ¥´Î
;     |  ±¨¾¯ PDOInhibitTimerAlarm, Ê±¼ä, µ¥´Î  */                             
;----------------------------------------------------------------------
        MOV       T,#100                ; [CPU_] |444| 
        MOVB      XAR6,#0               ; [CPU_] |444| 
        MPYXU     ACC,T,AR3             ; [CPU_] |444| 
        MOVL      XAR4,XAR2             ; [CPU_] |444| 
        MOVL      XAR5,#_PDOInhibitTimerAlarm ; [CPU_U] |444| 
        MOVL      *-SP[2],ACC           ; [CPU_] |444| 
        MOVU      ACC,AR1               ; [CPU_] |444| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |444| 
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |444| 
        ; call occurs [#_SetAlarm] ; [] |444| 
        MOV       T,AR1                 ; [CPU_] |444| 
        MOVZ      AR6,AL                ; [CPU_] |444| 
        MOVB      AL,#14                ; [CPU_] |444| 
        MPYU      P,T,AL                ; [CPU_] |444| 
        MOVL      ACC,P                 ; [CPU_] |444| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |444| 
        MOVL      XAR4,ACC              ; [CPU_] |444| 
        MOV       *+XAR4[2],AR6         ; [CPU_] |444| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 447,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | d->PDO_status[pdoNum].transmit_type_parameter |=   PDO_INHIBITED; // Éè
;     | ÏÞÖ¹, Ê±¼äµ½Ç° ²»ÔÙ·¢ PDO                                              
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |447| 
        MPYU      ACC,T,AL              ; [CPU_] |447| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |447| 
        MOVL      XAR4,ACC              ; [CPU_] |447| 
        OR        *+XAR4[0],#0x0001     ; [CPU_] |447| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 450,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | sendPdo(d, pdoNum, &pdo); // PDO ·¢ËÍ                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |450| 
        MOVU      ACC,AR1               ; [CPU_] |450| 
        MOVL      XAR4,XAR2             ; [CPU_] |450| 
        SUBB      XAR5,#15              ; [CPU_U] |450| 
        MOVZ      AR5,AR5               ; [CPU_] |450| 
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_sendPdo")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_sendPdo             ; [CPU_] |450| 
        ; call occurs [#_sendPdo] ; [] |450| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 452,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |452| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 453,column 1,is_stmt,isa 0
        SUBB      SP,#16                ; [CPU_U] 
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
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$142, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$142, DW_AT_TI_end_line(0x1c5)
	.dwattr $C$DW$142, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$142

	.sect	".text"
	.clink
	.global	_PDOEventTimerAlarm

$C$DW$160	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$160, DW_AT_name("PDOEventTimerAlarm")
	.dwattr $C$DW$160, DW_AT_low_pc(_PDOEventTimerAlarm)
	.dwattr $C$DW$160, DW_AT_high_pc(0x00)
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_PDOEventTimerAlarm")
	.dwattr $C$DW$160, DW_AT_external
	.dwattr $C$DW$160, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$160, DW_AT_TI_begin_line(0x1c8)
	.dwattr $C$DW$160, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$160, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 457,column 1,is_stmt,address _PDOEventTimerAlarm,isa 0

	.dwfde $C$DW$CIE, _PDOEventTimerAlarm
$C$DW$161	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$161, DW_AT_name("d")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg12]

$C$DW$162	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$162, DW_AT_name("pdoNum")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 456 | void PDOEventTimerAlarm (CO_Data * d, UNS32 pdoNum) /* ¶¨Ê± PDO, ÓÐµãÀà
;     | ËÆ ÖÜÆÚ PDO, ÖÜÆÚÎªÍ¬Ò»Ê±ÖÓ ¶ø ¶¨Ê±Îª ÏìÓ¦ºóÔÙÉè, ·ÇÍ¬Ò»Ê±ÖÓ.   */     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PDOEventTimerAlarm           FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PDOEventTimerAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$163	.dwtag  DW_TAG_variable
	.dwattr $C$DW$163, DW_AT_name("d")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pdoNum
$C$DW$164	.dwtag  DW_TAG_variable
	.dwattr $C$DW$164, DW_AT_name("pdoNum")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg16]

        MOVL      XAR6,ACC              ; [CPU_] |457| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 459,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 459 | d->PDO_status[pdoNum].event_timer = TIMER_NONE; /* -1, 255*/           
;----------------------------------------------------------------------
        MOVB      ACC,#14               ; [CPU_] |459| 
        MOVL      XT,ACC                ; [CPU_] |459| 
        IMPYL     P,XT,XAR6             ; [CPU_] |459| 
        MOVL      ACC,P                 ; [CPU_] |459| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |459| 
        MOVL      XAR5,ACC              ; [CPU_] |459| 
        MOV       *+XAR5[1],#-1         ; [CPU_] |459| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 461,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | d->PDO_status[pdoNum].last_message.cob_id = 0; // ²»ÉèÎª 0 , sendOnePDO
;     | event ¿ÉÄÜ ·¢ËÍ²»³öÈ¥                                                  
;----------------------------------------------------------------------
        IMPYL     P,XT,XAR6             ; [CPU_] |461| 
        MOVL      ACC,P                 ; [CPU_] |461| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |461| 
        MOVL      XAR5,ACC              ; [CPU_] |461| 
        MOV       *+XAR5[3],#0          ; [CPU_] |461| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 462,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | sendOnePDOevent (d, (UNS8) pdoNum); // ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |462| 
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_sendOnePDOevent")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_sendOnePDOevent     ; [CPU_] |462| 
        ; call occurs [#_sendOnePDOevent] ; [] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 463,column 1,is_stmt,isa 0
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$160, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$160, DW_AT_TI_end_line(0x1cf)
	.dwattr $C$DW$160, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$160

	.sect	".text"
	.clink
	.global	_PDOInhibitTimerAlarm

$C$DW$167	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$167, DW_AT_name("PDOInhibitTimerAlarm")
	.dwattr $C$DW$167, DW_AT_low_pc(_PDOInhibitTimerAlarm)
	.dwattr $C$DW$167, DW_AT_high_pc(0x00)
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_PDOInhibitTimerAlarm")
	.dwattr $C$DW$167, DW_AT_external
	.dwattr $C$DW$167, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$167, DW_AT_TI_begin_line(0x1d2)
	.dwattr $C$DW$167, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$167, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 467,column 1,is_stmt,address _PDOInhibitTimerAlarm,isa 0

	.dwfde $C$DW$CIE, _PDOInhibitTimerAlarm
$C$DW$168	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$168, DW_AT_name("d")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg12]

$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_name("pdoNum")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 466 | void PDOInhibitTimerAlarm (CO_Data * d, UNS32 pdoNum) /* Ê±¼äÔ¼ÊøµÄ PDO
;     | , ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO,ÉèÖÃ³¬Ê± Óë »Øµ÷ º¯Êý, Êý¾Ý ÏàÍ¬ ¿ÉÄÜ²»»á·¢ËÍ, 
;     |  Éú²ú ½ûÖ¹ Ô¼Êø »Øµ÷ º¯Êý */                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PDOInhibitTimerAlarm         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PDOInhibitTimerAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("d")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pdoNum
$C$DW$171	.dwtag  DW_TAG_variable
	.dwattr $C$DW$171, DW_AT_name("pdoNum")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg16]

        MOVL      XAR6,ACC              ; [CPU_] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 469,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 469 | d->PDO_status[pdoNum].inhibit_timer = TIMER_NONE;                      
;----------------------------------------------------------------------
        MOVB      ACC,#14               ; [CPU_] |469| 
        MOVL      XT,ACC                ; [CPU_] |469| 
        IMPYL     P,XT,XAR6             ; [CPU_] |469| 
        MOVL      ACC,P                 ; [CPU_] |469| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |469| 
        MOVL      XAR5,ACC              ; [CPU_] |469| 
        MOV       *+XAR5[2],#-1         ; [CPU_] |469| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 471,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 471 | d->PDO_status[pdoNum].transmit_type_parameter &= ~PDO_INHIBITED; // Çå³
;     | ý ±êÖ¾, sendOnePDOevent ³ÌÐò²ÅÄÜ·¢ Ê±¼äÔ¼Êø PDO                        
;----------------------------------------------------------------------
        IMPYL     ACC,XT,XAR6           ; [CPU_] |471| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |471| 
        MOVL      XAR5,ACC              ; [CPU_] |471| 
        AND       *+XAR5[0],#0xfffe     ; [CPU_] |471| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 472,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | sendOnePDOevent (d, (UNS8) pdoNum); // ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |472| 
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_name("_sendOnePDOevent")
	.dwattr $C$DW$172, DW_AT_TI_call

        LCR       #_sendOnePDOevent     ; [CPU_] |472| 
        ; call occurs [#_sendOnePDOevent] ; [] |472| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 473,column 1,is_stmt,isa 0
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$167, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$167, DW_AT_TI_end_line(0x1d9)
	.dwattr $C$DW$167, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$167

	.sect	".text"
	.clink
	.global	__RxPDO_EventTimers_Handler

$C$DW$174	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$174, DW_AT_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$174, DW_AT_low_pc(__RxPDO_EventTimers_Handler)
	.dwattr $C$DW$174, DW_AT_high_pc(0x00)
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("__RxPDO_EventTimers_Handler")
	.dwattr $C$DW$174, DW_AT_external
	.dwattr $C$DW$174, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$174, DW_AT_TI_begin_line(0x1dc)
	.dwattr $C$DW$174, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$174, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 477,column 1,is_stmt,address __RxPDO_EventTimers_Handler,isa 0

	.dwfde $C$DW$CIE, __RxPDO_EventTimers_Handler
$C$DW$175	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$175, DW_AT_name("d")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg12]

$C$DW$176	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$176, DW_AT_name("pdoNum")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 476 | void _RxPDO_EventTimers_Handler(CO_Data *d, UNS32 pdoNum) //¿Õº¯Êý,RxPD
;     | O_EventTimers_Handler  ÓÉÓÚ RxPDO_EventTimers=NULL, ¸Ãº¯ÊýÎ´¼¤»î.   ½ÓÊ
;     | Õ PDO ³¬Ê±»Ø µ÷º¯Êý RxPDO_EventTimers_Handler                          
; 478 | #warn "ÔÚ´Ë ¼ÓÈë Canb PDO½ÓÊÕ ³¬Ê± ´¦Àí ´úÂë"                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __RxPDO_EventTimers_Handler   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__RxPDO_EventTimers_Handler:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 479,column 1,is_stmt,isa 0
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$174, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$174, DW_AT_TI_end_line(0x1df)
	.dwattr $C$DW$174, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$174

	.sect	".text"
	.clink
	.global	__sendPDOevent

$C$DW$178	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$178, DW_AT_name("_sendPDOevent")
	.dwattr $C$DW$178, DW_AT_low_pc(__sendPDOevent)
	.dwattr $C$DW$178, DW_AT_high_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("__sendPDOevent")
	.dwattr $C$DW$178, DW_AT_external
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$178, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$178, DW_AT_TI_begin_line(0x1eb)
	.dwattr $C$DW$178, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$178, DW_AT_TI_max_frame_size(-24)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 492,column 1,is_stmt,address __sendPDOevent,isa 0

	.dwfde $C$DW$CIE, __sendPDOevent
$C$DW$179	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$179, DW_AT_name("d")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$179, DW_AT_location[DW_OP_reg12]

$C$DW$180	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$180, DW_AT_name("isSyncEvent")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_isSyncEvent")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 491 | UNS8 _sendPDOevent (CO_Data * d, UNS8 isSyncEvent)  // ÊÜ PDO 1005 µÄ 0
;     | x80000000 ¿ØÖÆ, ÊÂ¼þ »ò ÖÜÆÚ »ò Í¬²½ PDO ·¢ËÍ,  »á×Ô¶¯ ¼ì²â  PDO , Ìõ¼þ
;     | ²»Âú×ã ²»·¢ËÍ                                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __sendPDOevent                FR SIZE:  22           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 13 Auto,  6 SOE     *
;***************************************************************

__sendPDOevent:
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
        ADDB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -24
;* AR2   assigned to _d
$C$DW$181	.dwtag  DW_TAG_variable
	.dwattr $C$DW$181, DW_AT_name("d")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg8]

$C$DW$182	.dwtag  DW_TAG_variable
	.dwattr $C$DW$182, DW_AT_name("isSyncEvent")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_isSyncEvent")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_breg20 -15]

;* AR1   assigned to _pdoNum
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("pdoNum")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg6]

;* AR4   assigned to _pTransmissionType
$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("pTransmissionType")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_pTransmissionType")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _status
$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("status")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_status")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_reg16]

;* AR3   assigned to _offsetObjdict
$C$DW$186	.dwtag  DW_TAG_variable
	.dwattr $C$DW$186, DW_AT_name("offsetObjdict")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_offsetObjdict")
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$186, DW_AT_location[DW_OP_reg10]

$C$DW$187	.dwtag  DW_TAG_variable
	.dwattr $C$DW$187, DW_AT_name("lastIndex")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$187, DW_AT_location[DW_OP_breg20 -16]

$C$DW$188	.dwtag  DW_TAG_variable
	.dwattr $C$DW$188, DW_AT_name("pdo")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_pdo")
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$188, DW_AT_location[DW_OP_breg20 -14]

        MOVL      XAR2,XAR4             ; [CPU_] |492| 
        MOV       *-SP[15],AL           ; [CPU_] |492| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 493,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 493 | UNS8 pdoNum = 0x00;           /* number of the actual processed pdo-nr.
;     |  */                                                                    
; 494 | UNS8 *pTransmissionType = NULL;
;     |                                                                        
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |493| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 495,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 495 | UNS8 status = state3;   // ÉèÎª ×´Ì¬ 3                                 
;----------------------------------------------------------------------
        MOVB      XAR6,#3               ; [CPU_] |495| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 496,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 496 | UNS16 offsetObjdict = d->firstIndex->PDO_TRS;         /* PDO ·¢ËÍ */   
; 497 | UNS16 offsetObjdictMap = d->firstIndex->PDO_TRS_MAP;                   
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |496| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |496| 
        MOVZ      AR3,*+XAR4[4]         ; [CPU_] |496| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 498,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | UNS16 lastIndex = d->lastIndex->PDO_TRS;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |498| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |498| 
        MOV       AL,*+XAR4[4]          ; [CPU_] |498| 
        MOV       *-SP[16],AL           ; [CPU_] |498| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 500,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 500 | if (!d->CurrentCommunicationState.csPDO) /* Î´¿ªÍ¨ PDO */              
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |500| 
        ADD       ACC,#343 << 4         ; [CPU_] |500| 
        MOVL      XAR4,ACC              ; [CPU_] |500| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |500| 
        B         $C$L39,NEQ            ; [CPU_] |500| 
        ; branchcc occurs ; [] |500| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 502,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |502| 
        B         $C$L56,UNC            ; [CPU_] |502| 
        ; branch occurs ; [] |502| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 506,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | if (offsetObjdict)  // ÓÐ PDO ·¢ËÍ                                     
; 508 |     Message pdo;/* = Message_Initializer;*/                            
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] 
        B         $C$L55,EQ             ; [CPU_] |506| 
        ; branchcc occurs ; [] |506| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 509,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | memset(&pdo, 0, sizeof(pdo)); // Çå 0                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |509| 
        SUBB      XAR4,#14              ; [CPU_U] |509| 
        MOVZ      AR4,AR4               ; [CPU_] |509| 
        RPT       #10
||     MOV       *XAR4++,#0            ; [CPU_] |509| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 510,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 510 | while (offsetObjdict <= lastIndex) // ËÀÑ­»·                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[16]           ; [CPU_] 
        CMP       AL,AR3                ; [CPU_] |510| 
        B         $C$L55,LO             ; [CPU_] |510| 
        ; branchcc occurs ; [] |510| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 512,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 512 | switch (status)                                                        
; 514 |   case state3: // ÆðÊ¼                                                 
; 516 |     if ( *(UNS32 *) d->objdict[offsetObjdict].pSubindex[1].pObject & 0x
;     | 80000000) // Î´¼¤»î Ôò ÏÂÒ»¸ö PDO                                      
; 518 |             MSG_WAR (0x3960, "Not a valid PDO ", 0x1800 + pdoNum);     
; 520 |             status = state11; // ×ªÏÂÒ»¸ö TPO                          
; 521 |             break;                                                     
; 524 |     pTransmissionType = (UNS8 *) d->objdict[offsetObjdict].pSubindex[2]
;     | .pObject; //Sub[2].pObject ´æ Transmission_Type µØÖ·                   
; 525 |     MSG_WAR (0x3962, "Reading PDO at index : ", 0x1800 + pdoNum);      
; 530 |     if (isSyncEvent &&                                                 
; 531 |         (*pTransmissionType >= TRANS_SYNC_MIN) && (*pTransmissionType <
;     | = TRANS_SYNC_MAX) &&                                                   
; 532 |         ( ++d->PDO_status[pdoNum].transmit_type_parameter == *pTransmis
;     | sionType)                                                              
; 533 |        )                                                               
; 534 |     { // ·¢ËÍ Í¬²½ PDO                                                 
; 535 |         d->PDO_status[pdoNum].transmit_type_parameter = 0;  /*Reset cou
;     | nt of SYNC , Í¬²½ ·½Ê½  ·¢ËÍ PDO */                                    
; 536 |         MSG_WAR (0x3964, "  PDO is on SYNCHRO. Trans type : ",  *pTrans
;     | missionType);                                                          
; 537 |         //--- Éú³É PDO -----------                                     
; 538 |         memset(&pdo, 0, sizeof(pdo));                                  
; 539 |         if (buildPDO (d, pdoNum, &pdo)) // Éú³É PDO ºó×ª state5 ·¢ËÍ   
; 541 |             MSG_ERR (0x1906, " Couldn't build TPDO number : ",   pdoNum
;     | );                                                                     
; 542 |             status = state11;                                          
; 543 |             break;                                                     
; 545 |         status = state5;  // ×ª·¢ËÍ                                    
; 549 |     else if (isSyncEvent  && (*pTransmissionType == TRANS_RTR_SYNC/*252
;     |  */))                                                                  
; 550 |     {  // Ô¶³Ì PDO , Ö»ÓÐ Í¬²½ÐÅºÅ Ê± ²ÅÓÐ RTR PDO                     
; 551 |         if (buildPDO(d, pdoNum, &d->PDO_status[pdoNum].last_message)) /
;     | / Ö»Éú³É, ²»ÂíÉÏ·¢ËÍ, Ê¹ÓÃ last_message »º´æ, Éú³ÉÔ¶³ÌÍ¬²½ PDO         
; 553 |             MSG_ERR (0x1966, " Couldn't build TPDO number : ",    pdoNu
;     | m);                                                                    
; 554 |             d->PDO_status[pdoNum].transmit_type_parameter &=   ~PDO_RTR
;     | _SYNC_READY;                                                           
; 556 |         else // ½¨ PDO ³É¹¦                                            
; 558 |             d->PDO_status[pdoNum].transmit_type_parameter |=  PDO_RTR_S
;     | YNC_READY; /* ÉèÖÃ ×¼±¸¾ÍÐ÷ */                                         
; 560 |         status = state11;                                              
; 561 |         break;                                                         
; 563 |   else /* If transmission on Event and not inhibited, check for changes
;     |  */                                                                    
; 564 |               {   // ÐèÍ¬²½ ÇÒ ÀàÐÍ ÖÜÆÚ PDO, »ò ·ÇÍ¬²½ ÇÒ ÀàÐÍÎªÊÂ¼þ ´
;     | ¥·¢ ÇÒ ÎÞÔ¼Êø Ê±¼ä Ôò·¢ËÍ PDO                                          
; 565 |       if ( (isSyncEvent && (*pTransmissionType == TRANS_SYNC_ACYCLIC))
;     | ||                                                                     
; 566 |            (!isSyncEvent && (*pTransmissionType == TRANS_EVENT_PROFILE
;     | || *pTransmissionType == TRANS_EVENT_SPECIFIC)                         
; 567 |              && !(d->PDO_status[pdoNum].transmit_type_parameter & PDO_I
;     | NHIBITED))/* bit0=0 ·¢ËÍ */                                            
; 568 |          )                                                             
; 569 |       { // ÖÜÆÚ PDO, »òÊÂ¼þ´¥·¢ ÇÒ Ô¼Êø Ê±¼äµ½  µÄ PDO , Ðè·¢ËÍ        
; 570 |         sendOnePDOevent(d, pdoNum);  // ÓÐÊ±¼äÔ¼Êø, ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ P
;     | DO                                                                     
; 571 |         status = state11;                                              
; 573 |       else  // ·ñÔò ²»·¢ËÍ                                             
; 575 |         MSG_WAR (0x306C, "  PDO is not on EVENT or synchro or not at th
;     | is SYNC. Trans type : ", *pTransmissionType);                          
; 576 |         status = state11;                                              
; 579 |     break;                                                             
; 580 |   case state5:       // ·¢ËÍ Í¬²½ PDO Send the pdo                     
; 581 |     sendPdo(d, pdoNum, &pdo);  // ·¢ËÍ Í¬²½ PDO                        
; 582 |     status = state11;                                                  
; 583 |     break;                                                             
; 584 |   case state11:      /*Go to next TPDO */                              
; 585 |     pdoNum++;                                                          
; 586 |     offsetObjdict++;  // Æ«ÒÆÁ¿Ôö¼Ó                                    
; 587 |     offsetObjdictMap++;                                                
; 588 |     MSG_WAR (0x3970, "next pdo index : ", pdoNum);                     
; 589 |     status = state3;                                                   
; 590 |     break;                                                             
; 592 |   default:                                                             
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |512| 
        CMPB      AL,#3                 ; [CPU_] |512| 
        B         $C$L41,EQ             ; [CPU_] |512| 
        ; branchcc occurs ; [] |512| 
        CMPB      AL,#5                 ; [CPU_] |512| 
        B         $C$L53,EQ             ; [CPU_] |512| 
        ; branchcc occurs ; [] |512| 
        CMPB      AL,#11                ; [CPU_] |512| 
        B         $C$L52,EQ             ; [CPU_] |512| 
        ; branchcc occurs ; [] |512| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 593,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | MSG_ERR (0x1972, "Unknown state has been reached :", status);          
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |593| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |593| 
        MOV       *-SP[3],#6514         ; [CPU_] |593| 
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_ssprintf")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |593| 
        ; call occurs [#_ssprintf] ; [] |593| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 594,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 594 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |594| 
        B         $C$L56,UNC            ; [CPU_] |594| 
        ; branch occurs ; [] |594| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 516,column 15,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |516| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |516| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |516| 
        MOVL      XAR4,ACC              ; [CPU_] |516| 
        MOVB      ACC,#10               ; [CPU_] |516| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |516| 
        MOVL      XAR4,ACC              ; [CPU_] |516| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |516| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |516| 
        AND       ACC,#32768 << 16      ; [CPU_] |516| 
        B         $C$L51,NEQ            ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 524,column 15,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |524| 
        MOV       ACC,AL << 2           ; [CPU_] |524| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |524| 
        MOVL      XAR4,ACC              ; [CPU_] |524| 
        MOVB      ACC,#16               ; [CPU_] |524| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |524| 
        MOVL      XAR4,ACC              ; [CPU_] |524| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |524| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 530,column 15,is_stmt,isa 0
        MOV       AL,*-SP[15]           ; [CPU_] 
        B         $C$L43,EQ             ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |530| 
        B         $C$L43,EQ             ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |530| 
        CMPB      AL,#240               ; [CPU_] |530| 
        B         $C$L43,HI             ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
        MOVB      AL,#14                ; [CPU_] |530| 
        MOV       T,AR1                 ; [CPU_] |530| 
        MPYU      ACC,T,AL              ; [CPU_] |530| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |530| 
        MOVL      XAR5,ACC              ; [CPU_] |530| 
        INC       *+XAR5[0]             ; [CPU_] |530| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |530| 
        MOVZ      AR6,AL                ; [CPU_] |530| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |530| 
        CMPL      ACC,XAR6              ; [CPU_] |530| 
        B         $C$L43,NEQ            ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 535,column 19,is_stmt,isa 0
        MOVB      AL,#14                ; [CPU_] |535| 
        MPYU      ACC,T,AL              ; [CPU_] |535| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |535| 
        MOVL      XAR4,ACC              ; [CPU_] |535| 
        MOV       *+XAR4[0],#0          ; [CPU_] |535| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 538,column 19,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |538| 
        SUBB      XAR4,#14              ; [CPU_U] |538| 
        MOVZ      AR4,AR4               ; [CPU_] |538| 
        RPT       #10
||     MOV       *XAR4++,#0            ; [CPU_] |538| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 539,column 19,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |539| 
        MOVL      XAR4,XAR2             ; [CPU_] |539| 
        MOV       AL,T                  ; [CPU_] 
        SUBB      XAR5,#14              ; [CPU_U] |539| 
        MOVZ      AR5,AR5               ; [CPU_] |539| 
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_name("_buildPDO")
	.dwattr $C$DW$190, DW_AT_TI_call

        LCR       #_buildPDO            ; [CPU_] |539| 
        ; call occurs [#_buildPDO] ; [] |539| 
        CMPB      AL,#0                 ; [CPU_] |539| 
        B         $C$L42,NEQ            ; [CPU_] |539| 
        ; branchcc occurs ; [] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 545,column 19,is_stmt,isa 0
        MOVB      XAR6,#5               ; [CPU_] |545| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 546,column 15,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |546| 
        ; branch occurs ; [] |546| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 541,column 23,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |541| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |541| 
        MOV       *-SP[3],#6406         ; [CPU_] |541| 
$C$DW$191	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$191, DW_AT_low_pc(0x00)
	.dwattr $C$DW$191, DW_AT_name("_ssprintf")
	.dwattr $C$DW$191, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |541| 
        ; call occurs [#_ssprintf] ; [] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 542,column 23,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 543,column 23,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |543| 
        ; branch occurs ; [] |543| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 549,column 20,is_stmt,isa 0
        MOV       AL,*-SP[15]           ; [CPU_] 
        B         $C$L46,EQ             ; [CPU_] |549| 
        ; branchcc occurs ; [] |549| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |549| 
        CMPB      AL,#252               ; [CPU_] |549| 
        B         $C$L46,NEQ            ; [CPU_] |549| 
        ; branchcc occurs ; [] |549| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 551,column 19,is_stmt,isa 0
        MOVB      AL,#14                ; [CPU_] |551| 
        MOV       T,AR1                 ; [CPU_] |551| 
        MPYU      ACC,T,AL              ; [CPU_] |551| 
        MOVL      XAR4,XAR2             ; [CPU_] |551| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |551| 
        ADDB      ACC,#3                ; [CPU_] |551| 
        MOVL      XAR5,ACC              ; [CPU_] |551| 
        MOV       AL,T                  ; [CPU_] |551| 
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_name("_buildPDO")
	.dwattr $C$DW$192, DW_AT_TI_call

        LCR       #_buildPDO            ; [CPU_] |551| 
        ; call occurs [#_buildPDO] ; [] |551| 
        CMPB      AL,#0                 ; [CPU_] |551| 
        B         $C$L44,NEQ            ; [CPU_] |551| 
        ; branchcc occurs ; [] |551| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 558,column 23,is_stmt,isa 0
        MOVB      AL,#14                ; [CPU_] |558| 
        MOV       T,AR1                 ; [CPU_] |558| 
        MPYU      ACC,T,AL              ; [CPU_] |558| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |558| 
        MOVL      XAR4,ACC              ; [CPU_] |558| 
        OR        *+XAR4[0],#0x0001     ; [CPU_] |558| 
        B         $C$L45,UNC            ; [CPU_] |558| 
        ; branch occurs ; [] |558| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 553,column 23,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |553| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |553| 
        MOV       *-SP[3],#6502         ; [CPU_] |553| 
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_name("_ssprintf")
	.dwattr $C$DW$193, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |553| 
        ; call occurs [#_ssprintf] ; [] |553| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 554,column 23,is_stmt,isa 0
        MOVB      AL,#14                ; [CPU_] |554| 
        MOV       T,AR1                 ; [CPU_] |554| 
        MPYU      ACC,T,AL              ; [CPU_] |554| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |554| 
        MOVL      XAR4,ACC              ; [CPU_] |554| 
        AND       *+XAR4[0],#0xfffe     ; [CPU_] |554| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 560,column 19,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |560| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 561,column 19,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |561| 
        ; branch occurs ; [] |561| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 565,column 17,is_stmt,isa 0
        MOV       AL,*-SP[15]           ; [CPU_] 
        B         $C$L47,EQ             ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |565| 
        B         $C$L50,EQ             ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
$C$L47:    
        MOV       AL,*-SP[15]           ; [CPU_] 
        B         $C$L49,NEQ            ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |565| 
        CMPB      AL,#255               ; [CPU_] |565| 
        B         $C$L48,EQ             ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |565| 
        CMPB      AL,#254               ; [CPU_] |565| 
        B         $C$L49,NEQ            ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
$C$L48:    
        MOVB      AL,#14                ; [CPU_] |565| 
        MOV       T,AR1                 ; [CPU_] |565| 
        MPYU      ACC,T,AL              ; [CPU_] |565| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |565| 
        MOVL      XAR4,ACC              ; [CPU_] |565| 
        TBIT      *+XAR4[0],#0          ; [CPU_] |565| 
        B         $C$L50,NTC            ; [CPU_] |565| 
        ; branchcc occurs ; [] |565| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 576,column 19,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |576| 
        B         $C$L54,UNC            ; [CPU_] |576| 
        ; branch occurs ; [] |576| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 570,column 19,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |570| 
        MOV       AL,AR1                ; [CPU_] |570| 
$C$DW$194	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$194, DW_AT_low_pc(0x00)
	.dwattr $C$DW$194, DW_AT_name("_sendOnePDOevent")
	.dwattr $C$DW$194, DW_AT_TI_call

        LCR       #_sendOnePDOevent     ; [CPU_] |570| 
        ; call occurs [#_sendOnePDOevent] ; [] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 571,column 19,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 572,column 17,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |572| 
        ; branch occurs ; [] |572| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 520,column 16,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |520| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 521,column 16,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |521| 
        ; branch occurs ; [] |521| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 585,column 15,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |585| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 586,column 15,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |586| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 589,column 15,is_stmt,isa 0
        MOVB      XAR6,#3               ; [CPU_] |589| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 590,column 15,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |590| 
        ; branch occurs ; [] |590| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 581,column 15,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |581| 
        MOVU      ACC,AR1               ; [CPU_] |581| 
        MOVL      XAR4,XAR2             ; [CPU_] |581| 
        SUBB      XAR5,#14              ; [CPU_U] |581| 
        MOVZ      AR5,AR5               ; [CPU_] |581| 
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_sendPdo")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_sendPdo             ; [CPU_] |581| 
        ; call occurs [#_sendPdo] ; [] |581| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 582,column 15,is_stmt,isa 0
        MOVB      XAR6,#11              ; [CPU_] |582| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 510,column 14,is_stmt,isa 0
        MOV       AL,*-SP[16]           ; [CPU_] 
        CMP       AL,AR3                ; [CPU_] |510| 
        B         $C$L40,HIS            ; [CPU_] |510| 
        ; branchcc occurs ; [] |510| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 599,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 599 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |599| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 600,column 1,is_stmt,isa 0
        SUBB      SP,#16                ; [CPU_U] 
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
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$178, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$178, DW_AT_TI_end_line(0x258)
	.dwattr $C$DW$178, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$178

	.sect	".text"
	.clink
	.global	_TPDO_Communication_Parameter_Callback

$C$DW$197	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$197, DW_AT_name("TPDO_Communication_Parameter_Callback")
	.dwattr $C$DW$197, DW_AT_low_pc(_TPDO_Communication_Parameter_Callback)
	.dwattr $C$DW$197, DW_AT_high_pc(0x00)
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_TPDO_Communication_Parameter_Callback")
	.dwattr $C$DW$197, DW_AT_external
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$197, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$197, DW_AT_TI_begin_line(0x263)
	.dwattr $C$DW$197, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$197, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 612,column 1,is_stmt,address _TPDO_Communication_Parameter_Callback,isa 0

	.dwfde $C$DW$CIE, _TPDO_Communication_Parameter_Callback
$C$DW$198	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$198, DW_AT_name("d")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_reg12]

$C$DW$199	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$199, DW_AT_name("OD_entry")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_OD_entry")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_reg14]

$C$DW$200	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$200, DW_AT_name("bSubindex")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$200, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 611 | UNS32 TPDO_Communication_Parameter_Callback (CO_Data * d, const indexta
;     | ble * OD_entry,  UNS8 bSubindex) // ÐÞ¸Ä PDO ²ÎÊýÊ±, ¸´Î»PDO ³¬Ê±,·¢ËÍÚ
;     | Ò»¸ö ¶¨Ê±´¥·¢ µÄ PDO                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _TPDO_Communication_Parameter_Callback FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_TPDO_Communication_Parameter_Callback:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _d
$C$DW$201	.dwtag  DW_TAG_variable
	.dwattr $C$DW$201, DW_AT_name("d")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$201, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _OD_entry
$C$DW$202	.dwtag  DW_TAG_variable
	.dwattr $C$DW$202, DW_AT_name("OD_entry")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_OD_entry")
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$202, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _bSubindex
$C$DW$203	.dwtag  DW_TAG_variable
	.dwattr $C$DW$203, DW_AT_name("bSubindex")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg16]

;* AR6   assigned to _TPDO_com
$C$DW$204	.dwtag  DW_TAG_variable
	.dwattr $C$DW$204, DW_AT_name("TPDO_com")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_TPDO_com")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _numPdo
$C$DW$205	.dwtag  DW_TAG_variable
	.dwattr $C$DW$205, DW_AT_name("numPdo")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_numPdo")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 614 | if (d->CurrentCommunicationState.csPDO)                                
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |612| 
        MOVZ      AR6,AL                ; [CPU_] |612| 
        MOVL      XAR1,XAR5             ; [CPU_] |612| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 615,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 615 | switch (bSubindex)                                                     
; 617 |   case 2:                  /* Changed transmition type */              
; 618 |   case 3:                  /* Changed inhibit time */                  
; 619 |   case 5:                  /* Changed event time */                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |615| 
        ADD       ACC,#343 << 4         ; [CPU_] |615| 
        MOVL      XAR4,ACC              ; [CPU_] |615| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |615| 
        B         $C$L58,EQ             ; [CPU_] |615| 
        ; branchcc occurs ; [] |615| 
        MOV       AL,AR6                ; [CPU_] |615| 
        MOV       AH,AL                 ; [CPU_] |615| 
        ADDB      AH,#-2                ; [CPU_] |615| 
        CMPB      AH,#1                 ; [CPU_] |615| 
        B         $C$L57,LOS            ; [CPU_] |615| 
        ; branchcc occurs ; [] |615| 
        CMPB      AL,#5                 ; [CPU_] |615| 
        B         $C$L58,NEQ            ; [CPU_] |615| 
        ; branchcc occurs ; [] |615| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 621,column 38,is_stmt,isa 0
;----------------------------------------------------------------------
; 621 | const indextable *TPDO_com = d->objdict + d->firstIndex->PDO_TRS;      
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |621| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |621| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR4[4] << 2    ; [CPU_] |621| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |621| 
        MOVL      XAR6,ACC              ; [CPU_] |621| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 622,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 622 | UNS8 numPdo = (UNS8) (OD_entry - TPDO_com);    /* number of the actual
;     | processed pdo-nr. */                                                   
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |622| 
        SUBL      ACC,XAR6              ; [CPU_] |622| 
        SFR       ACC,2                 ; [CPU_] |622| 
        MOVZ      AR1,AL                ; [CPU_] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 625,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 625 | d->PDO_status[numPdo].event_timer =   DelAlarm (d->PDO_status[numPdo].e
;     | vent_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨                              
;----------------------------------------------------------------------
        MOVB      AH,#14                ; [CPU_] |625| 
        MOV       T,AL                  ; [CPU_] |625| 
        MPYU      ACC,T,AH              ; [CPU_] |625| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |625| 
        MOVL      XAR4,ACC              ; [CPU_] |625| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |625| 
        MOVL      ACC,XAR2              ; [CPU_] |625| 
        ADD       ACC,#5921 << 0        ; [CPU_] |625| 
        MOVL      XAR4,ACC              ; [CPU_] |625| 
        MOV       AL,AR6                ; [CPU_] |625| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |625| 
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$206, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |625| 
        ; call occurs [#_DelAlarm] ; [] |625| 
        MOVZ      AR6,AL                ; [CPU_] |625| 
        MOVB      AL,#14                ; [CPU_] |625| 
        MOV       T,AR1                 ; [CPU_] |625| 
        MPYU      P,T,AL                ; [CPU_] |625| 
        MOVL      ACC,P                 ; [CPU_] |625| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |625| 
        MOVL      XAR4,ACC              ; [CPU_] |625| 
        MOV       *+XAR4[1],AR6         ; [CPU_] |625| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 626,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | d->PDO_status[numPdo].inhibit_timer = DelAlarm (d->PDO_status[numPdo].i
;     | nhibit_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨                            
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |626| 
        MPYU      ACC,T,AL              ; [CPU_] |626| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |626| 
        MOVL      XAR4,ACC              ; [CPU_] |626| 
        MOVZ      AR6,*+XAR4[2]         ; [CPU_] |626| 
        MOVL      ACC,XAR2              ; [CPU_] |626| 
        ADD       ACC,#5921 << 0        ; [CPU_] |626| 
        MOVL      XAR4,ACC              ; [CPU_] |626| 
        MOV       AL,AR6                ; [CPU_] |626| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |626| 
$C$DW$207	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$207, DW_AT_low_pc(0x00)
	.dwattr $C$DW$207, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$207, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |626| 
        ; call occurs [#_DelAlarm] ; [] |626| 
        MOVZ      AR6,AL                ; [CPU_] |626| 
        MOVB      AL,#14                ; [CPU_] |626| 
        MOV       T,AR1                 ; [CPU_] |626| 
        MPYU      P,T,AL                ; [CPU_] |626| 
        MOVL      ACC,P                 ; [CPU_] |626| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |626| 
        MOVL      XAR4,ACC              ; [CPU_] |626| 
        MOV       *+XAR4[2],AR6         ; [CPU_] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 627,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 627 | d->PDO_status[numPdo].transmit_type_parameter = 0;                     
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |627| 
        MPYU      ACC,T,AL              ; [CPU_] |627| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |627| 
        MOVL      XAR4,ACC              ; [CPU_] |627| 
        MOV       *+XAR4[0],#0          ; [CPU_] |627| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 629,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | PDOEventTimerAlarm (d, numPdo); // ·¢ËÍ Ò»¸ö PDO ,Éè PDOEventTimerAlarm
;     |  »Øµ÷, Ò»¶¨·¢ËÍ                                                        
; 630 | return 0;                                                              
; 633 | default:                 /* other subindex are ignored */              
; 634 | break;                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |629| 
        MOVU      ACC,AR1               ; [CPU_] |629| 
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_PDOEventTimerAlarm")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_PDOEventTimerAlarm  ; [CPU_] |629| 
        ; call occurs [#_PDOEventTimerAlarm] ; [] |629| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 636,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |636| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 637,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$197, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$197, DW_AT_TI_end_line(0x27d)
	.dwattr $C$DW$197, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$197

	.sect	".text"
	.clink
	.global	_PDOInit

$C$DW$210	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$210, DW_AT_name("PDOInit")
	.dwattr $C$DW$210, DW_AT_low_pc(_PDOInit)
	.dwattr $C$DW$210, DW_AT_high_pc(0x00)
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_PDOInit")
	.dwattr $C$DW$210, DW_AT_external
	.dwattr $C$DW$210, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$210, DW_AT_TI_begin_line(0x280)
	.dwattr $C$DW$210, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$210, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 641,column 1,is_stmt,address _PDOInit,isa 0

	.dwfde $C$DW$CIE, _PDOInit
$C$DW$211	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$211, DW_AT_name("d")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$211, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 640 | void PDOInit (CO_Data * d) // PDO ³õÊ¼»¯, ÉèÖÃ »Øµ÷º¯Êý , È»ºó·¢ËÍ PDO 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PDOInit                      FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  5 Auto,  6 SOE     *
;***************************************************************

_PDOInit:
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
;* AR3   assigned to _d
$C$DW$212	.dwtag  DW_TAG_variable
	.dwattr $C$DW$212, DW_AT_name("d")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$212, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _pdoIndex
$C$DW$213	.dwtag  DW_TAG_variable
	.dwattr $C$DW$213, DW_AT_name("pdoIndex")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_pdoIndex")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _offsetObjdict
$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("offsetObjdict")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_offsetObjdict")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg6]

$C$DW$215	.dwtag  DW_TAG_variable
	.dwattr $C$DW$215, DW_AT_name("lastIndex")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_breg20 -7]

$C$DW$216	.dwtag  DW_TAG_variable
	.dwattr $C$DW$216, DW_AT_name("errorCode")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_breg20 -4]

$C$DW$217	.dwtag  DW_TAG_variable
	.dwattr $C$DW$217, DW_AT_name("CallbackList")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_CallbackList")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_breg20 -6]

        MOVL      XAR3,XAR4             ; [CPU_] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 643,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | UNS16 pdoIndex = 0x1800;      /* OD index of TDPO */                   
;----------------------------------------------------------------------
        MOVL      XAR2,#6144            ; [CPU_] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 645,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 645 | UNS16 offsetObjdict = d->firstIndex->PDO_TRS;                          
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |645| 
        MOVL      XAR4,*+XAR3[AR0]      ; [CPU_] |645| 
        MOVZ      AR1,*+XAR4[4]         ; [CPU_] |645| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 646,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | UNS16 lastIndex = d->lastIndex->PDO_TRS;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |646| 
        MOVL      XAR4,*+XAR3[AR0]      ; [CPU_] |646| 
        MOV       AL,*+XAR4[4]          ; [CPU_] |646| 
        MOV       *-SP[7],AL            ; [CPU_] |646| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 647,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | if (offsetObjdict)                                                     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L61,EQ             ; [CPU_] |647| 
        ; branchcc occurs ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 648,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 648 | while (offsetObjdict <= lastIndex)                                     
; 651 |     UNS32 errorCode;                                                   
; 652 |     ODCallback_t *CallbackList;                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] 
        CMP       AL,AR1                ; [CPU_] |648| 
        B         $C$L61,LO             ; [CPU_] |648| 
        ; branchcc occurs ; [] |648| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 654,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 654 | scanIndexOD (d, pdoIndex, &errorCode, &CallbackList); // È¡ Ë÷ÒýÈë¿Ú µØ
;     | Ö·,  »Øµ÷º¯Êý, ³ö´íÂë                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |654| 
        MOVZ      AR5,SP                ; [CPU_] |654| 
        SUBB      XAR4,#6               ; [CPU_U] |654| 
        SUBB      XAR5,#4               ; [CPU_U] |654| 
        MOVZ      AR6,AR4               ; [CPU_] |654| 
        MOV       AL,AR2                ; [CPU_] |654| 
        MOVZ      AR5,AR5               ; [CPU_] |654| 
        MOVL      XAR4,XAR3             ; [CPU_] |654| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |654| 
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_scanIndexOD")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_scanIndexOD         ; [CPU_] |654| 
        ; call occurs [#_scanIndexOD] ; [] |654| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 655,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | if (errorCode == OD_SUCCESSFUL && CallbackList) // ³õÊ¼ TPDO »Øµ÷º¯Êý Î
;     | ª TPDO_Communication_Parameter_Callback                                
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |655| 
        B         $C$L60,NEQ            ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |655| 
        B         $C$L60,EQ             ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 659,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | CallbackList[2] = &TPDO_Communication_Parameter_Callback; // Éè TPDO »Ø
;     | µ÷º¯Êý                                                                 
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[6]          ; [CPU_] |659| 
        MOVL      XAR4,#_TPDO_Communication_Parameter_Callback ; [CPU_U] |659| 
        MOVL      *+XAR5[4],XAR4        ; [CPU_] |659| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 661,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 661 | CallbackList[3] = &TPDO_Communication_Parameter_Callback;              
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[6]          ; [CPU_] |661| 
        MOVL      *+XAR5[6],XAR4        ; [CPU_] |661| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 663,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 663 | CallbackList[5] = &TPDO_Communication_Parameter_Callback;              
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |663| 
        ADDL      ACC,*-SP[6]           ; [CPU_] |663| 
        MOVL      XAR4,ACC              ; [CPU_] |663| 
        MOVL      XAR5,#_TPDO_Communication_Parameter_Callback ; [CPU_U] |663| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |663| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 665,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | pdoIndex++;                                                            
; 666 | offsetObjdict++;                                                       
;----------------------------------------------------------------------
        ADDB      XAR2,#1               ; [CPU_] |665| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 648,column 12,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |648| 
        MOV       AL,*-SP[7]            ; [CPU_] |648| 
        CMP       AL,AR1                ; [CPU_] |648| 
        B         $C$L59,HIS            ; [CPU_] |648| 
        ; branchcc occurs ; [] |648| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 670,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 670 | _sendPDOevent (d, 0);  // 0 -- ÊÂ ¼þ»ò ÖÜÆÚ PDO , Ìõ¼þ²»Âú×ã ²»·¢ËÍ    
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |670| 
        MOVB      AL,#0                 ; [CPU_] |670| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("__sendPDOevent")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #__sendPDOevent       ; [CPU_] |670| 
        ; call occurs [#__sendPDOevent] ; [] |670| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 671,column 1,is_stmt,isa 0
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
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$210, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$210, DW_AT_TI_end_line(0x29f)
	.dwattr $C$DW$210, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$210

	.sect	".text"
	.clink
	.global	_PDOStop

$C$DW$221	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$221, DW_AT_name("PDOStop")
	.dwattr $C$DW$221, DW_AT_low_pc(_PDOStop)
	.dwattr $C$DW$221, DW_AT_high_pc(0x00)
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_PDOStop")
	.dwattr $C$DW$221, DW_AT_external
	.dwattr $C$DW$221, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$221, DW_AT_TI_begin_line(0x2a1)
	.dwattr $C$DW$221, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$221, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 674,column 1,is_stmt,address _PDOStop,isa 0

	.dwfde $C$DW$CIE, _PDOStop
$C$DW$222	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$222, DW_AT_name("d")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 673 | void PDOStop (CO_Data * d) /* É¾³ý ³¬Ê± ¾¯±¨, ÎÞ can message ·¢ËÍ */   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PDOStop                      FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  6 SOE     *
;***************************************************************

_PDOStop:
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
;* AR2   assigned to _d
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("d")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _pdoNum
$C$DW$224	.dwtag  DW_TAG_variable
	.dwattr $C$DW$224, DW_AT_name("pdoNum")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_pdoNum")
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _offsetObjdict
$C$DW$225	.dwtag  DW_TAG_variable
	.dwattr $C$DW$225, DW_AT_name("offsetObjdict")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_offsetObjdict")
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$225, DW_AT_location[DW_OP_reg10]

$C$DW$226	.dwtag  DW_TAG_variable
	.dwattr $C$DW$226, DW_AT_name("lastIndex")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$226, DW_AT_location[DW_OP_breg20 -1]

        MOVL      XAR2,XAR4             ; [CPU_] |674| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 676,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 676 | UNS8 pdoNum = 0x00;           /* number of the actual processed pdo-nr.
;     |  */                                                                    
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |676| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 677,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 677 | UNS16 offsetObjdict = d->firstIndex->PDO_TRS;                          
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |677| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |677| 
        MOVZ      AR3,*+XAR4[4]         ; [CPU_] |677| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 678,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 678 | UNS16 lastIndex = d->lastIndex->PDO_TRS;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |678| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |678| 
        MOV       AL,*+XAR4[4]          ; [CPU_] |678| 
        MOV       *-SP[1],AL            ; [CPU_] |678| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 679,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 679 | if (offsetObjdict)                                                     
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] 
        B         $C$L63,EQ             ; [CPU_] |679| 
        ; branchcc occurs ; [] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 680,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 680 | while (offsetObjdict <= lastIndex)                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        CMP       AL,AR3                ; [CPU_] |680| 
        B         $C$L63,LO             ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 683,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 683 | d->PDO_status[pdoNum].event_timer =     DelAlarm (d->PDO_status[pdoNum]
;     | .event_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨                            
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |683| 
        MOV       T,AR1                 ; [CPU_] |683| 
        MPYU      ACC,T,AL              ; [CPU_] |683| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |683| 
        MOVL      XAR4,ACC              ; [CPU_] |683| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |683| 
        MOVL      ACC,XAR2              ; [CPU_] |683| 
        ADD       ACC,#5921 << 0        ; [CPU_] |683| 
        MOVL      XAR4,ACC              ; [CPU_] |683| 
        MOV       AL,AR6                ; [CPU_] |683| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |683| 
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$227, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |683| 
        ; call occurs [#_DelAlarm] ; [] |683| 
        MOV       T,AR1                 ; [CPU_] |683| 
        MOVZ      AR6,AL                ; [CPU_] |683| 
        MOVB      AL,#14                ; [CPU_] |683| 
        MPYU      P,T,AL                ; [CPU_] |683| 
        MOVL      ACC,P                 ; [CPU_] |683| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |683| 
        MOVL      XAR4,ACC              ; [CPU_] |683| 
        MOV       *+XAR4[1],AR6         ; [CPU_] |683| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 684,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 684 | d->PDO_status[pdoNum].inhibit_timer =   DelAlarm (d->PDO_status[pdoNum]
;     | .inhibit_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨                          
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |684| 
        MPYU      ACC,T,AL              ; [CPU_] |684| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |684| 
        MOVL      XAR4,ACC              ; [CPU_] |684| 
        MOVZ      AR6,*+XAR4[2]         ; [CPU_] |684| 
        MOVL      ACC,XAR2              ; [CPU_] |684| 
        ADD       ACC,#5921 << 0        ; [CPU_] |684| 
        MOVL      XAR4,ACC              ; [CPU_] |684| 
        MOV       AL,AR6                ; [CPU_] |684| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |684| 
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |684| 
        ; call occurs [#_DelAlarm] ; [] |684| 
        MOV       T,AR1                 ; [CPU_] |684| 
        MOVZ      AR6,AL                ; [CPU_] |684| 
        MOVB      AL,#14                ; [CPU_] |684| 
        MPYU      P,T,AL                ; [CPU_] |684| 
        MOVL      ACC,P                 ; [CPU_] |684| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |684| 
        MOVL      XAR4,ACC              ; [CPU_] |684| 
        MOV       *+XAR4[2],AR6         ; [CPU_] |684| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 686,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 686 | d->PDO_status[pdoNum].transmit_type_parameter = 0; /*  PDO ¼Æ´Î Çå 0  *
;     | /                                                                      
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |686| 
        MPYU      ACC,T,AL              ; [CPU_] |686| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |686| 
        MOVL      XAR4,ACC              ; [CPU_] |686| 
        MOV       *+XAR4[0],#0          ; [CPU_] |686| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 687,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 687 | d->PDO_status[pdoNum].last_message.cob_id = 0;                         
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |687| 
        MPYU      ACC,T,AL              ; [CPU_] |687| 
        ADDL      ACC,*+XAR2[4]         ; [CPU_] |687| 
        MOVL      XAR4,ACC              ; [CPU_] |687| 
        MOV       *+XAR4[3],#0          ; [CPU_] |687| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 688,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 688 | pdoNum++;                                                              
; 689 | offsetObjdict++;                                                       
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |688| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 680,column 12,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |680| 
        MOV       AL,*-SP[1]            ; [CPU_] |680| 
        CMP       AL,AR3                ; [CPU_] |680| 
        B         $C$L62,HIS            ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/pdo.c",line 691,column 1,is_stmt,isa 0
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
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$221, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/pdo.c")
	.dwattr $C$DW$221, DW_AT_TI_end_line(0x2b3)
	.dwattr $C$DW$221, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$221

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" ERR_0x%hX",10,0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ssprintf
	.global	_DelAlarm
	.global	_canSend
	.global	_memcmp
	.global	_SetAlarm
	.global	_memset
	.global	__setODentry
	.global	__getODentry
	.global	_scanIndexOD

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$230	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$230, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$230, DW_AT_const_value(0x00)

$C$DW$231	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$231, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$231, DW_AT_const_value(0x01)

$C$DW$232	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$232, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$232, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$233, DW_AT_name("cob_id")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$234, DW_AT_name("rtr")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$235, DW_AT_name("len")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$236, DW_AT_name("data")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("Message")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)

$C$DW$T$102	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$T$102, DW_AT_address_class(0x20)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$237, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$238, DW_AT_name("csSDO")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$239, DW_AT_name("csEmergency")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$240, DW_AT_name("csSYNC")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$241, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$242, DW_AT_name("csPDO")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$243, DW_AT_name("csLSS")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$244, DW_AT_name("errCode")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$245, DW_AT_name("errRegMask")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$246, DW_AT_name("active")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$247	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$247, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$248	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$33)

$C$DW$249	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)

$C$DW$T$108	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$108, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$108, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$250	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$33)

	.dwendtag $C$DW$T$51

$C$DW$T$52	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$T$52, DW_AT_address_class(0x20)

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("operational_t")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

$C$DW$T$66	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$66, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$66, DW_AT_language(DW_LANG_C)

$C$DW$T$65	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$65, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$65, DW_AT_language(DW_LANG_C)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)


$C$DW$T$59	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)
$C$DW$251	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$33)

$C$DW$252	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$59

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)

$C$DW$T$96	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$96, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$96, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$96, DW_AT_language(DW_LANG_C)

$C$DW$T$61	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$61, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$61, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$64, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)

$C$DW$T$67	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$67, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)


$C$DW$T$68	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
$C$DW$253	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$33)

$C$DW$254	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$6)

$C$DW$255	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$49)

	.dwendtag $C$DW$T$68

$C$DW$T$69	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$69, DW_AT_address_class(0x20)

$C$DW$T$70	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$70, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$70, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$70, DW_AT_language(DW_LANG_C)


$C$DW$T$80	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)
$C$DW$256	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$33)

$C$DW$257	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$11)

$C$DW$258	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$80

$C$DW$T$81	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$81, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$T$81, DW_AT_address_class(0x20)

$C$DW$T$82	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$82, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$T$82, DW_AT_language(DW_LANG_C)


$C$DW$T$87	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$87, DW_AT_language(DW_LANG_C)
$C$DW$259	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$33)

$C$DW$260	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$6)

$C$DW$261	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$11)

$C$DW$262	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

$C$DW$263	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$2)

$C$DW$T$113	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$263)

$C$DW$T$114	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$T$114, DW_AT_address_class(0x20)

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
$C$DW$264	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$264, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$265	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$265)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$266	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$266, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$267	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$267, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$93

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

$C$DW$T$31	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$31, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$71	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$71, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)

$C$DW$268	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$268)

$C$DW$T$40	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$T$40, DW_AT_address_class(0x20)

$C$DW$T$58	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$58, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)


$C$DW$T$43	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)
$C$DW$269	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$6)

$C$DW$270	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$43

$C$DW$T$44	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$T$44, DW_AT_address_class(0x20)

$C$DW$T$45	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$45, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)

$C$DW$T$57	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$57, DW_AT_address_class(0x20)


$C$DW$T$72	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)
$C$DW$271	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$33)

$C$DW$272	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$28)

$C$DW$273	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$72

$C$DW$T$73	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$T$73, DW_AT_address_class(0x20)

$C$DW$T$74	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$74, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$T$74, DW_AT_language(DW_LANG_C)

$C$DW$T$75	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$T$75, DW_AT_address_class(0x20)

$C$DW$T$76	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$T$76, DW_AT_address_class(0x20)

$C$DW$T$104	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$104, DW_AT_name("size_t")
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)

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

$C$DW$274	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$5)

$C$DW$T$109	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$274)

$C$DW$T$110	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$110, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$T$110, DW_AT_address_class(0x20)


$C$DW$T$83	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$83, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$275	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$275, DW_AT_name("Error_free")
	.dwattr $C$DW$275, DW_AT_const_value(0x00)

$C$DW$276	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$276, DW_AT_name("Error_occurred")
	.dwattr $C$DW$276, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$277	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$277, DW_AT_name("Initialisation")
	.dwattr $C$DW$277, DW_AT_const_value(0x00)

$C$DW$278	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$278, DW_AT_name("Disconnected")
	.dwattr $C$DW$278, DW_AT_const_value(0x01)

$C$DW$279	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$279, DW_AT_name("Connecting")
	.dwattr $C$DW$279, DW_AT_const_value(0x02)

$C$DW$280	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$280, DW_AT_name("Preparing")
	.dwattr $C$DW$280, DW_AT_const_value(0x02)

$C$DW$281	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$281, DW_AT_name("Stopped")
	.dwattr $C$DW$281, DW_AT_const_value(0x04)

$C$DW$282	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$282, DW_AT_name("Operational")
	.dwattr $C$DW$282, DW_AT_const_value(0x05)

$C$DW$283	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$283, DW_AT_name("Pre_operational")
	.dwattr $C$DW$283, DW_AT_const_value(0x7f)

$C$DW$284	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$284, DW_AT_name("Unknown_state")
	.dwattr $C$DW$284, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$285	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$285, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$286, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$287, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$288, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$289, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$290, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$291, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$292	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$292)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$293, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$294, DW_AT_name("objdict")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$295, DW_AT_name("PDO_status")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$296, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$297, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$298, DW_AT_name("sendTimer")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$299, DW_AT_name("firstIndex")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$300, DW_AT_name("lastIndex")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$301, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$302, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$303, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$304, DW_AT_name("transfers")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$305, DW_AT_name("nodeState")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$306, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$307, DW_AT_name("initialisation")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$308, DW_AT_name("preOperational")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$309, DW_AT_name("operational")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$310, DW_AT_name("stopped")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$311, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$312, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$313, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$314, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$315, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$316, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$317, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$318, DW_AT_name("heartbeatError")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$319, DW_AT_name("NMTable")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$320, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$321, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$322, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$323, DW_AT_name("nodeguardError")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$324, DW_AT_name("GuardTime")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$325, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$326, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$327, DW_AT_name("syncTimer")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$328, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$329, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$330, DW_AT_name("post_sync")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$331, DW_AT_name("post_TPDO")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$332, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$333, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$334, DW_AT_name("toggle")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$335, DW_AT_name("canHandle")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$336, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$337, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$338, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$339, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$340, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$341, DW_AT_name("dcf_status")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$342, DW_AT_name("dcf_size")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$343, DW_AT_name("dcf_data")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$344, DW_AT_name("error_state")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$345, DW_AT_name("error_history_size")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$346, DW_AT_name("error_number")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$347, DW_AT_name("error_first_element")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$348, DW_AT_name("error_register")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$349, DW_AT_name("error_cobid")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$350, DW_AT_name("error_data")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$351, DW_AT_name("post_emcy")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90

$C$DW$T$32	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$32, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$32, DW_AT_language(DW_LANG_C)

$C$DW$T$33	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$T$33, DW_AT_address_class(0x20)


$C$DW$T$92	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$92, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x0e)
$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$352, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$353, DW_AT_name("event_timer")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$354, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$355, DW_AT_name("last_message")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)

$C$DW$T$30	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$30, DW_AT_address_class(0x20)


$C$DW$T$97	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$97, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x222)
$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$356, DW_AT_name("CliServNbr")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$357, DW_AT_name("whoami")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$358, DW_AT_name("state")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$359, DW_AT_name("toggle")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$360, DW_AT_name("abortCode")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$361, DW_AT_name("index")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$362, DW_AT_name("subIndex")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$363, DW_AT_name("count")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$364, DW_AT_name("offset")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$365, DW_AT_name("data")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$366, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$367, DW_AT_name("blksize")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$368, DW_AT_name("ackseq")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$369, DW_AT_name("objsize")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$370, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$371, DW_AT_name("seqno")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$372, DW_AT_name("endfield")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$373, DW_AT_name("rxstep")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$374, DW_AT_name("tmpData")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$375, DW_AT_name("dataType")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$376, DW_AT_name("timer")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$377, DW_AT_name("Callback")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$378	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$378, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$379, DW_AT_name("pSubindex")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$380, DW_AT_name("bSubCount")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$381, DW_AT_name("index")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$382	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$382)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$383	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$11)

$C$DW$384	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$57)

$C$DW$385	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$76)

	.dwendtag $C$DW$T$77

$C$DW$T$78	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$T$78, DW_AT_address_class(0x20)

$C$DW$T$79	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$79, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$79, DW_AT_language(DW_LANG_C)


$C$DW$T$101	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$101, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x06)
$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$386, DW_AT_name("bAccessType")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$387, DW_AT_name("bDataType")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$388, DW_AT_name("size")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$389, DW_AT_name("pObject")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101

$C$DW$T$98	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$98, DW_AT_name("subindex")
	.dwattr $C$DW$T$98, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$T$98, DW_AT_language(DW_LANG_C)

$C$DW$T$99	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$99, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$T$99, DW_AT_address_class(0x20)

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

$C$DW$390	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$390, DW_AT_name("AL")
	.dwattr $C$DW$390, DW_AT_location[DW_OP_reg0]

$C$DW$391	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$391, DW_AT_name("AH")
	.dwattr $C$DW$391, DW_AT_location[DW_OP_reg1]

$C$DW$392	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$392, DW_AT_name("PL")
	.dwattr $C$DW$392, DW_AT_location[DW_OP_reg2]

$C$DW$393	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$393, DW_AT_name("PH")
	.dwattr $C$DW$393, DW_AT_location[DW_OP_reg3]

$C$DW$394	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$394, DW_AT_name("SP")
	.dwattr $C$DW$394, DW_AT_location[DW_OP_reg20]

$C$DW$395	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$395, DW_AT_name("XT")
	.dwattr $C$DW$395, DW_AT_location[DW_OP_reg21]

$C$DW$396	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$396, DW_AT_name("T")
	.dwattr $C$DW$396, DW_AT_location[DW_OP_reg22]

$C$DW$397	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$397, DW_AT_name("ST0")
	.dwattr $C$DW$397, DW_AT_location[DW_OP_reg23]

$C$DW$398	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$398, DW_AT_name("ST1")
	.dwattr $C$DW$398, DW_AT_location[DW_OP_reg24]

$C$DW$399	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$399, DW_AT_name("PC")
	.dwattr $C$DW$399, DW_AT_location[DW_OP_reg25]

$C$DW$400	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$400, DW_AT_name("RPC")
	.dwattr $C$DW$400, DW_AT_location[DW_OP_reg26]

$C$DW$401	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$401, DW_AT_name("FP")
	.dwattr $C$DW$401, DW_AT_location[DW_OP_reg28]

$C$DW$402	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$402, DW_AT_name("DP")
	.dwattr $C$DW$402, DW_AT_location[DW_OP_reg29]

$C$DW$403	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$403, DW_AT_name("SXM")
	.dwattr $C$DW$403, DW_AT_location[DW_OP_reg30]

$C$DW$404	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$404, DW_AT_name("PM")
	.dwattr $C$DW$404, DW_AT_location[DW_OP_reg31]

$C$DW$405	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$405, DW_AT_name("OVM")
	.dwattr $C$DW$405, DW_AT_location[DW_OP_regx 0x20]

$C$DW$406	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$406, DW_AT_name("PAGE0")
	.dwattr $C$DW$406, DW_AT_location[DW_OP_regx 0x21]

$C$DW$407	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$407, DW_AT_name("AMODE")
	.dwattr $C$DW$407, DW_AT_location[DW_OP_regx 0x22]

$C$DW$408	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$408, DW_AT_name("INTM")
	.dwattr $C$DW$408, DW_AT_location[DW_OP_regx 0x23]

$C$DW$409	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$409, DW_AT_name("IFR")
	.dwattr $C$DW$409, DW_AT_location[DW_OP_regx 0x24]

$C$DW$410	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$410, DW_AT_name("IER")
	.dwattr $C$DW$410, DW_AT_location[DW_OP_regx 0x25]

$C$DW$411	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$411, DW_AT_name("V")
	.dwattr $C$DW$411, DW_AT_location[DW_OP_regx 0x26]

$C$DW$412	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$412, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$412, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$413	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$413, DW_AT_name("VOL")
	.dwattr $C$DW$413, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$414	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$414, DW_AT_name("AR0")
	.dwattr $C$DW$414, DW_AT_location[DW_OP_reg4]

$C$DW$415	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$415, DW_AT_name("XAR0")
	.dwattr $C$DW$415, DW_AT_location[DW_OP_reg5]

$C$DW$416	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$416, DW_AT_name("AR1")
	.dwattr $C$DW$416, DW_AT_location[DW_OP_reg6]

$C$DW$417	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$417, DW_AT_name("XAR1")
	.dwattr $C$DW$417, DW_AT_location[DW_OP_reg7]

$C$DW$418	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$418, DW_AT_name("AR2")
	.dwattr $C$DW$418, DW_AT_location[DW_OP_reg8]

$C$DW$419	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$419, DW_AT_name("XAR2")
	.dwattr $C$DW$419, DW_AT_location[DW_OP_reg9]

$C$DW$420	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$420, DW_AT_name("AR3")
	.dwattr $C$DW$420, DW_AT_location[DW_OP_reg10]

$C$DW$421	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$421, DW_AT_name("XAR3")
	.dwattr $C$DW$421, DW_AT_location[DW_OP_reg11]

$C$DW$422	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$422, DW_AT_name("AR4")
	.dwattr $C$DW$422, DW_AT_location[DW_OP_reg12]

$C$DW$423	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$423, DW_AT_name("XAR4")
	.dwattr $C$DW$423, DW_AT_location[DW_OP_reg13]

$C$DW$424	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$424, DW_AT_name("AR5")
	.dwattr $C$DW$424, DW_AT_location[DW_OP_reg14]

$C$DW$425	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$425, DW_AT_name("XAR5")
	.dwattr $C$DW$425, DW_AT_location[DW_OP_reg15]

$C$DW$426	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$426, DW_AT_name("AR6")
	.dwattr $C$DW$426, DW_AT_location[DW_OP_reg16]

$C$DW$427	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$427, DW_AT_name("XAR6")
	.dwattr $C$DW$427, DW_AT_location[DW_OP_reg17]

$C$DW$428	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$428, DW_AT_name("AR7")
	.dwattr $C$DW$428, DW_AT_location[DW_OP_reg18]

$C$DW$429	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$429, DW_AT_name("XAR7")
	.dwattr $C$DW$429, DW_AT_location[DW_OP_reg19]

$C$DW$430	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$430, DW_AT_name("R0HL")
	.dwattr $C$DW$430, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$431	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$431, DW_AT_name("R0H")
	.dwattr $C$DW$431, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$432	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$432, DW_AT_name("R1HL")
	.dwattr $C$DW$432, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$433	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$433, DW_AT_name("R1H")
	.dwattr $C$DW$433, DW_AT_location[DW_OP_regx 0x30]

$C$DW$434	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$434, DW_AT_name("R2HL")
	.dwattr $C$DW$434, DW_AT_location[DW_OP_regx 0x33]

$C$DW$435	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$435, DW_AT_name("R2H")
	.dwattr $C$DW$435, DW_AT_location[DW_OP_regx 0x34]

$C$DW$436	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$436, DW_AT_name("R3HL")
	.dwattr $C$DW$436, DW_AT_location[DW_OP_regx 0x37]

$C$DW$437	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$437, DW_AT_name("R3H")
	.dwattr $C$DW$437, DW_AT_location[DW_OP_regx 0x38]

$C$DW$438	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$438, DW_AT_name("R4HL")
	.dwattr $C$DW$438, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$439	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$439, DW_AT_name("R4H")
	.dwattr $C$DW$439, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$440	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$440, DW_AT_name("R5HL")
	.dwattr $C$DW$440, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$441	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$441, DW_AT_name("R5H")
	.dwattr $C$DW$441, DW_AT_location[DW_OP_regx 0x40]

$C$DW$442	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$442, DW_AT_name("R6HL")
	.dwattr $C$DW$442, DW_AT_location[DW_OP_regx 0x43]

$C$DW$443	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$443, DW_AT_name("R6H")
	.dwattr $C$DW$443, DW_AT_location[DW_OP_regx 0x44]

$C$DW$444	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$444, DW_AT_name("R7HL")
	.dwattr $C$DW$444, DW_AT_location[DW_OP_regx 0x47]

$C$DW$445	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$445, DW_AT_name("R7H")
	.dwattr $C$DW$445, DW_AT_location[DW_OP_regx 0x48]

$C$DW$446	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$446, DW_AT_name("RBL")
	.dwattr $C$DW$446, DW_AT_location[DW_OP_regx 0x49]

$C$DW$447	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$447, DW_AT_name("RB")
	.dwattr $C$DW$447, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$448	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$448, DW_AT_name("STFL")
	.dwattr $C$DW$448, DW_AT_location[DW_OP_regx 0x27]

$C$DW$449	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$449, DW_AT_name("STF")
	.dwattr $C$DW$449, DW_AT_location[DW_OP_regx 0x28]

$C$DW$450	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$450, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$450, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

