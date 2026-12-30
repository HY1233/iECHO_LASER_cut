;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:06 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

;**************************************************************
;* FUNCTION SYNONYMS                                          *
;**************************************************************
	.global	_readNetworkDictCallback
_readNetworkDictCallback	.set __readNetworkDict

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ssprintf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$113)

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
	.dwattr $C$DW$10, DW_AT_name("SetAlarm")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$33)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$13)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$111)

$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$13)

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$10


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("_getODentry")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("__getODentry")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$33)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$11)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$6)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$3)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$57)

$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$25)

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$6)

$C$DW$24	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$16


$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("memcpy")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$25, DW_AT_declaration
	.dwattr $C$DW$25, DW_AT_external
$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$3)

$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$105)

$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$106)

	.dwendtag $C$DW$25


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("memset")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_memset")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$3)

$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)

$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$106)

	.dwendtag $C$DW$29


$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("_setODentry")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("__setODentry")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$33, DW_AT_declaration
	.dwattr $C$DW$33, DW_AT_external
$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$33)

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$11)

$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$6)

$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$3)

$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$57)

$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$6)

$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$33

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/sdo.if F:/iECHO_LASER_cut/realease/sdo.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\071922 
	.sect	".text"
	.clink
	.global	_SDOTimeoutAlarm

$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("SDOTimeoutAlarm")
	.dwattr $C$DW$41, DW_AT_low_pc(_SDOTimeoutAlarm)
	.dwattr $C$DW$41, DW_AT_high_pc(0x00)
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_SDOTimeoutAlarm")
	.dwattr $C$DW$41, DW_AT_external
	.dwattr $C$DW$41, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$41, DW_AT_TI_begin_line(0x89)
	.dwattr $C$DW$41, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$41, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 138,column 1,is_stmt,address _SDOTimeoutAlarm,isa 0

	.dwfde $C$DW$CIE, _SDOTimeoutAlarm
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_name("d")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg12]

$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_name("id")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 137 | void SDOTimeoutAlarm(CO_Data* d, UNS32 id) // SDO ³¬Ê± »Øµ÷º¯Êý        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SDOTimeoutAlarm              FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_SDOTimeoutAlarm:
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
;* AR2   assigned to _d
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("d")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _id
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("id")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg10]

;* AH    assigned to _offset
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("offset")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _nodeId
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("nodeId")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 139 | UNS16 offset;                                                          
; 140 | UNS8 nodeId;                                                           
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |138| 
        MOVL      XAR3,ACC              ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | offset = d->firstIndex->SDO_CLT;                                       
; 143 | if ((offset == 0) || ((offset+d->transfers[id].CliServNbr) > d->lastInd
;     | ex->SDO_CLT)) {                                                        
; 144 |         return ;                                                       
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |142| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |142| 
        MOV       AH,*+XAR4[1]          ; [CPU_] |142| 
        B         $C$L2,EQ              ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
        MOVL      XAR4,#546             ; [CPU_U] |142| 
        MOVL      XT,XAR4               ; [CPU_] |142| 
        IMPYL     P,XT,XAR3             ; [CPU_] |142| 
        ADDUL     P,XAR2                ; [CPU_] |142| 
        MOVL      XAR4,P                ; [CPU_] |142| 
        MOVB      XAR1,#22              ; [CPU_] |142| 
        MOVB      XAR0,#14              ; [CPU_] |142| 
        MOV       AL,*+XAR4[AR1]        ; [CPU_] |142| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |142| 
        ADD       AL,AH                 ; [CPU_] |142| 
        CMP       AL,*+XAR4[1]          ; [CPU_] |142| 
        B         $C$L2,HI              ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 146,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | nodeId = (UNS8) *((UNS32*) d->objdict[offset+d->transfers[id].CliServNb
;     | r].pSubindex[3].pObject);                                              
;----------------------------------------------------------------------
        IMPYL     P,XT,XAR3             ; [CPU_] |146| 
        ADDUL     P,XAR2                ; [CPU_] |146| 
        MOVL      XAR4,P                ; [CPU_] |146| 
        MOVB      XAR0,#22              ; [CPU_] |146| 
        CLRC      SXM                   ; [CPU_] 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |146| 
        ADD       AL,AH                 ; [CPU_] |146| 
        MOV       ACC,AL << 2           ; [CPU_] |146| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |146| 
        MOVL      XAR4,ACC              ; [CPU_] |146| 
        MOVB      ACC,#22               ; [CPU_] |146| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |146| 
        MOVL      XAR4,ACC              ; [CPU_] |146| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |146| 
        MOVZ      AR1,*+XAR4[0]         ; [CPU_] |146| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | MSG_ERR(0x1A01, "SDO timeout.not received.", 0);                       
; 148 | MSG_WAR(0x2A02, "server node id : ", nodeId);                          
; 149 | MSG_WAR(0x2A02, "         index : ", d->transfers[id].index);          
; 150 | MSG_WAR(0x2A02, "      subIndex : ", d->transfers[id].subIndex);       
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |147| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |147| 
        MOV       *-SP[3],#6657         ; [CPU_] |147| 
$C$DW$48	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$48, DW_AT_low_pc(0x00)
	.dwattr $C$DW$48, DW_AT_name("_ssprintf")
	.dwattr $C$DW$48, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |147| 
        ; call occurs [#_ssprintf] ; [] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | d->transfers[id].timer = TIMER_NONE;                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#546             ; [CPU_U] |152| 
        MOVL      XT,XAR4               ; [CPU_] |152| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |152| 
        ADDL      ACC,XAR2              ; [CPU_] |152| 
        ADD       ACC,#565 << 0         ; [CPU_] |152| 
        MOVL      XAR4,ACC              ; [CPU_] |152| 
        MOV       *+XAR4[0],#-1         ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | d->transfers[id].state = SDO_ABORTED_INTERNAL;                         
;----------------------------------------------------------------------
        IMPYL     ACC,XT,XAR3           ; [CPU_] |154| 
        ADDL      ACC,XAR2              ; [CPU_] |154| 
        MOVL      XAR4,ACC              ; [CPU_] |154| 
        MOVB      XAR0,#24              ; [CPU_] |154| 
        MOVB      *+XAR4[AR0],#133,UNC  ; [CPU_] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 156,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | sendSDOabort(d, d->transfers[id].whoami, d->transfers[id].CliServNbr,d-
;     | >transfers[id].index, d->transfers[id].subIndex, SDOABT_TIMED_OUT);    
;----------------------------------------------------------------------
        IMPYL     ACC,XT,XAR3           ; [CPU_] |156| 
        ADDL      ACC,XAR2              ; [CPU_] |156| 
        ADDB      ACC,#22               ; [CPU_] |156| 
        MOVL      XAR7,ACC              ; [CPU_] |156| 
        MOV       AL,*XAR7              ; [CPU_] |156| 
        MOV       *-SP[1],AL            ; [CPU_] |156| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |156| 
        ADDL      ACC,XAR2              ; [CPU_] |156| 
        ADDB      ACC,#28               ; [CPU_] |156| 
        MOVL      XAR7,ACC              ; [CPU_] |156| 
        MOV       AL,*XAR7              ; [CPU_] |156| 
        MOV       *-SP[2],AL            ; [CPU_] |156| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |156| 
        ADDL      ACC,XAR2              ; [CPU_] |156| 
        ADDB      ACC,#29               ; [CPU_] |156| 
        MOVL      XAR7,ACC              ; [CPU_] |156| 
        MOV       AL,*XAR7              ; [CPU_] |156| 
        MOV       *-SP[3],AL            ; [CPU_] |156| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |156| 
        ADDL      ACC,XAR2              ; [CPU_] |156| 
        MOVL      XAR4,ACC              ; [CPU_] |156| 
        MOVB      XAR0,#23              ; [CPU_] |156| 
        MOV       ACC,#2568 << 15       ; [CPU_] |156| 
        MOVZ      AR5,*+XAR4[AR0]       ; [CPU_] |156| 
        MOVL      XAR4,XAR2             ; [CPU_] |156| 
$C$DW$49	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$49, DW_AT_low_pc(0x00)
	.dwattr $C$DW$49, DW_AT_name("_sendSDOabort")
	.dwattr $C$DW$49, DW_AT_TI_call

        LCR       #_sendSDOabort        ; [CPU_] |156| 
        ; call occurs [#_sendSDOabort] ; [] |156| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | d->transfers[id].abortCode = SDOABT_TIMED_OUT;                         
;----------------------------------------------------------------------
        MOVL      XAR4,#546             ; [CPU_U] |157| 
        MOVL      XT,XAR4               ; [CPU_] |157| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |157| 
        ADDL      ACC,XAR2              ; [CPU_] |157| 
        MOVL      XAR4,ACC              ; [CPU_] |157| 
        MOVB      XAR0,#26              ; [CPU_] |157| 
        MOV       ACC,#2568 << 15       ; [CPU_] |157| 
        MOVL      *+XAR4[AR0],ACC       ; [CPU_] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 159,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | if(d->transfers[id].Callback)                                          
;----------------------------------------------------------------------
        IMPYL     ACC,XT,XAR3           ; [CPU_] |159| 
        ADDL      ACC,XAR2              ; [CPU_] |159| 
        ADD       ACC,#283 << 1         ; [CPU_] |159| 
        MOVL      XAR4,ACC              ; [CPU_] |159| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |159| 
        B         $C$L1,EQ              ; [CPU_] |159| 
        ; branchcc occurs ; [] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 161,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | (*d->transfers[id].Callback)(d, nodeId);                               
;----------------------------------------------------------------------
        IMPYL     ACC,XT,XAR3           ; [CPU_] |161| 
        ADDL      ACC,XAR2              ; [CPU_] |161| 
        ADD       ACC,#283 << 1         ; [CPU_] |161| 
        MOVL      XAR4,ACC              ; [CPU_] |161| 
        MOV       AL,AR1                ; [CPU_] |161| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |161| 
        MOVL      XAR4,XAR2             ; [CPU_] |161| 
$C$DW$50	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$50, DW_AT_low_pc(0x00)
	.dwattr $C$DW$50, DW_AT_TI_call
	.dwattr $C$DW$50, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |161| 
        ; call occurs [XAR7] ; [] |161| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 164,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | if(d->transfers[id].abortCode == SDOABT_TIMED_OUT)                     
;----------------------------------------------------------------------
        MOVL      XAR4,#546             ; [CPU_U] |164| 
        MOVL      XT,XAR4               ; [CPU_] |164| 
        IMPYL     ACC,XT,XAR3           ; [CPU_] |164| 
        ADDL      ACC,XAR2              ; [CPU_] |164| 
        MOVL      XAR4,ACC              ; [CPU_] |164| 
        MOVB      XAR0,#26              ; [CPU_] |164| 
        MOV       ACC,#2568 << 15       ; [CPU_] |164| 
        CMPL      ACC,*+XAR4[AR0]       ; [CPU_] |164| 
        B         $C$L2,NEQ             ; [CPU_] |164| 
        ; branchcc occurs ; [] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 165,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | resetSDOline(d, (UNS8)id);                                             
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] |165| 
        MOVL      XAR4,XAR2             ; [CPU_] |165| 
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$51, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |165| 
        ; call occurs [#_resetSDOline] ; [] |165| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 166,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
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
$C$DW$52	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$52, DW_AT_low_pc(0x00)
	.dwattr $C$DW$52, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$41, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$41, DW_AT_TI_end_line(0xa6)
	.dwattr $C$DW$41, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$41

	.sect	".text"
	.clink
	.global	_resetSDO

$C$DW$53	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$53, DW_AT_name("resetSDO")
	.dwattr $C$DW$53, DW_AT_low_pc(_resetSDO)
	.dwattr $C$DW$53, DW_AT_high_pc(0x00)
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_resetSDO")
	.dwattr $C$DW$53, DW_AT_external
	.dwattr $C$DW$53, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$53, DW_AT_TI_begin_line(0xb9)
	.dwattr $C$DW$53, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$53, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 186,column 1,is_stmt,address _resetSDO,isa 0

	.dwfde $C$DW$CIE, _resetSDO
$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_name("d")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 185 | void resetSDO (CO_Data* d)  // ÎÞ·¢ËÍ can message, ¸´Î» È«²¿ SDO       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _resetSDO                     FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_resetSDO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _d
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("d")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _j
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("j")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 187 | UNS8 j;                                                                
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 190,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | for (j = 0 ; j < SDO_MAX_SIMULTANEOUS_TRANSFERS ; j++)                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |190| 
        MOV       AL,AR1                ; [CPU_] |190| 
        CMPB      AL,#10                ; [CPU_] |190| 
        B         $C$L4,HIS             ; [CPU_] |190| 
        ; branchcc occurs ; [] |190| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 191,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | resetSDOline(d, j);                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |191| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |191| 
        ; call occurs [#_resetSDOline] ; [] |191| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 190,column 52,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |190| 
        MOV       AL,AR1                ; [CPU_] |190| 
        CMPB      AL,#10                ; [CPU_] |190| 
        B         $C$L3,LO              ; [CPU_] |190| 
        ; branchcc occurs ; [] |190| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 192,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$53, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$53, DW_AT_TI_end_line(0xc0)
	.dwattr $C$DW$53, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$53

	.sect	".text"
	.clink
	.global	_SDOlineToObjdict

$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("SDOlineToObjdict")
	.dwattr $C$DW$59, DW_AT_low_pc(_SDOlineToObjdict)
	.dwattr $C$DW$59, DW_AT_high_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_SDOlineToObjdict")
	.dwattr $C$DW$59, DW_AT_external
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$59, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$59, DW_AT_TI_begin_line(0xca)
	.dwattr $C$DW$59, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$59, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 203,column 1,is_stmt,address _SDOlineToObjdict,isa 0

	.dwfde $C$DW$CIE, _SDOlineToObjdict
$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_name("d")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg12]

$C$DW$61	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$61, DW_AT_name("line")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 202 | UNS32 SDOlineToObjdict (CO_Data* d, UNS8 line) //  Èô CallbackList ÖÐ Ó
;     | Ð»Øµ÷º¯Êý, Ôòµ÷ÓÃ                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SDOlineToObjdict             FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SDOlineToObjdict:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _d
$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("d")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg12]

;* T     assigned to _line
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("line")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg22]

$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("size")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_breg20 -6]

;* AL    assigned to _errorCode
$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("errorCode")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 204 | UNS32 size;                                                            
; 205 | UNS32 errorCode;                                                       
; 206 | MSG_WAR(0x3A08, "Enter in SDOlineToObjdict ", line);                   
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 208,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | if( d->transfers[line].count == 0)                                     
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |208| 
        MPYU      ACC,T,AL              ; [CPU_] |208| 
        ADDL      ACC,XAR4              ; [CPU_] |208| 
        MOVL      XAR5,ACC              ; [CPU_] |208| 
        MOVB      XAR0,#30              ; [CPU_] |208| 
        MOVL      ACC,*+XAR5[AR0]       ; [CPU_] |208| 
        B         $C$L5,NEQ             ; [CPU_] |208| 
        ; branchcc occurs ; [] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 209,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | d->transfers[line].count = d->transfers[line].offset;                  
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |209| 
        MPYU      ACC,T,AL              ; [CPU_] |209| 
        ADDL      ACC,XAR4              ; [CPU_] |209| 
        MOVL      XAR5,ACC              ; [CPU_] |209| 
        MOVL      XAR6,#546             ; [CPU_] |209| 
        MOVB      XAR0,#32              ; [CPU_] |209| 
        MPYU      ACC,T,AR6             ; [CPU_] |209| 
        MOVL      XAR7,*+XAR5[AR0]      ; [CPU_] |209| 
        ADDL      ACC,XAR4              ; [CPU_] |209| 
        MOVL      XAR5,ACC              ; [CPU_] |209| 
        MOVB      XAR0,#30              ; [CPU_] |209| 
        MOVL      *+XAR5[AR0],XAR7      ; [CPU_] |209| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | size = d->transfers[line].count;                                       
; 212 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
; 213 | //»áµ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º¯Êý,   ÉèÖÃ data Öµ µ½ ¶ÔÏó, ·µ»Ø³ö´íÂë
;     |                                                                        
; 214 | errorCode = setODentry(d, d->transfers[line].index, d->transfers[line].
;     | subIndex,(void *) d->transfers[line].data, &size, 1);                  
; 216 | if (errorCode != OD_SUCCESSFUL)                                        
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |210| 
        MPYU      ACC,T,AL              ; [CPU_] |210| 
        ADDL      ACC,XAR4              ; [CPU_] |210| 
        MOVL      XAR5,ACC              ; [CPU_] |210| 
        MOVB      XAR0,#30              ; [CPU_] |210| 
        MOVL      ACC,*+XAR5[AR0]       ; [CPU_] |210| 
        MOVL      *-SP[6],ACC           ; [CPU_] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 217,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | return errorCode;                                                      
; 218 | MSG_WAR(0x3A08, "exit of SDOlineToObjdict ", line);                    
; 219 | return 0;                                                              
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |217| 
        MOV       AL,#546               ; [CPU_] |217| 
        SUBB      XAR5,#6               ; [CPU_U] |217| 
        MPYU      ACC,T,AL              ; [CPU_] |217| 
        MOVZ      AR6,AR5               ; [CPU_] |217| 
        MOVB      XAR0,#28              ; [CPU_] |217| 
        MOV       PL,#546               ; [CPU_] |217| 
        ADDL      ACC,XAR4              ; [CPU_] |217| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |217| 
        MOVL      XAR5,ACC              ; [CPU_] |217| 
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |217| 
        MOVL      XAR6,#546             ; [CPU_] |217| 
        MOVB      *-SP[4],#1,UNC        ; [CPU_] |217| 
        MPYU      ACC,T,AR6             ; [CPU_] |217| 
        ADDL      ACC,XAR4              ; [CPU_] |217| 
        MOVZ      AR7,*+XAR5[AR0]       ; [CPU_] |217| 
        MOVL      XAR5,ACC              ; [CPU_] |217| 
        MOVB      XAR0,#29              ; [CPU_] |217| 
        MPYU      ACC,T,PL              ; [CPU_] |217| 
        ADDL      ACC,XAR4              ; [CPU_] |217| 
        MOVZ      AR6,*+XAR5[AR0]       ; [CPU_] |217| 
        ADDB      ACC,#34               ; [CPU_] |217| 
        MOVL      XAR5,ACC              ; [CPU_] |217| 
        MOV       AL,AR7                ; [CPU_] |217| 
        MOV       AH,AR6                ; [CPU_] |217| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("__setODentry")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #__setODentry         ; [CPU_] |217| 
        ; call occurs [#__setODentry] ; [] |217| 
        TEST      ACC                   ; [CPU_] |217| 
        B         $C$L6,NEQ             ; [CPU_] |217| 
        ; branchcc occurs ; [] |217| 
        MOVB      ACC,#0                ; [CPU_] |217| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 221,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$59, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$59, DW_AT_TI_end_line(0xdd)
	.dwattr $C$DW$59, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$59

	.sect	".text"
	.clink
	.global	_objdictToSDOline

$C$DW$68	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$68, DW_AT_name("objdictToSDOline")
	.dwattr $C$DW$68, DW_AT_low_pc(_objdictToSDOline)
	.dwattr $C$DW$68, DW_AT_high_pc(0x00)
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_objdictToSDOline")
	.dwattr $C$DW$68, DW_AT_external
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$68, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$68, DW_AT_TI_begin_line(0xe7)
	.dwattr $C$DW$68, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$68, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 232,column 1,is_stmt,address _objdictToSDOline,isa 0

	.dwfde $C$DW$CIE, _objdictToSDOline
$C$DW$69	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$69, DW_AT_name("d")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg12]

$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_name("line")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 231 | UNS32 objdictToSDOline (CO_Data* d, UNS8 line)                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _objdictToSDOline             FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  3 Auto,  4 SOE     *
;***************************************************************

_objdictToSDOline:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR2   assigned to _d
$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("d")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _line
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("line")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg6]

$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("size")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_breg20 -8]

$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("dataType")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_breg20 -9]

;* AL    assigned to _errorCode
$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("errorCode")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg0]

        MOVZ      AR1,AL                ; [CPU_] |232| 
        MOVL      XAR2,XAR4             ; [CPU_] |232| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 233,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | UNS32  size = SDO_MAX_LENGTH_TRANSFER;                                 
; 234 |     UNS8  dataType;                                                    
; 235 |     UNS32 errorCode;                                                   
; 237 |     MSG_WAR(0x3A05, "objdict->line index : ", d->transfers[line].index)
;     | ;                                                                      
; 238 |     MSG_WAR(0x3A06, "  subIndex : ", d->transfers[line].subIndex);     
; 240 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
; 241 |     // È¡Êý¾Ý µ½ data, size ,dataType ÖÐ                               
;----------------------------------------------------------------------
        MOVL      XAR4,#512             ; [CPU_U] |233| 
        MOVL      *-SP[8],XAR4          ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 242,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | errorCode = getODentry(d, d->transfers[line].index,     d->transfers[li
;     | ne].subIndex,                                                          
; 243 |                 (void *)d->transfers[line].data, &size, &dataType, 1); 
; 245 | if (errorCode != OD_SUCCESSFUL)  // ²»³É¹¦ ÔòÍË³ö                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |242| 
        MOV       AL,#546               ; [CPU_] |242| 
        MOV       T,AR1                 ; [CPU_] |242| 
        SUBB      XAR4,#8               ; [CPU_U] |242| 
        MOVZ      AR7,AR4               ; [CPU_] |242| 
        MOVZ      AR4,SP                ; [CPU_] |242| 
        MPYU      ACC,T,AL              ; [CPU_] |242| 
        MOVB      XAR0,#28              ; [CPU_] |242| 
        MOV       PL,#546               ; [CPU_] |242| 
        SUBB      XAR4,#9               ; [CPU_U] |242| 
        ADDL      ACC,XAR2              ; [CPU_] |242| 
        MOVZ      AR6,AR4               ; [CPU_] |242| 
        MOVL      *-SP[2],XAR7          ; [CPU_] |242| 
        MOVL      XAR4,ACC              ; [CPU_] |242| 
        MOVL      XAR7,#546             ; [CPU_] |242| 
        MPYU      ACC,T,AR7             ; [CPU_] |242| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |242| 
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |242| 
        ADDL      ACC,XAR2              ; [CPU_] |242| 
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |242| 
        MOVZ      AR6,*+XAR4[AR0]       ; [CPU_] |242| 
        MOVB      XAR0,#29              ; [CPU_] |242| 
        MOVL      XAR4,ACC              ; [CPU_] |242| 
        MPYU      ACC,T,PL              ; [CPU_] |242| 
        ADDL      ACC,XAR2              ; [CPU_] |242| 
        ADDB      ACC,#34               ; [CPU_] |242| 
        MOVL      XAR5,ACC              ; [CPU_] |242| 
        MOV       AL,AR6                ; [CPU_] |242| 
        MOV       AH,*+XAR4[AR0]        ; [CPU_] |242| 
        MOVL      XAR4,XAR2             ; [CPU_] |242| 
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_name("__getODentry")
	.dwattr $C$DW$76, DW_AT_TI_call

        LCR       #__getODentry         ; [CPU_] |242| 
        ; call occurs [#__getODentry] ; [] |242| 
        TEST      ACC                   ; [CPU_] |242| 
        B         $C$L7,NEQ             ; [CPU_] |242| 
        ; branchcc occurs ; [] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 246,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | return errorCode;                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | d->transfers[line].count = size; // ±£´æ size, offset Çå 0             
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |248| 
        MOV       T,AR1                 ; [CPU_] |248| 
        MOVL      XAR6,*-SP[8]          ; [CPU_] |248| 
        MPYU      ACC,T,AL              ; [CPU_] |248| 
        ADDL      ACC,XAR2              ; [CPU_] |248| 
        MOVL      XAR4,ACC              ; [CPU_] |248| 
        MOVB      XAR0,#30              ; [CPU_] |248| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | d->transfers[line].offset = 0;                                         
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |249| 
        MOVB      XAR6,#0               ; [CPU_] |249| 
        MPYU      ACC,T,AL              ; [CPU_] |249| 
        ADDL      ACC,XAR2              ; [CPU_] |249| 
        MOVL      XAR4,ACC              ; [CPU_] |249| 
        MOVB      XAR0,#32              ; [CPU_] |249| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |251| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 252,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$77	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$77, DW_AT_low_pc(0x00)
	.dwattr $C$DW$77, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$68, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$68, DW_AT_TI_end_line(0xfc)
	.dwattr $C$DW$68, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$68

	.sect	".text"
	.clink
	.global	_lineToSDO

$C$DW$78	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$78, DW_AT_name("lineToSDO")
	.dwattr $C$DW$78, DW_AT_low_pc(_lineToSDO)
	.dwattr $C$DW$78, DW_AT_high_pc(0x00)
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_lineToSDO")
	.dwattr $C$DW$78, DW_AT_external
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$78, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$78, DW_AT_TI_begin_line(0x108)
	.dwattr $C$DW$78, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$78, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 264,column 67,is_stmt,address _lineToSDO,isa 0

	.dwfde $C$DW$CIE, _lineToSDO
$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_name("d")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg12]

$C$DW$80	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$80, DW_AT_name("line")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_breg20 -9]

$C$DW$81	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$81, DW_AT_name("nbBytes")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg0]

$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("data")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg14]


;***************************************************************
;* FNAME: _lineToSDO                    FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_lineToSDO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _d
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("d")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg12]

;* T     assigned to _line
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("line")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg22]

;* AR2   assigned to _nbBytes
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("nbBytes")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg8]

;* AR5   assigned to _data
$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("data")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _i
$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("i")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg4]

;* AR6   assigned to _offset
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("offset")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 264 | UNS8 lineToSDO (CO_Data* d, UNS8 line, UNS32 nbBytes, UNS8* data) {    
; 265 | UNS8 i;                                                                
; 266 | UNS32 offset;                                                          
;----------------------------------------------------------------------
        MOVL      XAR2,ACC              ; [CPU_] |264| 
        MOV       T,*-SP[9]             ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | if ((d->transfers[line].offset + nbBytes) > d->transfers[line].count) {
;----------------------------------------------------------------------
        MOVL      XAR7,#546             ; [CPU_] |269| 
        MOV       AL,#546               ; [CPU_] |269| 
        MPYU      P,T,AR7               ; [CPU_] |269| 
        MPYU      ACC,T,AL              ; [CPU_] |269| 
        ADDL      ACC,XAR4              ; [CPU_] |269| 
        MOVL      XAR6,ACC              ; [CPU_] |269| 
        MOVB      XAR0,#32              ; [CPU_] |269| 
        ADDUL     P,XAR4                ; [CPU_] |269| 
        MOVL      ACC,XAR2              ; [CPU_] |269| 
        ADDL      ACC,*+XAR6[AR0]       ; [CPU_] |269| 
        MOVL      XAR6,P                ; [CPU_] |269| 
        ADDB      XAR6,#30              ; [CPU_] |269| 
        CMPL      ACC,*+XAR6[0]         ; [CPU_] |269| 
        B         $C$L8,LOS             ; [CPU_] |269| 
        ; branchcc occurs ; [] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 270,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | MSG_ERR(0x1A11,"SDO Size too large. ", nbBytes);                       
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |270| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |270| 
        MOV       *-SP[3],#6673         ; [CPU_] |270| 
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_name("_ssprintf")
	.dwattr $C$DW$89, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |270| 
        ; call occurs [#_ssprintf] ; [] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 271,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |271| 
        B         $C$L11,UNC            ; [CPU_] |271| 
        ; branch occurs ; [] |271| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | offset = d->transfers[line].offset;                                    
; 274 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |273| 
        MPYU      ACC,T,AL              ; [CPU_] |273| 
        ADDL      ACC,XAR4              ; [CPU_] |273| 
        MOVL      XAR6,ACC              ; [CPU_] |273| 
        MOVB      XAR0,#32              ; [CPU_] |273| 
        MOVL      XAR6,*+XAR6[AR0]      ; [CPU_] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 275,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | for (i = 0 ; i < nbBytes ; i++)                                        
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |275| 
        MOVZ      AR7,AR0               ; [CPU_] |275| 
        MOVL      ACC,XAR2              ; [CPU_] |275| 
        CMPL      ACC,XAR7              ; [CPU_] |275| 
        B         $C$L10,LOS            ; [CPU_] |275| 
        ; branchcc occurs ; [] |275| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 276,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | * (data + i) = d->transfers[line].data[offset + i];                    
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |276| 
        MPYU      P,T,AL                ; [CPU_] |276| 
        MOVL      ACC,XAR6              ; [CPU_] |276| 
        ADDUL     P,XAR4                ; [CPU_] |276| 
        ADDU      ACC,AR0               ; [CPU_] |276| 
        ADDL      ACC,P                 ; [CPU_] |276| 
        ADDB      ACC,#34               ; [CPU_] |276| 
        MOVL      XAR7,ACC              ; [CPU_] |276| 
        MOV       AL,*XAR7              ; [CPU_] |276| 
        MOV       *+XAR5[AR0],AL        ; [CPU_] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 275,column 15,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |275| 
        MOVZ      AR7,AR0               ; [CPU_] |275| 
        MOVL      ACC,XAR2              ; [CPU_] |275| 
        CMPL      ACC,XAR7              ; [CPU_] |275| 
        B         $C$L9,HI              ; [CPU_] |275| 
        ; branchcc occurs ; [] |275| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | d->transfers[line].offset = d->transfers[line].offset + nbBytes;       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |278| 
        MPYU      ACC,T,AL              ; [CPU_] |278| 
        ADDL      ACC,XAR4              ; [CPU_] |278| 
        ADDB      ACC,#32               ; [CPU_] |278| 
        MOVL      XAR4,ACC              ; [CPU_] |278| 
        MOVL      ACC,XAR2              ; [CPU_] |278| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |279| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 280,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$78, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$78, DW_AT_TI_end_line(0x118)
	.dwattr $C$DW$78, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$78

	.sect	".text"
	.clink
	.global	_SDOtoLine

$C$DW$91	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$91, DW_AT_name("SDOtoLine")
	.dwattr $C$DW$91, DW_AT_low_pc(_SDOtoLine)
	.dwattr $C$DW$91, DW_AT_high_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_SDOtoLine")
	.dwattr $C$DW$91, DW_AT_external
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$91, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$91, DW_AT_TI_begin_line(0x124)
	.dwattr $C$DW$91, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$91, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 293,column 1,is_stmt,address _SDOtoLine,isa 0

	.dwfde $C$DW$CIE, _SDOtoLine
$C$DW$92	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$92, DW_AT_name("d")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg12]

$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("line")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_breg20 -9]

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("nbBytes")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg0]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("data")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 292 | UNS8 SDOtoLine (CO_Data* d, UNS8 line, UNS32 nbBytes, UNS8* data) // SD
;     | O ±£´æÊý¾Ý µ½ line ÖÐ                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SDOtoLine                    FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_SDOtoLine:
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
;* AR4   assigned to _d
$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("d")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg12]

;* T     assigned to _line
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("line")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg22]

;* AR7   assigned to _nbBytes
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("nbBytes")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _data
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("data")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _i
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("i")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg4]

;* AR3   assigned to _offset
$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("offset")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg10]

;----------------------------------------------------------------------
; 294 | UNS8 i;                                                                
; 295 | UNS32 offset;                                                          
;----------------------------------------------------------------------
        MOVL      XAR7,ACC              ; [CPU_] |293| 
        MOV       T,*-SP[9]             ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 297,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | offset = d->transfers[line].offset;                                    
; 298 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |297| 
        MPYU      ACC,T,AL              ; [CPU_] |297| 
        ADDL      ACC,XAR4              ; [CPU_] |297| 
        MOVL      XAR6,ACC              ; [CPU_] |297| 
        MOVB      XAR0,#32              ; [CPU_] |297| 
        MOVL      XAR3,*+XAR6[AR0]      ; [CPU_] |297| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 299,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | for (i = 0 ; i < nbBytes ; i++)                                        
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |299| 
        MOVZ      AR6,AR0               ; [CPU_] |299| 
        MOVL      ACC,XAR7              ; [CPU_] |299| 
        CMPL      ACC,XAR6              ; [CPU_] |299| 
        B         $C$L13,LOS            ; [CPU_] |299| 
        ; branchcc occurs ; [] |299| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 300,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | d->transfers[line].data[offset + i] = * (data + i);                    
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |300| 
        MPYU      P,T,AL                ; [CPU_] |300| 
        MOVZ      AR2,*+XAR5[AR0]       ; [CPU_] |300| 
        MOVL      ACC,XAR3              ; [CPU_] |300| 
        ADDUL     P,XAR4                ; [CPU_] |300| 
        ADDU      ACC,AR0               ; [CPU_] |300| 
        ADDL      ACC,P                 ; [CPU_] |300| 
        MOVL      XAR6,ACC              ; [CPU_] |300| 
        MOVB      XAR1,#34              ; [CPU_] |300| 
        MOV       *+XAR6[AR1],AR2       ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 299,column 15,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |299| 
        MOVZ      AR6,AR0               ; [CPU_] |299| 
        MOVL      ACC,XAR7              ; [CPU_] |299| 
        CMPL      ACC,XAR6              ; [CPU_] |299| 
        B         $C$L12,HI             ; [CPU_] |299| 
        ; branchcc occurs ; [] |299| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 302,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | d->transfers[line].offset = d->transfers[line].offset + nbBytes;       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |302| 
        MPYU      ACC,T,AL              ; [CPU_] |302| 
        ADDL      ACC,XAR4              ; [CPU_] |302| 
        ADDB      ACC,#32               ; [CPU_] |302| 
        MOVL      XAR4,ACC              ; [CPU_] |302| 
        MOVL      ACC,XAR7              ; [CPU_] |302| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |302| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 303,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |303| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 304,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$91, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$91, DW_AT_TI_end_line(0x130)
	.dwattr $C$DW$91, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$91

	.sect	".text"
	.clink
	.global	_failedSDO

$C$DW$103	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$103, DW_AT_name("failedSDO")
	.dwattr $C$DW$103, DW_AT_low_pc(_failedSDO)
	.dwattr $C$DW$103, DW_AT_high_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_failedSDO")
	.dwattr $C$DW$103, DW_AT_external
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$103, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$103, DW_AT_TI_begin_line(0x13e)
	.dwattr $C$DW$103, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$103, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 320,column 1,is_stmt,address _failedSDO,isa 0

	.dwfde $C$DW$CIE, _failedSDO
$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_name("d")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg12]

$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("CliServNbr")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg14]

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_name("whoami")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_breg20 -19]

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("index")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_breg20 -20]

$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("subIndex")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_breg20 -21]

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("abortCode")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 318 | UNS8 failedSDO (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS16 index, 
; 319 | UNS8 subIndex, UNS32 abortCode)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _failedSDO                    FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  4 Auto,  8 SOE     *
;***************************************************************

_failedSDO:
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
;* AR1   assigned to _d
$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("d")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _CliServNbr
$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("CliServNbr")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg10]

$C$DW$112	.dwtag  DW_TAG_variable
	.dwattr $C$DW$112, DW_AT_name("whoami")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_breg20 -5]

;* AR2   assigned to _index
$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("index")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg8]

$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("subIndex")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -6]

$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("err")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_err")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_breg20 -7]

$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("line")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 321 | UNS8 err;                                                              
; 322 | UNS8 line;                                                             
;----------------------------------------------------------------------
        MOVZ      AR3,AR5               ; [CPU_] |320| 
        MOV32     R4H,ACC               ; [CPU_] |320| 
        MOVZ      AR7,*-SP[19]          ; [CPU_] |320| 
        MOVZ      AR6,*-SP[21]          ; [CPU_] |320| 
        MOVL      XAR1,XAR4             ; [CPU_] |320| 
        MOVZ      AR2,*-SP[20]          ; [CPU_] |320| 
        MOV       *-SP[5],AR7           ; [CPU_] |320| 
        MOV       *-SP[6],AR6           ; [CPU_] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 323,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | err = getSDOlineOnUse( d, CliServNbr, whoami, &line );                 
; 324 | if (!err) /* If a line on use have been found.*/                       
; 325 |         MSG_WAR(0x3A20, "FailedSDO : line found : ", line);            
; 326 | if ((! err) && (whoami == SDO_SERVER)) {                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |323| 
        MOV       AL,AR3                ; [CPU_] |323| 
        SUBB      XAR5,#4               ; [CPU_U] |323| 
        MOV       AH,*-SP[5]            ; [CPU_] |323| 
        MOVZ      AR5,AR5               ; [CPU_] |323| 
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_name("_getSDOlineOnUse")
	.dwattr $C$DW$117, DW_AT_TI_call

        LCR       #_getSDOlineOnUse     ; [CPU_] |323| 
        ; call occurs [#_getSDOlineOnUse] ; [] |323| 
        CMPB      AL,#0                 ; [CPU_] |323| 
        MOV       *-SP[7],AL            ; [CPU_] |323| 
        B         $C$L14,NEQ            ; [CPU_] |323| 
        ; branchcc occurs ; [] |323| 
        MOV       AL,*-SP[5]            ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |323| 
        B         $C$L14,NEQ            ; [CPU_] |323| 
        ; branchcc occurs ; [] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 327,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | resetSDOline( d, line );                                               
; 328 | MSG_WAR(0x3A21, "FailedSDO : line released : ", line);                 
;----------------------------------------------------------------------
        MOVL      XAR4,XAR1             ; [CPU_] |327| 
        MOV       AL,*-SP[4]            ; [CPU_] |327| 
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |327| 
        ; call occurs [#_resetSDOline] ; [] |327| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | if ((! err) && (whoami == SDO_CLIENT)) {                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] 
        B         $C$L15,NEQ            ; [CPU_] |330| 
        ; branchcc occurs ; [] |330| 
        MOV       AL,*-SP[5]            ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |330| 
        B         $C$L15,NEQ            ; [CPU_] |330| 
        ; branchcc occurs ; [] |330| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 331,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 331 | StopSDO_TIMER(line);                                                   
;----------------------------------------------------------------------
        MOV       T,#546                ; [CPU_] |331| 
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |331| 
        ADDL      ACC,XAR1              ; [CPU_] |331| 
        ADD       ACC,#565 << 0         ; [CPU_] |331| 
        MOVL      XAR4,ACC              ; [CPU_] |331| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |331| 
        MOVL      ACC,XAR1              ; [CPU_] |331| 
        ADD       ACC,#5921 << 0        ; [CPU_] |331| 
        MOVL      XAR4,ACC              ; [CPU_] |331| 
        MOV       AL,AR6                ; [CPU_] |331| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |331| 
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |331| 
        ; call occurs [#_DelAlarm] ; [] |331| 
        MOV       T,#546                ; [CPU_] |331| 
        MOVZ      AR6,AL                ; [CPU_] |331| 
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |331| 
        ADDL      ACC,XAR1              ; [CPU_] |331| 
        ADD       ACC,#565 << 0         ; [CPU_] |331| 
        MOVL      XAR4,ACC              ; [CPU_] |331| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 332,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 332 | d->transfers[line].state = SDO_ABORTED_INTERNAL;                       
;----------------------------------------------------------------------
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |332| 
        ADDL      ACC,XAR1              ; [CPU_] |332| 
        MOVL      XAR4,ACC              ; [CPU_] |332| 
        MOVB      XAR0,#24              ; [CPU_] |332| 
        MOVB      *+XAR4[AR0],#133,UNC  ; [CPU_] |332| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 333,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | d->transfers[line].abortCode = abortCode;                              
; 335 | MSG_WAR(0x3A22, "Sending SDO abort ", 0);                              
; 336 | err = sendSDOabort(d, whoami, CliServNbr, index, subIndex, abortCode); 
; 337 | if (err) {                                                             
; 338 | MSG_WAR(0x3A23, "Unable to send the SDO abort", 0);                    
;----------------------------------------------------------------------
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |333| 
        ADDL      ACC,XAR1              ; [CPU_] |333| 
        MOVL      XAR4,ACC              ; [CPU_] |333| 
        MOVB      XAR0,#26              ; [CPU_] |333| 
        MOV32     *+XAR4[AR0],R4H       ; [CPU_] |333| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 339,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | return 0xFF;                                                           
; 341 | return 0;                                                              
;----------------------------------------------------------------------
        MOV       *-SP[1],AR3           ; [CPU_] |339| 
        MOV       *-SP[2],AR2           ; [CPU_] |339| 
        MOV       AL,*-SP[6]            ; [CPU_] |339| 
        MOVL      XAR4,XAR1             ; [CPU_] |339| 
        MOV       *-SP[3],AL            ; [CPU_] |339| 
        MOV32     ACC,R4H               ; [CPU_] |339| 
        MOVZ      AR5,*-SP[5]           ; [CPU_] |339| 
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_name("_sendSDOabort")
	.dwattr $C$DW$120, DW_AT_TI_call

        LCR       #_sendSDOabort        ; [CPU_] |339| 
        ; call occurs [#_sendSDOabort] ; [] |339| 
        CMPB      AL,#0                 ; [CPU_] |339| 
        B         $C$L16,EQ             ; [CPU_] |339| 
        ; branchcc occurs ; [] |339| 
        MOVB      AL,#255               ; [CPU_] |339| 
        B         $C$L17,UNC            ; [CPU_] |339| 
        ; branch occurs ; [] |339| 
$C$L16:    
        MOVB      AL,#0                 ; [CPU_] |339| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 342,column 1,is_stmt,isa 0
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
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$103, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$103, DW_AT_TI_end_line(0x156)
	.dwattr $C$DW$103, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$103

	.sect	".text"
	.clink
	.global	_resetSDOline

$C$DW$122	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$122, DW_AT_name("resetSDOline")
	.dwattr $C$DW$122, DW_AT_low_pc(_resetSDOline)
	.dwattr $C$DW$122, DW_AT_high_pc(0x00)
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_resetSDOline")
	.dwattr $C$DW$122, DW_AT_external
	.dwattr $C$DW$122, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$122, DW_AT_TI_begin_line(0x15e)
	.dwattr $C$DW$122, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$122, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 351,column 1,is_stmt,address _resetSDOline,isa 0

	.dwfde $C$DW$CIE, _resetSDOline
$C$DW$123	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$123, DW_AT_name("d")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg12]

$C$DW$124	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$124, DW_AT_name("line")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 350 | void resetSDOline ( CO_Data* d, UNS8 line )                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _resetSDOline                 FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_resetSDOline:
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
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("d")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _line
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("line")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg10]

;----------------------------------------------------------------------
; 352 | //UNS32 i;                                                             
; 353 | MSG_WAR(0x3A25, "reset SDO line nb : ", line);                         
;----------------------------------------------------------------------
        MOVZ      AR3,AL                ; [CPU_] |351| 
        MOVL      XAR2,XAR4             ; [CPU_] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 354,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 354 | initSDOline(d, line, 0, 0, 0, SDO_RESET); //  ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ SDO ÐÐ Î
;     | ª ¿Õ   , ²»·¢ËÍ can message                                            
; 355 | //for (i = 0 ; i < SDO_MAX_LENGTH_TRANSFER ; i++) // 1024 ¸ö Êý¾Ý Çå 0
;     | ¸ÃÐÐÈ«²¿Êý¾Ý È«²¿Çå 0                                                  
; 356 | //      d->transfers[line].data[i] = 0;                                
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |354| 
        MOVB      AH,#0                 ; [CPU_] |354| 
        MOV       *-SP[1],#0            ; [CPU_] |354| 
        MOV       *-SP[2],#0            ; [CPU_] |354| 
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_initSDOline")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |354| 
        ; call occurs [#_initSDOline] ; [] |354| 
        MOVZ      AR1,AR3               ; [CPU_] |354| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 357,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 357 | memset(&d->transfers[line].data[0],0,sizeof(UNS8) * SDO_MAX_LENGTH_TRAN
;     | SFER);   // 512 ¸ö Êý¾Ý Çå 0 ¸ÃÐÐÈ«²¿Êý¾Ý È«²¿Çå 0                     
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |357| 
        MOV       T,AR1                 ; [CPU_] |357| 
        MOVL      XAR6,#512             ; [CPU_U] |357| 
        MOVB      XAR5,#0               ; [CPU_] |357| 
        MPYU      ACC,T,AL              ; [CPU_] |357| 
        ADDL      ACC,XAR2              ; [CPU_] |357| 
        ADDB      ACC,#34               ; [CPU_] |357| 
        MOVL      XAR4,ACC              ; [CPU_] |357| 
        MOVL      ACC,XAR6              ; [CPU_] |357| 
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_memset")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_memset              ; [CPU_] |357| 
        ; call occurs [#_memset] ; [] |357| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 358,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | d->transfers[line].whoami = 0;  // whoami Çå 0                         
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |358| 
        MOV       T,AR3                 ; [CPU_] |358| 
        MPYU      ACC,T,AL              ; [CPU_] |358| 
        ADDL      ACC,XAR2              ; [CPU_] |358| 
        MOVL      XAR4,ACC              ; [CPU_] |358| 
        MOVB      XAR0,#23              ; [CPU_] |358| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 359,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | d->transfers[line].abortCode = 0;                                      
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |359| 
        MOVB      XAR6,#0               ; [CPU_] |359| 
        MPYU      ACC,T,AL              ; [CPU_] |359| 
        ADDL      ACC,XAR2              ; [CPU_] |359| 
        MOVL      XAR4,ACC              ; [CPU_] |359| 
        MOVB      XAR0,#26              ; [CPU_] |359| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 360,column 1,is_stmt,isa 0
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
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$122, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$122, DW_AT_TI_end_line(0x168)
	.dwattr $C$DW$122, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$122

	.sect	".text"
	.clink
	.global	_initSDOline

$C$DW$130	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$130, DW_AT_name("initSDOline")
	.dwattr $C$DW$130, DW_AT_low_pc(_initSDOline)
	.dwattr $C$DW$130, DW_AT_high_pc(0x00)
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_initSDOline")
	.dwattr $C$DW$130, DW_AT_external
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$130, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$130, DW_AT_TI_begin_line(0x176)
	.dwattr $C$DW$130, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$130, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 375,column 1,is_stmt,address _initSDOline,isa 0

	.dwfde $C$DW$CIE, _initSDOline
$C$DW$131	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$131, DW_AT_name("d")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg12]

$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_name("line")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg0]

$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_name("CliServNbr")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg1]

$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_name("index")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg14]

$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_name("subIndex")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_breg20 -17]

$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("state")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_breg20 -18]

;----------------------------------------------------------------------
; 374 | UNS8 initSDOline (CO_Data* d, UNS8 line, UNS8 CliServNbr, UNS16 index,
;     | UNS8 subIndex, UNS8 state) /* ÓÐ³¬Ê± Éè¶¨. ²»·¢ËÍ CAN message */       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _initSDOline                  FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  3 Auto,  6 SOE     *
;***************************************************************

_initSDOline:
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
;* AR2   assigned to _d
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("d")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg8]

$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("line")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -5]

$C$DW$139	.dwtag  DW_TAG_variable
	.dwattr $C$DW$139, DW_AT_name("CliServNbr")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_breg20 -6]

;* AR1   assigned to _index
$C$DW$140	.dwtag  DW_TAG_variable
	.dwattr $C$DW$140, DW_AT_name("index")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _subIndex
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("subIndex")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg10]

$C$DW$142	.dwtag  DW_TAG_variable
	.dwattr $C$DW$142, DW_AT_name("state")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_breg20 -7]

;----------------------------------------------------------------------
; 376 | MSG_WAR(0x3A25, "init SDO line nb : ", line);                          
; 377 | if (state == SDO_DOWNLOAD_IN_PROGRESS       || state == SDO_UPLOAD_IN_P
;     | ROGRESS ||                                                             
; 378 | state == SDO_BLOCK_DOWNLOAD_IN_PROGRESS || state == SDO_BLOCK_UPLOAD_IN
;     | _PROGRESS){                                                            
;----------------------------------------------------------------------
        MOVZ      AR1,AR5               ; [CPU_] |375| 
        MOVL      XAR2,XAR4             ; [CPU_] |375| 
        MOVZ      AR6,*-SP[18]          ; [CPU_] |375| 
        MOVZ      AR3,*-SP[17]          ; [CPU_] |375| 
        MOV       *-SP[6],AH            ; [CPU_] |375| 
        MOV       *-SP[5],AL            ; [CPU_] |375| 
        MOV       *-SP[7],AR6           ; [CPU_] |375| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 379,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | StartSDO_TIMER(line) /* Éè SDOTimeoutAlarm µ¥´Î ¾¯±¨, 3000ms */        
; 380 | }else{                                                                 
; 381 | StopSDO_TIMER(line)                                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |379| 
        B         $C$L18,EQ             ; [CPU_] |379| 
        ; branchcc occurs ; [] |379| 
        CMPB      AL,#3                 ; [CPU_] |379| 
        B         $C$L18,EQ             ; [CPU_] |379| 
        ; branchcc occurs ; [] |379| 
        CMPB      AL,#4                 ; [CPU_] |379| 
        B         $C$L18,EQ             ; [CPU_] |379| 
        ; branchcc occurs ; [] |379| 
        CMPB      AL,#5                 ; [CPU_] |379| 
        B         $C$L19,NEQ            ; [CPU_] |379| 
        ; branchcc occurs ; [] |379| 
$C$L18:    
        MOVL      XAR4,#50880           ; [CPU_U] |379| 
        MOV       AL,*-SP[5]            ; [CPU_] |379| 
        MOVB      XAR6,#0               ; [CPU_] |379| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |379| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |379| 
        MOVU      ACC,AL                ; [CPU_] |379| 
        MOVL      XAR4,XAR2             ; [CPU_] |379| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |379| 
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$143, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |379| 
        ; call occurs [#_SetAlarm] ; [] |379| 
        MOVZ      AR6,AL                ; [CPU_] |379| 
        B         $C$L20,UNC            ; [CPU_] |379| 
        ; branch occurs ; [] |379| 
$C$L19:    
        MOV       AL,#546               ; [CPU_] |379| 
        MOV       T,*-SP[5]             ; [CPU_] |379| 
        MPYU      ACC,T,AL              ; [CPU_] |379| 
        ADDL      ACC,XAR2              ; [CPU_] |379| 
        ADD       ACC,#565 << 0         ; [CPU_] |379| 
        MOVL      XAR4,ACC              ; [CPU_] |379| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |379| 
        MOVL      ACC,XAR2              ; [CPU_] |379| 
        ADD       ACC,#5921 << 0        ; [CPU_] |379| 
        MOVL      XAR4,ACC              ; [CPU_] |379| 
        MOV       AL,AR6                ; [CPU_] |379| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |379| 
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |379| 
        ; call occurs [#_DelAlarm] ; [] |379| 
        MOVZ      AR6,AL                ; [CPU_] |379| 
$C$L20:    
        MOV       AL,#546               ; [CPU_] |379| 
        MOV       T,*-SP[5]             ; [CPU_] |379| 
        MPYU      ACC,T,AL              ; [CPU_] |379| 
        ADDL      ACC,XAR2              ; [CPU_] |379| 
        ADD       ACC,#565 << 0         ; [CPU_] |379| 
        MOVL      XAR4,ACC              ; [CPU_] |379| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | d->transfers[line].CliServNbr = CliServNbr;                            
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |383| 
        MPYU      ACC,T,AL              ; [CPU_] |383| 
        ADDL      ACC,XAR2              ; [CPU_] |383| 
        MOVL      XAR4,ACC              ; [CPU_] |383| 
        MOVB      XAR0,#22              ; [CPU_] |383| 
        MOV       AL,*-SP[6]            ; [CPU_] |383| 
        MOV       *+XAR4[AR0],AL        ; [CPU_] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | d->transfers[line].index = index;                                      
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |384| 
        MPYU      ACC,T,AL              ; [CPU_] |384| 
        ADDL      ACC,XAR2              ; [CPU_] |384| 
        MOVL      XAR4,ACC              ; [CPU_] |384| 
        MOVB      XAR0,#28              ; [CPU_] |384| 
        MOV       *+XAR4[AR0],AR1       ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | d->transfers[line].subIndex = subIndex;                                
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |385| 
        MPYU      ACC,T,AL              ; [CPU_] |385| 
        ADDL      ACC,XAR2              ; [CPU_] |385| 
        MOVL      XAR4,ACC              ; [CPU_] |385| 
        MOVB      XAR0,#29              ; [CPU_] |385| 
        MOV       *+XAR4[AR0],AR3       ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | d->transfers[line].state = state;                                      
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |386| 
        MPYU      ACC,T,AL              ; [CPU_] |386| 
        ADDL      ACC,XAR2              ; [CPU_] |386| 
        MOVL      XAR4,ACC              ; [CPU_] |386| 
        MOVB      XAR0,#24              ; [CPU_] |386| 
        MOV       AL,*-SP[7]            ; [CPU_] |386| 
        MOV       *+XAR4[AR0],AL        ; [CPU_] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | d->transfers[line].toggle = 0;                                         
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |387| 
        MPYU      ACC,T,AL              ; [CPU_] |387| 
        ADDL      ACC,XAR2              ; [CPU_] |387| 
        MOVL      XAR4,ACC              ; [CPU_] |387| 
        MOVB      XAR0,#25              ; [CPU_] |387| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 388,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | d->transfers[line].count = 0;                                          
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |388| 
        MOVB      XAR6,#0               ; [CPU_] |388| 
        MPYU      ACC,T,AL              ; [CPU_] |388| 
        ADDL      ACC,XAR2              ; [CPU_] |388| 
        MOVL      XAR4,ACC              ; [CPU_] |388| 
        MOVB      XAR0,#30              ; [CPU_] |388| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 389,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 389 | d->transfers[line].offset = 0;                                         
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |389| 
        MPYU      ACC,T,AL              ; [CPU_] |389| 
        ADDL      ACC,XAR2              ; [CPU_] |389| 
        MOVL      XAR4,ACC              ; [CPU_] |389| 
        MOVB      XAR0,#32              ; [CPU_] |389| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |389| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 390,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 390 | d->transfers[line].peerCRCsupport = 0;                                 
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |390| 
        MPYU      ACC,T,AL              ; [CPU_] |390| 
        ADDL      ACC,XAR2              ; [CPU_] |390| 
        ADD       ACC,#273 << 1         ; [CPU_] |390| 
        MOVL      XAR4,ACC              ; [CPU_] |390| 
        MOV       *+XAR4[0],#0          ; [CPU_] |390| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 391,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | d->transfers[line].blksize = 0;                                        
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |391| 
        MPYU      ACC,T,AL              ; [CPU_] |391| 
        ADDL      ACC,XAR2              ; [CPU_] |391| 
        ADD       ACC,#547 << 0         ; [CPU_] |391| 
        MOVL      XAR4,ACC              ; [CPU_] |391| 
        MOV       *+XAR4[0],#0          ; [CPU_] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 392,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | d->transfers[line].ackseq = 0;                                         
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |392| 
        MPYU      ACC,T,AL              ; [CPU_] |392| 
        ADDL      ACC,XAR2              ; [CPU_] |392| 
        ADD       ACC,#137 << 2         ; [CPU_] |392| 
        MOVL      XAR4,ACC              ; [CPU_] |392| 
        MOV       *+XAR4[0],#0          ; [CPU_] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 393,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | d->transfers[line].objsize = 0;                                        
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |393| 
        MPYU      ACC,T,AL              ; [CPU_] |393| 
        ADDL      ACC,XAR2              ; [CPU_] |393| 
        ADD       ACC,#275 << 1         ; [CPU_] |393| 
        MOVL      XAR4,ACC              ; [CPU_] |393| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 394,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | d->transfers[line].lastblockoffset = 0;                                
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |394| 
        MPYU      ACC,T,AL              ; [CPU_] |394| 
        ADDL      ACC,XAR2              ; [CPU_] |394| 
        ADD       ACC,#69 << 3          ; [CPU_] |394| 
        MOVL      XAR4,ACC              ; [CPU_] |394| 
        MOV       *+XAR4[0],#0          ; [CPU_] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 395,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 395 | d->transfers[line].seqno = 0;                                          
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |395| 
        MPYU      ACC,T,AL              ; [CPU_] |395| 
        ADDL      ACC,XAR2              ; [CPU_] |395| 
        ADD       ACC,#553 << 0         ; [CPU_] |395| 
        MOVL      XAR4,ACC              ; [CPU_] |395| 
        MOV       *+XAR4[0],#0          ; [CPU_] |395| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 396,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | d->transfers[line].endfield = 0;                                       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |396| 
        MPYU      ACC,T,AL              ; [CPU_] |396| 
        ADDL      ACC,XAR2              ; [CPU_] |396| 
        ADD       ACC,#277 << 1         ; [CPU_] |396| 
        MOVL      XAR4,ACC              ; [CPU_] |396| 
        MOV       *+XAR4[0],#0          ; [CPU_] |396| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 397,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 397 | d->transfers[line].rxstep = RXSTEP_INIT;                               
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |397| 
        MPYU      ACC,T,AL              ; [CPU_] |397| 
        ADDL      ACC,XAR2              ; [CPU_] |397| 
        ADD       ACC,#555 << 0         ; [CPU_] |397| 
        MOVL      XAR4,ACC              ; [CPU_] |397| 
        MOV       *+XAR4[0],#0          ; [CPU_] |397| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 398,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | d->transfers[line].dataType = 0;                                       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |398| 
        MPYU      ACC,T,AL              ; [CPU_] |398| 
        ADDL      ACC,XAR2              ; [CPU_] |398| 
        ADD       ACC,#141 << 2         ; [CPU_] |398| 
        MOVL      XAR4,ACC              ; [CPU_] |398| 
        MOV       *+XAR4[0],#0          ; [CPU_] |398| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 399,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 399 | d->transfers[line].Callback = NULL;                                    
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |399| 
        MPYU      ACC,T,AL              ; [CPU_] |399| 
        ADDL      ACC,XAR2              ; [CPU_] |399| 
        ADD       ACC,#283 << 1         ; [CPU_] |399| 
        MOVL      XAR4,ACC              ; [CPU_] |399| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |399| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 400,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |400| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 401,column 1,is_stmt,isa 0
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
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$130, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$130, DW_AT_TI_end_line(0x191)
	.dwattr $C$DW$130, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$130

	.sect	".text"
	.clink
	.global	_getSDOfreeLine

$C$DW$146	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$146, DW_AT_name("getSDOfreeLine")
	.dwattr $C$DW$146, DW_AT_low_pc(_getSDOfreeLine)
	.dwattr $C$DW$146, DW_AT_high_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_getSDOfreeLine")
	.dwattr $C$DW$146, DW_AT_external
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$146, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$146, DW_AT_TI_begin_line(0x19c)
	.dwattr $C$DW$146, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$146, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 413,column 1,is_stmt,address _getSDOfreeLine,isa 0

	.dwfde $C$DW$CIE, _getSDOfreeLine
$C$DW$147	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$147, DW_AT_name("d")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg12]

$C$DW$148	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$148, DW_AT_name("whoami")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg0]

$C$DW$149	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$149, DW_AT_name("line")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 412 | UNS8 getSDOfreeLine ( CO_Data* d, UNS8 whoami, UNS8 *line ) // È¡ ÐÂ SD
;     | O ÐÐ, ²¢Éè whoami                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getSDOfreeLine               FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getSDOfreeLine:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR4   assigned to _d
$C$DW$150	.dwtag  DW_TAG_variable
	.dwattr $C$DW$150, DW_AT_name("d")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _whoami
$C$DW$151	.dwtag  DW_TAG_variable
	.dwattr $C$DW$151, DW_AT_name("whoami")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _line
$C$DW$152	.dwtag  DW_TAG_variable
	.dwattr $C$DW$152, DW_AT_name("line")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg14]

;* T     assigned to _i
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("i")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 415 | UNS8 i;// ÕÒ¸ö ×´Ì¬ÊÇ  Î´Ê¹ÓÃµÄ SDO ÐÐ, ²¢Éè whoami                    
;----------------------------------------------------------------------
        MOVZ      AR7,AL                ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 417,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){ // ÕÒ¸ö ×´Ì¬ÊÇ
;     |  Î´Ê¹ÓÃµÄ SDO ÐÐ, ²¢Éè whoami                                          
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |417| 
        MOV       AH,T                  ; [CPU_] |417| 
        CMPB      AH,#10                ; [CPU_] |417| 
        B         $C$L23,HIS            ; [CPU_] |417| 
        ; branchcc occurs ; [] |417| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 418,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | if ( d->transfers[i].state == SDO_RESET ) {                            
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |418| 
        MPYU      ACC,T,AL              ; [CPU_] |418| 
        ADDL      ACC,XAR4              ; [CPU_] |418| 
        MOVL      XAR6,ACC              ; [CPU_] |418| 
        MOVB      XAR0,#24              ; [CPU_] |418| 
        MOV       AH,*+XAR6[AR0]        ; [CPU_] |418| 
        B         $C$L22,NEQ            ; [CPU_] |418| 
        ; branchcc occurs ; [] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 419,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | *line = i;                                                             
;----------------------------------------------------------------------
        MOV       *+XAR5[0],T           ; [CPU_] |419| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 420,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | d->transfers[i].whoami = whoami;                                       
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |420| 
        MPYU      ACC,T,AL              ; [CPU_] |420| 
        ADDL      XAR4,ACC              ; [CPU_] |420| 
        MOVB      XAR0,#23              ; [CPU_] |420| 
        MOV       *+XAR4[AR0],AR7       ; [CPU_] |420| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 421,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |421| 
        B         $C$L24,UNC            ; [CPU_] |421| 
        ; branch occurs ; [] |421| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 417,column 52,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |417| 
        MOV       T,AL                  ; [CPU_] |417| 
        MOV       AH,T                  ; [CPU_] |417| 
        CMPB      AH,#10                ; [CPU_] |417| 
        B         $C$L21,LO             ; [CPU_] |417| 
        ; branchcc occurs ; [] |417| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 424,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 424 | MSG_ERR(0x1A25, "Too many SDO . Aborted.", i);                         
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |424| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |424| 
        MOV       *-SP[3],#6693         ; [CPU_] |424| 
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_ssprintf")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |424| 
        ; call occurs [#_ssprintf] ; [] |424| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 425,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 425 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |425| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 426,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$146, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$146, DW_AT_TI_end_line(0x1aa)
	.dwattr $C$DW$146, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$146

	.sect	".text"
	.clink
	.global	_getSDOlineOnUse

$C$DW$156	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$156, DW_AT_name("getSDOlineOnUse")
	.dwattr $C$DW$156, DW_AT_low_pc(_getSDOlineOnUse)
	.dwattr $C$DW$156, DW_AT_high_pc(0x00)
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_getSDOlineOnUse")
	.dwattr $C$DW$156, DW_AT_external
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$156, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$156, DW_AT_TI_begin_line(0x1b6)
	.dwattr $C$DW$156, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$156, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 439,column 1,is_stmt,address _getSDOlineOnUse,isa 0

	.dwfde $C$DW$CIE, _getSDOlineOnUse
$C$DW$157	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$157, DW_AT_name("d")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg12]

$C$DW$158	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$158, DW_AT_name("CliServNbr")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg0]

$C$DW$159	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$159, DW_AT_name("whoami")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg1]

$C$DW$160	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$160, DW_AT_name("line")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 438 | UNS8 getSDOlineOnUse (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS8 *l
;     | ine) /* È¡ SDO ÐÐ Öµ */                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getSDOlineOnUse              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getSDOlineOnUse:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("d")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg12]

;* PL    assigned to _CliServNbr
$C$DW$162	.dwtag  DW_TAG_variable
	.dwattr $C$DW$162, DW_AT_name("CliServNbr")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _whoami
$C$DW$163	.dwtag  DW_TAG_variable
	.dwattr $C$DW$163, DW_AT_name("whoami")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _line
$C$DW$164	.dwtag  DW_TAG_variable
	.dwattr $C$DW$164, DW_AT_name("line")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg14]

;* T     assigned to _i
$C$DW$165	.dwtag  DW_TAG_variable
	.dwattr $C$DW$165, DW_AT_name("i")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 441 | UNS8 i;                                                                
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |439| 
        MOV       PL,AL                 ; [CPU_] |439| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 443,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 443 | for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){                
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |443| 
        MOV       AL,T                  ; [CPU_] |443| 
        CMPB      AL,#10                ; [CPU_] |443| 
        B         $C$L28,HIS            ; [CPU_] |443| 
        ; branchcc occurs ; [] |443| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 444,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 444 | if ( (d->transfers[i].state != SDO_RESET) &&                           
; 445 |                 (d->transfers[i].state != SDO_ABORTED_INTERNAL) &&     
; 446 |                 (d->transfers[i].CliServNbr == CliServNbr) &&          
; 447 |                 (d->transfers[i].whoami == whoami) ) {                 
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |444| 
        MPYU      ACC,T,AL              ; [CPU_] |444| 
        ADDL      ACC,XAR4              ; [CPU_] |444| 
        MOVL      XAR6,ACC              ; [CPU_] |444| 
        MOVB      XAR0,#24              ; [CPU_] |444| 
        MOV       AL,*+XAR6[AR0]        ; [CPU_] |444| 
        B         $C$L27,EQ             ; [CPU_] |444| 
        ; branchcc occurs ; [] |444| 
        MOV       AL,#546               ; [CPU_] |444| 
        MPYU      ACC,T,AL              ; [CPU_] |444| 
        ADDL      ACC,XAR4              ; [CPU_] |444| 
        MOVL      XAR6,ACC              ; [CPU_] |444| 
        MOVB      XAR0,#24              ; [CPU_] |444| 
        MOV       AL,*+XAR6[AR0]        ; [CPU_] |444| 
        CMPB      AL,#133               ; [CPU_] |444| 
        B         $C$L27,EQ             ; [CPU_] |444| 
        ; branchcc occurs ; [] |444| 
        MOV       AL,#546               ; [CPU_] |444| 
        MPYU      ACC,T,AL              ; [CPU_] |444| 
        ADDL      ACC,XAR4              ; [CPU_] |444| 
        MOVL      XAR6,ACC              ; [CPU_] |444| 
        MOVB      XAR0,#22              ; [CPU_] |444| 
        MOVZ      AR6,*+XAR6[AR0]       ; [CPU_] |444| 
        MOVU      ACC,PL                ; [CPU_] |444| 
        CMPL      ACC,XAR6              ; [CPU_] |444| 
        B         $C$L27,NEQ            ; [CPU_] |444| 
        ; branchcc occurs ; [] |444| 
        MOV       AL,#546               ; [CPU_] |444| 
        MPYU      ACC,T,AL              ; [CPU_] |444| 
        ADDL      ACC,XAR4              ; [CPU_] |444| 
        MOVL      XAR6,ACC              ; [CPU_] |444| 
        MOVB      XAR0,#23              ; [CPU_] |444| 
        MOVZ      AR6,*+XAR6[AR0]       ; [CPU_] |444| 
        MOVU      ACC,AR7               ; [CPU_] |444| 
        CMPL      ACC,XAR6              ; [CPU_] |444| 
        B         $C$L27,NEQ            ; [CPU_] |444| 
        ; branchcc occurs ; [] |444| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 448,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | if (line) *line = i;                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] 
        B         $C$L26,EQ             ; [CPU_] |448| 
        ; branchcc occurs ; [] |448| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 448,column 14,is_stmt,isa 0
        MOV       *+XAR5[0],T           ; [CPU_] |448| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 449,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |449| 
        B         $C$L29,UNC            ; [CPU_] |449| 
        ; branch occurs ; [] |449| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 443,column 52,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |443| 
        CMPB      AL,#10                ; [CPU_] |443| 
        MOV       T,AL                  ; [CPU_] |443| 
        B         $C$L25,LO             ; [CPU_] |443| 
        ; branchcc occurs ; [] |443| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 452,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |452| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 453,column 1,is_stmt,isa 0
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$156, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$156, DW_AT_TI_end_line(0x1c5)
	.dwattr $C$DW$156, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$156

	.sect	".text"
	.clink
	.global	_getSDOlineToClose

$C$DW$167	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$167, DW_AT_name("getSDOlineToClose")
	.dwattr $C$DW$167, DW_AT_low_pc(_getSDOlineToClose)
	.dwattr $C$DW$167, DW_AT_high_pc(0x00)
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_getSDOlineToClose")
	.dwattr $C$DW$167, DW_AT_external
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$167, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$167, DW_AT_TI_begin_line(0x1d1)
	.dwattr $C$DW$167, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$167, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 466,column 1,is_stmt,address _getSDOlineToClose,isa 0

	.dwfde $C$DW$CIE, _getSDOlineToClose
$C$DW$168	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$168, DW_AT_name("d")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg12]

$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_name("CliServNbr")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg0]

$C$DW$170	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$170, DW_AT_name("whoami")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg1]

$C$DW$171	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$171, DW_AT_name("line")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 465 | UNS8 getSDOlineToClose (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS8
;     | *line)                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getSDOlineToClose            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getSDOlineToClose:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$172	.dwtag  DW_TAG_variable
	.dwattr $C$DW$172, DW_AT_name("d")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$172, DW_AT_location[DW_OP_reg12]

;* PL    assigned to _CliServNbr
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("CliServNbr")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _whoami
$C$DW$174	.dwtag  DW_TAG_variable
	.dwattr $C$DW$174, DW_AT_name("whoami")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _line
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("line")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg14]

;* T     assigned to _i
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("i")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 468 | UNS8 i;                                                                
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |466| 
        MOV       PL,AL                 ; [CPU_] |466| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 470,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 470 | for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){                
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |470| 
        MOV       AL,T                  ; [CPU_] |470| 
        CMPB      AL,#10                ; [CPU_] |470| 
        B         $C$L33,HIS            ; [CPU_] |470| 
        ; branchcc occurs ; [] |470| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 471,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 471 | if ( (d->transfers[i].state != SDO_RESET) &&                           
; 472 |                 (d->transfers[i].CliServNbr == CliServNbr) &&          
; 473 |                 (d->transfers[i].whoami == whoami) ) {                 
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |471| 
        MPYU      ACC,T,AL              ; [CPU_] |471| 
        ADDL      ACC,XAR4              ; [CPU_] |471| 
        MOVL      XAR6,ACC              ; [CPU_] |471| 
        MOVB      XAR0,#24              ; [CPU_] |471| 
        MOV       AL,*+XAR6[AR0]        ; [CPU_] |471| 
        B         $C$L32,EQ             ; [CPU_] |471| 
        ; branchcc occurs ; [] |471| 
        MOV       AL,#546               ; [CPU_] |471| 
        MPYU      ACC,T,AL              ; [CPU_] |471| 
        ADDL      ACC,XAR4              ; [CPU_] |471| 
        MOVL      XAR6,ACC              ; [CPU_] |471| 
        MOVB      XAR0,#22              ; [CPU_] |471| 
        MOVZ      AR6,*+XAR6[AR0]       ; [CPU_] |471| 
        MOVU      ACC,PL                ; [CPU_] |471| 
        CMPL      ACC,XAR6              ; [CPU_] |471| 
        B         $C$L32,NEQ            ; [CPU_] |471| 
        ; branchcc occurs ; [] |471| 
        MOV       AL,#546               ; [CPU_] |471| 
        MPYU      ACC,T,AL              ; [CPU_] |471| 
        ADDL      ACC,XAR4              ; [CPU_] |471| 
        MOVL      XAR6,ACC              ; [CPU_] |471| 
        MOVB      XAR0,#23              ; [CPU_] |471| 
        MOVZ      AR6,*+XAR6[AR0]       ; [CPU_] |471| 
        MOVU      ACC,AR7               ; [CPU_] |471| 
        CMPL      ACC,XAR6              ; [CPU_] |471| 
        B         $C$L32,NEQ            ; [CPU_] |471| 
        ; branchcc occurs ; [] |471| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 474,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 474 | if (line) *line = i;                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] 
        B         $C$L31,EQ             ; [CPU_] |474| 
        ; branchcc occurs ; [] |474| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 474,column 14,is_stmt,isa 0
        MOV       *+XAR5[0],T           ; [CPU_] |474| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 475,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |475| 
        B         $C$L34,UNC            ; [CPU_] |475| 
        ; branch occurs ; [] |475| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 470,column 52,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |470| 
        CMPB      AL,#10                ; [CPU_] |470| 
        MOV       T,AL                  ; [CPU_] |470| 
        B         $C$L30,LO             ; [CPU_] |470| 
        ; branchcc occurs ; [] |470| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 478,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 478 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |478| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 479,column 1,is_stmt,isa 0
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$167, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$167, DW_AT_TI_end_line(0x1df)
	.dwattr $C$DW$167, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$167

	.sect	".text"
	.clink
	.global	_closeSDOtransfer

$C$DW$178	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$178, DW_AT_name("closeSDOtransfer")
	.dwattr $C$DW$178, DW_AT_low_pc(_closeSDOtransfer)
	.dwattr $C$DW$178, DW_AT_high_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_closeSDOtransfer")
	.dwattr $C$DW$178, DW_AT_external
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$178, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$178, DW_AT_TI_begin_line(0x1eb)
	.dwattr $C$DW$178, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$178, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 492,column 1,is_stmt,address _closeSDOtransfer,isa 0

	.dwfde $C$DW$CIE, _closeSDOtransfer
$C$DW$179	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$179, DW_AT_name("d")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$179, DW_AT_location[DW_OP_reg12]

$C$DW$180	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$180, DW_AT_name("nodeId")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_reg0]

$C$DW$181	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$181, DW_AT_name("whoami")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 491 | UNS8 closeSDOtransfer (CO_Data* d, UNS8 nodeId, UNS8 whoami) // Ö÷»ú ma
;     | ster Ê¹ÓÃ                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _closeSDOtransfer             FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  4 SOE     *
;***************************************************************

_closeSDOtransfer:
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
;* AR2   assigned to _d
$C$DW$182	.dwtag  DW_TAG_variable
	.dwattr $C$DW$182, DW_AT_name("d")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _whoami
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("whoami")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg6]

$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("line")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_breg20 -1]

;* AL    assigned to _CliNbr
$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("CliNbr")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_CliNbr")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 493 | UNS8 err;                                                              
; 494 | UNS8 line;                                                             
; 495 | UNS8 CliNbr;                                                           
;----------------------------------------------------------------------
        MOVZ      AR1,AH                ; [CPU_] |492| 
        MOVL      XAR2,XAR4             ; [CPU_] |492| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 497,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 497 | CliNbr = GetSDOClientFromNodeId(d, nodeId); //ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë,
;     |  ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE                                   
; 498 | if(CliNbr >= 0xFE) // nodeId ²»ÕýÈ·                                    
;----------------------------------------------------------------------
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_GetSDOClientFromNodeId")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_GetSDOClientFromNodeId ; [CPU_] |497| 
        ; call occurs [#_GetSDOClientFromNodeId] ; [] |497| 
        CMPB      AL,#254               ; [CPU_] |497| 
        B         $C$L35,LO             ; [CPU_] |497| 
        ; branchcc occurs ; [] |497| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 499,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 499 | return SDO_ABORTED_INTERNAL;                                           
;----------------------------------------------------------------------
        MOVB      AL,#133               ; [CPU_] |499| 
        B         $C$L37,UNC            ; [CPU_] |499| 
        ; branch occurs ; [] |499| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 500,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 500 | err = getSDOlineToClose(d, CliNbr, whoami, &line);  // È¡ line Öµ      
; 501 |     if (err) {                                                         
; 502 |             MSG_WAR(0x2A30, "No SDO communication to close", 0);       
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |500| 
        MOV       AH,AR1                ; [CPU_] |500| 
        MOVL      XAR4,XAR2             ; [CPU_] |500| 
        SUBB      XAR5,#1               ; [CPU_U] |500| 
        MOVZ      AR5,AR5               ; [CPU_] |500| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_getSDOlineToClose")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_getSDOlineToClose   ; [CPU_] |500| 
        ; call occurs [#_getSDOlineToClose] ; [] |500| 
        CMPB      AL,#0                 ; [CPU_] |500| 
        B         $C$L36,EQ             ; [CPU_] |500| 
        ; branchcc occurs ; [] |500| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 503,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |503| 
        B         $C$L37,UNC            ; [CPU_] |503| 
        ; branch occurs ; [] |503| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | resetSDOline(d, line);                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |505| 
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |505| 
        ; call occurs [#_resetSDOline] ; [] |505| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 506,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |506| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 507,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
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
	.dwattr $C$DW$178, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$178, DW_AT_TI_end_line(0x1fb)
	.dwattr $C$DW$178, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$178

	.sect	".text"
	.clink
	.global	_getSDOlineRestBytes

$C$DW$190	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$190, DW_AT_name("getSDOlineRestBytes")
	.dwattr $C$DW$190, DW_AT_low_pc(_getSDOlineRestBytes)
	.dwattr $C$DW$190, DW_AT_high_pc(0x00)
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_getSDOlineRestBytes")
	.dwattr $C$DW$190, DW_AT_external
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$190, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$190, DW_AT_TI_begin_line(0x206)
	.dwattr $C$DW$190, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$190, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 519,column 1,is_stmt,address _getSDOlineRestBytes,isa 0

	.dwfde $C$DW$CIE, _getSDOlineRestBytes
$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_name("d")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg12]

$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_name("line")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg0]

$C$DW$193	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$193, DW_AT_name("nbBytes")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 518 | UNS8 getSDOlineRestBytes (CO_Data* d, UNS8 line, UNS32 * nbBytes)      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getSDOlineRestBytes          FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_getSDOlineRestBytes:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _d
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("d")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg12]

;* T     assigned to _line
$C$DW$195	.dwtag  DW_TAG_variable
	.dwattr $C$DW$195, DW_AT_name("line")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg22]

;* AR5   assigned to _nbBytes
$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("nbBytes")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 521 | if (d->transfers[line].count == 0)                                     
; 522 |         * nbBytes = 0;                                                 
; 523 | else                                                                   
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |519| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 524,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 524 | * nbBytes = d->transfers[line].count - d->transfers[line].offset;      
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |524| 
        MPYU      ACC,T,AL              ; [CPU_] |524| 
        ADDL      ACC,XAR4              ; [CPU_] |524| 
        MOVL      XAR6,ACC              ; [CPU_] |524| 
        MOVB      XAR0,#30              ; [CPU_] |524| 
        MOVL      ACC,*+XAR6[AR0]       ; [CPU_] |524| 
        B         $C$L38,EQ             ; [CPU_] |524| 
        ; branchcc occurs ; [] |524| 
        MOV       AL,#546               ; [CPU_] |524| 
        MOVL      XAR7,#546             ; [CPU_] |524| 
        MPYU      ACC,T,AL              ; [CPU_] |524| 
        ADDL      ACC,XAR4              ; [CPU_] |524| 
        MOVL      XAR6,ACC              ; [CPU_] |524| 
        MPYU      ACC,T,AR7             ; [CPU_] |524| 
        ADDL      XAR4,ACC              ; [CPU_] |524| 
        MOVB      XAR1,#30              ; [CPU_] |524| 
        MOVL      ACC,*+XAR4[AR1]       ; [CPU_] |524| 
        MOVL      XAR4,XAR6             ; [CPU_] |524| 
        MOVB      XAR0,#32              ; [CPU_] |524| 
        SUBL      ACC,*+XAR4[AR0]       ; [CPU_] |524| 
        B         $C$L39,UNC            ; [CPU_] |524| 
        ; branch occurs ; [] |524| 
$C$L38:    
        MOVB      ACC,#0                ; [CPU_] |524| 
$C$L39:    
        MOVL      *+XAR5[0],ACC         ; [CPU_] |524| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 525,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 525 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |525| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 526,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$190, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$190, DW_AT_TI_end_line(0x20e)
	.dwattr $C$DW$190, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$190

	.sect	".text"
	.clink
	.global	_setSDOlineRestBytes

$C$DW$198	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$198, DW_AT_name("setSDOlineRestBytes")
	.dwattr $C$DW$198, DW_AT_low_pc(_setSDOlineRestBytes)
	.dwattr $C$DW$198, DW_AT_high_pc(0x00)
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_setSDOlineRestBytes")
	.dwattr $C$DW$198, DW_AT_external
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$198, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$198, DW_AT_TI_begin_line(0x219)
	.dwattr $C$DW$198, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$198, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 538,column 1,is_stmt,address _setSDOlineRestBytes,isa 0

	.dwfde $C$DW$CIE, _setSDOlineRestBytes
$C$DW$199	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$199, DW_AT_name("d")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_reg12]

$C$DW$200	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$200, DW_AT_name("line")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$200, DW_AT_location[DW_OP_reg14]

$C$DW$201	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$201, DW_AT_name("nbBytes")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$201, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 537 | UNS8 setSDOlineRestBytes (CO_Data* d, UNS8 line, UNS32 nbBytes) // ÉèÖÃ
;     |  ÐèÏÂÔØ µÄ×Ö½ÚÊý                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _setSDOlineRestBytes          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_setSDOlineRestBytes:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$202	.dwtag  DW_TAG_variable
	.dwattr $C$DW$202, DW_AT_name("d")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$202, DW_AT_location[DW_OP_reg12]

;* T     assigned to _line
$C$DW$203	.dwtag  DW_TAG_variable
	.dwattr $C$DW$203, DW_AT_name("line")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg22]

;* AR6   assigned to _nbBytes
$C$DW$204	.dwtag  DW_TAG_variable
	.dwattr $C$DW$204, DW_AT_name("nbBytes")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg16]

        MOV       T,AR5                 ; [CPU_] |538| 
        MOVL      XAR6,ACC              ; [CPU_] |538| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 539,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | d->transfers[line].count = nbBytes;                                    
;----------------------------------------------------------------------
        MOV       AL,#546               ; [CPU_] |539| 
        MPYU      ACC,T,AL              ; [CPU_] |539| 
        ADDL      XAR4,ACC              ; [CPU_] |539| 
        MOVB      XAR0,#30              ; [CPU_] |539| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 540,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 540 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |540| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 541,column 1,is_stmt,isa 0
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$198, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$198, DW_AT_TI_end_line(0x21d)
	.dwattr $C$DW$198, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$198

	.sect	".text"
	.clink
	.global	_sendSDO

$C$DW$206	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$206, DW_AT_name("sendSDO")
	.dwattr $C$DW$206, DW_AT_low_pc(_sendSDO)
	.dwattr $C$DW$206, DW_AT_high_pc(0x00)
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_sendSDO")
	.dwattr $C$DW$206, DW_AT_external
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$206, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$206, DW_AT_TI_begin_line(0x229)
	.dwattr $C$DW$206, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$206, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 554,column 1,is_stmt,address _sendSDO,isa 0

	.dwfde $C$DW$CIE, _sendSDO
$C$DW$207	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$207, DW_AT_name("d")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg12]

$C$DW$208	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$208, DW_AT_name("whoami")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg0]

$C$DW$209	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$209, DW_AT_name("CliServNbr")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$209, DW_AT_location[DW_OP_reg1]

$C$DW$210	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$210, DW_AT_name("pData")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$210, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 553 | UNS8 sendSDO (CO_Data* d, UNS8 whoami, UNS8 CliServNbr, UNS8 *pData) //
;     |  ·µ»Ø 0 ±íÊ¾ ³É¹¦¡£  ²Ù×÷ »ò Ô¤²Ù×÷ Ì¬ ²»ÄÜ·¢ËÍ SDO                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendSDO                      FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 11 Auto,  0 SOE     *
;***************************************************************

_sendSDO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR4   assigned to _d
$C$DW$211	.dwtag  DW_TAG_variable
	.dwattr $C$DW$211, DW_AT_name("d")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$211, DW_AT_location[DW_OP_reg12]

;* PL    assigned to _whoami
$C$DW$212	.dwtag  DW_TAG_variable
	.dwattr $C$DW$212, DW_AT_name("whoami")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$212, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _CliServNbr
$C$DW$213	.dwtag  DW_TAG_variable
	.dwattr $C$DW$213, DW_AT_name("CliServNbr")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg18]

;* AR5   assigned to _pData
$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("pData")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg14]

;* AL    assigned to _offset
$C$DW$215	.dwtag  DW_TAG_variable
	.dwattr $C$DW$215, DW_AT_name("offset")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg0]

;* AR0   assigned to _i
$C$DW$216	.dwtag  DW_TAG_variable
	.dwattr $C$DW$216, DW_AT_name("i")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg4]

$C$DW$217	.dwtag  DW_TAG_variable
	.dwattr $C$DW$217, DW_AT_name("m")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 555 | UNS16 offset;                                                          
; 556 | UNS8 i;                                                                
; 557 | Message m;                                                             
; 559 | MSG_WAR(0x3A38, "sendSDO",0);                                          
;----------------------------------------------------------------------
        MOVZ      AR7,AH                ; [CPU_] |554| 
        MOV       PL,AL                 ; [CPU_] |554| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 560,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 560 | if( !((d->nodeState == Operational) ||  (d->nodeState == Pre_operationa
;     | l ))) {                                                                
; 561 |         MSG_WAR(0x2A39, "unable to send the SDO (not in op or pre-op mo
;     | de", d->nodeState);                                                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |560| 
        ADD       ACC,#2741 << 1        ; [CPU_] |560| 
        MOVL      XAR6,ACC              ; [CPU_] |560| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |560| 
        CMPB      AL,#5                 ; [CPU_] |560| 
        B         $C$L40,EQ             ; [CPU_] |560| 
        ; branchcc occurs ; [] |560| 
        MOVL      ACC,XAR4              ; [CPU_] |560| 
        ADD       ACC,#2741 << 1        ; [CPU_] |560| 
        MOVL      XAR6,ACC              ; [CPU_] |560| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |560| 
        CMPB      AL,#127               ; [CPU_] |560| 
        B         $C$L40,EQ             ; [CPU_] |560| 
        ; branchcc occurs ; [] |560| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 562,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 562 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |562| 
        B         $C$L49,UNC            ; [CPU_] |562| 
        ; branch occurs ; [] |562| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 566,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | if ( whoami == SDO_SERVER )     {  // ÎÞ SVR ³ö´í                      
; 567 |         offset = d->firstIndex->SDO_SVR;                               
; 568 |         if ((offset == 0) || ((offset+CliServNbr) > d->lastIndex->SDO_S
;     | VR)) {                                                                 
; 569 |                 MSG_ERR(0x1A42, "SendSDO : SDO server not found", 0);  
; 570 |                 return 0xFF;                                           
; 572 |         // SVR µÄ  SDO send Ê¹ÓÃ CLT µÄ ID  Ó¦´ð                       
; 573 |         m.cob_id = (UNS16) *((UNS32*) d->objdict[offset+CliServNbr].pSu
;     | bindex[2].pObject); // SDO send Ê¹ÓÃ SVR µÄ ID                         
; 574 |         MSG_WAR(0x3A41, "I am server Tx cobId : ", m.cob_id);          
; 576 | else {                  /*case client*/                                
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |566| 
        B         $C$L43,EQ             ; [CPU_] |566| 
        ; branchcc occurs ; [] |566| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 578,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | offset = d->firstIndex->SDO_CLT;                                       
; 579 | if ((offset == 0) || ((offset+CliServNbr) > d->lastIndex->SDO_CLT)) { /
;     | / ÎÞ CLT ³ö´í                                                          
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |578| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |578| 
        MOV       AL,*+XAR6[1]          ; [CPU_] |578| 
        B         $C$L41,EQ             ; [CPU_] |578| 
        ; branchcc occurs ; [] |578| 
        MOVB      XAR0,#14              ; [CPU_] |578| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |578| 
        MOV       AH,AR7                ; [CPU_] |578| 
        ADD       AH,AL                 ; [CPU_] |578| 
        CMP       AH,*+XAR6[1]          ; [CPU_] |578| 
        B         $C$L42,LOS            ; [CPU_] |578| 
        ; branchcc occurs ; [] |578| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 580,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | MSG_ERR(0x1A42, "SendSDO : SDO client not found", 0);                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |580| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |580| 
        MOV       *-SP[3],#6722         ; [CPU_] |580| 
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_ssprintf")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |580| 
        ; call occurs [#_ssprintf] ; [] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 581,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 581 | return 0xFF;                                                           
; 583 | //  CLT µÄ  SDO send Ê¹ÓÃ SVR µÄ ID  Ó¦´ð                              
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |581| 
        B         $C$L49,UNC            ; [CPU_] |581| 
        ; branch occurs ; [] |581| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 584,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 584 | m.cob_id = (UNS16) *((UNS32*) d->objdict[offset+CliServNbr].pSubindex[1
;     | ].pObject);                                                            
; 585 | MSG_WAR(0x3A41, "I am client Tx cobId : ", m.cob_id);                  
;----------------------------------------------------------------------
        ADD       AR7,AL                ; [CPU_] |584| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR7 << 2          ; [CPU_] |584| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |584| 
        MOVL      XAR6,ACC              ; [CPU_] |584| 
        MOVB      ACC,#10               ; [CPU_] |584| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |584| 
        MOVL      XAR6,ACC              ; [CPU_] |584| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |584| 
        MOV       AL,*XAR7              ; [CPU_] |584| 
        MOV       *-SP[14],AL           ; [CPU_] |584| 
        B         $C$L46,UNC            ; [CPU_] |584| 
        ; branch occurs ; [] |584| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 567,column 3,is_stmt,isa 0
        MOVB      XAR0,#12              ; [CPU_] |567| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |567| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |567| 
        B         $C$L44,EQ             ; [CPU_] |567| 
        ; branchcc occurs ; [] |567| 
        MOVB      XAR0,#14              ; [CPU_] |567| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |567| 
        MOV       AH,AR7                ; [CPU_] |567| 
        ADD       AH,AL                 ; [CPU_] |567| 
        CMP       AH,*+XAR6[0]          ; [CPU_] |567| 
        B         $C$L45,LOS            ; [CPU_] |567| 
        ; branchcc occurs ; [] |567| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 569,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |569| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |569| 
        MOV       *-SP[3],#6722         ; [CPU_] |569| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_ssprintf")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |569| 
        ; call occurs [#_ssprintf] ; [] |569| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 570,column 4,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |570| 
        B         $C$L49,UNC            ; [CPU_] |570| 
        ; branch occurs ; [] |570| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 573,column 3,is_stmt,isa 0
        ADD       AR7,AL                ; [CPU_] |573| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR7 << 2          ; [CPU_] |573| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |573| 
        MOVL      XAR6,ACC              ; [CPU_] |573| 
        MOVB      ACC,#16               ; [CPU_] |573| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |573| 
        MOVL      XAR6,ACC              ; [CPU_] |573| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |573| 
        MOV       AL,*XAR7              ; [CPU_] |573| 
        MOV       *-SP[14],AL           ; [CPU_] |573| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 588,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 588 | m.rtr = NOT_A_REQUEST;                                                 
;----------------------------------------------------------------------
        MOV       *-SP[13],#0           ; [CPU_] |588| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 590,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 590 | m.len = 8;                                                             
;----------------------------------------------------------------------
        MOVB      *-SP[12],#8,UNC       ; [CPU_] |590| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 591,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 591 | for (i = 0 ; i < 8 ; i++) {                                            
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |591| 
        MOV       AL,AR0                ; [CPU_] |591| 
        CMPB      AL,#8                 ; [CPU_] |591| 
        B         $C$L48,HIS            ; [CPU_] |591| 
        ; branchcc occurs ; [] |591| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 592,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 592 | m.data[i] =  pData[i];                                                 
; 594 | //      m.timevalue = 0;                                               
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |592| 
        SUBB      XAR6,#11              ; [CPU_U] |592| 
        MOVZ      AR6,AR6               ; [CPU_] |592| 
        MOV       AL,*+XAR5[AR0]        ; [CPU_] |592| 
        MOV       *+XAR6[AR0],AL        ; [CPU_] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 591,column 23,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |591| 
        MOV       AL,AR0                ; [CPU_] |591| 
        CMPB      AL,#8                 ; [CPU_] |591| 
        B         $C$L47,LO             ; [CPU_] |591| 
        ; branchcc occurs ; [] |591| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 595,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 595 | return canSend(d->canHandle,&m); // ·µ»Ø 0 ±íÊ¾³É¹¦, 1 ±íÊ¾ ÎÞÄÚ´æ. CAN
;     | a Ê¹ÓÃÊ± Ðè d->canHandle=1, ·ñÔò CANb,                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |595| 
        ADD       ACC,#5921 << 0        ; [CPU_] |595| 
        MOVL      XAR4,ACC              ; [CPU_] |595| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |595| 
        MOVZ      AR4,SP                ; [CPU_] |595| 
        SUBB      XAR4,#14              ; [CPU_U] |595| 
        MOVZ      AR4,AR4               ; [CPU_] |595| 
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_canSend")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_canSend             ; [CPU_] |595| 
        ; call occurs [#_canSend] ; [] |595| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 596,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$206, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$206, DW_AT_TI_end_line(0x254)
	.dwattr $C$DW$206, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$206

	.sect	".text"
	.clink
	.global	_sendSDOabort

$C$DW$222	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$222, DW_AT_name("sendSDOabort")
	.dwattr $C$DW$222, DW_AT_low_pc(_sendSDOabort)
	.dwattr $C$DW$222, DW_AT_high_pc(0x00)
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_sendSDOabort")
	.dwattr $C$DW$222, DW_AT_external
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$222, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$222, DW_AT_TI_begin_line(0x261)
	.dwattr $C$DW$222, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$222, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 610,column 1,is_stmt,address _sendSDOabort,isa 0

	.dwfde $C$DW$CIE, _sendSDOabort
$C$DW$223	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$223, DW_AT_name("d")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg12]

$C$DW$224	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$224, DW_AT_name("whoami")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg14]

$C$DW$225	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$225, DW_AT_name("CliServNbr")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$225, DW_AT_location[DW_OP_breg20 -13]

$C$DW$226	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$226, DW_AT_name("index")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$226, DW_AT_location[DW_OP_breg20 -14]

$C$DW$227	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$227, DW_AT_name("subIndex")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$227, DW_AT_location[DW_OP_breg20 -15]

$C$DW$228	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$228, DW_AT_name("abortCode")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 609 | UNS8 sendSDOabort (CO_Data* d, UNS8 whoami, UNS8 CliServNbr, UNS16 inde
;     | x, UNS8 subIndex, UNS32 abortCode)                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendSDOabort                 FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  2 SOE     *
;***************************************************************

_sendSDOabort:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR5   assigned to _whoami
$C$DW$229	.dwtag  DW_TAG_variable
	.dwattr $C$DW$229, DW_AT_name("whoami")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$229, DW_AT_location[DW_OP_reg14]

;* AR7   assigned to _CliServNbr
$C$DW$230	.dwtag  DW_TAG_variable
	.dwattr $C$DW$230, DW_AT_name("CliServNbr")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _index
$C$DW$231	.dwtag  DW_TAG_variable
	.dwattr $C$DW$231, DW_AT_name("index")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$231, DW_AT_location[DW_OP_reg16]

;* T     assigned to _subIndex
$C$DW$232	.dwtag  DW_TAG_variable
	.dwattr $C$DW$232, DW_AT_name("subIndex")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$232, DW_AT_location[DW_OP_reg22]

;* PL    assigned to _abortCode
$C$DW$233	.dwtag  DW_TAG_variable
	.dwattr $C$DW$233, DW_AT_name("abortCode")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg2]

$C$DW$234	.dwtag  DW_TAG_variable
	.dwattr $C$DW$234, DW_AT_name("data")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 611 | UNS8 data[8];                                                          
; 612 | UNS8 ret;                                                              
; 614 | MSG_WAR(0x2A50,"Sending SDO abort ", abortCode);                       
;----------------------------------------------------------------------
        MOVL      P,ACC                 ; [CPU_] |610| 
        MOVZ      AR6,*-SP[14]          ; [CPU_] |610| 
        MOV       T,*-SP[15]            ; [CPU_] |610| 
        MOVZ      AR7,*-SP[13]          ; [CPU_] |610| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 615,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 615 | data[0] = 0x80;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[8],#128,UNC      ; [CPU_] |615| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 617,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 617 | data[1] = index & 0xFF; /* LSB */                                      
;----------------------------------------------------------------------
        AND       AL,AR6,#0x00ff        ; [CPU_] |617| 
        MOV       *-SP[7],AL            ; [CPU_] |617| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 618,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 618 | data[2] = (index >> 8) & 0xFF; /* MSB */                               
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |618| 
        LSR       AL,8                  ; [CPU_] |618| 
        MOV       *-SP[6],AL            ; [CPU_] |618| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 620,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 620 | data[3] = subIndex;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[5],T             ; [CPU_] |620| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 622,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 622 | data[4] = (UNS8)(abortCode & 0xFF);                                    
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] |622| 
        ANDB      AL,#0xff              ; [CPU_] |622| 
        MOV       *-SP[4],AL            ; [CPU_] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 623,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 623 | data[5] = (UNS8)((abortCode >> 8) & 0xFF);                             
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] |623| 
        SFR       ACC,8                 ; [CPU_] |623| 
        ANDB      AL,#0xff              ; [CPU_] |623| 
        MOV       *-SP[3],AL            ; [CPU_] |623| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 624,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | data[6] = (UNS8)((abortCode >> 16) & 0xFF);                            
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |624| 
        ANDB      AH,#0xff              ; [CPU_] |624| 
        MOV       *-SP[2],AH            ; [CPU_] |624| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 625,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 625 | data[7] = (UNS8)((abortCode >> 24) & 0xFF);                            
;----------------------------------------------------------------------
        MOV       T,#24                 ; [CPU_] |625| 
        MOVL      ACC,P                 ; [CPU_] |625| 
        LSRL      ACC,T                 ; [CPU_] |625| 
        MOV       *-SP[1],AL            ; [CPU_] |625| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 626,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | ret = sendSDO(d, whoami, CliServNbr, data);                            
;----------------------------------------------------------------------
        MOV       AL,AR5                ; [CPU_] |626| 
        MOVZ      AR5,SP                ; [CPU_] |626| 
        MOV       AH,AR7                ; [CPU_] |626| 
        SUBB      XAR5,#8               ; [CPU_U] |626| 
        MOVZ      AR5,AR5               ; [CPU_] |626| 
$C$DW$235	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$235, DW_AT_low_pc(0x00)
	.dwattr $C$DW$235, DW_AT_name("_sendSDO")
	.dwattr $C$DW$235, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |626| 
        ; call occurs [#_sendSDO] ; [] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 628,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | return ret;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 629,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$222, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$222, DW_AT_TI_end_line(0x275)
	.dwattr $C$DW$222, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$222

	.sect	".text"
	.clink
	.global	_proceedSDO

$C$DW$237	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$237, DW_AT_name("proceedSDO")
	.dwattr $C$DW$237, DW_AT_low_pc(_proceedSDO)
	.dwattr $C$DW$237, DW_AT_high_pc(0x00)
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_proceedSDO")
	.dwattr $C$DW$237, DW_AT_external
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$237, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$237, DW_AT_TI_begin_line(0x289)
	.dwattr $C$DW$237, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$237, DW_AT_TI_max_frame_size(-30)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 650,column 1,is_stmt,address _proceedSDO,isa 0

	.dwfde $C$DW$CIE, _proceedSDO
$C$DW$238	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$238, DW_AT_name("d")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg12]

$C$DW$239	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$239, DW_AT_name("m")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 649 | UNS8 proceedSDO (CO_Data* d, Message *m) // ÊÕµ½ CAN Êý¾Ý ºó µÄ SDO ´¦À
;     | í                                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _proceedSDO                   FR SIZE:  28           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 17 Auto,  6 SOE     *
;***************************************************************

_proceedSDO:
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
        ADDB      SP,#22                ; [CPU_U] 
	.dwcfi	cfa_offset, -30
;* AR1   assigned to _d
$C$DW$240	.dwtag  DW_TAG_variable
	.dwattr $C$DW$240, DW_AT_name("d")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$240, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _m
$C$DW$241	.dwtag  DW_TAG_variable
	.dwattr $C$DW$241, DW_AT_name("m")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$241, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _err
$C$DW$242	.dwtag  DW_TAG_variable
	.dwattr $C$DW$242, DW_AT_name("err")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_err")
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg16]

;* PH    assigned to _cs
$C$DW$243	.dwtag  DW_TAG_variable
	.dwattr $C$DW$243, DW_AT_name("cs")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_cs")
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg3]

$C$DW$244	.dwtag  DW_TAG_variable
	.dwattr $C$DW$244, DW_AT_name("line")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$244, DW_AT_location[DW_OP_breg20 -5]

$C$DW$245	.dwtag  DW_TAG_variable
	.dwattr $C$DW$245, DW_AT_name("nbBytes")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_nbBytes")
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$245, DW_AT_location[DW_OP_breg20 -8]

$C$DW$246	.dwtag  DW_TAG_variable
	.dwattr $C$DW$246, DW_AT_name("nodeId")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$246, DW_AT_location[DW_OP_breg20 -17]

$C$DW$247	.dwtag  DW_TAG_variable
	.dwattr $C$DW$247, DW_AT_name("CliServNbr")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$247, DW_AT_location[DW_OP_breg20 -18]

$C$DW$248	.dwtag  DW_TAG_variable
	.dwattr $C$DW$248, DW_AT_name("whoami")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$248, DW_AT_location[DW_OP_breg20 -19]

;* AR2   assigned to _errorCode
$C$DW$249	.dwtag  DW_TAG_variable
	.dwattr $C$DW$249, DW_AT_name("errorCode")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$249, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _index
$C$DW$250	.dwtag  DW_TAG_variable
	.dwattr $C$DW$250, DW_AT_name("index")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg10]

$C$DW$251	.dwtag  DW_TAG_variable
	.dwattr $C$DW$251, DW_AT_name("subIndex")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_breg20 -20]

;* AR2   assigned to _abortCode
$C$DW$252	.dwtag  DW_TAG_variable
	.dwattr $C$DW$252, DW_AT_name("abortCode")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _i
$C$DW$253	.dwtag  DW_TAG_variable
	.dwattr $C$DW$253, DW_AT_name("i")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _j
$C$DW$254	.dwtag  DW_TAG_variable
	.dwattr $C$DW$254, DW_AT_name("j")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pCobId
$C$DW$255	.dwtag  DW_TAG_variable
	.dwattr $C$DW$255, DW_AT_name("pCobId")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_pCobId")
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$255, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _offset
$C$DW$256	.dwtag  DW_TAG_variable
	.dwattr $C$DW$256, DW_AT_name("offset")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$256, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _lastIndex
$C$DW$257	.dwtag  DW_TAG_variable
	.dwattr $C$DW$257, DW_AT_name("lastIndex")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$257, DW_AT_location[DW_OP_reg18]

$C$DW$258	.dwtag  DW_TAG_variable
	.dwattr $C$DW$258, DW_AT_name("SubCommand")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_SubCommand")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_breg20 -21]

$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("SeqNo")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_SeqNo")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_breg20 -17]

;* PL    assigned to _AckSeq
$C$DW$260	.dwtag  DW_TAG_variable
	.dwattr $C$DW$260, DW_AT_name("AckSeq")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_AckSeq")
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$260, DW_AT_location[DW_OP_reg2]

;* AL    assigned to _NbBytesNoData
$C$DW$261	.dwtag  DW_TAG_variable
	.dwattr $C$DW$261, DW_AT_name("NbBytesNoData")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_NbBytesNoData")
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg0]

$C$DW$262	.dwtag  DW_TAG_variable
	.dwattr $C$DW$262, DW_AT_name("data")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$262, DW_AT_location[DW_OP_breg20 -16]

;----------------------------------------------------------------------
; 651 | UNS8 err;                                                              
; 652 | UNS8 cs;                                                               
; 653 | UNS8 line;                                                             
; 654 | UNS32 nbBytes;          /* received or to be transmited. */            
;----------------------------------------------------------------------
        MOVL      XAR2,XAR5             ; [CPU_] |650| 
        MOVL      XAR1,XAR4             ; [CPU_] |650| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 655,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | UNS8 nodeId = 0;        /* The node Id of the server if client otherwis
;     | e unused */                                                            
; 656 | UNS8 CliServNbr;                                                       
; 657 | UNS8 whoami = SDO_UNKNOWN;  /* SDO_SERVER or SDO_CLIENT.*/             
; 658 | UNS32 errorCode; /* while reading or writing in the local object dictio
;     | nary.*/                                                                
; 659 | UNS8 data[8];    /* data for SDO to transmit */                        
; 660 | UNS16 index;                                                           
; 661 | UNS8 subIndex;                                                         
; 662 | UNS32 abortCode;                                                       
; 663 | UNS32 i;                                                               
; 664 | UNS8    j;                                                             
; 665 | UNS32 *pCobId = NULL;                                                  
; 666 | UNS16 offset;                                                          
; 667 | UNS16 lastIndex;                                                       
; 668 | UNS8 SubCommand;        /* Block transfer only */                      
; 669 | UNS8 SeqNo;         /* Sequence number in block transfer */            
; 670 | UNS8 AckSeq;        /* Sequence number of last segment that was receive
;     | d successfully */                                                      
; 671 | UNS8 NbBytesNoData; /* Number of bytes that do not contain data in last
;     |  segment of block transfer */                                          
; 673 | MSG_WAR(0x3A60, "proceedSDO ", 0);                                     
;----------------------------------------------------------------------
        MOV       *-SP[17],#0           ; [CPU_] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 674,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 674 | whoami = SDO_UNKNOWN;                                                  
;----------------------------------------------------------------------
        MOV       *-SP[19],#3           ; [CPU_] |674| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 675,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 675 | cs = 0xFF;      // ÏÈ³õÊ¼Îª Î´³õÊ¼»¯ , added by wuyj 2018.7.10         
;----------------------------------------------------------------------
        MOV       PH,#255               ; [CPU_] |675| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 678,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 678 | offset = d->firstIndex->SDO_SVR;                                       
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |678| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |678| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |678| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 679,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 679 | lastIndex = d->lastIndex->SDO_SVR;                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |679| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |679| 
        MOVZ      AR7,*+XAR4[0]         ; [CPU_] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 680,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 680 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |680| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 681,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 681 | if(offset)  //  ÓÐ SDO ·þÎñ                                            
; 683 | //------- ÕÒ·þÎñ Æ÷ºÅ, ÕÒµ½ ºó whoami Ôò ¸³ SDO_SERVER Öµ ÁË  ---------
;     | --                                                                     
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L53,EQ             ; [CPU_] |681| 
        ; branchcc occurs ; [] |681| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 684,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 684 | while (offset <= lastIndex) // ÕÒ·þÎñ Æ÷ºÅ                             
; 686 |       // ×Öµä ¸öÊý´íÎó                                                 
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        CMP       AL,AR6                ; [CPU_] |684| 
        B         $C$L53,LO             ; [CPU_] |684| 
        ; branchcc occurs ; [] |684| 
        CLRC      SXM                   ; [CPU_] 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 687,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 687 | if (d->objdict[offset].bSubCount <= 1) // ÎÞ Ôò³ö´í ·µ»Ø               
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |687| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |687| 
        MOVL      XAR5,ACC              ; [CPU_] |687| 
        MOV       AL,*+XAR5[2]          ; [CPU_] |687| 
        CMPB      AL,#1                 ; [CPU_] |687| 
        B         $C$L51,HI             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 689,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 689 | MSG_ERR(0x1A61, "Subindex 1  not found at index ", 0x1200 + j);        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |689| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |689| 
        MOV       *-SP[3],#6753         ; [CPU_] |689| 
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("_ssprintf")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |689| 
        ; call occurs [#_ssprintf] ; [] |689| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 690,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |690| 
        B         $C$L224,UNC           ; [CPU_] |690| 
        ; branch occurs ; [] |690| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 693,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 693 | pCobId = (UNS32*) d->objdict[offset].pSubindex[1].pObject;             
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |693| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |693| 
        MOVL      XAR5,ACC              ; [CPU_] |693| 
        MOVB      ACC,#10               ; [CPU_] |693| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |693| 
        MOVL      XAR5,ACC              ; [CPU_] |693| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |693| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 694,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 694 | if ( *pCobId == UNS16_LE(m->cob_id) )// cob_id ÏàÍ¬                    
; 696 |         whoami = SDO_SERVER; // ÉèÎª ·þÎñÆ÷                            
; 697 |         MSG_WAR(0x3A62, "proceedSDO. I am server. index : ", 0x1200 + j
;     | );                                                                     
; 699 |         CliServNbr = j; //  ·þÎñºÅ                                     
; 700 |         break;                                                         
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR2[0]         ; [CPU_] |694| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |694| 
        B         $C$L52,EQ             ; [CPU_] |694| 
        ; branchcc occurs ; [] |694| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 702,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 702 | j++;                                                                   
; 703 | offset++;                                                              
; 706 | //----Èô Î´ÕÒµ½ ·þÎñÆ÷ºÅ, ÔòÕÒ ¿Í»§¶Ë ºÅ -----------                   
;----------------------------------------------------------------------
        ADDB      XAR4,#1               ; [CPU_] |702| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 684,column 11,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |684| 
        MOV       AL,AR7                ; [CPU_] |684| 
        CMP       AL,AR6                ; [CPU_] |684| 
        B         $C$L50,HIS            ; [CPU_] |684| 
        ; branchcc occurs ; [] |684| 
        B         $C$L53,UNC            ; [CPU_] |684| 
        ; branch occurs ; [] |684| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 696,column 4,is_stmt,isa 0
        MOV       *-SP[19],#1           ; [CPU_] |696| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 699,column 4,is_stmt,isa 0
        MOV       *-SP[18],AR4          ; [CPU_] |699| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 707,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 707 | if (whoami == SDO_UNKNOWN) // Î´ÕÒµ½ ·þÎñÆ÷                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[19]           ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |707| 
        B         $C$L57,NEQ            ; [CPU_] |707| 
        ; branchcc occurs ; [] |707| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 710,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 710 | offset = d->firstIndex->SDO_CLT; // È¡ SDO ¿Í»§¶Ë ÐòºÅ                 
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |710| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |710| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |710| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 711,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 711 | lastIndex = d->lastIndex->SDO_CLT;                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |711| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |711| 
        MOVZ      AR7,*+XAR4[1]         ; [CPU_] |711| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 712,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 712 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |712| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 713,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 713 | if(offset)                                                             
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L57,EQ             ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 715,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | while (offset <= lastIndex) // ÕÒ¿Í »§¶Ë                               
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        CMP       AL,AR6                ; [CPU_] |715| 
        B         $C$L57,LO             ; [CPU_] |715| 
        ; branchcc occurs ; [] |715| 
        CLRC      SXM                   ; [CPU_] 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 717,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 717 | if (d->objdict[offset].bSubCount <= 3) { /* Ð¡ÓÚ 3 ±íÊ¾ ²»ÊÇ¿Í»§¶Ë */  
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |717| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |717| 
        MOVL      XAR5,ACC              ; [CPU_] |717| 
        MOV       AL,*+XAR5[2]          ; [CPU_] |717| 
        CMPB      AL,#3                 ; [CPU_] |717| 
        B         $C$L55,HI             ; [CPU_] |717| 
        ; branchcc occurs ; [] |717| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 718,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 718 | MSG_ERR(0x1A63, "Subindex 3  not found at index ", 0x1280 + j);        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |718| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |718| 
        MOV       *-SP[3],#6755         ; [CPU_] |718| 
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("_ssprintf")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |718| 
        ; call occurs [#_ssprintf] ; [] |718| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 719,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 719 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |719| 
        B         $C$L224,UNC           ; [CPU_] |719| 
        ; branch occurs ; [] |719| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 722,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 722 | pCobId = (UNS32*) d->objdict[offset].pSubindex[2].pObject;             
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |722| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |722| 
        MOVL      XAR5,ACC              ; [CPU_] |722| 
        MOVB      ACC,#16               ; [CPU_] |722| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |722| 
        MOVL      XAR5,ACC              ; [CPU_] |722| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |722| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 723,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 723 | if (*pCobId == UNS16_LE(m->cob_id) )  // µØÖ·ÏàµÈ                      
; 725 |         whoami = SDO_CLIENT; // ÉèÎª¿Í»§¶Ë                             
; 726 |         MSG_WAR(0x3A64, "proceedSDO. I am client index : ", 0x1280 + j)
;     | ;                                                                      
; 728 |         CliServNbr = j;                                                
; 730 |         nodeId = *((UNS8*) d->objdict[offset].pSubindex[3].pObject); //
;     |  ¶Á node_ID                                                            
; 731 |         break;                                                         
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR2[0]         ; [CPU_] |723| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |723| 
        B         $C$L56,EQ             ; [CPU_] |723| 
        ; branchcc occurs ; [] |723| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 733,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 733 | j++;                                                                   
; 734 | offset++;                                                              
;----------------------------------------------------------------------
        ADDB      XAR4,#1               ; [CPU_] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 715,column 11,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |715| 
        MOV       AL,AR7                ; [CPU_] |715| 
        CMP       AL,AR6                ; [CPU_] |715| 
        B         $C$L54,HIS            ; [CPU_] |715| 
        ; branchcc occurs ; [] |715| 
        B         $C$L57,UNC            ; [CPU_] |715| 
        ; branch occurs ; [] |715| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 725,column 5,is_stmt,isa 0
        MOV       *-SP[19],#2           ; [CPU_] |725| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 728,column 5,is_stmt,isa 0
        MOV       *-SP[18],AR4          ; [CPU_] |728| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 730,column 5,is_stmt,isa 0
        MOV       ACC,AR6 << 2          ; [CPU_] |730| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |730| 
        MOVL      XAR4,ACC              ; [CPU_] |730| 
        MOVB      ACC,#22               ; [CPU_] |730| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |730| 
        MOVL      XAR4,ACC              ; [CPU_] |730| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |730| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |730| 
        MOV       *-SP[17],AL           ; [CPU_] |730| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 738,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 738 | if (whoami == SDO_UNKNOWN)// ÎÞ SDO Ôò·µ»Ø                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[19]           ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |738| 
        B         $C$L58,NEQ            ; [CPU_] |738| 
        ; branchcc occurs ; [] |738| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 739,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | return 0xFF;/* This SDO was not for us ! */                            
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |739| 
        B         $C$L224,UNC           ; [CPU_] |739| 
        ; branch occurs ; [] |739| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 742,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 742 | if ( (*m).len != 8)  /* Ëù¶ÁÊý¾Ý ³¤¶È < 8 Ôò³ö´í */                    
;----------------------------------------------------------------------
        MOV       AL,*+XAR2[2]          ; [CPU_] |742| 
        CMPB      AL,#8                 ; [CPU_] |742| 
        B         $C$L59,EQ             ; [CPU_] |742| 
        ; branchcc occurs ; [] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 744,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 744 | MSG_ERR(0x1A67, "Error size SDO", 0);                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |744| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |744| 
        MOV       *-SP[3],#6759         ; [CPU_] |744| 
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_name("_ssprintf")
	.dwattr $C$DW$265, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |744| 
        ; call occurs [#_ssprintf] ; [] |744| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 745,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 745 | failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_GENERAL_ERROR);          
;----------------------------------------------------------------------
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |745| 
        MOVL      XAR4,XAR1             ; [CPU_] |745| 
        MOV       *-SP[2],#0            ; [CPU_] |745| 
        MOV       *-SP[3],#0            ; [CPU_] |745| 
        MOV       ACC,#4096 << 15       ; [CPU_] |745| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |745| 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_failedSDO")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |745| 
        ; call occurs [#_failedSDO] ; [] |745| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 746,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 746 | return 0xFF;                                                           
; 749 | if (whoami == SDO_CLIENT) { /* ¿Í»§ ·þÎñ ¶ËÏÔÊ¾ */                     
; 750 | MSG_WAR(0x3A68, "I am CLIENT number ", CliServNbr);                    
; 752 | else {                                                                 
; 753 | MSG_WAR(0x3A69, "I am SERVER number ", CliServNbr);                    
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |746| 
        B         $C$L224,UNC           ; [CPU_] |746| 
        ; branch occurs ; [] |746| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 757,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 757 | err = getSDOlineOnUse( d, CliServNbr, whoami, &line ); // È¡ SDO ÐÐ Öµ(
;     | index), ÓÐÔò·µ»Ø0, ·ñÔò·µ»Ø FF , ¼ì²â SDO ÊÇ·ñÒÑ³õÊ¼»¯                 
; 761 | // ´«Êä¿é µÄÌØÊâ Çé¿ö : Î´Ö¸¶¨ ·Ö¶ÎÊý¾Ý cs µÄ Ö¡                       
; 762 | if (!err)// Î´ ÕÒµ½ line  , ¿é ´«Êä Ê± , ÎÞ sc, Ö»ÓÐ seqno             
; 764 |         if ((whoami == SDO_SERVER) && (d->transfers[line].state == SDO_
;     | BLOCK_DOWNLOAD_IN_PROGRESS) ||                                         
; 765 |                 (whoami == SDO_CLIENT) && (d->transfers[line].state ==
;     | SDO_BLOCK_UPLOAD_IN_PROGRESS))                                         
; 767 |                 // ÎÒÊÇ·þÎñÆ÷ ÏÂÔØ, »ò ÎÒÊÇ ¿Í»§¶Ë ÉÏ´« . ( ´«Ïò ÎÒ)
;     |                                                                        
; 768 |                 if(m->data[0] == 0x80)  /* If first byte is 0x80 it is
;     | an abort frame (seqno = 0 not allowed) */                              
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |757| 
        MOV       AL,*-SP[18]           ; [CPU_] 
        MOV       AH,*-SP[19]           ; [CPU_] |757| 
        MOVL      XAR4,XAR1             ; [CPU_] |757| 
        SUBB      XAR5,#5               ; [CPU_U] |757| 
        MOVZ      AR5,AR5               ; [CPU_] |757| 
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_name("_getSDOlineOnUse")
	.dwattr $C$DW$267, DW_AT_TI_call

        LCR       #_getSDOlineOnUse     ; [CPU_] |757| 
        ; call occurs [#_getSDOlineOnUse] ; [] |757| 
        MOVZ      AR6,AL                ; [CPU_] |757| 
        CMPB      AL,#0                 ; [CPU_] |757| 
        B         $C$L63,NEQ            ; [CPU_] |757| 
        ; branchcc occurs ; [] |757| 
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |757| 
        B         $C$L60,NEQ            ; [CPU_] |757| 
        ; branchcc occurs ; [] |757| 
        MOV       T,#546                ; [CPU_] |757| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |757| 
        ADDL      ACC,XAR1              ; [CPU_] |757| 
        MOVL      XAR4,ACC              ; [CPU_] |757| 
        MOVB      XAR0,#24              ; [CPU_] |757| 
        MOV       AH,*+XAR4[AR0]        ; [CPU_] |757| 
        CMPB      AH,#4                 ; [CPU_] |757| 
        B         $C$L61,EQ             ; [CPU_] |757| 
        ; branchcc occurs ; [] |757| 
$C$L60:    
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#2                 ; [CPU_] |757| 
        B         $C$L63,NEQ            ; [CPU_] |757| 
        ; branchcc occurs ; [] |757| 
        MOV       T,#546                ; [CPU_] |757| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |757| 
        ADDL      ACC,XAR1              ; [CPU_] |757| 
        MOVL      XAR4,ACC              ; [CPU_] |757| 
        MOVB      XAR0,#24              ; [CPU_] |757| 
        MOV       AH,*+XAR4[AR0]        ; [CPU_] |757| 
        CMPB      AH,#5                 ; [CPU_] |757| 
        B         $C$L63,NEQ            ; [CPU_] |757| 
        ; branchcc occurs ; [] |757| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 769,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 769 | cs = 4; // ÊÇ È¡Ïû Ö¡                                                  
; 770 | else                                                                   
; 771 | cs = 6; // ÊÇ ÖÐ¼ä ¿é ÄÚÈÝÖ¡ , ÓÉ data[0]µÄ bit7 È·ÈÏ ÊÇ·ñÓÐÏÂÒ»¿é     
;----------------------------------------------------------------------
        MOV       AH,*+XAR2[3]          ; [CPU_] |769| 
        CMPB      AH,#128               ; [CPU_] |769| 
        B         $C$L62,NEQ            ; [CPU_] |769| 
        ; branchcc occurs ; [] |769| 
        MOV       PH,#4                 ; [CPU_] |769| 
        B         $C$L63,UNC            ; [CPU_] |769| 
        ; branch occurs ; [] |769| 
$C$L62:    
        MOV       PH,#6                 ; [CPU_] |769| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 775,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 775 | if (cs == 0xFF) // Î´¼¤»î, ÊÇµÚÒ»´Î SDO Í¨ÐÅ , data[0]<<5 ºó Ö» ¿ÉÄÜÎª
;     | 1,2 ÎÞÆäËüÖµ                                                           
;----------------------------------------------------------------------
        MOV       AH,PH                 ; [CPU_] 
        CMPB      AH,#255               ; [CPU_] |775| 
        B         $C$L64,NEQ            ; [CPU_] |775| 
        ; branchcc occurs ; [] |775| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 776,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 776 | cs = getSDOcs(m->data[0]); //È¡ cs Öµ (data[0] ÓÒÒÆ 5 Î»,¿ìËÙ: 2F,28,27
;     | ,23-->1; 40,4F,4B,47,43-->2; 60-->4;                                   
;----------------------------------------------------------------------
        MOV       AH,*+XAR2[3]          ; [CPU_] |776| 
        LSR       AH,5                  ; [CPU_] |776| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 781,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 781 | switch (cs) {                                                          
; 783 |         case 0: // Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6
;     | ,5;                                                                    
; 785 |                 if (whoami == SDO_SERVER) { // ÊÕµ½ ÏÂÔØ Êý¾Ý ¶Î       
; 787 |                         if (!err) // ÎÒÊÇ·þÎñÆ÷, state != SDO_DOWNLOAD_
;     | IN_PROGRESS Ôò err=1, ·ñÔò err =0;                                     
; 788 |                                 err = d->transfers[line].state != SDO_D
;     | OWNLOAD_IN_PROGRESS; // Î´³õÊ¼Îª ÏÂÔØ Ôò³ö´í                           
; 789 |                         if (err) { // ÈôÎ´³õÊ¼»¯ »ò !SDO_DOWNLOAD_IN_PR
;     | OGRESS ÔòÏÔÊ¾ ³ö´í, ²¢ ·µ»Ø                                            
; 790 |                                 MSG_ERR(0x1A70, "SDO error : Received d
;     | ownload segment for unstarted trans. index 0x1200 + ",                 
; 791 |                                                 CliServNbr);           
; 792 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 793 |                                 return 0xFF;                           
; 796 |                         RestartSDO_TIMER(line)                         
; 797 |                                 MSG_WAR(0x3A71, "Received SDO download
;     | segment defined at index 0x1200 + ", CliServNbr);                      
; 798 |                         index = d->transfers[line].index;              
; 799 |                         subIndex = d->transfers[line].subIndex;        
; 801 |                         if (d->transfers[line].toggle != getSDOt(m->dat
;     | a[0])) {                                                               
; 802 |                                 MSG_ERR(0x1A72, "SDO error : Toggle err
;     | or : ", getSDOt(m->data[0]));                                          
; 803 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_TOGGLE_NOT_ALTERNED);                                
; 804 |                                 return 0xFF;                           
; 807 |                         nbBytes = 7 - getSDOn3(m->data[0]); // È¡×Ö½ÚÊý
;     | , data[0]--bit[3,2] ¿Õ×Ö½ÚÊý,(e=1,s=1¼´ bit1,0=11Ê±²ÅÓÐÐ§)             
; 809 |                         err = SDOtoLine(d, line, nbBytes, (*m).data + 1
;     | ); // ±£´æ,  ×î¶à 7 ¸ö, SDO ±£´æÊý¾Ý µ½ line ÖÐ                        
; 810 |                         if (err) {                                     
; 811 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_GENERAL_ERROR);                                      
; 812 |                                 return 0xFF;                           
; 815 |                         data[0] = (1 << 5) | (d->transfers[line].toggle
;     |  << 4);                                                                
; 816 |                         for (i = 1 ; i < 8 ; i++)                      
; 817 |                                 data[i] = 0;                           
; 818 |                         MSG_WAR(0x3A73, "SDO. Send response to download
;     |  request defined at index 0x1200 + ", CliServNbr);                     
; 819 |                         sendSDO(d, whoami, CliServNbr, data);  // Ó¦´ð
;     | ÒÔ CLT                                                                 
; 821 |                         d->transfers[line].toggle = ! d->transfers[line
;     | ].toggle & 1;                                                          
; 823 |                         if (getSDOc(m->data[0])) { // ÈôÊÇ×îºóÒ»Ö¡ , Ôò
;     | ¸´Î» ×´Ì¬                                                              
; 826 |                                 errorCode = SDOlineToObjdict(d, line);
;     | //  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ                              
; 827 |                                 if (errorCode) {                       
; 828 |                                         MSG_ERR(0x1A54, "SDO error : Un
;     | able to copy the data in the object dictionary", 0);                   
; 829 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, errorCode);                                         
; 830 |                                         return 0xFF;                   
; 833 |                                 resetSDOline(d, line);                 
; 834 |                                 MSG_WAR(0x3A74, "SDO. End of download d
;     | efined at index 0x1200 + ", CliServNbr);                               
; 837 |                 else { /* if CLIENT ,  ÉÏ´« µÄ ÖÐ Óë Î², ±£´æÊý¾Ýºó ¼ÌÐ
;     | øÉêÇë ÉÏ´« */                                                          
; 840 |                         if (!err)                                      
; 841 |                                 err = d->transfers[line].state != SDO_U
;     | PLOAD_IN_PROGRESS;                                                     
; 842 |                         if (err) {                                     
; 843 |                                 MSG_ERR(0x1A75, "SDO error : Received s
;     | egment response for unknown trans. from nodeId", nodeId);              
; 844 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 845 |                                 return 0xFF;                           
; 848 |                         RestartSDO_TIMER(line)                         
; 849 |                                 index = d->transfers[line].index;      
; 850 |                         subIndex = d->transfers[line].subIndex;        
; 852 |                         if (d->transfers[line].toggle != getSDOt(m->dat
;     | a[0])) {                                                               
; 853 |                                 MSG_ERR(0x1A76, "SDO error : Received s
;     | egment response Toggle error. from nodeId", nodeId);                   
; 854 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_TOGGLE_NOT_ALTERNED);                                
; 855 |                                 return 0xFF;                           
; 858 |                         nbBytes = 7 - getSDOn3(m->data[0]);            
; 860 |                         err = SDOtoLine(d, line, nbBytes, (*m).data + 1
;     | ); // ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ                              
; 861 |                         if (err) {                                     
; 862 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_GENERAL_ERROR);                                      
; 863 |                                 return 0xFF;                           
; 866 |                         d->transfers[line].toggle = ! d->transfers[line
;     | ].toggle & 1;                                                          
; 868 |                         if ( getSDOc(m->data[0])) {  // ¼ì²âÉÏ´ÎÊý¾Ý ÊÇ
;     | ·ñ Îª Î²                                                               
; 871 |                                 StopSDO_TIMER(line)                    
; 872 |                                         d->transfers[line].state = SDO_
;     | FINISHED;                                                              
; 873 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId); // SDO ½áÊøÊ± »Øµ÷                  
; 875 |                                 MSG_WAR(0x3A77, "SDO. End of upload fro
;     | m node : ", nodeId);                                                   
; 877 |                         else { /* more segments to receive, ·ÇÎ² Êý¾Ý ,
;     |  Ôò¼ÌÐø ÉêÇë */                                                        
; 879 |                                 data[0] = (3 << 5) | (d->transfers[line
;     | ].toggle << 4);                                                        
; 880 |                                 for (i = 1 ; i < 8 ; i++)              
; 881 |                                         data[i] = 0;                   
; 882 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 883 |                                 MSG_WAR(0x3A78, "SDO send upload segmen
;     | t request to nodeId", nodeId);                                         
; 886 |                 break;                                                 
; 888 |         case 1: // ÏÂÔØ Óë¿ìËÙ ÏÂÔØ. Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1;
;     |  3,0; Î²:0,1;3,0;6,5;  SDO ÆðÊ¼ Ö»ÓÐ server download »ò ¿ìËÙ;   sever:1
;     | ,2; client:4,2; Client download, ÏÂÔØ                                  
; 891 |                 if (whoami == SDO_SERVER) { /* sever ½ÓÊÕ µÚÒ»Ö¡ */    
; 892 |                         index = getSDOindex(m->data[1],m->data[2]);    
; 893 |                         subIndex = getSDOsubIndex(m->data[3]);         
; 894 |                         MSG_WAR(0x3A79, "Received SDO Initiate Download
;     |  (to store data) defined at index 0x1200 + ",                          
; 895 |                                         CliServNbr);                   
; 896 |                         MSG_WAR(0x3A80, "Writing at index : ", index); 
; 897 |                         MSG_WAR(0x3A80, "Writing at subIndex : ", subIn
;     | dex);                                                                  
; 900 |                         if (! err) { /* Èô ÕÒµ½ line, Ôò³ö´í */        
; 901 |                                 MSG_ERR(0x1A81, "SDO error : Transmissi
;     | on yet started.", 0);                                                  
; 902 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_LOCAL_CTRL_ERROR);                                   
; 903 |                                 return 0xFF;                           
; 907 |                         err = getSDOfreeLine( d, whoami, &line ); // È¡
;     |  ÐÂ SDO ÐÐ,  ²¢Éè whoami  . PC Ê±¿ÉÓÃ ¶àÐÐ SDO                         
; 908 |                         if (err) { /* Î´È¡µ½ ¿Õ µÄ SDO ÐÐ */           
; 909 |                                 MSG_ERR(0x1A82, "SDO error : No line fr
;     | ee, too many SDO in progress. Aborted.", 0);                           
; 910 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_LOCAL_CTRL_ERROR);                                   
; 911 |                                 return 0xFF;                           
; 913 |                         initSDOline(d, line, CliServNbr, index, subInde
;     | x, SDO_DOWNLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Îª ÏÂÔØ ×´Ì¬         
; 914 |                         // ¿ìËÙ ÏÂÔØ Ôò ±£´æ µ½ line, ÔÙµ½ ×Öµä, È»ºó ¸
;     | ´Î» ×´Ì¬ , ²¢Ó¦´ð 3, e=1                                               
; 915 |                         if (getSDOe(m->data[0])) { /* e ±í¿ìËÙ, If SDO
;     | expedited  ×óÒÆ << 1 &1 , Ö»ÄÜÊÇ ÆÕÍ¨ÏÂÔØ, ·Ç¿ìËÙ */                   
; 917 |                                 nbBytes = 4 - getSDOn2(m->data[0]); //
;     | È¡ ×Ö½Ú ¸öÊý                                                           
; 919 |                                 d->transfers[line].count = nbBytes;    
; 920 |                                 err = SDOtoLine(d, line, nbBytes, (*m).
;     | data + 4); // ×î¶à 4 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ                      
; 921 |                                 if (err) {                             
; 922 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 923 |                                         return 0xFF;                   
; 927 |                                 MSG_WAR(0x3A83, "SDO Initiate Download
;     | is an expedited transfer. Finished. ", 0);                             
; 929 |                                 errorCode = SDOlineToObjdict(d, line);
;     | // ÏÂÔØµ½ ×Öµä ,//  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ              
; 930 |                                 if (errorCode) {                       
; 931 |                                         MSG_ERR(0x1A84, "SDO error : Un
;     | able to copy the data in the object dictionary", 0);                   
; 932 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, errorCode);                                         
; 933 |                                         return 0xFF;                   
; 936 |                                 resetSDOline(d, line); // ¿Õ³ö line ÐÐ 
; 938 |                         else {/* ÆÕÍ¨ ÏÂÔØÊ×, Ôò ±£´æ ×î´ó ×Ö½Ú Öµ ,È»º
;     | ó Ó¦´ð 3,  So, if it is not an expedited transfer */                   
; 939 |                                 if (getSDOs(m->data[0])) { // ÓÐ size Ë
;     | µÃ÷ , ÔòºÏ³É 32bits µ½ nbBytes ÖÐ                                      
; 940 |                                         nbBytes = (m->data[4]) + ((UNS3
;     | 2)(m->data[5])<<8) + ((UNS32)(m->data[6])<<16) + ((UNS32)(m->data[7])<<
;     | 24);                                                                   
; 941 |                                         err = setSDOlineRestBytes(d, li
;     | ne, nbBytes); // ±£´æ´óÐ¡ sever                                        
; 942 |                                         if (err) {                     
; 943 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 944 |                                                 return 0xFF;           
; 949 |                         data[0] = 3 << 5; //                           
; 950 |                         data[1] = index & 0xFF;        /* LSB */       
; 951 |                         data[2] = (index >> 8) & 0xFF; /* MSB */       
; 952 |                         data[3] = subIndex;                            
; 953 |                         for (i = 4 ; i < 8 ; i++)                      
; 954 |                                 data[i] = 0;                           
; 955 |                         sendSDO(d, whoami, CliServNbr, data); // ·¢ËÍ S
;     | DO Ó¦´ð, ²Ù×÷ »ò Ô¤²Ù×÷ Ì¬ »á ²»·¢ËÍ                                   
; 957 |                 else {                                                 
; 960 |                         if (!err) // ÖØÐÂ¸ù¾Ý state ÅÐ¶Ï err           
; 961 |                                 err = d->transfers[line].state != SDO_D
;     | OWNLOAD_IN_PROGRESS;                                                   
; 962 |                         if (err) {                                     
; 963 |                                 MSG_ERR(0x1A85, "SDO error : Received s
;     | egment response for unknown trans. from nodeId", nodeId);              
; 964 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 965 |                                 return 0xFF;                           
; 968 |                         RestartSDO_TIMER(line)                         
; 969 |                                 index = d->transfers[line].index;      
; 970 |                         subIndex = d->transfers[line].subIndex;        
; 972 |                         if (d->transfers[line].toggle != getSDOt(m->dat
;     | a[0])) {                                                               
; 973 |                                 MSG_ERR(0x1A86, "SDO error : Received s
;     | egment response Toggle error. from nodeId", nodeId);                   
; 974 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_TOGGLE_NOT_ALTERNED);                                
; 975 |                                 return 0xFF;                           
; 977 |                         // ÒÔÉÏ Ó¦´ðÕýÈ·, Client ÐèÈ·¶¨ ÏÂÒ»²½ ·¢ËÍ ÄÚÈ
;     | Ý                                                                      
; 979 |                         getSDOlineRestBytes(d, line, &nbBytes); // È¡Ðè
;     | ·¢ËÍ µÄ bytes Öµ                                                       
; 980 |                         if (nbBytes == 0) { // ÈôÒÑ ·¢ËÍ Íê³É Ôò ÍË³ö  
; 981 |                                 MSG_WAR(0x3A87, "SDO End download. segm
;     | ent response received. OK. from nodeId", nodeId);                      
; 982 |                                 //StopSDO_TIMER ²»ÄÜ¼Ó ·ÖºÅ            
; 983 |                                 StopSDO_TIMER(line)                    
; 984 |                                         d->transfers[line].state = SDO_
;     | FINISHED; // ÉèÍê³É ±êÖ¾                                               
; 985 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId); // SDO ½áÊøÊ± »Øµ÷                  
; 986 |                                 return 0x00;                           
; 989 |                         if (nbBytes > 7) { // ¶àÓÚ Ò»Ö¡                
; 992 |                                 d->transfers[line].toggle = ! d->transf
;     | ers[line].toggle & 1;                                                  
; 993 |                                 data[0] = (d->transfers[line].toggle <<
;     |  4);                                                                   
; 994 |                                 err = lineToSDO(d, line, 7, data + 1);
;     | //  ´Ó line È¡Êý¾Ý µ½ data[2~7] ÖÐ                                     
; 995 |                                 if (err) {                             
; 996 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 997 |                                         return 0xFF;                   
; 1000 |                         else { // ½ö½ö Ò» Ö¡                           
; 1003 |                                 d->transfers[line].toggle = ! d->transf
;     | ers[line].toggle & 1;                                                  
; 1004 |                                 data[0] = (UNS8)((d->transfers[line].to
;     | ggle << 4) | ((7 - nbBytes) << 1) | 1);                                
; 1005 |                                 err = lineToSDO(d, line, nbBytes, data
;     | + 1); //  ´Ó line È¡Êý¾Ý µ½ data[2~7] ÖÐ                               
; 1006 |                                 if (err) {                             
; 1007 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1008 |                                         return 0xFF;                   
; 1010 |                                 for (i = nbBytes + 1 ; i < 8 ; i++)    
; 1011 |                                         data[i] = 0;                   
; 1013 |                         MSG_WAR(0x3A88, "SDO sending download segment t
;     | o nodeId", nodeId);                                                    
; 1014 |                         sendSDO(d, whoami, CliServNbr, data);  // ½« da
;     | ta[0~7] ·¢ ³ö                                                          
; 1016 |                 break;                                                 
; 1018 |         case 2:     //Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,
;     | 0;6,5;                                                                 
; 1021 |                 if (whoami == SDO_SERVER) { // client ·¢À´µÄ Ê× Ö»ÓÐ in
;     | dex,subindex, Í¨¹ý ¿ìËÙ·½Ê½  »ò ÆÕÍ¨ÉÏ                                 
; 1022 |                         index = getSDOindex(m->data[1],m->data[2]);    
; 1023 |                         subIndex = getSDOsubIndex(m->data[3]);         
; 1024 |                         MSG_WAR(0x3A89, "Received SDO Initiate upload (
;     | to send data) defined at index 0x1200 + ",                             
; 1025 |                                         CliServNbr);                   
; 1026 |                         MSG_WAR(0x3A90, "Reading at index : ", index); 
; 1027 |                         MSG_WAR(0x3A91, "Reading at subIndex : ", subIn
;     | dex);                                                                  
; 1029 |                         if (! err) { // ÒÑ³õÊ¼»¯ Ôò³ö´í ·µ»Ø           
; 1030 |                                 MSG_ERR(0x1A92, "SDO error : Transmissi
;     | on yet started at line : ", line);                                     
; 1031 |                                 MSG_WAR(0x3A93, "Server Nbr = ", CliSer
;     | vNbr);                                                                 
; 1032 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_LOCAL_CTRL_ERROR);                                   
; 1033 |                                 return 0xFF;                           
; 1037 |                         err = getSDOfreeLine( d, whoami, &line );// È¡
;     | ÐÂ SDO ÐÐ, ²¢Éè whoami                                                 
; 1038 |                         if (err) {                                     
; 1039 |                                 MSG_ERR(0x1A71, "SDO error : No line fr
;     | ee, too many SDO in progress. Aborted.", 0);                           
; 1040 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_LOCAL_CTRL_ERROR);                                   
; 1041 |                                 return 0xFF;                           
; 1043 |                         initSDOline(d, line, CliServNbr, index, subInde
;     | x, SDO_UPLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Îª ÉÏ´« ×´Ì¬           
; 1045 |                         errorCode = objdictToSDOline(d, line); // ´Ó ×Ö
;     | µä È¡Êý  Ð´Èë transfer[line] ÖÐ , Îª ´« ËÍ ×¼±¸                        
; 1047 |                         if (errorCode) { // Ð´Èë line ²»³É¹¦           
; 1048 |                                 MSG_ERR(0x1A94, "SDO error : Unable to
;     | copy the data from object dictionary. Err code : ",                    
; 1049 |                                                 errorCode);            
; 1050 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, errorCode);                                                 
; 1051 |                                 return 0xFF;                           
; 1054 |                         //  È¡ÐèÒª ÉÏ ´« µÄ×Ö½ÚÊý , sever Ó¦´ð         
; 1055 |                         getSDOlineRestBytes(d, line, &nbBytes); /* Nb b
;     | ytes to transfer ? */                                                  
; 1056 |                         if (nbBytes > 4) { // >4 ×Ö½Ú, Ðè ·Ö ¶Î ´«ËÍ ,
;     | ÏÈ´«ËÍ ×Ö½ÚÊý                                                          
; 1059 |                                 data[0] = (2 << 5) | 1; // »ò 1 ±íÊ¾  ´
;     | «×Ö½Ú Êý                                                               
; 1060 |                                 data[1] = index & 0xFF;        /* LSB *
;     | /                                                                      
; 1061 |                                 data[2] = (index >> 8) & 0xFF; /* MSB *
;     | /                                                                      
; 1062 |                                 data[3] = subIndex;                    
; 1063 |                                 data[4] = (UNS8) nbBytes;              
; 1064 |                                 data[5] = (UNS8) (nbBytes >> 8);       
; 1065 |                                 data[6] = (UNS8) (nbBytes >> 16);      
; 1066 |                                 data[7] = (UNS8) (nbBytes >> 24);      
; 1067 |                                 MSG_WAR(0x3A95, "SDO. Sending normal up
;     | load initiate response defined at index 0x1200 + ", nodeId);           
; 1068 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1070 |                         else { // ²ÉÓÃ ¿ìËÙ ´«ËÍ                       
; 1072 |                                 data[0] = (UNS8)((2 << 5) | ((4 - nbByt
;     | es) << 2) | 3);                                                        
; 1073 |                                 data[1] = index & 0xFF;        /* LSB *
;     | /                                                                      
; 1074 |                                 data[2] = (index >> 8) & 0xFF; /* MSB *
;     | /                                                                      
; 1075 |                                 data[3] = subIndex;                    
; 1076 |                                 err = lineToSDO(d, line, nbBytes, data
;     | + 4); // È¡ line ÄÚÈÝ                                                  
; 1077 |                                 if (err) {                             
; 1078 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1079 |                                         return 0xFF;                   
; 1081 |                                 for (i = 4 + nbBytes ; i < 8 ; i++)    
; 1082 |                                         data[i] = 0;                   
; 1083 |                                 MSG_WAR(0x3A96, "SDO. Sending expedited
;     |  upload initiate response defined at index 0x1200 + ",                 
; 1084 |                                                 CliServNbr);           
; 1085 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1087 |                                 resetSDOline(d, line);                 
; 1090 |                 else {                                                 
; 1094 |                         if (!err)                                      
; 1095 |                                 err = d->transfers[line].state != SDO_U
;     | PLOAD_IN_PROGRESS; // Î´³õÊ¼»¯ Ôò³ö´í( client ÇëÇóÇ° Ðè ³õÊ¼, ·ñÔò³ö´í)
;     |                                                                        
; 1096 |                         if (err) {                                     
; 1097 |                                 MSG_ERR(0x1A97, "SDO error : Received r
;     | esponse for unknown upload request from nodeId", nodeId);              
; 1098 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 1099 |                                 return 0xFF;                           
; 1102 |                         RestartSDO_TIMER(line)                         
; 1103 |                                 index = d->transfers[line].index;      
; 1104 |                         subIndex = d->transfers[line].subIndex;        
; 1106 |                         if (getSDOe(m->data[0])) { /* e Ôò ±£´æ ÄÚÈÝ, I
;     | f SDO expedited ¿ìËÙ Ðè±£´æ <=4 Êý¾Ý  */                               
; 1108 |                                 nbBytes = 4 - getSDOn2(m->data[0]);    
; 1110 |                                 err = SDOtoLine(d, line, nbBytes, (*m).
;     | data + 4);// ×î¶à 4 ¸ö,  SDO ±£´æÊý¾Ý ½ line ÖÐ                        
; 1111 |                                 if (err) {                             
; 1112 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1113 |                                         return 0xFF;                   
; 1116 |                                 MSG_WAR(0x3A98, "SDO expedited upload f
;     | inished. Response received from node : ", nodeId);                     
; 1117 |                                 StopSDO_TIMER(line)                    
; 1118 |                                         d->transfers[line].count = nbBy
;     | tes;                                                                   
; 1119 |                                 d->transfers[line].state = SDO_FINISHED
;     | ; // Éè´«ËÍ Íê³É ²¢·µ»Ø                                                
; 1120 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷                   
; 1121 |                                 return 0;                              
; 1123 |                         else { /* ·Ç e Ôò ÒÔ 3  ÇëÇó ¼ÌÐø ÉÏ´« ; So, if
;     |  it is not an expedited transfer */                                    
; 1125 |                                 if (getSDOs(m->data[0])) { // ÓÐ size Ë
;     | µÃ÷ ÊÇ³¤¶È , ÔòºÏ³É 32bits µ½ nbBytes ÖÐ                               
; 1126 |                                         nbBytes = m->data[4] + ((UNS32)
;     | (m->data[5])<<8) + ((UNS32)(m->data[6])<<16) + ((UNS32)(m->data[7])<<24
;     | );                                                                     
; 1127 |                                         err = setSDOlineRestBytes(d, li
;     | ne, nbBytes); // ±£´æ´óÐ¡ client                                       
; 1128 |                                         if (err) {                     
; 1129 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 1130 |                                                 return 0xFF;           
; 1134 |                                 data[0] = 3 << 5;                      
; 1135 |                                 for (i = 1 ; i < 8 ; i++)              
; 1136 |                                         data[i] = 0;                   
; 1137 |                                 MSG_WAR(0x3A99, "SDO. Sending upload se
;     | gment request to node : ", nodeId);                                    
; 1138 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1141 |                 break;                                                 
; 1143 |         case 3: // Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6
;     | ,5;                                                                    
; 1145 |                 if (whoami == SDO_SERVER) { // È¡ ÏÂÒ»Ö¡ ÄÚÈÝ, ÅÐ¶Ï ³¤¶
;     | È <7 Ôò ÉÏ´« Î²(cs = 0; c = 1), ·ñÔò ÉÏ´« ·Ö¶Î ÖÐ(cs = 0; c = 0)       
; 1148 |                         if (!err)                                      
; 1149 |                                 err = d->transfers[line].state != SDO_U
;     | PLOAD_IN_PROGRESS; // Î´³õÊ¼»¯Ôò³ö´í                                   
; 1150 |                         if (err) {                                     
; 1151 |                                 MSG_ERR(0x1AA0, "SDO error : Received u
;     | pload segment for unstarted trans. index 0x1200 + ",                   
; 1152 |                                                 CliServNbr);           
; 1153 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 1154 |                                 return 0xFF;                           
; 1157 |                         RestartSDO_TIMER(line)                         
; 1158 |                                 MSG_WAR(0x3AA1, "Received SDO upload se
;     | gment defined at index 0x1200 + ", CliServNbr);                        
; 1159 |                         index = d->transfers[line].index;              
; 1160 |                         subIndex = d->transfers[line].subIndex;        
; 1162 |                         if (d->transfers[line].toggle != getSDOt(m->dat
;     | a[0])) {                                                               
; 1163 |                                 MSG_ERR(0x1AA2, "SDO error : Toggle err
;     | or : ", getSDOt(m->data[0]));                                          
; 1164 |                                 failedSDO(d, CliServNbr, whoami, index,
;     |  subIndex, SDOABT_TOGGLE_NOT_ALTERNED);                                
; 1165 |                                 return 0xFF;                           
; 1168 |                         getSDOlineRestBytes(d, line, &nbBytes); // ÉÏ´«
;     |  , È¡×Ö½ÚÊý                                                            
; 1169 |                         if (nbBytes > 7) { // >7 ÖÐ¶ÎÉÏ ´«             
; 1172 |                                 data[0] = (d->transfers[line].toggle <<
;     |  4);                                                                   
; 1173 |                                 err = lineToSDO(d, line, 7, data + 1); 
; 1174 |                                 if (err) {                             
; 1175 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1176 |                                         return 0xFF;                   
; 1179 |                                 d->transfers[line].toggle = ! d->transf
;     | ers[line].toggle & 1;                                                  
; 1180 |                                 MSG_WAR(0x3AA3, "SDO. Sending upload se
;     | gment defined at index 0x1200 + ", CliServNbr);                        
; 1181 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1183 |                         else {                                         
; 1186 |                                 data[0] = (UNS8)((d->transfers[line].to
;     | ggle << 4) | ((7 - nbBytes) << 1) | 1);                                
; 1187 |                                 err = lineToSDO(d, line, nbBytes, data
;     | + 1);                                                                  
; 1188 |                                 if (err) {                             
; 1189 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1190 |                                         return 0xFF;                   
; 1192 |                                 for (i = nbBytes + 1 ; i < 8 ; i++)    
; 1193 |                                         data[i] = 0;                   
; 1194 |                                 MSG_WAR(0x3AA4, "SDO. Sending last uplo
;     | ad segment defined at index 0x1200 + ", CliServNbr);                   
; 1195 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1197 |                                 resetSDOline(d, line); // ¿Õ³ö line    
; 1200 |                 else {                                                 
; 1204 |                         if (!err) // ÈôÕýÈ· Ôò¼ÌÐø ÏÂÒ»Ö¡ ÏÂÔØ, len<7 Î
;     | ²ÏÂÔØ, ·ñÔò ÖÐ¶Î ÏÂÔØ                                                  
; 1205 |                                 err = d->transfers[line].state != SDO_D
;     | OWNLOAD_IN_PROGRESS; // Î´³õÊ¼»¯ Ôò³ö´í                                
; 1206 |                         if (err) {                                     
; 1207 |                                 MSG_ERR(0x1AA5, "SDO error : Received r
;     | esponse for unknown download request from nodeId", nodeId);            
; 1208 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 1209 |                                 return 0xFF;                           
; 1212 |                         RestartSDO_TIMER(line)                         
; 1213 |                                 index = d->transfers[line].index;      
; 1214 |                         subIndex = d->transfers[line].subIndex;        
; 1216 |                         getSDOlineRestBytes(d, line, &nbBytes); // È¡·¢
;     | ËÍ×Ö½ÚÊý                                                               
; 1217 |                         if (nbBytes == 0) {                            
; 1218 |                                 MSG_WAR(0x3AA6, "SDO End download exped
;     | ited. Response received. from nodeId", nodeId);                        
; 1219 |                                 StopSDO_TIMER(line)                    
; 1220 |                                         d->transfers[line].state = SDO_
;     | FINISHED;                                                              
; 1221 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷                   
; 1222 |                                 return 0x00;                           
; 1224 |                         if (nbBytes > 7) { // >7 Ôò ÖÐ¼ä ÏÂÔØ          
; 1227 |                                 data[0] = (d->transfers[line].toggle <<
;     |  4);                                                                   
; 1228 |                                 err = lineToSDO(d, line, 7, data + 1); 
; 1229 |                                 if (err) {                             
; 1230 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1231 |                                         return 0xFF;                   
; 1234 |                         else {                                         
; 1237 |                                 data[0] = (UNS8)((d->transfers[line].to
;     | ggle << 4) | ((7 - nbBytes) << 1) | 1);                                
; 1238 |                                 err = lineToSDO(d, line, nbBytes, data
;     | + 1);                                                                  
; 1239 |                                 if (err) {                             
; 1240 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_GENERAL_ERROR);                              
; 1241 |                                         return 0xFF;                   
; 1243 |                                 for (i = nbBytes + 1 ; i < 8 ; i++)    
; 1244 |                                         data[i] = 0;                   
; 1246 |                         MSG_WAR(0x3AA7, "SDO sending download segment t
;     | o nodeId", nodeId);                                                    
; 1247 |                         sendSDO(d, whoami, CliServNbr, data);          
; 1250 |                 break;                                                 
; 1252 |         case 4: // Òì³£ Çé¿ö                                           
; 1253 |                 abortCode =                                            
; 1254 |                         (UNS32)m->data[4] |                            
; 1255 |                         ((UNS32)m->data[5] << 8) |                     
; 1256 |                         ((UNS32)m->data[6] << 16) |                    
; 1257 |                         ((UNS32)m->data[7] << 24);                     
; 1259 |                 if (whoami == SDO_SERVER) {                            
; 1260 |                         if (!err) {                                    
; 1261 |                                 resetSDOline( d, line ); // ¸´Î»×´Ì¬   
; 1262 |                                 MSG_WAR(0x3AA8, "SD0. Received SDO abor
;     | t. Line released. Code : ", abortCode);                                
; 1264 |                         else                                           
; 1265 |                                 MSG_WAR(0x3AA9, "SD0. Received SDO abor
;     | t. No line found. Code : ", abortCode);                                
; 1269 |                 else { /* If I am CLIENT */                            
; 1270 |                         if (!err) {                                    
; 1272 |                                 StopSDO_TIMER(line)                    
; 1273 |                                         d->transfers[line].state = SDO_
;     | ABORTED_RCV;                                                           
; 1274 |                                 d->transfers[line].abortCode = abortCod
;     | e;                                                                     
; 1275 |                                 MSG_WAR(0x3AB0, "SD0. Received SDO abor
;     | t. Line state ABORTED. Code : ", abortCode);                           
; 1276 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷                   
; 1278 |                         else                                           
; 1279 |                                 MSG_WAR(0x3AB1, "SD0. Received SDO abor
;     | t. No line found. Code : ", abortCode);                                
; 1281 |                 break;                                                 
; 1282 |         case 5: /* ¿é , Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;
;     | 3,0;6,5;  Command specifier for data transmission - the client or serve
;     | r is the data producer */                                              
; 1283 |                 //  ÉÏ´«, client´«À´ subcmd: 0--ÉêÇë, 1--½áÊø, 2--×Ó¿é,
;     |  3--Æô¶¯.                                                              
; 1284 |                 SubCommand = getSDOblockSC(m->data[0]); // È¡ ÉÏ´« ¿é ×
;     | ÓÃüÁî                                                                  
; 1285 |                 if (whoami == SDO_SERVER) { /* Server block upload */  
; 1286 |                         if (SubCommand == SDO_BCS_INITIATE_UPLOAD_REQUE
;     | ST) { //0--ÉêÇëÉÏ´«:  ¿éÊ× Ö»ÉÏ´« size (×Ü´óÐ¡)                        
; 1287 |                             index = getSDOindex(m->data[1],m->data[2]);
; 1288 |                             subIndex = getSDOsubIndex(m->data[3]);     
; 1289 |                             MSG_WAR(0x3AB2, "Received SDO Initiate bloc
;     | k upload defined at index 0x1200 + ",                                  
; 1290 |                                         CliServNbr);                   
; 1291 |                             MSG_WAR(0x3AB3, "Reading at index : ", inde
;     | x);                                                                    
; 1292 |                             MSG_WAR(0x3AB4, "Reading at subIndex : ", s
;     | ubIndex);                                                              
; 1294 |                             if (! err) {                               
; 1295 |                                     MSG_ERR(0x1A93, "SDO error : Transm
;     | ission yet started at line : ", line);                                 
; 1296 |                                     MSG_WAR(0x3AB5, "Server Nbr = ", Cl
;     | iServNbr);                                                             
; 1297 |                                     failedSDO(d, CliServNbr, whoami, in
;     | dex, subIndex, SDOABT_LOCAL_CTRL_ERROR);                               
; 1298 |                                     return 0xFF;                       
; 1302 |                             err = getSDOfreeLine( d, whoami, &line );//
;     |  È¡ ÐÂ SDO ÐÐ,   ²¢Éè whoami                                           
; 1303 |                             if (err) {                                 
; 1304 |                                     MSG_ERR(0x1A73, "SDO error : No lin
;     | e free, too many SDO in progress. Aborted.", 0);                       
; 1305 |                                     failedSDO(d, CliServNbr, whoami, in
;     | dex, subIndex, SDOABT_LOCAL_CTRL_ERROR);                               
; 1306 |                                     return 0xFF;                       
; 1308 |                             initSDOline(d, line, CliServNbr, index, sub
;     | Index, SDO_BLOCK_UPLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ ¿é ÉÏ´« ×´Ì¬ 
;     |                                                                        
; 1309 |             d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1;
;     | // CRC Ö§³Ö ±êÖ¾                                                       
; 1310 |             d->transfers[line].blksize = m->data[4]; // ¿é´óÐ¡         
; 1312 |                             errorCode = objdictToSDOline(d, line); //
;     | ´Ó ×Öµä È¡Êý  Ð´Èë transfer[line] ÖÐ                                   
; 1313 |                             if (errorCode) {                           
; 1314 |                                     MSG_ERR(0x1A95, "SDO error : Unable
;     |  to copy the data from object dictionary. Err code : ",                
; 1315 |                                                 errorCode);            
; 1316 |                                     failedSDO(d, CliServNbr, whoami, in
;     | dex, subIndex, errorCode);                                             
; 1317 |                                     return 0xFF;                       
; 1320 |                                 // Ó¦´ðÊ± Ðè·ÅÈë Êý¾Ý ×Ü³¤¶È nbBytes   
; 1321 |                             getSDOlineRestBytes(d, line, &nbBytes);
;     |  /* get Nb bytes to transfer */                                        
; 1322 |             d->transfers[line].objsize = nbBytes;                      
; 1323 |             data[0] = (6 << 5) | (1 << 1) | SDO_BSS_INITIATE_UPLOAD_RES
;     | PONSE;                                                                 
; 1324 |                                 data[1] = index & 0xFF;        /* LSB *
;     | /                                                                      
; 1325 |                                 data[2] = (index >> 8) & 0xFF; /* MSB *
;     | /                                                                      
; 1326 |                                 data[3] = subIndex;                    
; 1327 |                                 data[4] = (UNS8) nbBytes;              
; 1328 |                                 data[5] = (UNS8) (nbBytes >> 8);       
; 1329 |                                 data[6] = (UNS8) (nbBytes >> 16);      
; 1330 |                                 data[7] = (UNS8) (nbBytes >> 24);      
; 1331 |                                 MSG_WAR(0x3A9A, "SDO. Sending normal bl
;     | ock upload initiate response defined at index 0x1200 + ", nodeId);     
; 1332 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1334 |                         else if (SubCommand == SDO_BCS_END_UPLOAD_REQUE
;     | ST) { // 1-- ¿é½áÊø ¶Î Ôò ¸´Î»×´Ì¬, ²»ÐèÒªÓ¦´ð                         
; 1335 |                             MSG_WAR(0x3AA2, "Received SDO block END upl
;     | oad request defined at index 0x1200 + ", CliServNbr);                  
; 1337 |                             if (!err)                                  
; 1338 |                                     err = d->transfers[line].state != S
;     | DO_BLOCK_UPLOAD_IN_PROGRESS;                                           
; 1339 |                             if (err) {                                 
; 1340 |                                     MSG_ERR(0x1AA1, "SDO error : Receiv
;     | ed block upload request for unstarted trans. index 0x1200 + ",         
; 1341 |                                                     CliServNbr);       
; 1342 |                                     failedSDO(d, CliServNbr, whoami, 0,
;     |  0, SDOABT_LOCAL_CTRL_ERROR);                                          
; 1343 |                                     return 0xFF;                       
; 1346 |                                 resetSDOline(d, line);                 
; 1348 |                         // 2-- ¿é ÖÐ¼ä ¶Î, ÉêÇëÉÏ´«, 3--Æô¶¯ ¿é ÉÏ´«.
;     | Ó¦´ðÎª: ÉÏ´«Ò»Ö¡                                                       
; 1349 |                         else if ((SubCommand == SDO_BCS_UPLOAD_RESPONSE
;     | ) || (SubCommand == SDO_BCS_START_UPLOAD)) {                           
; 1351 |                                 // ÈôÊÇ ¿é Ó¦´ð »ò ¿é Æô¶¯             
; 1352 |                             if (!err)                                  
; 1353 |                                     err = d->transfers[line].state != S
;     | DO_BLOCK_UPLOAD_IN_PROGRESS;                                           
; 1354 |                             if (err) {                                 
; 1355 |                                     MSG_ERR(0x1AA1, "SDO error : Receiv
;     | ed block upload response for unstarted trans. index 0x1200 + ",        
; 1356 |                                                     CliServNbr);       
; 1357 |                                     failedSDO(d, CliServNbr, whoami, 0,
;     |  0, SDOABT_LOCAL_CTRL_ERROR);                                          
; 1358 |                                     return 0xFF;                       
; 1361 |                             RestartSDO_TIMER(line);                    
; 1363 |                             index = d->transfers[line].index;          
; 1364 |                             subIndex = d->transfers[line].subIndex;    
; 1365 |             if (SubCommand == SDO_BCS_UPLOAD_RESPONSE) { //2-- ¿é ÖÐ¼ä
;     | ¶Î, ÉêÇëÉÏ´«                                                           
; 1366 |                                     MSG_WAR(0x3AA2, "Received SDO block
;     |  upload response defined at index 0x1200 + ", CliServNbr);             
; 1367 |                 d->transfers[line].blksize = m->data[2]; // È¡ ¿é´óÐ¡  
; 1368 |                 AckSeq = (m->data[1]) & 0x7f;  // ¿éÐòºÅ               
; 1369 |                 getSDOlineRestBytes(d, line, &nbBytes); // È¡ ×Ö½ÚÊý   
; 1370 |                 if((nbBytes == 0) && (AckSeq == d->transfers[line].seqn
;     | o)){ /* ÎÞ×Ö½ÚÁË, ÇÒÐòºÅÏàµÈ, Si tout est envoy  et confirm re u on env
;     | oi un block end upload response */                                     
; 1371 |                     // ·¢ËÍ×îºóÒ»¶Î data[0].cs= 6; data[0].bit0 = 1; //
;     |  ±íÊ¾½áÊø                                                              
; 1372 |                     data[0] = (6 << 5) | ((d->transfers[line].endfield)
;     |  << 2) | SDO_BSS_END_UPLOAD_RESPONSE;                                  
; 1373 |                     for (i = 1 ; i < 8 ; i++)                          
; 1374 |                                                 data[i] = 0;           
; 1375 |                                         MSG_WAR(0x3AA5, "SDO. Sending b
;     | lock END upload response defined at index 0x1200 + ", CliServNbr);     
; 1376 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1377 |                     break; // ÖÕÖ¹ case ·ÖÖ§                           
; 1379 |                 else // »¹ ÓÐ×Ö½Ú                                      
; 1380 |                     d->transfers[line].offset = d->transfers[line].last
;     | blockoffset + 7 * AckSeq; // 7*ÐòºÅ = ×Ö½ÚÎ»                           
; 1382 |                 if(d->transfers[line].offset > d->transfers[line].count
;     | ) { /* Bad AckSeq reveived (too high) */                               
; 1383 |                                         MSG_ERR(0x1AA1, "SDO error : Re
;     | ceived upload response with bad ackseq index 0x1200 + ",               
; 1384 |                                                     CliServNbr);       
; 1385 |                                         failedSDO(d, CliServNbr, whoami
;     | , 0, 0, SDOABT_LOCAL_CTRL_ERROR);                                      
; 1386 |                                         return 0xFF; // ³ö´íÔò·µ»Ø     
; 1389 |             else  // ¿é Æô¶¯ ,subcommand=3-- ¿é Æô¶¯                   
; 1390 |                                     MSG_WAR(0x3AA2, "Received SDO block
;     |  START upload defined at index 0x1200 + ", CliServNbr);                
; 1392 |             //   ¿é ÉÏ´«                                               
; 1393 |             d->transfers[line].lastblockoffset = (UNS8) d->transfers[li
;     | ne].offset;                                                            
; 1394 |             for(SeqNo = 1 ; SeqNo <= d->transfers[line].blksize ; SeqNo
;     | ++) { // Ò»´Î ½«Õû ¿é ·¢Íê                                             
; 1395 |                 d->transfers[line].seqno = SeqNo;                      
; 1396 |                                 getSDOlineRestBytes(d, line, &nbBytes);
;     |  // È¡Ðè·¢ËÍµÄ ×Ö½Ú Êý                                                 
; 1397 |                 if (nbBytes > 7) { // ·Ö¶à´Î·¢ËÍ                       
; 1399 |                                         data[0] = SeqNo;               
; 1400 |                                         err = lineToSDO(d, line, 7, dat
;     | a + 1);                                                                
; 1401 |                                         if (err) {                     
; 1402 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 1403 |                                                 return 0xFF;           
; 1405 |                                         MSG_WAR(0x3AA5, "SDO. Sending u
;     | pload segment defined at index 0x1200 + ", CliServNbr);                
; 1406 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1408 |                                 else {                                 
; 1410 |                                         data[0] = 0x80 | SeqNo;  // bit
;     | 7=1(c=1) ±íÊ¾ ×îºóÒ»Ö¡                                                 
; 1411 |                                         err = lineToSDO(d, line, nbByte
;     | s, data + 1);                                                          
; 1412 |                                         if (err) {                     
; 1413 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 1414 |                                                 return 0xFF;           
; 1416 |                                         for (i = nbBytes + 1 ; i < 8 ;
;     | i++)                                                                   
; 1417 |                                                 data[i] = 0;           
; 1418 |                                         MSG_WAR(0x3AA5, "SDO. Sending l
;     | ast upload segment defined at index 0x1200 + ", CliServNbr);           
; 1419 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1420 |                     d->transfers[line].endfield = (UNS8) (7 - nbBytes);
; 1421 |                     break;                                             
; 1426 |                 else { /* ¿éÏÂÔØ,  if CLIENT (block download) */       
; 1427 |                         // Æô¶¯ ¿éÏÂÔØ, »ò ÇëÇó ¿é ÏÂÔØ                
; 1428 |         if ((SubCommand == SDO_BSS_INITIATE_DOWNLOAD_RESPONSE) || (SubC
;     | ommand == SDO_BSS_DOWNLOAD_RESPONSE)) {                                
; 1430 |             if (!err)                                                  
; 1431 |                 err = d->transfers[line].state != SDO_BLOCK_DOWNLOAD_IN
;     | _PROGRESS;                                                             
; 1432 |             if (err) {                                                 
; 1433 |                 MSG_ERR(0x1AAA, "SDO error : Received response for unkn
;     | own block download request from node id", nodeId);                     
; 1434 |                 failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTR
;     | L_ERROR);                                                              
; 1435 |                 return 0xFF;                                           
; 1438 |             RestartSDO_TIMER(line)                                     
; 1439 |             if (SubCommand == SDO_BSS_INITIATE_DOWNLOAD_RESPONSE) { //¿
;     | éÏÂÔØ³õÊ¼ÇëÇó³É¹¦, clientÔò±£´æ¿éÊýblksize,crc±êÖ¾, subcommand==0, ¿éÏÂ
;     | ÔØ ³õÊ¼³É¹¦                                                            
; 1440 |                    index = d->transfers[line].index;                   
; 1441 |                 subIndex = d->transfers[line].subIndex;                
; 1442 |                 d->transfers[line].peerCRCsupport = ((m->data[0])>>2) &
;     |  1;                                                                    
; 1443 |                 d->transfers[line].blksize = m->data[4];               
; 1445 |             else {  // ¿éÏÂÔØ ÖÐ ¶Î Ó¦´ð, client ÏìÓ¦ ,                
; 1446 |                 d->transfers[line].blksize = m->data[2];  // ¿éÊý      
; 1447 |                 AckSeq = (m->data[1]) & 0x7f;                   //  Ðòº
;     | Å                                                                      
; 1448 |                 getSDOlineRestBytes(d, line, &nbBytes); // È¡»¹ÐèÏÂÔØ µ
;     | Ä ×Ö½ÚÊý                                                               
; 1449 |                 if((nbBytes == 0) && (AckSeq == d->transfers[line].seqn
;     | o)){ /* Si tout est envoyÃ© et confirmÃ© reÃ§u on envoi un block end do
;     | wnload request */                                                      
; 1450 |                         // ---- Êý¾ÝÏÂÔØ Íê³É, ÇÒ Ó¦´ð³É¹¦ Ôò ·¢ËÍ ×îºó
;     |  Ö¡                                                                    
; 1451 |                     data[0] = (6 << 5) | ((d->transfers[line].endfield)
;     |  << 2) | SDO_BCS_END_DOWNLOAD_REQUEST;                                 
; 1452 |                     for (i = 1 ; i < 8 ; i++)                          
; 1453 |                                                 data[i] = 0;           
; 1454 |                                         MSG_WAR(0x3AA5, "SDO. Sending b
;     | lock END download request defined at index 0x1200 + ", CliServNbr);    
; 1455 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1456 |                     break;                                             
; 1458 |                 else // ÒÆ¶¯ Æ«ÒÆÁ¿                                    
; 1459 |                     d->transfers[line].offset = d->transfers[line].last
;     | blockoffset + 7 * AckSeq;                                              
; 1460 |                 // ¼ì²âÆ«ÒÆ Á¿  ÊÇ·ñ Òç³ö , Òç³ö Ôò·µ»Ø                
; 1461 |                 if(d->transfers[line].offset > d->transfers[line].count
;     | ) { /* Bad AckSeq reveived (too high) */                               
; 1462 |                                         MSG_ERR(0x1AA1, "SDO error : Re
;     | ceived upload segment with bad ackseq index 0x1200 + ",                
; 1463 |                                                     CliServNbr);       
; 1464 |                                         failedSDO(d, CliServNbr, whoami
;     | , 0, 0, SDOABT_LOCAL_CTRL_ERROR);                                      
; 1465 |                                         return 0xFF;                   
; 1468 |                                 // client ¼ÌÐø ÏÂÔØ block ¿é           
; 1469 |                 d->transfers[line].lastblockoffset = (UNS8) d->transfer
;     | s[line].offset;                                                        
; 1470 |                 for(SeqNo = 1 ; SeqNo <= d->transfers[line].blksize ; S
;     | eqNo++) { // Ò»´Î·¢Íê ËùÓÐ¿é                                           
; 1471 |                 d->transfers[line].seqno = SeqNo;                      
; 1472 |                                 getSDOlineRestBytes(d, line, &nbBytes);
; 1473 |                 if (nbBytes > 7) {                                     
; 1475 |                                         data[0] = SeqNo;               
; 1476 |                                         err = lineToSDO(d, line, 7, dat
;     | a + 1);                                                                
; 1477 |                                         if (err) {                     
; 1478 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 1479 |                                                 return 0xFF;           
; 1481 |                                         MSG_WAR(0x3AAB, "SDO. Sending d
;     | ownload segment to node id ", nodeId);                                 
; 1482 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1484 |                                 else {                                 
; 1486 |                                         data[0] = 0x80 | SeqNo;        
; 1487 |                                         err = lineToSDO(d, line, nbByte
;     | s, data + 1);                                                          
; 1488 |                                         if (err) {                     
; 1489 |                                                 failedSDO(d, CliServNbr
;     | , whoami, index, subIndex, SDOABT_GENERAL_ERROR);                      
; 1490 |                                                 return 0xFF;           
; 1492 |                                         for (i = nbBytes + 1 ; i < 8 ;
;     | i++)                                                                   
; 1493 |                                                 data[i] = 0;           
; 1494 |                                         MSG_WAR(0x3AAB, "SDO. Sending l
;     | ast download segment to node id ", nodeId);                            
; 1495 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1496 |                     d->transfers[line].endfield = (UNS8) (7 - nbBytes);
; 1497 |                     break;                                             
; 1501 |                         else if (SubCommand == SDO_BSS_END_DOWNLOAD_RES
;     | PONSE) { // ×îºó¿éÏìÓ¦, ½áÊø                                           
; 1502 |                                 MSG_WAR(0x3AAC, "SDO End block download
;     |  response from nodeId", nodeId);                                       
; 1503 |                                 StopSDO_TIMER(line)                    
; 1504 |                                 d->transfers[line].state = SDO_FINISHED
;     | ;                                                                      
; 1505 |                                 if(d->transfers[line].Callback) (*d->tr
;     | ansfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷                   
; 1506 |                                 return 0x00;                           
; 1508 |                         else { // ÆäËü Ôò³ö´í                          
; 1509 |                         MSG_ERR(0x1AAB, "SDO error block download : Rec
;     | eived wrong subcommand from nodeId", nodeId);                          
; 1510 |                         failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_L
;     | OCAL_CTRL_ERROR);                                                      
; 1511 |                         return 0xFF;                                   
; 1514 |                 break;                                                 
; 1515 |         case 6: /* ¿é, Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3
;     | ,0;6,5; Command specifier for data reception - the client or server is 
;     | the data consumer */                                                   
; 1516 |                 if (whoami == SDO_SERVER) { /* ÏÂÔØ Ê×(size) ÖÐ(data) Î
;     | ²(crc) Ðè±£´æ, Server block download */                                
; 1517 |                         if (err) { // ÓÐ´íÎó                           
; 1519 |                                 SubCommand = (m->data[0]) & 1;         
; 1520 |                                 if (SubCommand != SDO_BCS_INITIATE_DOWN
;     | LOAD_REQUEST) {                                                        
; 1521 |                             MSG_ERR(0x1AAC, "SDO error block download :
;     |  Received wrong subcommand from node id", nodeId);                     
; 1522 |                             failedSDO(d, CliServNbr, whoami, 0, 0, SDOA
;     | BT_LOCAL_CTRL_ERROR);                                                  
; 1523 |                             return 0xFF;                               
; 1525 |                                 index = getSDOindex(m->data[1],m->data[
;     | 2]);                                                                   
; 1526 |                                 subIndex = getSDOsubIndex(m->data[3]); 
; 1527 |                                 MSG_WAR(0x3A9B, "Received SDO block dow
;     | nload initiate defined at index 0x1200 + ",                            
; 1528 |                                         CliServNbr);                   
; 1529 |                                 MSG_WAR(0x3A9B, "Writing at index : ",
;     | index);                                                                
; 1530 |                                 MSG_WAR(0x3A9B, "Writing at subIndex :
;     | ", subIndex);                                                          
; 1532 |                                 err = getSDOfreeLine( d, whoami, &line
;     | ); // È¡ ÐÂ SDO ÐÐ, ²¢Éè whoami                                        
; 1533 |                                 if (err) {                             
; 1534 |                                         MSG_ERR(0x1A89, "SDO error : No
;     |  line free, too many SDO in progress. Aborted.", 0);                   
; 1535 |                                         failedSDO(d, CliServNbr, whoami
;     | , index, subIndex, SDOABT_LOCAL_CTRL_ERROR);                           
; 1536 |                                         return 0xFF;                   
; 1538 |                                 initSDOline(d, line, CliServNbr, index,
;     |  subIndex, SDO_BLOCK_DOWNLOAD_IN_PROGRESS);// ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ ÏÂÔØ  ×´
;     | Ì¬                                                                     
; 1539 |             d->transfers[line].rxstep = RXSTEP_STARTED;                
; 1540 |             d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1; 
; 1541 |                                 if ((m->data[0]) & 2)   /* if data set
;     | size is indicated */                                                   
; 1542 |                 d->transfers[line].objsize = (UNS32)m->data[4] + (UNS32
;     | )m->data[5]*256 + (UNS32)m->data[6]*256*256 + (UNS32)m->data[7]*256*256
;     | *256;                                                                  
; 1543 |             data[0] = (5 << 5) | SDO_BSS_INITIATE_DOWNLOAD_RESPONSE; //
;     |  A0                                                                    
; 1544 |                                 data[1] = (UNS8) index;        /* LSB *
;     | /                                                                      
; 1545 |                                 data[2] = (UNS8) (index >> 8); /* MSB *
;     | /                                                                      
; 1546 |                                 data[3] = subIndex;                    
; 1547 |                                 data[4] = SDO_BLOCK_SIZE;              
; 1548 |                                 data[5] = data[6] = data[7] = 0;       
; 1549 |                                 MSG_WAR(0x3AAD, "SDO. Sending block dow
;     | nload initiate response - index 0x1200 + ", CliServNbr);               
; 1550 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1552 |                         // ÎÞ´íÎó , ÏÂÔØ Ê×(size) ÖÐ(data) Î²(crc) Ðè±£
;     | ´æ                                                                     
; 1553 |                         else if (d->transfers[line].rxstep == RXSTEP_ST
;     | ARTED) { // ÖÐ¼ä¿é , ±£´æ 7 data, seqno                                
; 1554 |                                 MSG_WAR(0x3A9B, "Received SDO block dow
;     | nload data segment - index 0x1200 + ", CliServNbr);                    
; 1555 |                 RestartSDO_TIMER(line)                                 
; 1556 |                                 SeqNo = m->data[0] & 0x7F; // seqno    
; 1557 |                                 if (m->data[0] & 0x80) {        /* c==1
;     | ?  Last segment ? , ×îºóÒ» ¿é */                                       
; 1558 |                                         // ×îºó¿é Èô ÐòºÅÕýÈ· Ôò ¿½±´ Ê
;     | ý¾Ý µ½ tmpData                                                         
; 1559 |                                     if(SeqNo == (d->transfers[line].seq
;     | no + 1)) { // ÊÇ×îºó¿é, Ö¡ ºÅ ÕýÈ· Ôò ¿½±´ Êý¾Ý µ½ tmpData ÖÐ          
; 1560 |                                                 d->transfers[line].rxst
;     | ep = RXSTEP_END;                                                       
; 1561 |                                                 d->transfers[line].seqn
;     | o = SeqNo;                                                             
; 1563 |                                                 memcpy(d->transfers[lin
;     | e].tmpData, m->data, 8); // ×îºó¿é ±£´æÊý¾Ý µ½ tmpData                 
; 1565 |                                         // ×îºó¿é ,  ·¢ËÍÓ¦´ð, ²»±Øµ½ S
;     | DO_BLOCK_SIZE ²Å·¢ -------                                             
; 1566 |                                         data[0] = (5 << 5) | SDO_BSS_DO
;     | WNLOAD_RESPONSE; // ÖÐ¼ä ¿é                                            
; 1567 |                                         data[1] = d->transfers[line].se
;     | qno;                                                                   
; 1568 |                                         data[2] = SDO_BLOCK_SIZE;      
; 1569 |                                         data[3] = data[4] = data[5] = d
;     | ata[6] = data[7] = 0;                                                  
; 1570 |                                         MSG_WAR(0x3AAE, "SDO. Sending b
;     | lock download response - index 0x1200 + ", CliServNbr);                
; 1571 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1572 |                 d->transfers[line].seqno = 0; // ÐòºÅ Çå 0             
; 1574 |                                 else { // ·Ç ×îºó¿é // ÖÐ¼ä ¶Î , ±£´æÊý
;     | ¾Ý µ½ line ÖÐ                                                          
; 1575 |                                         if (SeqNo == (d->transfers[line
;     | ].seqno + 1)) {                                                        
; 1576 |                                                 d->transfers[line].seqn
;     | o = SeqNo;                                                             
; 1578 |                                                 err = SDOtoLine(d, line
;     | , 7, (*m).data + 1); //  7 ¸ö,   SDO ±£´æÊý¾Ý µ½ line ÖÐ               
; 1579 |                                                 if (err) {             
; 1580 |                                                         failedSDO(d, Cl
;     | iServNbr, whoami, d->transfers[line].index,  d->transfers[line].subInde
;     | x, SDOABT_GENERAL_ERROR);                                              
; 1581 |                                                         return 0xFF;   
; 1584 |                                         if (SeqNo == SDO_BLOCK_SIZE) {
;     | // µ½×î ºó ÐòºÅ Ôò ÖØÐÂ ·¢¿é ÏÂÔØ                                      
; 1585 |                                                 data[0] = (5 << 5) | SD
;     | O_BSS_DOWNLOAD_RESPONSE;                                               
; 1586 |                                                 data[1] = d->transfers[
;     | line].seqno;                                                           
; 1587 |                                                 data[2] = SDO_BLOCK_SIZ
;     | E;                                                                     
; 1588 |                                                 data[3] = data[4] = dat
;     | a[5] = data[6] = data[7] = 0;                                          
; 1589 |                                                 MSG_WAR(0x3AAE, "SDO. S
;     | ending block download response - index 0x1200 + ", CliServNbr);        
; 1590 |                                                 sendSDO(d, whoami, CliS
;     | ervNbr, data);                                                         
; 1591 |                     d->transfers[line].seqno = 0; // ÐòºÅ Çå 0         
; 1595 |                         else if (d->transfers[line].rxstep == RXSTEP_EN
;     | D) { /* ¿éÎ² Ó¦´ðºó½áÊø, endphase */                                   
; 1596 |                                 MSG_WAR(0x3A9B, "Received SDO block dow
;     | nload end request - index 0x1200 + ", CliServNbr);                     
; 1598 |                                 if ((m->data[0] & 1) != SDO_BCS_END_DOW
;     | NLOAD_REQUEST) { // ·Ç 1 Ôò³ö´í                                        
; 1599 |                                 MSG_ERR(0x1AAD, "SDO error block downlo
;     | ad : Received wrong subcommand - index 0x1200 + ", CliServNbr);        
; 1600 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 1601 |                                 return 0xFF;                           
; 1603 |                 RestartSDO_TIMER(line)                                 
; 1604 |                                 NbBytesNoData = (m->data[0]>>2) & 0x07;
;     |  // È·¶¨ ¸Õ½ÓÊÕ¿é µÄ×Ö½ÚÊý , ÄÚÈÝ ÒÑ·ÅÔÚ tmpData ÖÐ                    
; 1606 |                                 err = SDOtoLine(d, line, 7-NbBytesNoDat
;     | a, d->transfers[line].tmpData + 1);// ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line 
;     | ÖÐ                                                                     
; 1607 |                                 if (err) {                             
; 1608 |                                         failedSDO(d, CliServNbr, whoami
;     | , d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERA
;     | L_ERROR);                                                              
; 1609 |                                         return 0xFF;                   
; 1611 |                                 // »¹ÓÐ crc Î´ÏìÓ¦                     
; 1612 |                                 if(d->transfers[line].objsize){ /* ÈôÓÐ
;     |  size, µ« len ²»µÈ Ôò±¨´í. If size was indicated in the initiate reques
;     | t */                                                                   
; 1613 |                                         if (d->transfers[line].objsize
;     | != d->transfers[line].offset){                                         
; 1614 |                                                 MSG_ERR(0x1AAE, "SDO bl
;     | ock download : sizes do not match - index 0x1200 + ", CliServNbr);     
; 1615 |                                                 failedSDO(d, CliServNbr
;     | , whoami, d->transfers[line].index, d->transfers[line].subIndex, SDOABT
;     | _LOCAL_CTRL_ERROR);                                                    
; 1616 |                                                 return 0xFF;           
; 1619 |                                 // ·¢ËÍ Ó¦´ð; data[0].bit0=1 ±íÊ¾ ×îºóÖ
;     | ¡ Ó¦´ð                                                                 
; 1620 |                                 data[0] = (5 << 5) | SDO_BSS_END_DOWNLO
;     | AD_RESPONSE;                                                           
; 1621 |                                 for (i = 1 ; i < 8 ; i++)              
; 1622 |                                         data[i] = 0;                   
; 1623 |                                 MSG_WAR(0x3AAF, "SDO. Sending block dow
;     | nload end response - index 0x1200 + ", CliServNbr);                    
; 1624 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1626 |                                 errorCode = SDOlineToObjdict(d, line);
;     | //  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ                              
; 1627 |                                 if (errorCode) {                       
; 1628 |                                         MSG_ERR(0x1AAF, "SDO error : Un
;     | able to copy the data in the object dictionary", 0);                   
; 1629 |                                         failedSDO(d, CliServNbr, whoami
;     | , d->transfers[line].index, d->transfers[line].subIndex, errorCode);   
; 1630 |                                         return 0xFF;                   
; 1633 |                                 resetSDOline(d, line);                 
; 1634 |                                 MSG_WAR(0x3AAF, "SDO. End of block down
;     | load defined at index 0x1200 + ", CliServNbr);                         
; 1637 |             else { /* if CLIENT (block upload) */                      
; 1638 |                         // Client ÉÏ´«                                 
; 1639 |                         if (err) {                                     
; 1641 |                         MSG_ERR(0x1AAD, " block upload : no transmissio
;     | n started", nodeId);                                                   
; 1642 |                         failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_L
;     | OCAL_CTRL_ERROR);                                                      
; 1643 |                         return 0xFF;                                   
; 1645 |                 RestartSDO_TIMER(line)                                 
; 1646 |                         if (d->transfers[line].rxstep == RXSTEP_INIT) {
;     |  // ¿éÉÏ´« µÄ ³õÊ¼ Ó¦´ð                                                
; 1647 |                             if ((m->data[0] & 1) == SDO_BSS_INITIATE_UP
;     | LOAD_RESPONSE) {                                                       
; 1648 |                                         // ÇëÇó Æô¶¯ ¿é ÉÏ´«           
; 1649 |                                     MSG_WAR(0x3A9C, "Received SDO block
;     |  upload response from node id ", nodeId);                              
; 1650 |                                         d->transfers[line].rxstep = RXS
;     | TEP_STARTED;                                                           
; 1651 |                 d->transfers[line].peerCRCsupport = ((m->data[0])>>2) &
;     |  1;                                                                    
; 1652 |                                     if ((m->data[0]) & 2)       /* if d
;     | ata set size is indicated */                                           
; 1653 |                     d->transfers[line].objsize = (UNS32)m->data[4] + (U
;     | NS32)m->data[5]*256 + (UNS32)m->data[6]*256*256 + (UNS32)m->data[7]*256
;     | *256*256;                                                              
; 1654 |                 data[0] = (5 << 5) | SDO_BCS_START_UPLOAD;             
; 1655 |                                     for (i = 1 ; i < 8 ; i++)          
; 1656 |                                             data[i] = 0;               
; 1657 |                 MSG_WAR(0x3AB6, "SDO. Sending block upload start to nod
;     | e id ", nodeId);                                                       
; 1658 |                                     sendSDO(d, whoami, CliServNbr, data
;     | );                                                                     
; 1661 |                         else if (d->transfers[line].rxstep == RXSTEP_ST
;     | ARTED) { // ÒÑÆô¶¯                                                     
; 1662 |                                 SeqNo = m->data[0] & 0x7F;             
; 1663 |                                 if (m->data[0] & 0x80) {        /* ×îºó
;     |  Ö¡ Last segment ? */                                                  
; 1664 |                                     if(SeqNo == (d->transfers[line].seq
;     | no + 1)) {                                                             
; 1665 |                                                 d->transfers[line].rxst
;     | ep = RXSTEP_END;                                                       
; 1666 |                                                 d->transfers[line].seqn
;     | o = SeqNo;                                                             
; 1668 |                                                 memcpy(d->transfers[lin
;     | e].tmpData, m->data, 8); // ±£´æ tmpData ÖÐ                            
; 1670 |                                         //-- ·¢ËÍÓ¦´ð ------           
; 1671 |                                         data[0] = (5 << 5) | SDO_BCS_UP
;     | LOAD_RESPONSE;                                                         
; 1672 |                                         data[1] = d->transfers[line].se
;     | qno;                                                                   
; 1673 |                                         data[2] = SDO_BLOCK_SIZE;      
; 1674 |                                         data[3] = data[4] = data[5] = d
;     | ata[6] = data[7] = 0;                                                  
; 1675 |                                         MSG_WAR(0x3AB7, "SDO. Sending b
;     | lock upload response to node id ", nodeId);                            
; 1676 |                                         sendSDO(d, whoami, CliServNbr,
;     | data);                                                                 
; 1677 |                 d->transfers[line].seqno = 0;                          
; 1679 |                                 else { // ·Ç×îºóÖ¡ , Ôò±£´æÄÚÈÝ µ½ line
;     |  ÖÐ                                                                    
; 1680 |                                         if (SeqNo == (d->transfers[line
;     | ].seqno + 1)) {  // ÐòºÅÏàµÈ Ôò±£´æ                                    
; 1681 |                                                 d->transfers[line].seqn
;     | o = SeqNo;                                                             
; 1683 |                                                 err = SDOtoLine(d, line
;     | , 7, (*m).data + 1);//  7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ                 
; 1684 |                                                 if (err) {             
; 1685 |                                                         failedSDO(d, Cl
;     | iServNbr, whoami, d->transfers[line].index,  d->transfers[line].subInde
;     | x, SDOABT_GENERAL_ERROR);                                              
; 1686 |                                                         return 0xFF;   
; 1689 |                                         //---- µ½ ×î´ó bksize=SDO_BLOCK
;     | _SIZE, Ôò·¢ËÍ ÔÙ´Î ¿éÇëÇó                                              
; 1690 |                                         if (SeqNo == SDO_BLOCK_SIZE) { 
; 1691 |                                                 data[0] = (5 << 5) | SD
;     | O_BCS_UPLOAD_RESPONSE;                                                 
; 1692 |                                                 data[1] = d->transfers[
;     | line].seqno;                                                           
; 1693 |                                                 data[2] = SDO_BLOCK_SIZ
;     | E;                                                                     
; 1694 |                                                 data[3] = data[4] = dat
;     | a[5] = data[6] = data[7] = 0;                                          
; 1695 |                                                 MSG_WAR(0x3AAE, "SDO. S
;     | ending block upload response to node id ", nodeId);                    
; 1696 |                                                 sendSDO(d, whoami, CliS
;     | ervNbr, data);                                                         
; 1697 |                     d->transfers[line].seqno = 0;                      
; 1701 |                         else if (d->transfers[line].rxstep == RXSTEP_EN
;     | D) { /* ×îºóÖ¡,  endphase */                                           
; 1703 |                                 if ((m->data[0] & 1) != SDO_BSS_END_UPL
;     | OAD_RESPONSE) { // ±êÖ¾²»¶Ô Ôò³ö´í                                     
; 1704 |                                 MSG_ERR(0x1AAD, " block upload : Receiv
;     | ed wrong --node ", nodeId);                                            
; 1705 |                                 failedSDO(d, CliServNbr, whoami, 0, 0,
;     | SDOABT_LOCAL_CTRL_ERROR);                                              
; 1706 |                                 return 0xFF;                           
; 1708 |                                 //---- ×ªÒÆ tmpData Êý¾Ý µ½ line ÖÐ    
; 1709 |                                 NbBytesNoData = (m->data[0]>>2) & 0x07;
;     |  //                                                                    
; 1711 |                                 err = SDOtoLine(d, line, 7-NbBytesNoDat
;     | a, d->transfers[line].tmpData + 1);//  ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line
;     |  ÖÐ                                                                    
; 1712 |                                 if (err) {                             
; 1713 |                                         failedSDO(d, CliServNbr, whoami
;     | , d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERA
;     | L_ERROR);                                                              
; 1714 |                                         return 0xFF;                   
; 1716 |                                 //--- Èô×Ö½Ú ²»¶Ô Ôò±¨´í ²¢·µ»Ø        
; 1717 |                                 if(d->transfers[line].objsize){ /* If s
;     | ize was indicated in the initiate request */                           
; 1718 |                                         if (d->transfers[line].objsize
;     | != d->transfers[line].offset){                                         
; 1719 |                                                 MSG_ERR(0x1AAE, " block
;     |  download : sizes not match --nod ", nodeId);                          
; 1720 |                                                 failedSDO(d, CliServNbr
;     | , whoami, d->transfers[line].index, d->transfers[line].subIndex, SDOABT
;     | _LOCAL_CTRL_ERROR);                                                    
; 1721 |                                                 return 0xFF;           
; 1724 |                                 //--- ·¢ËÍ½áÊø Ö¡ -----                
; 1725 |                                 data[0] = (5 << 5) | SDO_BCS_END_UPLOAD
;     | _REQUEST;                                                              
; 1726 |                                 for (i = 1 ; i < 8 ; i++)              
; 1727 |                                         data[i] = 0;                   
; 1728 |                                 MSG_WAR(0x3AAF, "SDO. Sending block upl
;     | oad end request to node id ", nodeId);                                 
; 1729 |                                 sendSDO(d, whoami, CliServNbr, data);  
; 1730 |                                 MSG_WAR(0x3AAF, "SDO. End of block uplo
;     | ad request", 0);                                                       
; 1731 |             StopSDO_TIMER(line)                                        
; 1732 |                                 d->transfers[line].state = SDO_FINISHED
;     | ;                                                                      
; 1733 |                             if(d->transfers[line].Callback) (*d->transf
;     | ers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷                       
; 1736 |                 break;                                                 
; 1737 |         default:                                                       
;----------------------------------------------------------------------
        CMPB      AH,#3                 ; [CPU_] |781| 
        B         $C$L65,GT             ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#3                 ; [CPU_] |781| 
        B         $C$L142,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#0                 ; [CPU_] |781| 
        B         $C$L203,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#1                 ; [CPU_] |781| 
        B         $C$L181,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#2                 ; [CPU_] |781| 
        B         $C$L163,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        B         $C$L66,UNC            ; [CPU_] |781| 
        ; branch occurs ; [] |781| 
$C$L65:    
        CMPB      AH,#4                 ; [CPU_] |781| 
        B         $C$L140,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#5                 ; [CPU_] |781| 
        B         $C$L100,EQ            ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
        CMPB      AH,#6                 ; [CPU_] |781| 
        B         $C$L67,EQ             ; [CPU_] |781| 
        ; branchcc occurs ; [] |781| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1739,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1739 | MSG_ERR(0x1AB2, "SDO. Received unknown command specifier : ", cs);     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1739| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1739| 
        MOV       *-SP[3],#6834         ; [CPU_] |1739| 
$C$DW$268	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$268, DW_AT_low_pc(0x00)
	.dwattr $C$DW$268, DW_AT_name("_ssprintf")
	.dwattr $C$DW$268, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1739| 
        ; call occurs [#_ssprintf] ; [] |1739| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1740,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1740 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1740| 
        B         $C$L224,UNC           ; [CPU_] |1740| 
        ; branch occurs ; [] |1740| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1516,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |1516| 
        B         $C$L83,EQ             ; [CPU_] |1516| 
        ; branchcc occurs ; [] |1516| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1639,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L68,EQ             ; [CPU_] |1639| 
        ; branchcc occurs ; [] |1639| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1641,column 9,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1641| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1641| 
        MOV       *-SP[3],#6829         ; [CPU_] |1641| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("_ssprintf")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1641| 
        ; call occurs [#_ssprintf] ; [] |1641| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1642,column 9,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1642| 
        MOV       AH,#2048              ; [CPU_] |1642| 
        MOVL      XAR4,XAR1             ; [CPU_] |1642| 
        MOV       *-SP[2],#0            ; [CPU_] |1642| 
        MOV       AL,#33                ; [CPU_] |1642| 
        MOV       *-SP[3],#0            ; [CPU_] |1642| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1642| 
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_name("_failedSDO")
	.dwattr $C$DW$270, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1642| 
        ; call occurs [#_failedSDO] ; [] |1642| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1643,column 9,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1643| 
        B         $C$L224,UNC           ; [CPU_] |1643| 
        ; branch occurs ; [] |1643| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1645,column 8,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1645| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1645| 
        ADDL      ACC,XAR1              ; [CPU_] |1645| 
        ADD       ACC,#565 << 0         ; [CPU_] |1645| 
        MOVL      XAR4,ACC              ; [CPU_] |1645| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1645| 
        B         $C$L69,EQ             ; [CPU_] |1645| 
        ; branchcc occurs ; [] |1645| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1645| 
        ADDL      ACC,XAR1              ; [CPU_] |1645| 
        ADD       ACC,#565 << 0         ; [CPU_] |1645| 
        MOVL      XAR4,ACC              ; [CPU_] |1645| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1645| 
        MOVL      ACC,XAR1              ; [CPU_] |1645| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1645| 
        MOVL      XAR4,ACC              ; [CPU_] |1645| 
        MOV       AL,AR6                ; [CPU_] |1645| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1645| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1645| 
        ; call occurs [#_DelAlarm] ; [] |1645| 
        MOV       T,#546                ; [CPU_] |1645| 
        MOVZ      AR6,AL                ; [CPU_] |1645| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1645| 
        ADDL      ACC,XAR1              ; [CPU_] |1645| 
        ADD       ACC,#565 << 0         ; [CPU_] |1645| 
        MOVL      XAR4,ACC              ; [CPU_] |1645| 
        MOVL      XAR5,#50880           ; [CPU_U] |1645| 
        MOVB      XAR7,#0               ; [CPU_] |1645| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1645| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1645| 
        MOVL      XAR4,XAR1             ; [CPU_] |1645| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1645| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1645| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1645| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1645| 
        ; call occurs [#_SetAlarm] ; [] |1645| 
        MOV       T,#546                ; [CPU_] |1645| 
        MOVZ      AR6,AL                ; [CPU_] |1645| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1645| 
        ADDL      ACC,XAR1              ; [CPU_] |1645| 
        ADD       ACC,#565 << 0         ; [CPU_] |1645| 
        MOVL      XAR4,ACC              ; [CPU_] |1645| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1645| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1646,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1646| 
        ADDL      ACC,XAR1              ; [CPU_] |1646| 
        ADD       ACC,#555 << 0         ; [CPU_] |1646| 
        MOVL      XAR4,ACC              ; [CPU_] |1646| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1646| 
        B         $C$L73,NEQ            ; [CPU_] |1646| 
        ; branchcc occurs ; [] |1646| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1647,column 9,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |1647| 
        B         $C$L223,TC            ; [CPU_] |1647| 
        ; branchcc occurs ; [] |1647| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1650,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1650| 
        ADDL      ACC,XAR1              ; [CPU_] |1650| 
        ADD       ACC,#555 << 0         ; [CPU_] |1650| 
        MOVL      XAR4,ACC              ; [CPU_] |1650| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |1650| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1651,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1651| 
        ADDL      ACC,XAR1              ; [CPU_] |1651| 
        ADD       ACC,#273 << 1         ; [CPU_] |1651| 
        MOVL      XAR4,ACC              ; [CPU_] |1651| 
        AND       AL,*+XAR2[3],#0x0004  ; [CPU_] |1651| 
        LSR       AL,2                  ; [CPU_] |1651| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1651| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1652,column 10,is_stmt,isa 0
        TBIT      *+XAR2[3],#1          ; [CPU_] |1652| 
        B         $C$L70,NTC            ; [CPU_] |1652| 
        ; branchcc occurs ; [] |1652| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1653,column 26,is_stmt,isa 0
        MOVB      XAR0,#10              ; [CPU_] |1653| 
        MOVZ      AR6,*+XAR2[AR0]       ; [CPU_] |1653| 
        MOV       T,#24                 ; [CPU_] |1653| 
        MOVL      ACC,XAR6              ; [CPU_] |1653| 
        LSLL      ACC,T                 ; [CPU_] |1653| 
        ADDU      ACC,*+XAR2[7]         ; [CPU_] |1653| 
        MOVL      XAR6,ACC              ; [CPU_] |1653| 
        CLRC      SXM                   ; [CPU_] 
        MOVB      XAR0,#9               ; [CPU_] |1653| 
        MOV       ACC,*+XAR2[AR0] << 16 ; [CPU_] |1653| 
        ADDL      ACC,XAR6              ; [CPU_] |1653| 
        MOVL      XAR7,ACC              ; [CPU_] |1653| 
        MOVB      XAR0,#8               ; [CPU_] |1653| 
        MOV       T,#546                ; [CPU_] |1653| 
        MOV       ACC,*+XAR2[AR0] << 8  ; [CPU_] |1653| 
        ADDL      ACC,XAR7              ; [CPU_] |1653| 
        MOVL      XAR6,ACC              ; [CPU_] |1653| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1653| 
        ADDL      ACC,XAR1              ; [CPU_] |1653| 
        ADD       ACC,#275 << 1         ; [CPU_] |1653| 
        MOVL      XAR4,ACC              ; [CPU_] |1653| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1653| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1654,column 25,is_stmt,isa 0
        MOVB      *-SP[16],#163,UNC     ; [CPU_] |1654| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1655,column 23,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1655| 
        MOVL      XAR6,ACC              ; [CPU_] |1655| 
        MOVB      ACC,#8                ; [CPU_] |1655| 
        CMPL      ACC,XAR6              ; [CPU_] |1655| 
        B         $C$L72,LOS            ; [CPU_] |1655| 
        ; branchcc occurs ; [] |1655| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1656,column 11,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1656| 
        SUBB      XAR4,#16              ; [CPU_U] |1656| 
        MOVZ      AR4,AR4               ; [CPU_] |1656| 
        MOVL      ACC,XAR6              ; [CPU_] |1656| 
        ADDL      XAR4,ACC              ; [CPU_] |1656| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1656| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1655,column 31,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1655| 
        MOVB      ACC,#8                ; [CPU_] |1655| 
        CMPL      ACC,XAR6              ; [CPU_] |1655| 
        B         $C$L71,HI             ; [CPU_] |1655| 
        ; branchcc occurs ; [] |1655| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1658,column 10,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1658| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1658| 
        MOVL      XAR4,XAR1             ; [CPU_] |1658| 
        SUBB      XAR5,#16              ; [CPU_U] |1658| 
        MOVZ      AR5,AR5               ; [CPU_] |1658| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_sendSDO")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1658| 
        ; call occurs [#_sendSDO] ; [] |1658| 
        B         $C$L223,UNC           ; [CPU_] |1658| 
        ; branch occurs ; [] |1658| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1661,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1661| 
        ADDL      ACC,XAR1              ; [CPU_] |1661| 
        ADD       ACC,#555 << 0         ; [CPU_] |1661| 
        MOVL      XAR4,ACC              ; [CPU_] |1661| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1661| 
        CMPB      AL,#1                 ; [CPU_] |1661| 
        B         $C$L79,EQ             ; [CPU_] |1661| 
        ; branchcc occurs ; [] |1661| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1701,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1701| 
        ADDL      ACC,XAR1              ; [CPU_] |1701| 
        ADD       ACC,#555 << 0         ; [CPU_] |1701| 
        MOVL      XAR4,ACC              ; [CPU_] |1701| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1701| 
        CMPB      AL,#2                 ; [CPU_] |1701| 
        B         $C$L223,NEQ           ; [CPU_] |1701| 
        ; branchcc occurs ; [] |1701| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1703,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |1703| 
        B         $C$L74,TC             ; [CPU_] |1703| 
        ; branchcc occurs ; [] |1703| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1704,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1704| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1704| 
        MOV       *-SP[3],#6829         ; [CPU_] |1704| 
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_ssprintf")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1704| 
        ; call occurs [#_ssprintf] ; [] |1704| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1705,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1705| 
        MOV       AH,#2048              ; [CPU_] |1705| 
        MOVL      XAR4,XAR1             ; [CPU_] |1705| 
        MOV       *-SP[2],#0            ; [CPU_] |1705| 
        MOV       AL,#33                ; [CPU_] |1705| 
        MOV       *-SP[3],#0            ; [CPU_] |1705| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1705| 
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_failedSDO")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1705| 
        ; call occurs [#_failedSDO] ; [] |1705| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1706,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1706| 
        B         $C$L224,UNC           ; [CPU_] |1706| 
        ; branch occurs ; [] |1706| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1709,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x001c  ; [CPU_] |1709| 
        LSR       AL,2                  ; [CPU_] |1709| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1711,column 6,is_stmt,isa 0
        MOV       AH,*-SP[5]            ; [CPU_] |1711| 
        MOV       *-SP[1],AH            ; [CPU_] |1711| 
        MOVB      AH,#7                 ; [CPU_] |1711| 
        MOVL      XAR4,XAR1             ; [CPU_] |1711| 
        SUB       AH,AL                 ; [CPU_] |1711| 
        MOVZ      AR6,AH                ; [CPU_] |1711| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1711| 
        ADDL      ACC,XAR1              ; [CPU_] |1711| 
        ADD       ACC,#557 << 0         ; [CPU_] |1711| 
        MOVL      XAR5,ACC              ; [CPU_] |1711| 
        MOVU      ACC,AR6               ; [CPU_] |1711| 
$C$DW$276	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$276, DW_AT_low_pc(0x00)
	.dwattr $C$DW$276, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$276, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |1711| 
        ; call occurs [#_SDOtoLine] ; [] |1711| 
        CMPB      AL,#0                 ; [CPU_] |1711| 
        B         $C$L75,EQ             ; [CPU_] |1711| 
        ; branchcc occurs ; [] |1711| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1713,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       T,#546                ; [CPU_] |1713| 
        MOV       *-SP[1],AL            ; [CPU_] |1713| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1713| 
        ADDL      ACC,XAR1              ; [CPU_] |1713| 
        ADDB      ACC,#28               ; [CPU_] |1713| 
        MOVL      XAR7,ACC              ; [CPU_] |1713| 
        MOV       AL,*XAR7              ; [CPU_] |1713| 
        MOV       *-SP[2],AL            ; [CPU_] |1713| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1713| 
        ADDL      ACC,XAR1              ; [CPU_] |1713| 
        ADDB      ACC,#29               ; [CPU_] |1713| 
        MOVL      XAR7,ACC              ; [CPU_] |1713| 
        MOVL      XAR4,XAR1             ; [CPU_] |1713| 
        MOV       AL,*XAR7              ; [CPU_] |1713| 
        MOV       *-SP[3],AL            ; [CPU_] |1713| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1713| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1713| 
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_failedSDO")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1713| 
        ; call occurs [#_failedSDO] ; [] |1713| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1714,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1714| 
        B         $C$L224,UNC           ; [CPU_] |1714| 
        ; branch occurs ; [] |1714| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1717,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1717| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1717| 
        ADDL      ACC,XAR1              ; [CPU_] |1717| 
        ADD       ACC,#275 << 1         ; [CPU_] |1717| 
        MOVL      XAR4,ACC              ; [CPU_] |1717| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1717| 
        B         $C$L76,EQ             ; [CPU_] |1717| 
        ; branchcc occurs ; [] |1717| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1717| 
        ADDL      ACC,XAR1              ; [CPU_] |1717| 
        MOVL      XAR4,ACC              ; [CPU_] |1717| 
        MOVB      XAR0,#32              ; [CPU_] |1717| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1717| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |1717| 
        ADDL      ACC,XAR1              ; [CPU_] |1717| 
        ADD       ACC,#275 << 1         ; [CPU_] |1717| 
        MOVL      XAR4,ACC              ; [CPU_] |1717| 
        MOVL      ACC,XAR6              ; [CPU_] |1717| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |1717| 
        B         $C$L76,EQ             ; [CPU_] |1717| 
        ; branchcc occurs ; [] |1717| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1719,column 12,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1719| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1719| 
        MOV       *-SP[3],#6830         ; [CPU_] |1719| 
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_name("_ssprintf")
	.dwattr $C$DW$278, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1719| 
        ; call occurs [#_ssprintf] ; [] |1719| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1720,column 12,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1720| 
        MOV       AL,*-SP[19]           ; [CPU_] |1720| 
        MOV       *-SP[1],AL            ; [CPU_] |1720| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1720| 
        ADDL      ACC,XAR1              ; [CPU_] |1720| 
        ADDB      ACC,#28               ; [CPU_] |1720| 
        MOVL      XAR7,ACC              ; [CPU_] |1720| 
        MOV       AL,*XAR7              ; [CPU_] |1720| 
        MOV       *-SP[2],AL            ; [CPU_] |1720| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1720| 
        ADDL      ACC,XAR1              ; [CPU_] |1720| 
        ADDB      ACC,#29               ; [CPU_] |1720| 
        MOVL      XAR7,ACC              ; [CPU_] |1720| 
        MOVL      XAR4,XAR1             ; [CPU_] |1720| 
        MOV       AH,#2048              ; [CPU_] |1720| 
        MOV       AL,*XAR7              ; [CPU_] |1720| 
        MOV       *-SP[3],AL            ; [CPU_] |1720| 
        MOV       AL,#33                ; [CPU_] |1720| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1720| 
$C$DW$279	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$279, DW_AT_low_pc(0x00)
	.dwattr $C$DW$279, DW_AT_name("_failedSDO")
	.dwattr $C$DW$279, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1720| 
        ; call occurs [#_failedSDO] ; [] |1720| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1721,column 12,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1721| 
        B         $C$L224,UNC           ; [CPU_] |1721| 
        ; branch occurs ; [] |1721| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1725,column 6,is_stmt,isa 0
        MOVB      *-SP[16],#161,UNC     ; [CPU_] |1725| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1726,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1726| 
        MOVL      XAR6,ACC              ; [CPU_] |1726| 
        MOVB      ACC,#8                ; [CPU_] |1726| 
        CMPL      ACC,XAR6              ; [CPU_] |1726| 
        B         $C$L78,LOS            ; [CPU_] |1726| 
        ; branchcc occurs ; [] |1726| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1727,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1727| 
        SUBB      XAR4,#16              ; [CPU_U] |1727| 
        MOVZ      AR4,AR4               ; [CPU_] |1727| 
        MOVL      ACC,XAR6              ; [CPU_] |1727| 
        ADDL      XAR4,ACC              ; [CPU_] |1727| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1727| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1726,column 27,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1726| 
        MOVB      ACC,#8                ; [CPU_] |1726| 
        CMPL      ACC,XAR6              ; [CPU_] |1726| 
        B         $C$L77,HI             ; [CPU_] |1726| 
        ; branchcc occurs ; [] |1726| 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1729,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1729| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1729| 
        MOVL      XAR4,XAR1             ; [CPU_] |1729| 
        SUBB      XAR5,#16              ; [CPU_U] |1729| 
        MOVZ      AR5,AR5               ; [CPU_] |1729| 
$C$DW$280	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$280, DW_AT_low_pc(0x00)
	.dwattr $C$DW$280, DW_AT_name("_sendSDO")
	.dwattr $C$DW$280, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1729| 
        ; call occurs [#_sendSDO] ; [] |1729| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1731,column 21,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1731| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1731| 
        ADDL      ACC,XAR1              ; [CPU_] |1731| 
        ADD       ACC,#565 << 0         ; [CPU_] |1731| 
        MOVL      XAR4,ACC              ; [CPU_] |1731| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1731| 
        MOVL      ACC,XAR1              ; [CPU_] |1731| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1731| 
        MOVL      XAR4,ACC              ; [CPU_] |1731| 
        MOV       AL,AR6                ; [CPU_] |1731| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1731| 
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1731| 
        ; call occurs [#_DelAlarm] ; [] |1731| 
        MOV       T,#546                ; [CPU_] |1731| 
        MOVZ      AR6,AL                ; [CPU_] |1731| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1731| 
        ADDL      ACC,XAR1              ; [CPU_] |1731| 
        ADD       ACC,#565 << 0         ; [CPU_] |1731| 
        MOVL      XAR4,ACC              ; [CPU_] |1731| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1731| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1732,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1732| 
        ADDL      ACC,XAR1              ; [CPU_] |1732| 
        MOVL      XAR4,ACC              ; [CPU_] |1732| 
        MOVB      XAR0,#24              ; [CPU_] |1732| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |1732| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1733,column 9,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1733| 
        ADDL      ACC,XAR1              ; [CPU_] |1733| 
        ADD       ACC,#283 << 1         ; [CPU_] |1733| 
        MOVL      XAR4,ACC              ; [CPU_] |1733| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1733| 
        B         $C$L223,EQ            ; [CPU_] |1733| 
        ; branchcc occurs ; [] |1733| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1733,column 41,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1733| 
        ADDL      ACC,XAR1              ; [CPU_] |1733| 
        ADD       ACC,#283 << 1         ; [CPU_] |1733| 
        MOVL      XAR4,ACC              ; [CPU_] |1733| 
        MOV       AL,*-SP[17]           ; [CPU_] |1733| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |1733| 
        MOVL      XAR4,XAR1             ; [CPU_] |1733| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_TI_call
	.dwattr $C$DW$282, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |1733| 
        ; call occurs [XAR7] ; [] |1733| 
        B         $C$L223,UNC           ; [CPU_] |1733| 
        ; branch occurs ; [] |1733| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1662,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x007f  ; [CPU_] |1662| 
        MOV       *-SP[17],AL           ; [CPU_] |1662| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1663,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#7          ; [CPU_] |1663| 
        B         $C$L81,TC             ; [CPU_] |1663| 
        ; branchcc occurs ; [] |1663| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1680,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1680| 
        ADDL      ACC,XAR1              ; [CPU_] |1680| 
        ADD       ACC,#553 << 0         ; [CPU_] |1680| 
        MOVL      XAR4,ACC              ; [CPU_] |1680| 
        MOV       AL,*-SP[17]           ; [CPU_] |1680| 
        SUB       AL,*+XAR4[0]          ; [CPU_] |1680| 
        CMPB      AL,#1                 ; [CPU_] |1680| 
        B         $C$L80,NEQ            ; [CPU_] |1680| 
        ; branchcc occurs ; [] |1680| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1681,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1681| 
        ADDL      ACC,XAR1              ; [CPU_] |1681| 
        ADD       ACC,#553 << 0         ; [CPU_] |1681| 
        MOVL      XAR4,ACC              ; [CPU_] |1681| 
        MOV       AL,*-SP[17]           ; [CPU_] |1681| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1681| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1683,column 8,is_stmt,isa 0
        ADDB      XAR2,#4               ; [CPU_] |1683| 
        MOV       AL,*-SP[5]            ; [CPU_] |1683| 
        MOVL      XAR5,XAR2             ; [CPU_] |1683| 
        MOV       *-SP[1],AL            ; [CPU_] |1683| 
        MOVL      XAR4,XAR1             ; [CPU_] |1683| 
        MOVB      ACC,#7                ; [CPU_] |1683| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |1683| 
        ; call occurs [#_SDOtoLine] ; [] |1683| 
        CMPB      AL,#0                 ; [CPU_] |1683| 
        B         $C$L80,EQ             ; [CPU_] |1683| 
        ; branchcc occurs ; [] |1683| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1685,column 9,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       T,#546                ; [CPU_] |1685| 
        MOV       *-SP[1],AL            ; [CPU_] |1685| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1685| 
        ADDL      ACC,XAR1              ; [CPU_] |1685| 
        ADDB      ACC,#28               ; [CPU_] |1685| 
        MOVL      XAR7,ACC              ; [CPU_] |1685| 
        MOV       AL,*XAR7              ; [CPU_] |1685| 
        MOV       *-SP[2],AL            ; [CPU_] |1685| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1685| 
        ADDL      ACC,XAR1              ; [CPU_] |1685| 
        ADDB      ACC,#29               ; [CPU_] |1685| 
        MOVL      XAR7,ACC              ; [CPU_] |1685| 
        MOVL      XAR4,XAR1             ; [CPU_] |1685| 
        MOV       AL,*XAR7              ; [CPU_] |1685| 
        MOV       *-SP[3],AL            ; [CPU_] |1685| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1685| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1685| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_failedSDO")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1685| 
        ; call occurs [#_failedSDO] ; [] |1685| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1686,column 9,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1686| 
        B         $C$L224,UNC           ; [CPU_] |1686| 
        ; branch occurs ; [] |1686| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1690,column 7,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        CMPB      AL,#32                ; [CPU_] |1690| 
        B         $C$L223,NEQ           ; [CPU_] |1690| 
        ; branchcc occurs ; [] |1690| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1691,column 8,is_stmt,isa 0
        MOVB      *-SP[16],#162,UNC     ; [CPU_] |1691| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1692,column 8,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1692| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1692| 
        ADDL      ACC,XAR1              ; [CPU_] |1692| 
        ADD       ACC,#553 << 0         ; [CPU_] |1692| 
        MOVL      XAR7,ACC              ; [CPU_] |1692| 
        MOV       AL,*XAR7              ; [CPU_] |1692| 
        MOV       *-SP[15],AL           ; [CPU_] |1692| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1693,column 8,is_stmt,isa 0
        MOVB      *-SP[14],#32,UNC      ; [CPU_] |1693| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1694,column 8,is_stmt,isa 0
        MOVB      AH,#0                 ; [CPU_] |1694| 
        MOV       *-SP[9],AH            ; [CPU_] |1694| 
        MOV       *-SP[10],AH           ; [CPU_] |1694| 
        MOV       *-SP[11],AH           ; [CPU_] |1694| 
        MOV       *-SP[12],AH           ; [CPU_] |1694| 
        MOV       *-SP[13],AH           ; [CPU_] |1694| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1696,column 8,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1696| 
        MOVL      XAR4,XAR1             ; [CPU_] |1696| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1696| 
        MOV       AH,*-SP[18]           ; [CPU_] |1696| 
        MOVZ      AR5,AR5               ; [CPU_] |1696| 
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_name("_sendSDO")
	.dwattr $C$DW$285, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1696| 
        ; call occurs [#_sendSDO] ; [] |1696| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1697,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1697| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1697| 
        ADDL      ACC,XAR1              ; [CPU_] |1697| 
        ADD       ACC,#553 << 0         ; [CPU_] |1697| 
        MOVL      XAR4,ACC              ; [CPU_] |1697| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1697| 
        B         $C$L223,UNC           ; [CPU_] |1697| 
        ; branch occurs ; [] |1697| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1664,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1664| 
        ADDL      ACC,XAR1              ; [CPU_] |1664| 
        ADD       ACC,#553 << 0         ; [CPU_] |1664| 
        MOVL      XAR4,ACC              ; [CPU_] |1664| 
        MOV       AL,*-SP[17]           ; [CPU_] |1664| 
        SUB       AL,*+XAR4[0]          ; [CPU_] |1664| 
        CMPB      AL,#1                 ; [CPU_] |1664| 
        B         $C$L82,NEQ            ; [CPU_] |1664| 
        ; branchcc occurs ; [] |1664| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1665,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1665| 
        ADDL      ACC,XAR1              ; [CPU_] |1665| 
        ADD       ACC,#555 << 0         ; [CPU_] |1665| 
        MOVL      XAR4,ACC              ; [CPU_] |1665| 
        MOVB      *+XAR4[0],#2,UNC      ; [CPU_] |1665| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1666,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1666| 
        ADDL      ACC,XAR1              ; [CPU_] |1666| 
        ADD       ACC,#553 << 0         ; [CPU_] |1666| 
        MOVL      XAR4,ACC              ; [CPU_] |1666| 
        MOV       AL,*-SP[17]           ; [CPU_] |1666| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1666| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1668,column 8,is_stmt,isa 0
        MOVL      XAR7,XAR2             ; [CPU_] |1668| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1668| 
        ADDL      ACC,XAR1              ; [CPU_] |1668| 
        ADD       ACC,#139 << 2         ; [CPU_] |1668| 
        MOVL      XAR4,ACC              ; [CPU_] |1668| 
        ADDB      XAR7,#3               ; [CPU_] |1668| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1668| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1671,column 7,is_stmt,isa 0
        MOVB      *-SP[16],#162,UNC     ; [CPU_] |1671| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1672,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1672| 
        ADDL      ACC,XAR1              ; [CPU_] |1672| 
        ADD       ACC,#553 << 0         ; [CPU_] |1672| 
        MOVL      XAR7,ACC              ; [CPU_] |1672| 
        MOV       AL,*XAR7              ; [CPU_] |1672| 
        MOV       *-SP[15],AL           ; [CPU_] |1672| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1673,column 7,is_stmt,isa 0
        MOVB      *-SP[14],#32,UNC      ; [CPU_] |1673| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1674,column 7,is_stmt,isa 0
        MOVB      AH,#0                 ; [CPU_] |1674| 
        MOV       *-SP[9],AH            ; [CPU_] |1674| 
        MOV       *-SP[10],AH           ; [CPU_] |1674| 
        MOV       *-SP[11],AH           ; [CPU_] |1674| 
        MOV       *-SP[12],AH           ; [CPU_] |1674| 
        MOV       *-SP[13],AH           ; [CPU_] |1674| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1676,column 7,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1676| 
        MOVL      XAR4,XAR1             ; [CPU_] |1676| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1676| 
        MOV       AH,*-SP[18]           ; [CPU_] |1676| 
        MOVZ      AR5,AR5               ; [CPU_] |1676| 
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_name("_sendSDO")
	.dwattr $C$DW$286, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1676| 
        ; call occurs [#_sendSDO] ; [] |1676| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1677,column 25,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1677| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1677| 
        ADDL      ACC,XAR1              ; [CPU_] |1677| 
        ADD       ACC,#553 << 0         ; [CPU_] |1677| 
        MOVL      XAR4,ACC              ; [CPU_] |1677| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1677| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1678,column 6,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1678| 
        ; branch occurs ; [] |1678| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1517,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L96,NEQ            ; [CPU_] |1517| 
        ; branchcc occurs ; [] |1517| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1553,column 10,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1553| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1553| 
        ADDL      ACC,XAR1              ; [CPU_] |1553| 
        ADD       ACC,#555 << 0         ; [CPU_] |1553| 
        MOVL      XAR4,ACC              ; [CPU_] |1553| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1553| 
        CMPB      AL,#1                 ; [CPU_] |1553| 
        B         $C$L91,EQ             ; [CPU_] |1553| 
        ; branchcc occurs ; [] |1553| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1595,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1595| 
        ADDL      ACC,XAR1              ; [CPU_] |1595| 
        ADD       ACC,#555 << 0         ; [CPU_] |1595| 
        MOVL      XAR4,ACC              ; [CPU_] |1595| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1595| 
        CMPB      AL,#2                 ; [CPU_] |1595| 
        B         $C$L223,NEQ           ; [CPU_] |1595| 
        ; branchcc occurs ; [] |1595| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1598,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |1598| 
        B         $C$L84,TC             ; [CPU_] |1598| 
        ; branchcc occurs ; [] |1598| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1599,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1599| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1599| 
        MOV       *-SP[3],#6829         ; [CPU_] |1599| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("_ssprintf")
	.dwattr $C$DW$287, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1599| 
        ; call occurs [#_ssprintf] ; [] |1599| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1600,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1600| 
        MOV       AH,#2048              ; [CPU_] |1600| 
        MOVL      XAR4,XAR1             ; [CPU_] |1600| 
        MOV       *-SP[2],#0            ; [CPU_] |1600| 
        MOV       AL,#33                ; [CPU_] |1600| 
        MOV       *-SP[3],#0            ; [CPU_] |1600| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1600| 
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_name("_failedSDO")
	.dwattr $C$DW$288, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1600| 
        ; call occurs [#_failedSDO] ; [] |1600| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1601,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1601| 
        B         $C$L224,UNC           ; [CPU_] |1601| 
        ; branch occurs ; [] |1601| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1603,column 12,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1603| 
        ADDL      ACC,XAR1              ; [CPU_] |1603| 
        ADD       ACC,#565 << 0         ; [CPU_] |1603| 
        MOVL      XAR4,ACC              ; [CPU_] |1603| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1603| 
        B         $C$L85,EQ             ; [CPU_] |1603| 
        ; branchcc occurs ; [] |1603| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1603| 
        ADDL      ACC,XAR1              ; [CPU_] |1603| 
        ADD       ACC,#565 << 0         ; [CPU_] |1603| 
        MOVL      XAR4,ACC              ; [CPU_] |1603| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1603| 
        MOVL      ACC,XAR1              ; [CPU_] |1603| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1603| 
        MOVL      XAR4,ACC              ; [CPU_] |1603| 
        MOV       AL,AR6                ; [CPU_] |1603| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1603| 
$C$DW$289	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$289, DW_AT_low_pc(0x00)
	.dwattr $C$DW$289, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$289, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1603| 
        ; call occurs [#_DelAlarm] ; [] |1603| 
        MOV       T,#546                ; [CPU_] |1603| 
        MOVZ      AR6,AL                ; [CPU_] |1603| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1603| 
        ADDL      ACC,XAR1              ; [CPU_] |1603| 
        ADD       ACC,#565 << 0         ; [CPU_] |1603| 
        MOVL      XAR4,ACC              ; [CPU_] |1603| 
        MOVL      XAR5,#50880           ; [CPU_U] |1603| 
        MOVB      XAR7,#0               ; [CPU_] |1603| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1603| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1603| 
        MOVL      XAR4,XAR1             ; [CPU_] |1603| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1603| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1603| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1603| 
$C$DW$290	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$290, DW_AT_low_pc(0x00)
	.dwattr $C$DW$290, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$290, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1603| 
        ; call occurs [#_SetAlarm] ; [] |1603| 
        MOV       T,#546                ; [CPU_] |1603| 
        MOVZ      AR6,AL                ; [CPU_] |1603| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1603| 
        ADDL      ACC,XAR1              ; [CPU_] |1603| 
        ADD       ACC,#565 << 0         ; [CPU_] |1603| 
        MOVL      XAR4,ACC              ; [CPU_] |1603| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1603| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1604,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x001c  ; [CPU_] |1604| 
        LSR       AL,2                  ; [CPU_] |1604| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1606,column 6,is_stmt,isa 0
        MOV       AH,*-SP[5]            ; [CPU_] |1606| 
        MOV       *-SP[1],AH            ; [CPU_] |1606| 
        MOVB      AH,#7                 ; [CPU_] |1606| 
        MOVL      XAR4,XAR1             ; [CPU_] |1606| 
        SUB       AH,AL                 ; [CPU_] |1606| 
        MOVZ      AR6,AH                ; [CPU_] |1606| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1606| 
        ADDL      ACC,XAR1              ; [CPU_] |1606| 
        ADD       ACC,#557 << 0         ; [CPU_] |1606| 
        MOVL      XAR5,ACC              ; [CPU_] |1606| 
        MOVU      ACC,AR6               ; [CPU_] |1606| 
$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |1606| 
        ; call occurs [#_SDOtoLine] ; [] |1606| 
        CMPB      AL,#0                 ; [CPU_] |1606| 
        B         $C$L86,EQ             ; [CPU_] |1606| 
        ; branchcc occurs ; [] |1606| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1608,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       T,#546                ; [CPU_] |1608| 
        MOV       *-SP[1],AL            ; [CPU_] |1608| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1608| 
        ADDL      ACC,XAR1              ; [CPU_] |1608| 
        ADDB      ACC,#28               ; [CPU_] |1608| 
        MOVL      XAR7,ACC              ; [CPU_] |1608| 
        MOV       AL,*XAR7              ; [CPU_] |1608| 
        MOV       *-SP[2],AL            ; [CPU_] |1608| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1608| 
        ADDL      ACC,XAR1              ; [CPU_] |1608| 
        ADDB      ACC,#29               ; [CPU_] |1608| 
        MOVL      XAR7,ACC              ; [CPU_] |1608| 
        MOVL      XAR4,XAR1             ; [CPU_] |1608| 
        MOV       AL,*XAR7              ; [CPU_] |1608| 
        MOV       *-SP[3],AL            ; [CPU_] |1608| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1608| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1608| 
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_name("_failedSDO")
	.dwattr $C$DW$292, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1608| 
        ; call occurs [#_failedSDO] ; [] |1608| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1609,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1609| 
        B         $C$L224,UNC           ; [CPU_] |1609| 
        ; branch occurs ; [] |1609| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1612,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1612| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1612| 
        ADDL      ACC,XAR1              ; [CPU_] |1612| 
        ADD       ACC,#275 << 1         ; [CPU_] |1612| 
        MOVL      XAR4,ACC              ; [CPU_] |1612| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1612| 
        B         $C$L87,EQ             ; [CPU_] |1612| 
        ; branchcc occurs ; [] |1612| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1612| 
        ADDL      ACC,XAR1              ; [CPU_] |1612| 
        MOVL      XAR4,ACC              ; [CPU_] |1612| 
        MOVB      XAR0,#32              ; [CPU_] |1612| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1612| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |1612| 
        ADDL      ACC,XAR1              ; [CPU_] |1612| 
        ADD       ACC,#275 << 1         ; [CPU_] |1612| 
        MOVL      XAR4,ACC              ; [CPU_] |1612| 
        MOVL      ACC,XAR6              ; [CPU_] |1612| 
        CMPL      ACC,*+XAR4[0]         ; [CPU_] |1612| 
        B         $C$L87,EQ             ; [CPU_] |1612| 
        ; branchcc occurs ; [] |1612| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1614,column 12,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1614| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1614| 
        MOV       *-SP[3],#6830         ; [CPU_] |1614| 
$C$DW$293	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$293, DW_AT_low_pc(0x00)
	.dwattr $C$DW$293, DW_AT_name("_ssprintf")
	.dwattr $C$DW$293, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1614| 
        ; call occurs [#_ssprintf] ; [] |1614| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1615,column 12,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1615| 
        MOV       AL,*-SP[19]           ; [CPU_] |1615| 
        MOV       *-SP[1],AL            ; [CPU_] |1615| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1615| 
        ADDL      ACC,XAR1              ; [CPU_] |1615| 
        ADDB      ACC,#28               ; [CPU_] |1615| 
        MOVL      XAR7,ACC              ; [CPU_] |1615| 
        MOV       AL,*XAR7              ; [CPU_] |1615| 
        MOV       *-SP[2],AL            ; [CPU_] |1615| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1615| 
        ADDL      ACC,XAR1              ; [CPU_] |1615| 
        ADDB      ACC,#29               ; [CPU_] |1615| 
        MOVL      XAR7,ACC              ; [CPU_] |1615| 
        MOVL      XAR4,XAR1             ; [CPU_] |1615| 
        MOV       AH,#2048              ; [CPU_] |1615| 
        MOV       AL,*XAR7              ; [CPU_] |1615| 
        MOV       *-SP[3],AL            ; [CPU_] |1615| 
        MOV       AL,#33                ; [CPU_] |1615| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1615| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_failedSDO")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1615| 
        ; call occurs [#_failedSDO] ; [] |1615| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1616,column 12,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1616| 
        B         $C$L224,UNC           ; [CPU_] |1616| 
        ; branch occurs ; [] |1616| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1620,column 6,is_stmt,isa 0
        MOVB      *-SP[16],#161,UNC     ; [CPU_] |1620| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1621,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1621| 
        MOVL      XAR6,ACC              ; [CPU_] |1621| 
        MOVB      ACC,#8                ; [CPU_] |1621| 
        CMPL      ACC,XAR6              ; [CPU_] |1621| 
        B         $C$L89,LOS            ; [CPU_] |1621| 
        ; branchcc occurs ; [] |1621| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1622,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1622| 
        SUBB      XAR4,#16              ; [CPU_U] |1622| 
        MOVZ      AR4,AR4               ; [CPU_] |1622| 
        MOVL      ACC,XAR6              ; [CPU_] |1622| 
        ADDL      XAR4,ACC              ; [CPU_] |1622| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1622| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1621,column 27,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1621| 
        MOVB      ACC,#8                ; [CPU_] |1621| 
        CMPL      ACC,XAR6              ; [CPU_] |1621| 
        B         $C$L88,HI             ; [CPU_] |1621| 
        ; branchcc occurs ; [] |1621| 
$C$L89:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1624,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1624| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1624| 
        MOVL      XAR4,XAR1             ; [CPU_] |1624| 
        SUBB      XAR5,#16              ; [CPU_U] |1624| 
        MOVZ      AR5,AR5               ; [CPU_] |1624| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_sendSDO")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1624| 
        ; call occurs [#_sendSDO] ; [] |1624| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1626,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1626| 
        MOV       AL,*-SP[5]            ; [CPU_] |1626| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_SDOlineToObjdict")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_SDOlineToObjdict    ; [CPU_] |1626| 
        ; call occurs [#_SDOlineToObjdict] ; [] |1626| 
        MOVL      XAR2,ACC              ; [CPU_] |1626| 
        TEST      ACC                   ; [CPU_] |1626| 
        B         $C$L90,EQ             ; [CPU_] |1626| 
        ; branchcc occurs ; [] |1626| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1628,column 7,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1628| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1628| 
        MOV       *-SP[3],#6831         ; [CPU_] |1628| 
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("_ssprintf")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1628| 
        ; call occurs [#_ssprintf] ; [] |1628| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1629,column 7,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1629| 
        MOV       AL,*-SP[19]           ; [CPU_] |1629| 
        MOV       *-SP[1],AL            ; [CPU_] |1629| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1629| 
        ADDL      ACC,XAR1              ; [CPU_] |1629| 
        ADDB      ACC,#28               ; [CPU_] |1629| 
        MOVL      XAR7,ACC              ; [CPU_] |1629| 
        MOV       AL,*XAR7              ; [CPU_] |1629| 
        MOV       *-SP[2],AL            ; [CPU_] |1629| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1629| 
        ADDL      ACC,XAR1              ; [CPU_] |1629| 
        ADDB      ACC,#29               ; [CPU_] |1629| 
        MOVL      XAR7,ACC              ; [CPU_] |1629| 
        MOVL      XAR4,XAR1             ; [CPU_] |1629| 
        MOV       AL,*XAR7              ; [CPU_] |1629| 
        MOV       *-SP[3],AL            ; [CPU_] |1629| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1629| 
        MOVL      ACC,XAR2              ; [CPU_] |1629| 
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_name("_failedSDO")
	.dwattr $C$DW$298, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1629| 
        ; call occurs [#_failedSDO] ; [] |1629| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1630,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1630| 
        B         $C$L224,UNC           ; [CPU_] |1630| 
        ; branch occurs ; [] |1630| 
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1633,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1633| 
        MOV       AL,*-SP[5]            ; [CPU_] |1633| 
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$299, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1633| 
        ; call occurs [#_resetSDOline] ; [] |1633| 
        B         $C$L223,UNC           ; [CPU_] |1633| 
        ; branch occurs ; [] |1633| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1555,column 12,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1555| 
        ADDL      ACC,XAR1              ; [CPU_] |1555| 
        ADD       ACC,#565 << 0         ; [CPU_] |1555| 
        MOVL      XAR4,ACC              ; [CPU_] |1555| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1555| 
        B         $C$L92,EQ             ; [CPU_] |1555| 
        ; branchcc occurs ; [] |1555| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1555| 
        ADDL      ACC,XAR1              ; [CPU_] |1555| 
        ADD       ACC,#565 << 0         ; [CPU_] |1555| 
        MOVL      XAR4,ACC              ; [CPU_] |1555| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1555| 
        MOVL      ACC,XAR1              ; [CPU_] |1555| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1555| 
        MOVL      XAR4,ACC              ; [CPU_] |1555| 
        MOV       AL,AR6                ; [CPU_] |1555| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1555| 
$C$DW$300	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$300, DW_AT_low_pc(0x00)
	.dwattr $C$DW$300, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$300, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1555| 
        ; call occurs [#_DelAlarm] ; [] |1555| 
        MOV       T,#546                ; [CPU_] |1555| 
        MOVZ      AR6,AL                ; [CPU_] |1555| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1555| 
        ADDL      ACC,XAR1              ; [CPU_] |1555| 
        ADD       ACC,#565 << 0         ; [CPU_] |1555| 
        MOVL      XAR4,ACC              ; [CPU_] |1555| 
        MOVL      XAR5,#50880           ; [CPU_U] |1555| 
        MOVB      XAR7,#0               ; [CPU_] |1555| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1555| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1555| 
        MOVL      XAR4,XAR1             ; [CPU_] |1555| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1555| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1555| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1555| 
$C$DW$301	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$301, DW_AT_low_pc(0x00)
	.dwattr $C$DW$301, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$301, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1555| 
        ; call occurs [#_SetAlarm] ; [] |1555| 
        MOV       T,#546                ; [CPU_] |1555| 
        MOVZ      AR6,AL                ; [CPU_] |1555| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1555| 
        ADDL      ACC,XAR1              ; [CPU_] |1555| 
        ADD       ACC,#565 << 0         ; [CPU_] |1555| 
        MOVL      XAR4,ACC              ; [CPU_] |1555| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1555| 
$C$L92:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1556,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x007f  ; [CPU_] |1556| 
        MOV       *-SP[17],AL           ; [CPU_] |1556| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1557,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#7          ; [CPU_] |1557| 
        B         $C$L94,TC             ; [CPU_] |1557| 
        ; branchcc occurs ; [] |1557| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1575,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1575| 
        ADDL      ACC,XAR1              ; [CPU_] |1575| 
        ADD       ACC,#553 << 0         ; [CPU_] |1575| 
        MOVL      XAR4,ACC              ; [CPU_] |1575| 
        MOV       AL,*-SP[17]           ; [CPU_] |1575| 
        SUB       AL,*+XAR4[0]          ; [CPU_] |1575| 
        CMPB      AL,#1                 ; [CPU_] |1575| 
        B         $C$L93,NEQ            ; [CPU_] |1575| 
        ; branchcc occurs ; [] |1575| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1576,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1576| 
        ADDL      ACC,XAR1              ; [CPU_] |1576| 
        ADD       ACC,#553 << 0         ; [CPU_] |1576| 
        MOVL      XAR4,ACC              ; [CPU_] |1576| 
        MOV       AL,*-SP[17]           ; [CPU_] |1576| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1576| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1578,column 8,is_stmt,isa 0
        ADDB      XAR2,#4               ; [CPU_] |1578| 
        MOV       AL,*-SP[5]            ; [CPU_] |1578| 
        MOVL      XAR5,XAR2             ; [CPU_] |1578| 
        MOV       *-SP[1],AL            ; [CPU_] |1578| 
        MOVL      XAR4,XAR1             ; [CPU_] |1578| 
        MOVB      ACC,#7                ; [CPU_] |1578| 
$C$DW$302	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$302, DW_AT_low_pc(0x00)
	.dwattr $C$DW$302, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$302, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |1578| 
        ; call occurs [#_SDOtoLine] ; [] |1578| 
        CMPB      AL,#0                 ; [CPU_] |1578| 
        B         $C$L93,EQ             ; [CPU_] |1578| 
        ; branchcc occurs ; [] |1578| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1580,column 9,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       T,#546                ; [CPU_] |1580| 
        MOV       *-SP[1],AL            ; [CPU_] |1580| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1580| 
        ADDL      ACC,XAR1              ; [CPU_] |1580| 
        ADDB      ACC,#28               ; [CPU_] |1580| 
        MOVL      XAR7,ACC              ; [CPU_] |1580| 
        MOV       AL,*XAR7              ; [CPU_] |1580| 
        MOV       *-SP[2],AL            ; [CPU_] |1580| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1580| 
        ADDL      ACC,XAR1              ; [CPU_] |1580| 
        ADDB      ACC,#29               ; [CPU_] |1580| 
        MOVL      XAR7,ACC              ; [CPU_] |1580| 
        MOVL      XAR4,XAR1             ; [CPU_] |1580| 
        MOV       AL,*XAR7              ; [CPU_] |1580| 
        MOV       *-SP[3],AL            ; [CPU_] |1580| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1580| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1580| 
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_name("_failedSDO")
	.dwattr $C$DW$303, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1580| 
        ; call occurs [#_failedSDO] ; [] |1580| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1581,column 9,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1581| 
        B         $C$L224,UNC           ; [CPU_] |1581| 
        ; branch occurs ; [] |1581| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1584,column 7,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        CMPB      AL,#32                ; [CPU_] |1584| 
        B         $C$L223,NEQ           ; [CPU_] |1584| 
        ; branchcc occurs ; [] |1584| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1585,column 8,is_stmt,isa 0
        MOVB      *-SP[16],#162,UNC     ; [CPU_] |1585| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1586,column 8,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1586| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1586| 
        ADDL      ACC,XAR1              ; [CPU_] |1586| 
        ADD       ACC,#553 << 0         ; [CPU_] |1586| 
        MOVL      XAR7,ACC              ; [CPU_] |1586| 
        MOV       AL,*XAR7              ; [CPU_] |1586| 
        MOV       *-SP[15],AL           ; [CPU_] |1586| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1587,column 8,is_stmt,isa 0
        MOVB      *-SP[14],#32,UNC      ; [CPU_] |1587| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1588,column 8,is_stmt,isa 0
        MOVB      AH,#0                 ; [CPU_] |1588| 
        MOV       *-SP[9],AH            ; [CPU_] |1588| 
        MOV       *-SP[10],AH           ; [CPU_] |1588| 
        MOV       *-SP[11],AH           ; [CPU_] |1588| 
        MOV       *-SP[12],AH           ; [CPU_] |1588| 
        MOV       *-SP[13],AH           ; [CPU_] |1588| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1590,column 8,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1590| 
        MOVL      XAR4,XAR1             ; [CPU_] |1590| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1590| 
        MOV       AH,*-SP[18]           ; [CPU_] |1590| 
        MOVZ      AR5,AR5               ; [CPU_] |1590| 
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_name("_sendSDO")
	.dwattr $C$DW$304, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1590| 
        ; call occurs [#_sendSDO] ; [] |1590| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1591,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1591| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1591| 
        ADDL      ACC,XAR1              ; [CPU_] |1591| 
        ADD       ACC,#553 << 0         ; [CPU_] |1591| 
        MOVL      XAR4,ACC              ; [CPU_] |1591| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1591| 
        B         $C$L223,UNC           ; [CPU_] |1591| 
        ; branch occurs ; [] |1591| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1559,column 10,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1559| 
        ADDL      ACC,XAR1              ; [CPU_] |1559| 
        ADD       ACC,#553 << 0         ; [CPU_] |1559| 
        MOVL      XAR4,ACC              ; [CPU_] |1559| 
        MOV       AL,*-SP[17]           ; [CPU_] |1559| 
        SUB       AL,*+XAR4[0]          ; [CPU_] |1559| 
        CMPB      AL,#1                 ; [CPU_] |1559| 
        B         $C$L95,NEQ            ; [CPU_] |1559| 
        ; branchcc occurs ; [] |1559| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1560,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1560| 
        ADDL      ACC,XAR1              ; [CPU_] |1560| 
        ADD       ACC,#555 << 0         ; [CPU_] |1560| 
        MOVL      XAR4,ACC              ; [CPU_] |1560| 
        MOVB      *+XAR4[0],#2,UNC      ; [CPU_] |1560| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1561,column 8,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1561| 
        ADDL      ACC,XAR1              ; [CPU_] |1561| 
        ADD       ACC,#553 << 0         ; [CPU_] |1561| 
        MOVL      XAR4,ACC              ; [CPU_] |1561| 
        MOV       AL,*-SP[17]           ; [CPU_] |1561| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1561| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1563,column 8,is_stmt,isa 0
        MOVL      XAR7,XAR2             ; [CPU_] |1563| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1563| 
        ADDL      ACC,XAR1              ; [CPU_] |1563| 
        ADD       ACC,#139 << 2         ; [CPU_] |1563| 
        MOVL      XAR4,ACC              ; [CPU_] |1563| 
        ADDB      XAR7,#3               ; [CPU_] |1563| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1563| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1566,column 7,is_stmt,isa 0
        MOVB      *-SP[16],#162,UNC     ; [CPU_] |1566| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1567,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1567| 
        ADDL      ACC,XAR1              ; [CPU_] |1567| 
        ADD       ACC,#553 << 0         ; [CPU_] |1567| 
        MOVL      XAR7,ACC              ; [CPU_] |1567| 
        MOV       AL,*XAR7              ; [CPU_] |1567| 
        MOV       *-SP[15],AL           ; [CPU_] |1567| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1568,column 7,is_stmt,isa 0
        MOVB      *-SP[14],#32,UNC      ; [CPU_] |1568| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1569,column 7,is_stmt,isa 0
        MOVB      AH,#0                 ; [CPU_] |1569| 
        MOV       *-SP[9],AH            ; [CPU_] |1569| 
        MOV       *-SP[10],AH           ; [CPU_] |1569| 
        MOV       *-SP[11],AH           ; [CPU_] |1569| 
        MOV       *-SP[12],AH           ; [CPU_] |1569| 
        MOV       *-SP[13],AH           ; [CPU_] |1569| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1571,column 7,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1571| 
        MOVL      XAR4,XAR1             ; [CPU_] |1571| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1571| 
        MOV       AH,*-SP[18]           ; [CPU_] |1571| 
        MOVZ      AR5,AR5               ; [CPU_] |1571| 
$C$DW$305	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$305, DW_AT_low_pc(0x00)
	.dwattr $C$DW$305, DW_AT_name("_sendSDO")
	.dwattr $C$DW$305, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1571| 
        ; call occurs [#_sendSDO] ; [] |1571| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1572,column 25,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1572| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1572| 
        ADDL      ACC,XAR1              ; [CPU_] |1572| 
        ADD       ACC,#553 << 0         ; [CPU_] |1572| 
        MOVL      XAR4,ACC              ; [CPU_] |1572| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1572| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1573,column 6,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1573| 
        ; branch occurs ; [] |1573| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1519,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |1519| 
        B         $C$L97,NTC            ; [CPU_] |1519| 
        ; branchcc occurs ; [] |1519| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1521,column 13,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1521| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1521| 
        MOV       *-SP[3],#6828         ; [CPU_] |1521| 
$C$DW$306	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$306, DW_AT_low_pc(0x00)
	.dwattr $C$DW$306, DW_AT_name("_ssprintf")
	.dwattr $C$DW$306, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1521| 
        ; call occurs [#_ssprintf] ; [] |1521| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1522,column 13,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1522| 
        MOV       AH,#2048              ; [CPU_] |1522| 
        MOVL      XAR4,XAR1             ; [CPU_] |1522| 
        MOV       *-SP[2],#0            ; [CPU_] |1522| 
        MOV       AL,#33                ; [CPU_] |1522| 
        MOV       *-SP[3],#0            ; [CPU_] |1522| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1522| 
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_name("_failedSDO")
	.dwattr $C$DW$307, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1522| 
        ; call occurs [#_failedSDO] ; [] |1522| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1523,column 13,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1523| 
        B         $C$L224,UNC           ; [CPU_] |1523| 
        ; branch occurs ; [] |1523| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1525,column 6,is_stmt,isa 0
        MOV       ACC,*+XAR2[5] << #8   ; [CPU_] |1525| 
        OR        AL,*+XAR2[4]          ; [CPU_] |1525| 
        MOVZ      AR3,AL                ; [CPU_] |1525| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1526,column 6,is_stmt,isa 0
        MOV       AL,*+XAR2[6]          ; [CPU_] |1526| 
        MOV       *-SP[20],AL           ; [CPU_] |1526| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1532,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1532| 
        MOVL      XAR4,XAR1             ; [CPU_] |1532| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#5               ; [CPU_U] |1532| 
        MOVZ      AR5,AR5               ; [CPU_] |1532| 
$C$DW$308	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$308, DW_AT_low_pc(0x00)
	.dwattr $C$DW$308, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$308, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |1532| 
        ; call occurs [#_getSDOfreeLine] ; [] |1532| 
        CMPB      AL,#0                 ; [CPU_] |1532| 
        B         $C$L98,EQ             ; [CPU_] |1532| 
        ; branchcc occurs ; [] |1532| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1534,column 7,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1534| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1534| 
        MOV       *-SP[3],#6793         ; [CPU_] |1534| 
$C$DW$309	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$309, DW_AT_low_pc(0x00)
	.dwattr $C$DW$309, DW_AT_name("_ssprintf")
	.dwattr $C$DW$309, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1534| 
        ; call occurs [#_ssprintf] ; [] |1534| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1535,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1535| 
        MOV       AH,#2048              ; [CPU_] |1535| 
        MOVL      XAR4,XAR1             ; [CPU_] |1535| 
        MOV       *-SP[2],AR3           ; [CPU_] |1535| 
        MOV       AL,*-SP[20]           ; [CPU_] |1535| 
        MOV       *-SP[3],AL            ; [CPU_] |1535| 
        MOV       AL,#33                ; [CPU_] |1535| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1535| 
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_name("_failedSDO")
	.dwattr $C$DW$310, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1535| 
        ; call occurs [#_failedSDO] ; [] |1535| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1536,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1536| 
        B         $C$L224,UNC           ; [CPU_] |1536| 
        ; branch occurs ; [] |1536| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1538,column 6,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1538| 
        MOVB      *-SP[2],#4,UNC        ; [CPU_] |1538| 
        MOVL      XAR4,XAR1             ; [CPU_] |1538| 
        MOVZ      AR5,AR3               ; [CPU_] |1538| 
        MOV       AH,*-SP[18]           ; [CPU_] |1538| 
        MOV       AL,*-SP[5]            ; [CPU_] |1538| 
$C$DW$311	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$311, DW_AT_low_pc(0x00)
	.dwattr $C$DW$311, DW_AT_name("_initSDOline")
	.dwattr $C$DW$311, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |1538| 
        ; call occurs [#_initSDOline] ; [] |1538| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1539,column 21,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1539| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1539| 
        ADDL      ACC,XAR1              ; [CPU_] |1539| 
        ADD       ACC,#555 << 0         ; [CPU_] |1539| 
        MOVL      XAR4,ACC              ; [CPU_] |1539| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |1539| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1540,column 21,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1540| 
        ADDL      ACC,XAR1              ; [CPU_] |1540| 
        ADD       ACC,#273 << 1         ; [CPU_] |1540| 
        MOVL      XAR4,ACC              ; [CPU_] |1540| 
        AND       AL,*+XAR2[3],#0x0004  ; [CPU_] |1540| 
        LSR       AL,2                  ; [CPU_] |1540| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1540| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1541,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#1          ; [CPU_] |1541| 
        B         $C$L99,NTC            ; [CPU_] |1541| 
        ; branchcc occurs ; [] |1541| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1542,column 22,is_stmt,isa 0
        MOVB      XAR0,#10              ; [CPU_] |1542| 
        MOVZ      AR6,*+XAR2[AR0]       ; [CPU_] |1542| 
        MOV       T,#24                 ; [CPU_] |1542| 
        MOVL      ACC,XAR6              ; [CPU_] |1542| 
        LSLL      ACC,T                 ; [CPU_] |1542| 
        ADDU      ACC,*+XAR2[7]         ; [CPU_] |1542| 
        MOVL      XAR6,ACC              ; [CPU_] |1542| 
        CLRC      SXM                   ; [CPU_] 
        MOVB      XAR0,#9               ; [CPU_] |1542| 
        MOV       ACC,*+XAR2[AR0] << 16 ; [CPU_] |1542| 
        ADDL      ACC,XAR6              ; [CPU_] |1542| 
        MOVL      XAR7,ACC              ; [CPU_] |1542| 
        MOVB      XAR0,#8               ; [CPU_] |1542| 
        MOV       T,#546                ; [CPU_] |1542| 
        MOV       ACC,*+XAR2[AR0] << 8  ; [CPU_] |1542| 
        ADDL      ACC,XAR7              ; [CPU_] |1542| 
        MOVL      XAR6,ACC              ; [CPU_] |1542| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1542| 
        ADDL      ACC,XAR1              ; [CPU_] |1542| 
        ADD       ACC,#275 << 1         ; [CPU_] |1542| 
        MOVL      XAR4,ACC              ; [CPU_] |1542| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1542| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1543,column 21,is_stmt,isa 0
        MOVB      *-SP[16],#160,UNC     ; [CPU_] |1543| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1544,column 6,is_stmt,isa 0
        MOV       *-SP[15],AR3          ; [CPU_] |1544| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1545,column 6,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1545| 
        LSR       AL,8                  ; [CPU_] |1545| 
        MOV       *-SP[14],AL           ; [CPU_] |1545| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1546,column 6,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[13],AL           ; [CPU_] |1546| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1547,column 6,is_stmt,isa 0
        MOVB      *-SP[12],#32,UNC      ; [CPU_] |1547| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1548,column 6,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1548| 
        MOV       *-SP[9],AL            ; [CPU_] |1548| 
        MOV       *-SP[10],AL           ; [CPU_] |1548| 
        MOV       *-SP[11],AL           ; [CPU_] |1548| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1550,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1550| 
        MOV       AH,*-SP[18]           ; [CPU_] |1550| 
        MOVL      XAR4,XAR1             ; [CPU_] |1550| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1550| 
        MOVZ      AR5,AR5               ; [CPU_] |1550| 
$C$DW$312	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$312, DW_AT_low_pc(0x00)
	.dwattr $C$DW$312, DW_AT_name("_sendSDO")
	.dwattr $C$DW$312, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1550| 
        ; call occurs [#_sendSDO] ; [] |1550| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1551,column 5,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1551| 
        ; branch occurs ; [] |1551| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1284,column 4,is_stmt,isa 0
        AND       AH,*+XAR2[3],#0x0003  ; [CPU_] |1284| 
        MOV       *-SP[21],AH           ; [CPU_] |1284| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1285,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |1285| 
        B         $C$L118,EQ            ; [CPU_] |1285| 
        ; branchcc occurs ; [] |1285| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1428,column 17,is_stmt,isa 0
        MOV       AH,*-SP[21]           ; [CPU_] 
        AND       AH,AH,#0xfffd         ; [CPU_] |1428| 
        B         $C$L115,NEQ           ; [CPU_] |1428| 
        ; branchcc occurs ; [] |1428| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1430,column 21,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L101,NEQ           ; [CPU_] |1430| 
        ; branchcc occurs ; [] |1430| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1431,column 25,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1431| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1431| 
        ADDL      ACC,XAR1              ; [CPU_] |1431| 
        MOVL      XAR4,ACC              ; [CPU_] |1431| 
        MOVB      XAR6,#0               ; [CPU_] |1431| 
        MOVB      XAR0,#24              ; [CPU_] |1431| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1431| 
        CMPB      AL,#4                 ; [CPU_] |1431| 
        B         $C$L101,EQ            ; [CPU_] |1431| 
        ; branchcc occurs ; [] |1431| 
        MOVB      XAR6,#1               ; [CPU_] |1431| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1432,column 21,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L102,EQ            ; [CPU_] |1432| 
        ; branchcc occurs ; [] |1432| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1433,column 25,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1433| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1433| 
        MOV       *-SP[3],#6826         ; [CPU_] |1433| 
$C$DW$313	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$313, DW_AT_low_pc(0x00)
	.dwattr $C$DW$313, DW_AT_name("_ssprintf")
	.dwattr $C$DW$313, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1433| 
        ; call occurs [#_ssprintf] ; [] |1433| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1434,column 25,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1434| 
        MOV       AH,#2048              ; [CPU_] |1434| 
        MOVL      XAR4,XAR1             ; [CPU_] |1434| 
        MOV       *-SP[2],#0            ; [CPU_] |1434| 
        MOV       AL,#33                ; [CPU_] |1434| 
        MOV       *-SP[3],#0            ; [CPU_] |1434| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1434| 
$C$DW$314	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$314, DW_AT_low_pc(0x00)
	.dwattr $C$DW$314, DW_AT_name("_failedSDO")
	.dwattr $C$DW$314, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1434| 
        ; call occurs [#_failedSDO] ; [] |1434| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1435,column 25,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1435| 
        B         $C$L224,UNC           ; [CPU_] |1435| 
        ; branch occurs ; [] |1435| 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1438,column 21,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1438| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1438| 
        ADDL      ACC,XAR1              ; [CPU_] |1438| 
        ADD       ACC,#565 << 0         ; [CPU_] |1438| 
        MOVL      XAR4,ACC              ; [CPU_] |1438| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1438| 
        B         $C$L103,EQ            ; [CPU_] |1438| 
        ; branchcc occurs ; [] |1438| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1438| 
        ADDL      ACC,XAR1              ; [CPU_] |1438| 
        ADD       ACC,#565 << 0         ; [CPU_] |1438| 
        MOVL      XAR4,ACC              ; [CPU_] |1438| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1438| 
        MOVL      ACC,XAR1              ; [CPU_] |1438| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1438| 
        MOVL      XAR4,ACC              ; [CPU_] |1438| 
        MOV       AL,AR6                ; [CPU_] |1438| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1438| 
$C$DW$315	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$315, DW_AT_low_pc(0x00)
	.dwattr $C$DW$315, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$315, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1438| 
        ; call occurs [#_DelAlarm] ; [] |1438| 
        MOV       T,#546                ; [CPU_] |1438| 
        MOVZ      AR6,AL                ; [CPU_] |1438| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1438| 
        ADDL      ACC,XAR1              ; [CPU_] |1438| 
        ADD       ACC,#565 << 0         ; [CPU_] |1438| 
        MOVL      XAR4,ACC              ; [CPU_] |1438| 
        MOVL      XAR5,#50880           ; [CPU_U] |1438| 
        MOVB      XAR7,#0               ; [CPU_] |1438| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1438| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1438| 
        MOVL      XAR4,XAR1             ; [CPU_] |1438| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1438| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1438| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1438| 
$C$DW$316	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$316, DW_AT_low_pc(0x00)
	.dwattr $C$DW$316, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$316, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1438| 
        ; call occurs [#_SetAlarm] ; [] |1438| 
        MOV       T,#546                ; [CPU_] |1438| 
        MOVZ      AR6,AL                ; [CPU_] |1438| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1438| 
        ADDL      ACC,XAR1              ; [CPU_] |1438| 
        ADD       ACC,#565 << 0         ; [CPU_] |1438| 
        MOVL      XAR4,ACC              ; [CPU_] |1438| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1438| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1439,column 21,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] 
        B         $C$L107,EQ            ; [CPU_] |1439| 
        ; branchcc occurs ; [] |1439| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1446,column 22,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1446| 
        MOVZ      AR6,*+XAR2[5]         ; [CPU_] |1446| 
        ADDL      ACC,XAR1              ; [CPU_] |1446| 
        ADD       ACC,#547 << 0         ; [CPU_] |1446| 
        MOVL      XAR4,ACC              ; [CPU_] |1446| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1446| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1447,column 25,is_stmt,isa 0
        AND       AL,*+XAR2[4],#0x007f  ; [CPU_] |1447| 
        MOV       PL,AL                 ; [CPU_] |1447| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1448,column 25,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1448| 
        MOV       AL,*-SP[5]            ; [CPU_] |1448| 
        SUBB      XAR5,#8               ; [CPU_U] |1448| 
        MOVL      XAR4,XAR1             ; [CPU_] |1448| 
        MOVZ      AR5,AR5               ; [CPU_] |1448| 
$C$DW$317	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$317, DW_AT_low_pc(0x00)
	.dwattr $C$DW$317, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$317, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1448| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1448| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1449,column 25,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |1449| 
        B         $C$L106,NEQ           ; [CPU_] |1449| 
        ; branchcc occurs ; [] |1449| 
        MOV       T,#546                ; [CPU_] |1449| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1449| 
        ADDL      ACC,XAR1              ; [CPU_] |1449| 
        ADD       ACC,#553 << 0         ; [CPU_] |1449| 
        MOVL      XAR4,ACC              ; [CPU_] |1449| 
        MOVZ      AR6,PL                ; [CPU_] |1449| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |1449| 
        CMPL      ACC,XAR6              ; [CPU_] |1449| 
        B         $C$L106,NEQ           ; [CPU_] |1449| 
        ; branchcc occurs ; [] |1449| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1451,column 29,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1451| 
        ADDL      ACC,XAR1              ; [CPU_] |1451| 
        ADD       ACC,#277 << 1         ; [CPU_] |1451| 
        MOVL      XAR4,ACC              ; [CPU_] |1451| 
        MOV       ACC,*+XAR4[0] << #2   ; [CPU_] |1451| 
        ORB       AL,#0xc1              ; [CPU_] |1451| 
        MOV       *-SP[16],AL           ; [CPU_] |1451| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1452,column 42,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1452| 
        MOVL      XAR6,ACC              ; [CPU_] |1452| 
        MOVB      ACC,#8                ; [CPU_] |1452| 
        CMPL      ACC,XAR6              ; [CPU_] |1452| 
        B         $C$L105,LOS           ; [CPU_] |1452| 
        ; branchcc occurs ; [] |1452| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1453,column 15,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1453| 
        SUBB      XAR4,#16              ; [CPU_U] |1453| 
        MOVZ      AR4,AR4               ; [CPU_] |1453| 
        MOVL      ACC,XAR6              ; [CPU_] |1453| 
        ADDL      XAR4,ACC              ; [CPU_] |1453| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1453| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1452,column 50,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1452| 
        MOVB      ACC,#8                ; [CPU_] |1452| 
        CMPL      ACC,XAR6              ; [CPU_] |1452| 
        B         $C$L104,HI            ; [CPU_] |1452| 
        ; branchcc occurs ; [] |1452| 
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1455,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1455| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1455| 
        MOVL      XAR4,XAR1             ; [CPU_] |1455| 
        SUBB      XAR5,#16              ; [CPU_U] |1455| 
        MOVZ      AR5,AR5               ; [CPU_] |1455| 
$C$DW$318	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$318, DW_AT_low_pc(0x00)
	.dwattr $C$DW$318, DW_AT_name("_sendSDO")
	.dwattr $C$DW$318, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1455| 
        ; call occurs [#_sendSDO] ; [] |1455| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1456,column 29,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1456| 
        ; branch occurs ; [] |1456| 
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1459,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1459| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1459| 
        ADDL      ACC,XAR1              ; [CPU_] |1459| 
        ADD       ACC,#69 << 3          ; [CPU_] |1459| 
        MOVL      XAR4,ACC              ; [CPU_] |1459| 
        MOV       T,PL                  ; [CPU_] |1459| 
        MPYB      ACC,T,#7              ; [CPU_] |1459| 
        MOV       T,#546                ; [CPU_] |1459| 
        ADD       AL,*+XAR4[0]          ; [CPU_] |1459| 
        MOVZ      AR6,AL                ; [CPU_] |1459| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1459| 
        ADDL      ACC,XAR1              ; [CPU_] |1459| 
        MOVL      XAR4,ACC              ; [CPU_] |1459| 
        MOVB      XAR0,#32              ; [CPU_] |1459| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |1459| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1461,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1461| 
        ADDL      ACC,XAR1              ; [CPU_] |1461| 
        MOVL      XAR4,ACC              ; [CPU_] |1461| 
        MPYXU     P,T,*-SP[5]           ; [CPU_] |1461| 
        MOVB      XAR0,#30              ; [CPU_] |1461| 
        ADDUL     P,XAR1                ; [CPU_] |1461| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |1461| 
        MOVL      XAR4,P                ; [CPU_] |1461| 
        MOVB      XAR0,#32              ; [CPU_] |1461| 
        CMPL      ACC,*+XAR4[AR0]       ; [CPU_] |1461| 
        B         $C$L108,HIS           ; [CPU_] |1461| 
        ; branchcc occurs ; [] |1461| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1462,column 14,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1462| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1462| 
        MOV       *-SP[3],#6817         ; [CPU_] |1462| 
$C$DW$319	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$319, DW_AT_low_pc(0x00)
	.dwattr $C$DW$319, DW_AT_name("_ssprintf")
	.dwattr $C$DW$319, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1462| 
        ; call occurs [#_ssprintf] ; [] |1462| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1464,column 14,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1464| 
        MOV       AH,#2048              ; [CPU_] |1464| 
        MOVL      XAR4,XAR1             ; [CPU_] |1464| 
        MOV       *-SP[2],#0            ; [CPU_] |1464| 
        MOV       AL,#33                ; [CPU_] |1464| 
        MOV       *-SP[3],#0            ; [CPU_] |1464| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1464| 
$C$DW$320	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$320, DW_AT_low_pc(0x00)
	.dwattr $C$DW$320, DW_AT_name("_failedSDO")
	.dwattr $C$DW$320, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1464| 
        ; call occurs [#_failedSDO] ; [] |1464| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1465,column 14,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1465| 
        B         $C$L224,UNC           ; [CPU_] |1465| 
        ; branch occurs ; [] |1465| 
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1440,column 28,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1440| 
        ADDL      ACC,XAR1              ; [CPU_] |1440| 
        MOVL      XAR4,ACC              ; [CPU_] |1440| 
        MOVB      XAR0,#28              ; [CPU_] |1440| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |1440| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1441,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1441| 
        ADDL      ACC,XAR1              ; [CPU_] |1441| 
        MOVL      XAR4,ACC              ; [CPU_] |1441| 
        MOVB      XAR0,#29              ; [CPU_] |1441| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1441| 
        MOV       *-SP[20],AL           ; [CPU_] |1441| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1442,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1442| 
        ADDL      ACC,XAR1              ; [CPU_] |1442| 
        ADD       ACC,#273 << 1         ; [CPU_] |1442| 
        MOVL      XAR4,ACC              ; [CPU_] |1442| 
        AND       AL,*+XAR2[3],#0x0004  ; [CPU_] |1442| 
        LSR       AL,2                  ; [CPU_] |1442| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1442| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1443,column 25,is_stmt,isa 0
        MOVZ      AR6,*+XAR2[7]         ; [CPU_] |1443| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1443| 
        ADDL      ACC,XAR1              ; [CPU_] |1443| 
        ADD       ACC,#547 << 0         ; [CPU_] |1443| 
        MOVL      XAR4,ACC              ; [CPU_] |1443| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1443| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1469,column 19,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1469| 
        ADDL      ACC,XAR1              ; [CPU_] |1469| 
        MOVL      XAR4,ACC              ; [CPU_] |1469| 
        MOVB      XAR0,#32              ; [CPU_] |1469| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1469| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |1469| 
        ADDL      ACC,XAR1              ; [CPU_] |1469| 
        ADD       ACC,#69 << 3          ; [CPU_] |1469| 
        MOVL      XAR4,ACC              ; [CPU_] |1469| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1469| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1470,column 22,is_stmt,isa 0
        MOV       *-SP[17],#1           ; [CPU_] |1470| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1470,column 34,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1470| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1470| 
        ADDL      ACC,XAR1              ; [CPU_] |1470| 
        ADD       ACC,#547 << 0         ; [CPU_] |1470| 
        MOVL      XAR4,ACC              ; [CPU_] |1470| 
        MOV       AL,*-SP[17]           ; [CPU_] |1470| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |1470| 
        B         $C$L223,HI            ; [CPU_] |1470| 
        ; branchcc occurs ; [] |1470| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1471,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1471| 
        ADDL      ACC,XAR1              ; [CPU_] |1471| 
        ADD       ACC,#553 << 0         ; [CPU_] |1471| 
        MOVL      XAR4,ACC              ; [CPU_] |1471| 
        MOV       AL,*-SP[17]           ; [CPU_] |1471| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1471| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1472,column 13,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1472| 
        MOV       AL,*-SP[5]            ; [CPU_] |1472| 
        SUBB      XAR5,#8               ; [CPU_U] |1472| 
        MOVL      XAR4,XAR1             ; [CPU_] |1472| 
        MOVZ      AR5,AR5               ; [CPU_] |1472| 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$321, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1472| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1472| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1473,column 25,is_stmt,isa 0
        MOVB      ACC,#7                ; [CPU_] |1473| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |1473| 
        B         $C$L113,LO            ; [CPU_] |1473| 
        ; branchcc occurs ; [] |1473| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1486,column 14,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        ORB       AL,#0x80              ; [CPU_] |1486| 
        MOV       *-SP[16],AL           ; [CPU_] |1486| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1487,column 14,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1487| 
        MOV       AL,*-SP[5]            ; [CPU_] |1487| 
        MOV       *-SP[1],AL            ; [CPU_] |1487| 
        SUBB      XAR4,#15              ; [CPU_U] |1487| 
        MOVZ      AR5,AR4               ; [CPU_] |1487| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1487| 
        MOVL      XAR4,XAR1             ; [CPU_] |1487| 
$C$DW$322	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$322, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1487| 
        ; call occurs [#_lineToSDO] ; [] |1487| 
        CMPB      AL,#0                 ; [CPU_] |1487| 
        B         $C$L110,EQ            ; [CPU_] |1487| 
        ; branchcc occurs ; [] |1487| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1489,column 15,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1489| 
        MOV       *-SP[2],AR3           ; [CPU_] |1489| 
        MOV       AL,*-SP[20]           ; [CPU_] |1489| 
        MOVL      XAR4,XAR1             ; [CPU_] |1489| 
        MOV       *-SP[3],AL            ; [CPU_] |1489| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1489| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1489| 
$C$DW$323	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$323, DW_AT_low_pc(0x00)
	.dwattr $C$DW$323, DW_AT_name("_failedSDO")
	.dwattr $C$DW$323, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1489| 
        ; call occurs [#_failedSDO] ; [] |1489| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1490,column 15,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1490| 
        B         $C$L224,UNC           ; [CPU_] |1490| 
        ; branch occurs ; [] |1490| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1492,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1492| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1492| 
        MOVL      XAR6,ACC              ; [CPU_] |1492| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1492,column 37,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1492| 
        CMPL      ACC,XAR6              ; [CPU_] |1492| 
        B         $C$L112,LOS           ; [CPU_] |1492| 
        ; branchcc occurs ; [] |1492| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1493,column 15,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1493| 
        SUBB      XAR4,#16              ; [CPU_U] |1493| 
        MOVZ      AR4,AR4               ; [CPU_] |1493| 
        MOVL      ACC,XAR6              ; [CPU_] |1493| 
        ADDL      XAR4,ACC              ; [CPU_] |1493| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1493| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1492,column 45,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1492| 
        MOVB      ACC,#8                ; [CPU_] |1492| 
        CMPL      ACC,XAR6              ; [CPU_] |1492| 
        B         $C$L111,HI            ; [CPU_] |1492| 
        ; branchcc occurs ; [] |1492| 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1495,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1495| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1495| 
        MOVL      XAR4,XAR1             ; [CPU_] |1495| 
        SUBB      XAR5,#16              ; [CPU_U] |1495| 
        MOVZ      AR5,AR5               ; [CPU_] |1495| 
$C$DW$324	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$324, DW_AT_low_pc(0x00)
	.dwattr $C$DW$324, DW_AT_name("_sendSDO")
	.dwattr $C$DW$324, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1495| 
        ; call occurs [#_sendSDO] ; [] |1495| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1496,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1496| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1496| 
        ADDL      ACC,XAR1              ; [CPU_] |1496| 
        ADD       ACC,#277 << 1         ; [CPU_] |1496| 
        MOVL      XAR4,ACC              ; [CPU_] |1496| 
        MOVB      AL,#7                 ; [CPU_] |1496| 
        SUB       AL,*-SP[8]            ; [CPU_] |1496| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1496| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1497,column 29,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1497| 
        ; branch occurs ; [] |1497| 
$C$L113:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1475,column 15,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        MOV       *-SP[16],AL           ; [CPU_] |1475| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1476,column 14,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1476| 
        MOV       AL,*-SP[5]            ; [CPU_] |1476| 
        MOV       *-SP[1],AL            ; [CPU_] |1476| 
        SUBB      XAR4,#15              ; [CPU_U] |1476| 
        MOVZ      AR5,AR4               ; [CPU_] |1476| 
        MOVB      ACC,#7                ; [CPU_] |1476| 
        MOVL      XAR4,XAR1             ; [CPU_] |1476| 
$C$DW$325	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$325, DW_AT_low_pc(0x00)
	.dwattr $C$DW$325, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$325, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1476| 
        ; call occurs [#_lineToSDO] ; [] |1476| 
        CMPB      AL,#0                 ; [CPU_] |1476| 
        B         $C$L114,EQ            ; [CPU_] |1476| 
        ; branchcc occurs ; [] |1476| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1478,column 15,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1478| 
        MOV       *-SP[2],AR3           ; [CPU_] |1478| 
        MOV       AL,*-SP[20]           ; [CPU_] |1478| 
        MOVL      XAR4,XAR1             ; [CPU_] |1478| 
        MOV       *-SP[3],AL            ; [CPU_] |1478| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1478| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1478| 
$C$DW$326	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$326, DW_AT_low_pc(0x00)
	.dwattr $C$DW$326, DW_AT_name("_failedSDO")
	.dwattr $C$DW$326, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1478| 
        ; call occurs [#_failedSDO] ; [] |1478| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1479,column 15,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1479| 
        B         $C$L224,UNC           ; [CPU_] |1479| 
        ; branch occurs ; [] |1479| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1482,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1482| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1482| 
        MOVL      XAR4,XAR1             ; [CPU_] |1482| 
        SUBB      XAR5,#16              ; [CPU_U] |1482| 
        MOVZ      AR5,AR5               ; [CPU_] |1482| 
$C$DW$327	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$327, DW_AT_low_pc(0x00)
	.dwattr $C$DW$327, DW_AT_name("_sendSDO")
	.dwattr $C$DW$327, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1482| 
        ; call occurs [#_sendSDO] ; [] |1482| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1470,column 72,is_stmt,isa 0
        INC       *-SP[17]              ; [CPU_] |1470| 
        B         $C$L109,UNC           ; [CPU_] |1470| 
        ; branch occurs ; [] |1470| 
$C$L115:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1501,column 10,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |1501| 
        B         $C$L116,EQ            ; [CPU_] |1501| 
        ; branchcc occurs ; [] |1501| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1509,column 9,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1509| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1509| 
        MOV       *-SP[3],#6827         ; [CPU_] |1509| 
$C$DW$328	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$328, DW_AT_low_pc(0x00)
	.dwattr $C$DW$328, DW_AT_name("_ssprintf")
	.dwattr $C$DW$328, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1509| 
        ; call occurs [#_ssprintf] ; [] |1509| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1510,column 9,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1510| 
        MOV       AH,#2048              ; [CPU_] |1510| 
        MOVL      XAR4,XAR1             ; [CPU_] |1510| 
        MOV       *-SP[2],#0            ; [CPU_] |1510| 
        MOV       AL,#33                ; [CPU_] |1510| 
        MOV       *-SP[3],#0            ; [CPU_] |1510| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1510| 
$C$DW$329	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$329, DW_AT_low_pc(0x00)
	.dwattr $C$DW$329, DW_AT_name("_failedSDO")
	.dwattr $C$DW$329, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1510| 
        ; call occurs [#_failedSDO] ; [] |1510| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1511,column 9,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1511| 
        B         $C$L224,UNC           ; [CPU_] |1511| 
        ; branch occurs ; [] |1511| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1503,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1503| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1503| 
        ADDL      ACC,XAR1              ; [CPU_] |1503| 
        ADD       ACC,#565 << 0         ; [CPU_] |1503| 
        MOVL      XAR4,ACC              ; [CPU_] |1503| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1503| 
        MOVL      ACC,XAR1              ; [CPU_] |1503| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1503| 
        MOVL      XAR4,ACC              ; [CPU_] |1503| 
        MOV       AL,AR6                ; [CPU_] |1503| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1503| 
$C$DW$330	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$330, DW_AT_low_pc(0x00)
	.dwattr $C$DW$330, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$330, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1503| 
        ; call occurs [#_DelAlarm] ; [] |1503| 
        MOV       T,#546                ; [CPU_] |1503| 
        MOVZ      AR6,AL                ; [CPU_] |1503| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1503| 
        ADDL      ACC,XAR1              ; [CPU_] |1503| 
        ADD       ACC,#565 << 0         ; [CPU_] |1503| 
        MOVL      XAR4,ACC              ; [CPU_] |1503| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1503| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1504,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1504| 
        ADDL      ACC,XAR1              ; [CPU_] |1504| 
        MOVL      XAR4,ACC              ; [CPU_] |1504| 
        MOVB      XAR0,#24              ; [CPU_] |1504| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |1504| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1505,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1505| 
        ADDL      ACC,XAR1              ; [CPU_] |1505| 
        ADD       ACC,#283 << 1         ; [CPU_] |1505| 
        MOVL      XAR4,ACC              ; [CPU_] |1505| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1505| 
        B         $C$L117,EQ            ; [CPU_] |1505| 
        ; branchcc occurs ; [] |1505| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1505,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1505| 
        ADDL      ACC,XAR1              ; [CPU_] |1505| 
        ADD       ACC,#283 << 1         ; [CPU_] |1505| 
        MOVL      XAR4,ACC              ; [CPU_] |1505| 
        MOV       AL,*-SP[17]           ; [CPU_] |1505| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |1505| 
        MOVL      XAR4,XAR1             ; [CPU_] |1505| 
$C$DW$331	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$331, DW_AT_low_pc(0x00)
	.dwattr $C$DW$331, DW_AT_TI_call
	.dwattr $C$DW$331, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |1505| 
        ; call occurs [XAR7] ; [] |1505| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1506,column 6,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1506| 
        B         $C$L224,UNC           ; [CPU_] |1506| 
        ; branch occurs ; [] |1506| 
$C$L118:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1286,column 5,is_stmt,isa 0
        MOV       AH,*-SP[21]           ; [CPU_] 
        B         $C$L122,NEQ           ; [CPU_] |1286| 
        ; branchcc occurs ; [] |1286| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1287,column 9,is_stmt,isa 0
        MOV       ACC,*+XAR2[5] << #8   ; [CPU_] |1287| 
        OR        AL,*+XAR2[4]          ; [CPU_] |1287| 
        MOVZ      AR3,AL                ; [CPU_] |1287| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1288,column 9,is_stmt,isa 0
        MOV       AL,*+XAR2[6]          ; [CPU_] |1288| 
        MOV       *-SP[20],AL           ; [CPU_] |1288| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1294,column 9,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L119,NEQ           ; [CPU_] |1294| 
        ; branchcc occurs ; [] |1294| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1295,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1295| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1295| 
        MOV       *-SP[3],#6803         ; [CPU_] |1295| 
$C$DW$332	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$332, DW_AT_low_pc(0x00)
	.dwattr $C$DW$332, DW_AT_name("_ssprintf")
	.dwattr $C$DW$332, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1295| 
        ; call occurs [#_ssprintf] ; [] |1295| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1297,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1297| 
        MOV       AH,#2048              ; [CPU_] |1297| 
        MOVL      XAR4,XAR1             ; [CPU_] |1297| 
        MOV       *-SP[2],AR3           ; [CPU_] |1297| 
        MOV       AL,*-SP[20]           ; [CPU_] |1297| 
        MOV       *-SP[3],AL            ; [CPU_] |1297| 
        MOV       AL,#33                ; [CPU_] |1297| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1297| 
$C$DW$333	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$333, DW_AT_low_pc(0x00)
	.dwattr $C$DW$333, DW_AT_name("_failedSDO")
	.dwattr $C$DW$333, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1297| 
        ; call occurs [#_failedSDO] ; [] |1297| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1298,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1298| 
        B         $C$L224,UNC           ; [CPU_] |1298| 
        ; branch occurs ; [] |1298| 
$C$L119:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1302,column 9,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1302| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOVL      XAR4,XAR1             ; [CPU_] |1302| 
        SUBB      XAR5,#5               ; [CPU_U] |1302| 
        MOVZ      AR5,AR5               ; [CPU_] |1302| 
$C$DW$334	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$334, DW_AT_low_pc(0x00)
	.dwattr $C$DW$334, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$334, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |1302| 
        ; call occurs [#_getSDOfreeLine] ; [] |1302| 
        CMPB      AL,#0                 ; [CPU_] |1302| 
        B         $C$L120,EQ            ; [CPU_] |1302| 
        ; branchcc occurs ; [] |1302| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1304,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1304| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1304| 
        MOV       *-SP[3],#6771         ; [CPU_] |1304| 
$C$DW$335	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$335, DW_AT_low_pc(0x00)
	.dwattr $C$DW$335, DW_AT_name("_ssprintf")
	.dwattr $C$DW$335, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1304| 
        ; call occurs [#_ssprintf] ; [] |1304| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1305,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1305| 
        MOV       AH,#2048              ; [CPU_] |1305| 
        MOVL      XAR4,XAR1             ; [CPU_] |1305| 
        MOV       *-SP[2],AR3           ; [CPU_] |1305| 
        MOV       AL,*-SP[20]           ; [CPU_] |1305| 
        MOV       *-SP[3],AL            ; [CPU_] |1305| 
        MOV       AL,#33                ; [CPU_] |1305| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1305| 
$C$DW$336	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$336, DW_AT_low_pc(0x00)
	.dwattr $C$DW$336, DW_AT_name("_failedSDO")
	.dwattr $C$DW$336, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1305| 
        ; call occurs [#_failedSDO] ; [] |1305| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1306,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1306| 
        B         $C$L224,UNC           ; [CPU_] |1306| 
        ; branch occurs ; [] |1306| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1308,column 9,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1308| 
        MOVB      *-SP[2],#5,UNC        ; [CPU_] |1308| 
        MOVL      XAR4,XAR1             ; [CPU_] |1308| 
        MOVZ      AR5,AR3               ; [CPU_] |1308| 
        MOV       AH,*-SP[18]           ; [CPU_] |1308| 
        MOV       AL,*-SP[5]            ; [CPU_] |1308| 
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_name("_initSDOline")
	.dwattr $C$DW$337, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |1308| 
        ; call occurs [#_initSDOline] ; [] |1308| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1309,column 21,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1309| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1309| 
        ADDL      ACC,XAR1              ; [CPU_] |1309| 
        ADD       ACC,#273 << 1         ; [CPU_] |1309| 
        MOVL      XAR4,ACC              ; [CPU_] |1309| 
        AND       AL,*+XAR2[3],#0x0004  ; [CPU_] |1309| 
        LSR       AL,2                  ; [CPU_] |1309| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1309| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1310,column 21,is_stmt,isa 0
        MOVZ      AR6,*+XAR2[7]         ; [CPU_] |1310| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1310| 
        ADDL      ACC,XAR1              ; [CPU_] |1310| 
        ADD       ACC,#547 << 0         ; [CPU_] |1310| 
        MOVL      XAR4,ACC              ; [CPU_] |1310| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1310| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1312,column 9,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1312| 
        MOV       AL,*-SP[5]            ; [CPU_] |1312| 
$C$DW$338	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$338, DW_AT_low_pc(0x00)
	.dwattr $C$DW$338, DW_AT_name("_objdictToSDOline")
	.dwattr $C$DW$338, DW_AT_TI_call

        LCR       #_objdictToSDOline    ; [CPU_] |1312| 
        ; call occurs [#_objdictToSDOline] ; [] |1312| 
        MOVL      XAR2,ACC              ; [CPU_] |1312| 
        TEST      ACC                   ; [CPU_] |1312| 
        B         $C$L121,EQ            ; [CPU_] |1312| 
        ; branchcc occurs ; [] |1312| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1314,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1314| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1314| 
        MOV       *-SP[3],#6805         ; [CPU_] |1314| 
$C$DW$339	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$339, DW_AT_low_pc(0x00)
	.dwattr $C$DW$339, DW_AT_name("_ssprintf")
	.dwattr $C$DW$339, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1314| 
        ; call occurs [#_ssprintf] ; [] |1314| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1316,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1316| 
        MOVL      XAR4,XAR1             ; [CPU_] |1316| 
        MOV       *-SP[2],AR3           ; [CPU_] |1316| 
        MOV       AL,*-SP[20]           ; [CPU_] |1316| 
        MOV       *-SP[3],AL            ; [CPU_] |1316| 
        MOVL      ACC,XAR2              ; [CPU_] |1316| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1316| 
$C$DW$340	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$340, DW_AT_low_pc(0x00)
	.dwattr $C$DW$340, DW_AT_name("_failedSDO")
	.dwattr $C$DW$340, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1316| 
        ; call occurs [#_failedSDO] ; [] |1316| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1317,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1317| 
        B         $C$L224,UNC           ; [CPU_] |1317| 
        ; branch occurs ; [] |1317| 
$C$L121:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1321,column 9,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1321| 
        MOV       AL,*-SP[5]            ; [CPU_] |1321| 
        MOVL      XAR4,XAR1             ; [CPU_] |1321| 
        SUBB      XAR5,#8               ; [CPU_U] |1321| 
        MOVZ      AR5,AR5               ; [CPU_] |1321| 
$C$DW$341	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$341, DW_AT_low_pc(0x00)
	.dwattr $C$DW$341, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$341, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1321| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1321| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1322,column 21,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1322| 
        MOVL      XAR6,*-SP[8]          ; [CPU_] |1322| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1322| 
        ADDL      ACC,XAR1              ; [CPU_] |1322| 
        ADD       ACC,#275 << 1         ; [CPU_] |1322| 
        MOVL      XAR4,ACC              ; [CPU_] |1322| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1322| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1323,column 21,is_stmt,isa 0
        MOVB      *-SP[16],#194,UNC     ; [CPU_] |1323| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1324,column 6,is_stmt,isa 0
        AND       AL,AR3,#0x00ff        ; [CPU_] |1324| 
        MOV       *-SP[15],AL           ; [CPU_] |1324| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1325,column 6,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1325| 
        LSR       AL,8                  ; [CPU_] |1325| 
        MOV       *-SP[14],AL           ; [CPU_] |1325| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1326,column 6,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[13],AL           ; [CPU_] |1326| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1327,column 6,is_stmt,isa 0
        MOV       AL,*-SP[8]            ; [CPU_] |1327| 
        MOV       *-SP[12],AL           ; [CPU_] |1327| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1328,column 6,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1328| 
        SFR       ACC,8                 ; [CPU_] |1328| 
        MOV       *-SP[11],AL           ; [CPU_] |1328| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1329,column 6,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |1329| 
        MOVH      *-SP[10],ACC << 0     ; [CPU_] |1329| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1330,column 6,is_stmt,isa 0
        MOV       T,#24                 ; [CPU_] |1330| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1330| 
        LSRL      ACC,T                 ; [CPU_] |1330| 
        MOV       *-SP[9],AL            ; [CPU_] |1330| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1332,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1332| 
        MOV       AH,*-SP[18]           ; [CPU_] |1332| 
        MOVL      XAR4,XAR1             ; [CPU_] |1332| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1332| 
        MOVZ      AR5,AR5               ; [CPU_] |1332| 
$C$DW$342	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$342, DW_AT_low_pc(0x00)
	.dwattr $C$DW$342, DW_AT_name("_sendSDO")
	.dwattr $C$DW$342, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1332| 
        ; call occurs [#_sendSDO] ; [] |1332| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1333,column 17,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1333| 
        ; branch occurs ; [] |1333| 
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1334,column 10,is_stmt,isa 0
        CMPB      AH,#1                 ; [CPU_] |1334| 
        B         $C$L137,EQ            ; [CPU_] |1334| 
        ; branchcc occurs ; [] |1334| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1349,column 10,is_stmt,isa 0
        CMPB      AH,#2                 ; [CPU_] |1349| 
        B         $C$L123,EQ            ; [CPU_] |1349| 
        ; branchcc occurs ; [] |1349| 
        CMPB      AH,#3                 ; [CPU_] |1349| 
        B         $C$L223,NEQ           ; [CPU_] |1349| 
        ; branchcc occurs ; [] |1349| 
$C$L123:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1352,column 9,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L124,NEQ           ; [CPU_] |1352| 
        ; branchcc occurs ; [] |1352| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1353,column 10,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1353| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1353| 
        ADDL      ACC,XAR1              ; [CPU_] |1353| 
        MOVL      XAR4,ACC              ; [CPU_] |1353| 
        MOVB      XAR6,#0               ; [CPU_] |1353| 
        MOVB      XAR0,#24              ; [CPU_] |1353| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1353| 
        CMPB      AL,#5                 ; [CPU_] |1353| 
        B         $C$L124,EQ            ; [CPU_] |1353| 
        ; branchcc occurs ; [] |1353| 
        MOVB      XAR6,#1               ; [CPU_] |1353| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1354,column 9,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L125,EQ            ; [CPU_] |1354| 
        ; branchcc occurs ; [] |1354| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1355,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1355| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1355| 
        MOV       *-SP[3],#6817         ; [CPU_] |1355| 
$C$DW$343	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$343, DW_AT_low_pc(0x00)
	.dwattr $C$DW$343, DW_AT_name("_ssprintf")
	.dwattr $C$DW$343, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1355| 
        ; call occurs [#_ssprintf] ; [] |1355| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1357,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1357| 
        MOV       AH,#2048              ; [CPU_] |1357| 
        MOVL      XAR4,XAR1             ; [CPU_] |1357| 
        MOV       *-SP[2],#0            ; [CPU_] |1357| 
        MOV       AL,#33                ; [CPU_] |1357| 
        MOV       *-SP[3],#0            ; [CPU_] |1357| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1357| 
$C$DW$344	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$344, DW_AT_low_pc(0x00)
	.dwattr $C$DW$344, DW_AT_name("_failedSDO")
	.dwattr $C$DW$344, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1357| 
        ; call occurs [#_failedSDO] ; [] |1357| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1358,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1358| 
        B         $C$L224,UNC           ; [CPU_] |1358| 
        ; branch occurs ; [] |1358| 
$C$L125:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1361,column 9,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1361| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1361| 
        ADDL      ACC,XAR1              ; [CPU_] |1361| 
        ADD       ACC,#565 << 0         ; [CPU_] |1361| 
        MOVL      XAR4,ACC              ; [CPU_] |1361| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1361| 
        B         $C$L126,EQ            ; [CPU_] |1361| 
        ; branchcc occurs ; [] |1361| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1361| 
        ADDL      ACC,XAR1              ; [CPU_] |1361| 
        ADD       ACC,#565 << 0         ; [CPU_] |1361| 
        MOVL      XAR4,ACC              ; [CPU_] |1361| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1361| 
        MOVL      ACC,XAR1              ; [CPU_] |1361| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1361| 
        MOVL      XAR4,ACC              ; [CPU_] |1361| 
        MOV       AL,AR6                ; [CPU_] |1361| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1361| 
$C$DW$345	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$345, DW_AT_low_pc(0x00)
	.dwattr $C$DW$345, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$345, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1361| 
        ; call occurs [#_DelAlarm] ; [] |1361| 
        MOV       T,#546                ; [CPU_] |1361| 
        MOVZ      AR6,AL                ; [CPU_] |1361| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1361| 
        ADDL      ACC,XAR1              ; [CPU_] |1361| 
        ADD       ACC,#565 << 0         ; [CPU_] |1361| 
        MOVL      XAR4,ACC              ; [CPU_] |1361| 
        MOVL      XAR5,#50880           ; [CPU_U] |1361| 
        MOVB      XAR7,#0               ; [CPU_] |1361| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1361| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1361| 
        MOVL      XAR4,XAR1             ; [CPU_] |1361| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1361| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1361| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1361| 
$C$DW$346	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$346, DW_AT_low_pc(0x00)
	.dwattr $C$DW$346, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$346, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1361| 
        ; call occurs [#_SetAlarm] ; [] |1361| 
        MOV       T,#546                ; [CPU_] |1361| 
        MOVZ      AR6,AL                ; [CPU_] |1361| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1361| 
        ADDL      ACC,XAR1              ; [CPU_] |1361| 
        ADD       ACC,#565 << 0         ; [CPU_] |1361| 
        MOVL      XAR4,ACC              ; [CPU_] |1361| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1361| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1363,column 9,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1363| 
        ADDL      ACC,XAR1              ; [CPU_] |1363| 
        MOVL      XAR4,ACC              ; [CPU_] |1363| 
        MOVB      XAR0,#28              ; [CPU_] |1363| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |1363| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1364,column 9,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1364| 
        ADDL      ACC,XAR1              ; [CPU_] |1364| 
        MOVL      XAR4,ACC              ; [CPU_] |1364| 
        MOVB      XAR0,#29              ; [CPU_] |1364| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1364| 
        MOV       *-SP[20],AL           ; [CPU_] |1364| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1365,column 21,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] 
        CMPB      AL,#2                 ; [CPU_] |1365| 
        B         $C$L130,NEQ           ; [CPU_] |1365| 
        ; branchcc occurs ; [] |1365| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1367,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1367| 
        MOVZ      AR6,*+XAR2[5]         ; [CPU_] |1367| 
        ADDL      ACC,XAR1              ; [CPU_] |1367| 
        ADD       ACC,#547 << 0         ; [CPU_] |1367| 
        MOVL      XAR4,ACC              ; [CPU_] |1367| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1367| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1368,column 25,is_stmt,isa 0
        AND       AL,*+XAR2[4],#0x007f  ; [CPU_] |1368| 
        MOV       PL,AL                 ; [CPU_] |1368| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1369,column 25,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1369| 
        MOV       AL,*-SP[5]            ; [CPU_] |1369| 
        SUBB      XAR5,#8               ; [CPU_U] |1369| 
        MOVL      XAR4,XAR1             ; [CPU_] |1369| 
        MOVZ      AR5,AR5               ; [CPU_] |1369| 
$C$DW$347	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$347, DW_AT_low_pc(0x00)
	.dwattr $C$DW$347, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$347, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1369| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1369| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1370,column 25,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |1370| 
        B         $C$L129,NEQ           ; [CPU_] |1370| 
        ; branchcc occurs ; [] |1370| 
        MOV       T,#546                ; [CPU_] |1370| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1370| 
        ADDL      ACC,XAR1              ; [CPU_] |1370| 
        ADD       ACC,#553 << 0         ; [CPU_] |1370| 
        MOVL      XAR4,ACC              ; [CPU_] |1370| 
        MOVZ      AR6,PL                ; [CPU_] |1370| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |1370| 
        CMPL      ACC,XAR6              ; [CPU_] |1370| 
        B         $C$L129,NEQ           ; [CPU_] |1370| 
        ; branchcc occurs ; [] |1370| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1372,column 29,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1372| 
        ADDL      ACC,XAR1              ; [CPU_] |1372| 
        ADD       ACC,#277 << 1         ; [CPU_] |1372| 
        MOVL      XAR4,ACC              ; [CPU_] |1372| 
        MOV       ACC,*+XAR4[0] << #2   ; [CPU_] |1372| 
        ORB       AL,#0xc1              ; [CPU_] |1372| 
        MOV       *-SP[16],AL           ; [CPU_] |1372| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1373,column 42,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1373| 
        MOVL      XAR6,ACC              ; [CPU_] |1373| 
        MOVB      ACC,#8                ; [CPU_] |1373| 
        CMPL      ACC,XAR6              ; [CPU_] |1373| 
        B         $C$L128,LOS           ; [CPU_] |1373| 
        ; branchcc occurs ; [] |1373| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1374,column 15,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1374| 
        SUBB      XAR4,#16              ; [CPU_U] |1374| 
        MOVZ      AR4,AR4               ; [CPU_] |1374| 
        MOVL      ACC,XAR6              ; [CPU_] |1374| 
        ADDL      XAR4,ACC              ; [CPU_] |1374| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1374| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1373,column 50,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1373| 
        MOVB      ACC,#8                ; [CPU_] |1373| 
        CMPL      ACC,XAR6              ; [CPU_] |1373| 
        B         $C$L127,HI            ; [CPU_] |1373| 
        ; branchcc occurs ; [] |1373| 
$C$L128:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1376,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1376| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1376| 
        MOVL      XAR4,XAR1             ; [CPU_] |1376| 
        SUBB      XAR5,#16              ; [CPU_U] |1376| 
        MOVZ      AR5,AR5               ; [CPU_] |1376| 
$C$DW$348	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$348, DW_AT_low_pc(0x00)
	.dwattr $C$DW$348, DW_AT_name("_sendSDO")
	.dwattr $C$DW$348, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1376| 
        ; call occurs [#_sendSDO] ; [] |1376| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1377,column 29,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1377| 
        ; branch occurs ; [] |1377| 
$C$L129:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1380,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1380| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1380| 
        ADDL      ACC,XAR1              ; [CPU_] |1380| 
        ADD       ACC,#69 << 3          ; [CPU_] |1380| 
        MOVL      XAR4,ACC              ; [CPU_] |1380| 
        MOV       T,PL                  ; [CPU_] |1380| 
        MPYB      ACC,T,#7              ; [CPU_] |1380| 
        MOV       T,#546                ; [CPU_] |1380| 
        ADD       AL,*+XAR4[0]          ; [CPU_] |1380| 
        MOVZ      AR6,AL                ; [CPU_] |1380| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1380| 
        ADDL      ACC,XAR1              ; [CPU_] |1380| 
        MOVL      XAR4,ACC              ; [CPU_] |1380| 
        MOVB      XAR0,#32              ; [CPU_] |1380| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |1380| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1382,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1382| 
        ADDL      ACC,XAR1              ; [CPU_] |1382| 
        MOVL      XAR4,ACC              ; [CPU_] |1382| 
        MPYXU     P,T,*-SP[5]           ; [CPU_] |1382| 
        MOVB      XAR0,#30              ; [CPU_] |1382| 
        ADDUL     P,XAR1                ; [CPU_] |1382| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |1382| 
        MOVL      XAR4,P                ; [CPU_] |1382| 
        MOVB      XAR0,#32              ; [CPU_] |1382| 
        CMPL      ACC,*+XAR4[AR0]       ; [CPU_] |1382| 
        B         $C$L130,HIS           ; [CPU_] |1382| 
        ; branchcc occurs ; [] |1382| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1383,column 14,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1383| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1383| 
        MOV       *-SP[3],#6817         ; [CPU_] |1383| 
$C$DW$349	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$349, DW_AT_low_pc(0x00)
	.dwattr $C$DW$349, DW_AT_name("_ssprintf")
	.dwattr $C$DW$349, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1383| 
        ; call occurs [#_ssprintf] ; [] |1383| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1385,column 14,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1385| 
        MOV       AH,#2048              ; [CPU_] |1385| 
        MOVL      XAR4,XAR1             ; [CPU_] |1385| 
        MOV       *-SP[2],#0            ; [CPU_] |1385| 
        MOV       AL,#33                ; [CPU_] |1385| 
        MOV       *-SP[3],#0            ; [CPU_] |1385| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1385| 
$C$DW$350	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$350, DW_AT_low_pc(0x00)
	.dwattr $C$DW$350, DW_AT_name("_failedSDO")
	.dwattr $C$DW$350, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1385| 
        ; call occurs [#_failedSDO] ; [] |1385| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1386,column 14,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1386| 
        B         $C$L224,UNC           ; [CPU_] |1386| 
        ; branch occurs ; [] |1386| 
$C$L130:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1393,column 21,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1393| 
        ADDL      ACC,XAR1              ; [CPU_] |1393| 
        MOVL      XAR4,ACC              ; [CPU_] |1393| 
        MOVB      XAR0,#32              ; [CPU_] |1393| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1393| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |1393| 
        ADDL      ACC,XAR1              ; [CPU_] |1393| 
        ADD       ACC,#69 << 3          ; [CPU_] |1393| 
        MOVL      XAR4,ACC              ; [CPU_] |1393| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1393| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1394,column 25,is_stmt,isa 0
        MOV       *-SP[17],#1           ; [CPU_] |1394| 
$C$L131:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1394,column 37,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1394| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1394| 
        ADDL      ACC,XAR1              ; [CPU_] |1394| 
        ADD       ACC,#547 << 0         ; [CPU_] |1394| 
        MOVL      XAR4,ACC              ; [CPU_] |1394| 
        MOV       AL,*-SP[17]           ; [CPU_] |1394| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |1394| 
        B         $C$L223,HI            ; [CPU_] |1394| 
        ; branchcc occurs ; [] |1394| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1395,column 25,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1395| 
        ADDL      ACC,XAR1              ; [CPU_] |1395| 
        ADD       ACC,#553 << 0         ; [CPU_] |1395| 
        MOVL      XAR4,ACC              ; [CPU_] |1395| 
        MOV       AL,*-SP[17]           ; [CPU_] |1395| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1395| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1396,column 13,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1396| 
        MOV       AL,*-SP[5]            ; [CPU_] |1396| 
        SUBB      XAR5,#8               ; [CPU_U] |1396| 
        MOVL      XAR4,XAR1             ; [CPU_] |1396| 
        MOVZ      AR5,AR5               ; [CPU_] |1396| 
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$351, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1396| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1396| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1397,column 25,is_stmt,isa 0
        MOVB      ACC,#7                ; [CPU_] |1397| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |1397| 
        B         $C$L135,LO            ; [CPU_] |1397| 
        ; branchcc occurs ; [] |1397| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1410,column 14,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        ORB       AL,#0x80              ; [CPU_] |1410| 
        MOV       *-SP[16],AL           ; [CPU_] |1410| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1411,column 14,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1411| 
        MOV       AL,*-SP[5]            ; [CPU_] |1411| 
        MOV       *-SP[1],AL            ; [CPU_] |1411| 
        SUBB      XAR4,#15              ; [CPU_U] |1411| 
        MOVZ      AR5,AR4               ; [CPU_] |1411| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1411| 
        MOVL      XAR4,XAR1             ; [CPU_] |1411| 
$C$DW$352	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$352, DW_AT_low_pc(0x00)
	.dwattr $C$DW$352, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$352, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1411| 
        ; call occurs [#_lineToSDO] ; [] |1411| 
        CMPB      AL,#0                 ; [CPU_] |1411| 
        B         $C$L132,EQ            ; [CPU_] |1411| 
        ; branchcc occurs ; [] |1411| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1413,column 15,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1413| 
        MOV       *-SP[2],AR3           ; [CPU_] |1413| 
        MOV       AL,*-SP[20]           ; [CPU_] |1413| 
        MOVL      XAR4,XAR1             ; [CPU_] |1413| 
        MOV       *-SP[3],AL            ; [CPU_] |1413| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1413| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1413| 
$C$DW$353	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$353, DW_AT_low_pc(0x00)
	.dwattr $C$DW$353, DW_AT_name("_failedSDO")
	.dwattr $C$DW$353, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1413| 
        ; call occurs [#_failedSDO] ; [] |1413| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1414,column 15,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1414| 
        B         $C$L224,UNC           ; [CPU_] |1414| 
        ; branch occurs ; [] |1414| 
$C$L132:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1416,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1416| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1416| 
        MOVL      XAR6,ACC              ; [CPU_] |1416| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1416,column 37,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1416| 
        CMPL      ACC,XAR6              ; [CPU_] |1416| 
        B         $C$L134,LOS           ; [CPU_] |1416| 
        ; branchcc occurs ; [] |1416| 
$C$L133:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1417,column 15,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1417| 
        SUBB      XAR4,#16              ; [CPU_U] |1417| 
        MOVZ      AR4,AR4               ; [CPU_] |1417| 
        MOVL      ACC,XAR6              ; [CPU_] |1417| 
        ADDL      XAR4,ACC              ; [CPU_] |1417| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1417| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1416,column 45,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1416| 
        MOVB      ACC,#8                ; [CPU_] |1416| 
        CMPL      ACC,XAR6              ; [CPU_] |1416| 
        B         $C$L133,HI            ; [CPU_] |1416| 
        ; branchcc occurs ; [] |1416| 
$C$L134:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1419,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1419| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1419| 
        MOVL      XAR4,XAR1             ; [CPU_] |1419| 
        SUBB      XAR5,#16              ; [CPU_U] |1419| 
        MOVZ      AR5,AR5               ; [CPU_] |1419| 
$C$DW$354	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$354, DW_AT_low_pc(0x00)
	.dwattr $C$DW$354, DW_AT_name("_sendSDO")
	.dwattr $C$DW$354, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1419| 
        ; call occurs [#_sendSDO] ; [] |1419| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1420,column 29,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1420| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1420| 
        ADDL      ACC,XAR1              ; [CPU_] |1420| 
        ADD       ACC,#277 << 1         ; [CPU_] |1420| 
        MOVL      XAR4,ACC              ; [CPU_] |1420| 
        MOVB      AL,#7                 ; [CPU_] |1420| 
        SUB       AL,*-SP[8]            ; [CPU_] |1420| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1420| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1421,column 29,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1421| 
        ; branch occurs ; [] |1421| 
$C$L135:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1399,column 15,is_stmt,isa 0
        MOV       AL,*-SP[17]           ; [CPU_] 
        MOV       *-SP[16],AL           ; [CPU_] |1399| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1400,column 14,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1400| 
        MOV       AL,*-SP[5]            ; [CPU_] |1400| 
        MOV       *-SP[1],AL            ; [CPU_] |1400| 
        SUBB      XAR4,#15              ; [CPU_U] |1400| 
        MOVZ      AR5,AR4               ; [CPU_] |1400| 
        MOVB      ACC,#7                ; [CPU_] |1400| 
        MOVL      XAR4,XAR1             ; [CPU_] |1400| 
$C$DW$355	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$355, DW_AT_low_pc(0x00)
	.dwattr $C$DW$355, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$355, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1400| 
        ; call occurs [#_lineToSDO] ; [] |1400| 
        CMPB      AL,#0                 ; [CPU_] |1400| 
        B         $C$L136,EQ            ; [CPU_] |1400| 
        ; branchcc occurs ; [] |1400| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1402,column 15,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1402| 
        MOV       *-SP[2],AR3           ; [CPU_] |1402| 
        MOV       AL,*-SP[20]           ; [CPU_] |1402| 
        MOVL      XAR4,XAR1             ; [CPU_] |1402| 
        MOV       *-SP[3],AL            ; [CPU_] |1402| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1402| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1402| 
$C$DW$356	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$356, DW_AT_low_pc(0x00)
	.dwattr $C$DW$356, DW_AT_name("_failedSDO")
	.dwattr $C$DW$356, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1402| 
        ; call occurs [#_failedSDO] ; [] |1402| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1403,column 15,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1403| 
        B         $C$L224,UNC           ; [CPU_] |1403| 
        ; branch occurs ; [] |1403| 
$C$L136:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1406,column 14,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1406| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1406| 
        MOVL      XAR4,XAR1             ; [CPU_] |1406| 
        SUBB      XAR5,#16              ; [CPU_U] |1406| 
        MOVZ      AR5,AR5               ; [CPU_] |1406| 
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_name("_sendSDO")
	.dwattr $C$DW$357, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1406| 
        ; call occurs [#_sendSDO] ; [] |1406| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1394,column 75,is_stmt,isa 0
        INC       *-SP[17]              ; [CPU_] |1394| 
        B         $C$L131,UNC           ; [CPU_] |1394| 
        ; branch occurs ; [] |1394| 
$C$L137:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1337,column 9,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L138,NEQ           ; [CPU_] |1337| 
        ; branchcc occurs ; [] |1337| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1338,column 10,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1338| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1338| 
        ADDL      ACC,XAR1              ; [CPU_] |1338| 
        MOVL      XAR4,ACC              ; [CPU_] |1338| 
        MOVB      XAR6,#0               ; [CPU_] |1338| 
        MOVB      XAR0,#24              ; [CPU_] |1338| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1338| 
        CMPB      AL,#5                 ; [CPU_] |1338| 
        B         $C$L138,EQ            ; [CPU_] |1338| 
        ; branchcc occurs ; [] |1338| 
        MOVB      XAR6,#1               ; [CPU_] |1338| 
$C$L138:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1339,column 9,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L139,EQ            ; [CPU_] |1339| 
        ; branchcc occurs ; [] |1339| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1340,column 10,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1340| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1340| 
        MOV       *-SP[3],#6817         ; [CPU_] |1340| 
$C$DW$358	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$358, DW_AT_low_pc(0x00)
	.dwattr $C$DW$358, DW_AT_name("_ssprintf")
	.dwattr $C$DW$358, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1340| 
        ; call occurs [#_ssprintf] ; [] |1340| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1342,column 10,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1342| 
        MOV       AH,#2048              ; [CPU_] |1342| 
        MOVL      XAR4,XAR1             ; [CPU_] |1342| 
        MOV       *-SP[2],#0            ; [CPU_] |1342| 
        MOV       AL,#33                ; [CPU_] |1342| 
        MOV       *-SP[3],#0            ; [CPU_] |1342| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1342| 
$C$DW$359	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$359, DW_AT_low_pc(0x00)
	.dwattr $C$DW$359, DW_AT_name("_failedSDO")
	.dwattr $C$DW$359, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1342| 
        ; call occurs [#_failedSDO] ; [] |1342| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1343,column 10,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1343| 
        B         $C$L224,UNC           ; [CPU_] |1343| 
        ; branch occurs ; [] |1343| 
$C$L139:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1346,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1346| 
        MOV       AL,*-SP[5]            ; [CPU_] |1346| 
$C$DW$360	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$360, DW_AT_low_pc(0x00)
	.dwattr $C$DW$360, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$360, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1346| 
        ; call occurs [#_resetSDOline] ; [] |1346| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1347,column 17,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1347| 
        ; branch occurs ; [] |1347| 
$C$L140:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1253,column 4,is_stmt,isa 0
        MOVB      XAR0,#8               ; [CPU_] |1253| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR2[AR0] << 8  ; [CPU_] |1253| 
        MOVB      XAR0,#9               ; [CPU_] |1253| 
        OR        ACC,*+XAR2[7]         ; [CPU_] |1253| 
        MOVL      P,ACC                 ; [CPU_] |1253| 
        MOV       ACC,*+XAR2[AR0] << 16 ; [CPU_] |1253| 
        MOVZ      AR7,AL                ; [CPU_] |1253| 
        MOV       T,#24                 ; [CPU_] |1253| 
        MOV       AL,PL                 ; [CPU_] |1253| 
        MOVB      XAR0,#10              ; [CPU_] |1253| 
        OR        AL,AR7                ; [CPU_] |1253| 
        MOV       PL,AL                 ; [CPU_] |1253| 
        MOV       AL,AH                 ; [CPU_] |1253| 
        MOV       AH,PH                 ; [CPU_] |1253| 
        OR        AH,AL                 ; [CPU_] |1253| 
        MOV       PH,AH                 ; [CPU_] |1253| 
        MOVU      ACC,*+XAR2[AR0]       ; [CPU_] |1253| 
        LSLL      ACC,T                 ; [CPU_] |1253| 
        MOVZ      AR7,AL                ; [CPU_] |1253| 
        MOV       AL,PL                 ; [CPU_] |1253| 
        OR        AL,AR7                ; [CPU_] |1253| 
        MOV       PL,AL                 ; [CPU_] |1253| 
        MOV       AL,AH                 ; [CPU_] |1253| 
        MOV       AH,PH                 ; [CPU_] |1253| 
        OR        AH,AL                 ; [CPU_] |1253| 
        MOV       PH,AH                 ; [CPU_] |1253| 
        MOVL      XAR2,P                ; [CPU_] |1253| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1259,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |1259| 
        B         $C$L141,EQ            ; [CPU_] |1259| 
        ; branchcc occurs ; [] |1259| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1270,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L223,NEQ           ; [CPU_] |1270| 
        ; branchcc occurs ; [] |1270| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1272,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1272| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1272| 
        ADDL      ACC,XAR1              ; [CPU_] |1272| 
        ADD       ACC,#565 << 0         ; [CPU_] |1272| 
        MOVL      XAR4,ACC              ; [CPU_] |1272| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1272| 
        MOVL      ACC,XAR1              ; [CPU_] |1272| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1272| 
        MOVL      XAR4,ACC              ; [CPU_] |1272| 
        MOV       AL,AR6                ; [CPU_] |1272| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1272| 
$C$DW$361	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$361, DW_AT_low_pc(0x00)
	.dwattr $C$DW$361, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$361, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1272| 
        ; call occurs [#_DelAlarm] ; [] |1272| 
        MOV       T,#546                ; [CPU_] |1272| 
        MOVZ      AR6,AL                ; [CPU_] |1272| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1272| 
        ADDL      ACC,XAR1              ; [CPU_] |1272| 
        ADD       ACC,#565 << 0         ; [CPU_] |1272| 
        MOVL      XAR4,ACC              ; [CPU_] |1272| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1272| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1273,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1273| 
        ADDL      ACC,XAR1              ; [CPU_] |1273| 
        MOVL      XAR4,ACC              ; [CPU_] |1273| 
        MOVB      XAR0,#24              ; [CPU_] |1273| 
        MOVB      *+XAR4[AR0],#128,UNC  ; [CPU_] |1273| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1274,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1274| 
        ADDL      ACC,XAR1              ; [CPU_] |1274| 
        MOVL      XAR4,ACC              ; [CPU_] |1274| 
        MOVB      XAR0,#26              ; [CPU_] |1274| 
        MOVL      *+XAR4[AR0],XAR2      ; [CPU_] |1274| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1276,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1276| 
        ADDL      ACC,XAR1              ; [CPU_] |1276| 
        ADD       ACC,#283 << 1         ; [CPU_] |1276| 
        MOVL      XAR4,ACC              ; [CPU_] |1276| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1276| 
        B         $C$L223,EQ            ; [CPU_] |1276| 
        ; branchcc occurs ; [] |1276| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1276,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1276| 
        ADDL      ACC,XAR1              ; [CPU_] |1276| 
        ADD       ACC,#283 << 1         ; [CPU_] |1276| 
        MOVL      XAR4,ACC              ; [CPU_] |1276| 
        MOV       AL,*-SP[17]           ; [CPU_] |1276| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |1276| 
        MOVL      XAR4,XAR1             ; [CPU_] |1276| 
$C$DW$362	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$362, DW_AT_low_pc(0x00)
	.dwattr $C$DW$362, DW_AT_TI_call
	.dwattr $C$DW$362, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |1276| 
        ; call occurs [XAR7] ; [] |1276| 
        B         $C$L223,UNC           ; [CPU_] |1276| 
        ; branch occurs ; [] |1276| 
$C$L141:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1260,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L223,NEQ           ; [CPU_] |1260| 
        ; branchcc occurs ; [] |1260| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1261,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1261| 
        MOV       AL,*-SP[5]            ; [CPU_] |1261| 
$C$DW$363	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$363, DW_AT_low_pc(0x00)
	.dwattr $C$DW$363, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$363, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1261| 
        ; call occurs [#_resetSDOline] ; [] |1261| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1263,column 5,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1263| 
        ; branch occurs ; [] |1263| 
$C$L142:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1145,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |1145| 
        B         $C$L152,EQ            ; [CPU_] |1145| 
        ; branchcc occurs ; [] |1145| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1204,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L143,NEQ           ; [CPU_] |1204| 
        ; branchcc occurs ; [] |1204| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1205,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1205| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1205| 
        ADDL      ACC,XAR1              ; [CPU_] |1205| 
        MOVL      XAR4,ACC              ; [CPU_] |1205| 
        MOVB      XAR6,#0               ; [CPU_] |1205| 
        MOVB      XAR0,#24              ; [CPU_] |1205| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1205| 
        CMPB      AL,#2                 ; [CPU_] |1205| 
        B         $C$L143,EQ            ; [CPU_] |1205| 
        ; branchcc occurs ; [] |1205| 
        MOVB      XAR6,#1               ; [CPU_] |1205| 
$C$L143:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1206,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L144,EQ            ; [CPU_] |1206| 
        ; branchcc occurs ; [] |1206| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1207,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1207| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1207| 
        MOV       *-SP[3],#6821         ; [CPU_] |1207| 
$C$DW$364	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$364, DW_AT_low_pc(0x00)
	.dwattr $C$DW$364, DW_AT_name("_ssprintf")
	.dwattr $C$DW$364, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1207| 
        ; call occurs [#_ssprintf] ; [] |1207| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1208,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1208| 
        MOV       AH,#2048              ; [CPU_] |1208| 
        MOVL      XAR4,XAR1             ; [CPU_] |1208| 
        MOV       *-SP[2],#0            ; [CPU_] |1208| 
        MOV       AL,#33                ; [CPU_] |1208| 
        MOV       *-SP[3],#0            ; [CPU_] |1208| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1208| 
$C$DW$365	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$365, DW_AT_low_pc(0x00)
	.dwattr $C$DW$365, DW_AT_name("_failedSDO")
	.dwattr $C$DW$365, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1208| 
        ; call occurs [#_failedSDO] ; [] |1208| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1209,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1209| 
        B         $C$L224,UNC           ; [CPU_] |1209| 
        ; branch occurs ; [] |1209| 
$C$L144:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1212,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1212| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1212| 
        ADDL      ACC,XAR1              ; [CPU_] |1212| 
        ADD       ACC,#565 << 0         ; [CPU_] |1212| 
        MOVL      XAR4,ACC              ; [CPU_] |1212| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1212| 
        B         $C$L145,EQ            ; [CPU_] |1212| 
        ; branchcc occurs ; [] |1212| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1212| 
        ADDL      ACC,XAR1              ; [CPU_] |1212| 
        ADD       ACC,#565 << 0         ; [CPU_] |1212| 
        MOVL      XAR4,ACC              ; [CPU_] |1212| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1212| 
        MOVL      ACC,XAR1              ; [CPU_] |1212| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1212| 
        MOVL      XAR4,ACC              ; [CPU_] |1212| 
        MOV       AL,AR6                ; [CPU_] |1212| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1212| 
$C$DW$366	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$366, DW_AT_low_pc(0x00)
	.dwattr $C$DW$366, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$366, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1212| 
        ; call occurs [#_DelAlarm] ; [] |1212| 
        MOV       T,#546                ; [CPU_] |1212| 
        MOVZ      AR6,AL                ; [CPU_] |1212| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1212| 
        ADDL      ACC,XAR1              ; [CPU_] |1212| 
        ADD       ACC,#565 << 0         ; [CPU_] |1212| 
        MOVL      XAR4,ACC              ; [CPU_] |1212| 
        MOVL      XAR5,#50880           ; [CPU_U] |1212| 
        MOVB      XAR7,#0               ; [CPU_] |1212| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1212| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1212| 
        MOVL      XAR4,XAR1             ; [CPU_] |1212| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1212| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1212| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1212| 
$C$DW$367	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$367, DW_AT_low_pc(0x00)
	.dwattr $C$DW$367, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$367, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1212| 
        ; call occurs [#_SetAlarm] ; [] |1212| 
        MOV       T,#546                ; [CPU_] |1212| 
        MOVZ      AR6,AL                ; [CPU_] |1212| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1212| 
        ADDL      ACC,XAR1              ; [CPU_] |1212| 
        ADD       ACC,#565 << 0         ; [CPU_] |1212| 
        MOVL      XAR4,ACC              ; [CPU_] |1212| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1212| 
$C$L145:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1213,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1213| 
        ADDL      ACC,XAR1              ; [CPU_] |1213| 
        MOVL      XAR4,ACC              ; [CPU_] |1213| 
        MOVB      XAR0,#28              ; [CPU_] |1213| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |1213| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1214,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1214| 
        ADDL      ACC,XAR1              ; [CPU_] |1214| 
        MOVL      XAR4,ACC              ; [CPU_] |1214| 
        MOVB      XAR0,#29              ; [CPU_] |1214| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1214| 
        MOV       *-SP[20],AL           ; [CPU_] |1214| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1216,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1216| 
        MOV       AL,*-SP[5]            ; [CPU_] |1216| 
        SUBB      XAR5,#8               ; [CPU_U] |1216| 
        MOVL      XAR4,XAR1             ; [CPU_] |1216| 
        MOVZ      AR5,AR5               ; [CPU_] |1216| 
$C$DW$368	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$368, DW_AT_low_pc(0x00)
	.dwattr $C$DW$368, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$368, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1216| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1216| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1217,column 5,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |1217| 
        B         $C$L147,NEQ           ; [CPU_] |1217| 
        ; branchcc occurs ; [] |1217| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1219,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1219| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1219| 
        ADDL      ACC,XAR1              ; [CPU_] |1219| 
        ADD       ACC,#565 << 0         ; [CPU_] |1219| 
        MOVL      XAR4,ACC              ; [CPU_] |1219| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1219| 
        MOVL      ACC,XAR1              ; [CPU_] |1219| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1219| 
        MOVL      XAR4,ACC              ; [CPU_] |1219| 
        MOV       AL,AR6                ; [CPU_] |1219| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1219| 
$C$DW$369	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$369, DW_AT_low_pc(0x00)
	.dwattr $C$DW$369, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$369, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1219| 
        ; call occurs [#_DelAlarm] ; [] |1219| 
        MOV       T,#546                ; [CPU_] |1219| 
        MOVZ      AR6,AL                ; [CPU_] |1219| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1219| 
        ADDL      ACC,XAR1              ; [CPU_] |1219| 
        ADD       ACC,#565 << 0         ; [CPU_] |1219| 
        MOVL      XAR4,ACC              ; [CPU_] |1219| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1219| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1220,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1220| 
        ADDL      ACC,XAR1              ; [CPU_] |1220| 
        MOVL      XAR4,ACC              ; [CPU_] |1220| 
        MOVB      XAR0,#24              ; [CPU_] |1220| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |1220| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1221,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1221| 
        ADDL      ACC,XAR1              ; [CPU_] |1221| 
        ADD       ACC,#283 << 1         ; [CPU_] |1221| 
        MOVL      XAR4,ACC              ; [CPU_] |1221| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1221| 
        B         $C$L146,EQ            ; [CPU_] |1221| 
        ; branchcc occurs ; [] |1221| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1221,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1221| 
        ADDL      ACC,XAR1              ; [CPU_] |1221| 
        ADD       ACC,#283 << 1         ; [CPU_] |1221| 
        MOVL      XAR4,ACC              ; [CPU_] |1221| 
        MOV       AL,*-SP[17]           ; [CPU_] |1221| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |1221| 
        MOVL      XAR4,XAR1             ; [CPU_] |1221| 
$C$DW$370	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$370, DW_AT_low_pc(0x00)
	.dwattr $C$DW$370, DW_AT_TI_call
	.dwattr $C$DW$370, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |1221| 
        ; call occurs [XAR7] ; [] |1221| 
$C$L146:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1222,column 6,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1222| 
        B         $C$L224,UNC           ; [CPU_] |1222| 
        ; branch occurs ; [] |1222| 
$C$L147:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1224,column 5,is_stmt,isa 0
        MOVB      ACC,#7                ; [CPU_] |1224| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |1224| 
        B         $C$L150,LO            ; [CPU_] |1224| 
        ; branchcc occurs ; [] |1224| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1237,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1237| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1237| 
        ADDL      ACC,XAR1              ; [CPU_] |1237| 
        MOVL      XAR4,ACC              ; [CPU_] |1237| 
        MOVB      XAR0,#25              ; [CPU_] |1237| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |1237| 
        MOVB      AH,#7                 ; [CPU_] |1237| 
        SUB       AH,*-SP[8]            ; [CPU_] |1237| 
        LSL       AH,1                  ; [CPU_] |1237| 
        OR        AH,AL                 ; [CPU_] |1237| 
        ORB       AH,#0x01              ; [CPU_] |1237| 
        MOV       *-SP[16],AH           ; [CPU_] |1237| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1238,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1238| 
        MOV       AL,*-SP[5]            ; [CPU_] |1238| 
        MOV       *-SP[1],AL            ; [CPU_] |1238| 
        SUBB      XAR4,#15              ; [CPU_U] |1238| 
        MOVZ      AR5,AR4               ; [CPU_] |1238| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1238| 
        MOVL      XAR4,XAR1             ; [CPU_] |1238| 
$C$DW$371	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$371, DW_AT_low_pc(0x00)
	.dwattr $C$DW$371, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$371, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1238| 
        ; call occurs [#_lineToSDO] ; [] |1238| 
        CMPB      AL,#0                 ; [CPU_] |1238| 
        B         $C$L148,EQ            ; [CPU_] |1238| 
        ; branchcc occurs ; [] |1238| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1240,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1240| 
        MOV       *-SP[2],AR3           ; [CPU_] |1240| 
        MOV       AL,*-SP[20]           ; [CPU_] |1240| 
        MOVL      XAR4,XAR1             ; [CPU_] |1240| 
        MOV       *-SP[3],AL            ; [CPU_] |1240| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1240| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1240| 
$C$DW$372	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$372, DW_AT_low_pc(0x00)
	.dwattr $C$DW$372, DW_AT_name("_failedSDO")
	.dwattr $C$DW$372, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1240| 
        ; call occurs [#_failedSDO] ; [] |1240| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1241,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1241| 
        B         $C$L224,UNC           ; [CPU_] |1241| 
        ; branch occurs ; [] |1241| 
$C$L148:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1243,column 11,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1243| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1243| 
        MOVL      XAR6,ACC              ; [CPU_] |1243| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1243,column 29,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1243| 
        CMPL      ACC,XAR6              ; [CPU_] |1243| 
        B         $C$L151,LOS           ; [CPU_] |1243| 
        ; branchcc occurs ; [] |1243| 
$C$L149:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1244,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1244| 
        SUBB      XAR4,#16              ; [CPU_U] |1244| 
        MOVZ      AR4,AR4               ; [CPU_] |1244| 
        MOVL      ACC,XAR6              ; [CPU_] |1244| 
        ADDL      XAR4,ACC              ; [CPU_] |1244| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1244| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1243,column 37,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1243| 
        MOVB      ACC,#8                ; [CPU_] |1243| 
        CMPL      ACC,XAR6              ; [CPU_] |1243| 
        B         $C$L149,HI            ; [CPU_] |1243| 
        ; branchcc occurs ; [] |1243| 
        B         $C$L151,UNC           ; [CPU_] |1243| 
        ; branch occurs ; [] |1243| 
$C$L150:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1227,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1227| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1227| 
        ADDL      ACC,XAR1              ; [CPU_] |1227| 
        MOVL      XAR4,ACC              ; [CPU_] |1227| 
        MOVB      XAR0,#25              ; [CPU_] |1227| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |1227| 
        MOV       *-SP[16],AL           ; [CPU_] |1227| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1228,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1228| 
        MOV       AL,*-SP[5]            ; [CPU_] |1228| 
        MOV       *-SP[1],AL            ; [CPU_] |1228| 
        SUBB      XAR4,#15              ; [CPU_U] |1228| 
        MOVZ      AR5,AR4               ; [CPU_] |1228| 
        MOVB      ACC,#7                ; [CPU_] |1228| 
        MOVL      XAR4,XAR1             ; [CPU_] |1228| 
$C$DW$373	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$373, DW_AT_low_pc(0x00)
	.dwattr $C$DW$373, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$373, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1228| 
        ; call occurs [#_lineToSDO] ; [] |1228| 
        CMPB      AL,#0                 ; [CPU_] |1228| 
        B         $C$L151,EQ            ; [CPU_] |1228| 
        ; branchcc occurs ; [] |1228| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1230,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1230| 
        MOV       *-SP[2],AR3           ; [CPU_] |1230| 
        MOV       AL,*-SP[20]           ; [CPU_] |1230| 
        MOVL      XAR4,XAR1             ; [CPU_] |1230| 
        MOV       *-SP[3],AL            ; [CPU_] |1230| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1230| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1230| 
$C$DW$374	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$374, DW_AT_low_pc(0x00)
	.dwattr $C$DW$374, DW_AT_name("_failedSDO")
	.dwattr $C$DW$374, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1230| 
        ; call occurs [#_failedSDO] ; [] |1230| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1231,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1231| 
        B         $C$L224,UNC           ; [CPU_] |1231| 
        ; branch occurs ; [] |1231| 
$C$L151:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1247,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1247| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1247| 
        MOVL      XAR4,XAR1             ; [CPU_] |1247| 
        SUBB      XAR5,#16              ; [CPU_U] |1247| 
        MOVZ      AR5,AR5               ; [CPU_] |1247| 
$C$DW$375	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$375, DW_AT_low_pc(0x00)
	.dwattr $C$DW$375, DW_AT_name("_sendSDO")
	.dwattr $C$DW$375, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1247| 
        ; call occurs [#_sendSDO] ; [] |1247| 
        B         $C$L223,UNC           ; [CPU_] |1247| 
        ; branch occurs ; [] |1247| 
$C$L152:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1148,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L153,NEQ           ; [CPU_] |1148| 
        ; branchcc occurs ; [] |1148| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1149,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1149| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1149| 
        ADDL      ACC,XAR1              ; [CPU_] |1149| 
        MOVL      XAR4,ACC              ; [CPU_] |1149| 
        MOVB      XAR6,#0               ; [CPU_] |1149| 
        MOVB      XAR0,#24              ; [CPU_] |1149| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1149| 
        CMPB      AL,#3                 ; [CPU_] |1149| 
        B         $C$L153,EQ            ; [CPU_] |1149| 
        ; branchcc occurs ; [] |1149| 
        MOVB      XAR6,#1               ; [CPU_] |1149| 
$C$L153:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1150,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L154,EQ            ; [CPU_] |1150| 
        ; branchcc occurs ; [] |1150| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1151,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1151| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1151| 
        MOV       *-SP[3],#6816         ; [CPU_] |1151| 
$C$DW$376	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$376, DW_AT_low_pc(0x00)
	.dwattr $C$DW$376, DW_AT_name("_ssprintf")
	.dwattr $C$DW$376, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1151| 
        ; call occurs [#_ssprintf] ; [] |1151| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1153,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1153| 
        MOV       AH,#2048              ; [CPU_] |1153| 
        MOVL      XAR4,XAR1             ; [CPU_] |1153| 
        MOV       *-SP[2],#0            ; [CPU_] |1153| 
        MOV       AL,#33                ; [CPU_] |1153| 
        MOV       *-SP[3],#0            ; [CPU_] |1153| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1153| 
$C$DW$377	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$377, DW_AT_low_pc(0x00)
	.dwattr $C$DW$377, DW_AT_name("_failedSDO")
	.dwattr $C$DW$377, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1153| 
        ; call occurs [#_failedSDO] ; [] |1153| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1154,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1154| 
        B         $C$L224,UNC           ; [CPU_] |1154| 
        ; branch occurs ; [] |1154| 
$C$L154:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1157,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1157| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1157| 
        ADDL      ACC,XAR1              ; [CPU_] |1157| 
        ADD       ACC,#565 << 0         ; [CPU_] |1157| 
        MOVL      XAR4,ACC              ; [CPU_] |1157| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1157| 
        B         $C$L155,EQ            ; [CPU_] |1157| 
        ; branchcc occurs ; [] |1157| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1157| 
        ADDL      ACC,XAR1              ; [CPU_] |1157| 
        ADD       ACC,#565 << 0         ; [CPU_] |1157| 
        MOVL      XAR4,ACC              ; [CPU_] |1157| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1157| 
        MOVL      ACC,XAR1              ; [CPU_] |1157| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1157| 
        MOVL      XAR4,ACC              ; [CPU_] |1157| 
        MOV       AL,AR6                ; [CPU_] |1157| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1157| 
$C$DW$378	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$378, DW_AT_low_pc(0x00)
	.dwattr $C$DW$378, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$378, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1157| 
        ; call occurs [#_DelAlarm] ; [] |1157| 
        MOV       T,#546                ; [CPU_] |1157| 
        MOVZ      AR6,AL                ; [CPU_] |1157| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1157| 
        ADDL      ACC,XAR1              ; [CPU_] |1157| 
        ADD       ACC,#565 << 0         ; [CPU_] |1157| 
        MOVL      XAR4,ACC              ; [CPU_] |1157| 
        MOVL      XAR5,#50880           ; [CPU_U] |1157| 
        MOVB      XAR7,#0               ; [CPU_] |1157| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1157| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1157| 
        MOVL      XAR4,XAR1             ; [CPU_] |1157| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1157| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1157| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1157| 
$C$DW$379	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$379, DW_AT_low_pc(0x00)
	.dwattr $C$DW$379, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$379, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1157| 
        ; call occurs [#_SetAlarm] ; [] |1157| 
        MOV       T,#546                ; [CPU_] |1157| 
        MOVZ      AR6,AL                ; [CPU_] |1157| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1157| 
        ADDL      ACC,XAR1              ; [CPU_] |1157| 
        ADD       ACC,#565 << 0         ; [CPU_] |1157| 
        MOVL      XAR4,ACC              ; [CPU_] |1157| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1157| 
$C$L155:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1159,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1159| 
        ADDL      ACC,XAR1              ; [CPU_] |1159| 
        MOVL      XAR4,ACC              ; [CPU_] |1159| 
        MOVB      XAR0,#28              ; [CPU_] |1159| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |1159| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1160,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1160| 
        ADDL      ACC,XAR1              ; [CPU_] |1160| 
        MOVL      XAR4,ACC              ; [CPU_] |1160| 
        MOVB      XAR0,#29              ; [CPU_] |1160| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1160| 
        MOV       *-SP[20],AL           ; [CPU_] |1160| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1162,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1162| 
        ADDL      ACC,XAR1              ; [CPU_] |1162| 
        MOVL      XAR4,ACC              ; [CPU_] |1162| 
        MOVB      XAR0,#25              ; [CPU_] |1162| 
        MOVZ      AR6,*+XAR4[AR0]       ; [CPU_] |1162| 
        AND       AL,*+XAR2[3],#0x0010  ; [CPU_] |1162| 
        LSR       AL,4                  ; [CPU_] |1162| 
        MOVU      ACC,AL                ; [CPU_] |1162| 
        CMPL      ACC,XAR6              ; [CPU_] |1162| 
        B         $C$L156,EQ            ; [CPU_] |1162| 
        ; branchcc occurs ; [] |1162| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1163,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1163| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1163| 
        MOV       *-SP[3],#6818         ; [CPU_] |1163| 
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_name("_ssprintf")
	.dwattr $C$DW$380, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1163| 
        ; call occurs [#_ssprintf] ; [] |1163| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1164,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1164| 
        MOVL      XAR4,XAR1             ; [CPU_] |1164| 
        MOV       *-SP[2],AR3           ; [CPU_] |1164| 
        MOV       AL,*-SP[20]           ; [CPU_] |1164| 
        MOV       *-SP[3],AL            ; [CPU_] |1164| 
        MOV       ACC,#2566 << 15       ; [CPU_] |1164| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1164| 
$C$DW$381	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$381, DW_AT_low_pc(0x00)
	.dwattr $C$DW$381, DW_AT_name("_failedSDO")
	.dwattr $C$DW$381, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1164| 
        ; call occurs [#_failedSDO] ; [] |1164| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1165,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1165| 
        B         $C$L224,UNC           ; [CPU_] |1165| 
        ; branch occurs ; [] |1165| 
$C$L156:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1168,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1168| 
        MOV       AL,*-SP[5]            ; [CPU_] |1168| 
        MOVL      XAR4,XAR1             ; [CPU_] |1168| 
        SUBB      XAR5,#8               ; [CPU_U] |1168| 
        MOVZ      AR5,AR5               ; [CPU_] |1168| 
$C$DW$382	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$382, DW_AT_low_pc(0x00)
	.dwattr $C$DW$382, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$382, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1168| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1168| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1169,column 5,is_stmt,isa 0
        MOVB      ACC,#7                ; [CPU_] |1169| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |1169| 
        B         $C$L160,LO            ; [CPU_] |1169| 
        ; branchcc occurs ; [] |1169| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1186,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1186| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1186| 
        ADDL      ACC,XAR1              ; [CPU_] |1186| 
        MOVL      XAR4,ACC              ; [CPU_] |1186| 
        MOVB      XAR0,#25              ; [CPU_] |1186| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |1186| 
        MOVB      AH,#7                 ; [CPU_] |1186| 
        SUB       AH,*-SP[8]            ; [CPU_] |1186| 
        LSL       AH,1                  ; [CPU_] |1186| 
        OR        AH,AL                 ; [CPU_] |1186| 
        ORB       AH,#0x01              ; [CPU_] |1186| 
        MOV       *-SP[16],AH           ; [CPU_] |1186| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1187,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1187| 
        MOV       AL,*-SP[5]            ; [CPU_] |1187| 
        MOV       *-SP[1],AL            ; [CPU_] |1187| 
        SUBB      XAR4,#15              ; [CPU_U] |1187| 
        MOVZ      AR5,AR4               ; [CPU_] |1187| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1187| 
        MOVL      XAR4,XAR1             ; [CPU_] |1187| 
$C$DW$383	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$383, DW_AT_low_pc(0x00)
	.dwattr $C$DW$383, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$383, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1187| 
        ; call occurs [#_lineToSDO] ; [] |1187| 
        CMPB      AL,#0                 ; [CPU_] |1187| 
        B         $C$L157,EQ            ; [CPU_] |1187| 
        ; branchcc occurs ; [] |1187| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1189,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1189| 
        MOV       *-SP[2],AR3           ; [CPU_] |1189| 
        MOV       AL,*-SP[20]           ; [CPU_] |1189| 
        MOVL      XAR4,XAR1             ; [CPU_] |1189| 
        MOV       *-SP[3],AL            ; [CPU_] |1189| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1189| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1189| 
$C$DW$384	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$384, DW_AT_low_pc(0x00)
	.dwattr $C$DW$384, DW_AT_name("_failedSDO")
	.dwattr $C$DW$384, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1189| 
        ; call occurs [#_failedSDO] ; [] |1189| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1190,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1190| 
        B         $C$L224,UNC           ; [CPU_] |1190| 
        ; branch occurs ; [] |1190| 
$C$L157:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1192,column 11,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1192| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1192| 
        MOVL      XAR6,ACC              ; [CPU_] |1192| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1192,column 29,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1192| 
        CMPL      ACC,XAR6              ; [CPU_] |1192| 
        B         $C$L159,LOS           ; [CPU_] |1192| 
        ; branchcc occurs ; [] |1192| 
$C$L158:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1193,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1193| 
        SUBB      XAR4,#16              ; [CPU_U] |1193| 
        MOVZ      AR4,AR4               ; [CPU_] |1193| 
        MOVL      ACC,XAR6              ; [CPU_] |1193| 
        ADDL      XAR4,ACC              ; [CPU_] |1193| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1193| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1192,column 37,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1192| 
        MOVB      ACC,#8                ; [CPU_] |1192| 
        CMPL      ACC,XAR6              ; [CPU_] |1192| 
        B         $C$L158,HI            ; [CPU_] |1192| 
        ; branchcc occurs ; [] |1192| 
$C$L159:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1195,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1195| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1195| 
        MOVL      XAR4,XAR1             ; [CPU_] |1195| 
        SUBB      XAR5,#16              ; [CPU_U] |1195| 
        MOVZ      AR5,AR5               ; [CPU_] |1195| 
$C$DW$385	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$385, DW_AT_low_pc(0x00)
	.dwattr $C$DW$385, DW_AT_name("_sendSDO")
	.dwattr $C$DW$385, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1195| 
        ; call occurs [#_sendSDO] ; [] |1195| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1197,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1197| 
        MOV       AL,*-SP[5]            ; [CPU_] |1197| 
$C$DW$386	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$386, DW_AT_low_pc(0x00)
	.dwattr $C$DW$386, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$386, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1197| 
        ; call occurs [#_resetSDOline] ; [] |1197| 
        B         $C$L223,UNC           ; [CPU_] |1197| 
        ; branch occurs ; [] |1197| 
$C$L160:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1172,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1172| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1172| 
        ADDL      ACC,XAR1              ; [CPU_] |1172| 
        MOVL      XAR4,ACC              ; [CPU_] |1172| 
        MOVB      XAR0,#25              ; [CPU_] |1172| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |1172| 
        MOV       *-SP[16],AL           ; [CPU_] |1172| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1173,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1173| 
        MOV       AL,*-SP[5]            ; [CPU_] |1173| 
        MOV       *-SP[1],AL            ; [CPU_] |1173| 
        SUBB      XAR4,#15              ; [CPU_U] |1173| 
        MOVZ      AR5,AR4               ; [CPU_] |1173| 
        MOVB      ACC,#7                ; [CPU_] |1173| 
        MOVL      XAR4,XAR1             ; [CPU_] |1173| 
$C$DW$387	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$387, DW_AT_low_pc(0x00)
	.dwattr $C$DW$387, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$387, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1173| 
        ; call occurs [#_lineToSDO] ; [] |1173| 
        CMPB      AL,#0                 ; [CPU_] |1173| 
        B         $C$L161,EQ            ; [CPU_] |1173| 
        ; branchcc occurs ; [] |1173| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1175,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1175| 
        MOV       *-SP[2],AR3           ; [CPU_] |1175| 
        MOV       AL,*-SP[20]           ; [CPU_] |1175| 
        MOVL      XAR4,XAR1             ; [CPU_] |1175| 
        MOV       *-SP[3],AL            ; [CPU_] |1175| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1175| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1175| 
$C$DW$388	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$388, DW_AT_low_pc(0x00)
	.dwattr $C$DW$388, DW_AT_name("_failedSDO")
	.dwattr $C$DW$388, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1175| 
        ; call occurs [#_failedSDO] ; [] |1175| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1176,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1176| 
        B         $C$L224,UNC           ; [CPU_] |1176| 
        ; branch occurs ; [] |1176| 
$C$L161:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1179,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1179| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1179| 
        ADDL      ACC,XAR1              ; [CPU_] |1179| 
        MOVL      XAR4,ACC              ; [CPU_] |1179| 
        MOVB      XAR6,#0               ; [CPU_] |1179| 
        MOVB      XAR0,#25              ; [CPU_] |1179| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1179| 
        B         $C$L162,NEQ           ; [CPU_] |1179| 
        ; branchcc occurs ; [] |1179| 
        MOVB      XAR6,#1               ; [CPU_] |1179| 
$C$L162:    
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1179| 
        ADDL      ACC,XAR1              ; [CPU_] |1179| 
        MOVL      XAR4,ACC              ; [CPU_] |1179| 
        MOVB      XAR0,#25              ; [CPU_] |1179| 
        MOV       *+XAR4[AR0],AR6       ; [CPU_] |1179| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1181,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1181| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1181| 
        SUBB      XAR5,#16              ; [CPU_U] |1181| 
        MOVL      XAR4,XAR1             ; [CPU_] |1181| 
        MOVZ      AR5,AR5               ; [CPU_] |1181| 
$C$DW$389	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$389, DW_AT_low_pc(0x00)
	.dwattr $C$DW$389, DW_AT_name("_sendSDO")
	.dwattr $C$DW$389, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1181| 
        ; call occurs [#_sendSDO] ; [] |1181| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1182,column 5,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1182| 
        ; branch occurs ; [] |1182| 
$C$L163:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1021,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |1021| 
        B         $C$L173,EQ            ; [CPU_] |1021| 
        ; branchcc occurs ; [] |1021| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1094,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L164,NEQ           ; [CPU_] |1094| 
        ; branchcc occurs ; [] |1094| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1095,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1095| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1095| 
        ADDL      ACC,XAR1              ; [CPU_] |1095| 
        MOVL      XAR4,ACC              ; [CPU_] |1095| 
        MOVB      XAR6,#0               ; [CPU_] |1095| 
        MOVB      XAR0,#24              ; [CPU_] |1095| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1095| 
        CMPB      AL,#3                 ; [CPU_] |1095| 
        B         $C$L164,EQ            ; [CPU_] |1095| 
        ; branchcc occurs ; [] |1095| 
        MOVB      XAR6,#1               ; [CPU_] |1095| 
$C$L164:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1096,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L165,EQ            ; [CPU_] |1096| 
        ; branchcc occurs ; [] |1096| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1097,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1097| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1097| 
        MOV       *-SP[3],#6807         ; [CPU_] |1097| 
$C$DW$390	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$390, DW_AT_low_pc(0x00)
	.dwattr $C$DW$390, DW_AT_name("_ssprintf")
	.dwattr $C$DW$390, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1097| 
        ; call occurs [#_ssprintf] ; [] |1097| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1098,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1098| 
        MOV       AH,#2048              ; [CPU_] |1098| 
        MOVL      XAR4,XAR1             ; [CPU_] |1098| 
        MOV       *-SP[2],#0            ; [CPU_] |1098| 
        MOV       AL,#33                ; [CPU_] |1098| 
        MOV       *-SP[3],#0            ; [CPU_] |1098| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1098| 
$C$DW$391	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$391, DW_AT_low_pc(0x00)
	.dwattr $C$DW$391, DW_AT_name("_failedSDO")
	.dwattr $C$DW$391, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1098| 
        ; call occurs [#_failedSDO] ; [] |1098| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1099,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1099| 
        B         $C$L224,UNC           ; [CPU_] |1099| 
        ; branch occurs ; [] |1099| 
$C$L165:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1102,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1102| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1102| 
        ADDL      ACC,XAR1              ; [CPU_] |1102| 
        ADD       ACC,#565 << 0         ; [CPU_] |1102| 
        MOVL      XAR4,ACC              ; [CPU_] |1102| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |1102| 
        B         $C$L166,EQ            ; [CPU_] |1102| 
        ; branchcc occurs ; [] |1102| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1102| 
        ADDL      ACC,XAR1              ; [CPU_] |1102| 
        ADD       ACC,#565 << 0         ; [CPU_] |1102| 
        MOVL      XAR4,ACC              ; [CPU_] |1102| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1102| 
        MOVL      ACC,XAR1              ; [CPU_] |1102| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1102| 
        MOVL      XAR4,ACC              ; [CPU_] |1102| 
        MOV       AL,AR6                ; [CPU_] |1102| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1102| 
$C$DW$392	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$392, DW_AT_low_pc(0x00)
	.dwattr $C$DW$392, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$392, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1102| 
        ; call occurs [#_DelAlarm] ; [] |1102| 
        MOV       T,#546                ; [CPU_] |1102| 
        MOVZ      AR6,AL                ; [CPU_] |1102| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1102| 
        ADDL      ACC,XAR1              ; [CPU_] |1102| 
        ADD       ACC,#565 << 0         ; [CPU_] |1102| 
        MOVL      XAR4,ACC              ; [CPU_] |1102| 
        MOVL      XAR5,#50880           ; [CPU_U] |1102| 
        MOVB      XAR7,#0               ; [CPU_] |1102| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1102| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |1102| 
        MOVL      XAR4,XAR1             ; [CPU_] |1102| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |1102| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1102| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |1102| 
$C$DW$393	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$393, DW_AT_low_pc(0x00)
	.dwattr $C$DW$393, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$393, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |1102| 
        ; call occurs [#_SetAlarm] ; [] |1102| 
        MOV       T,#546                ; [CPU_] |1102| 
        MOVZ      AR6,AL                ; [CPU_] |1102| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1102| 
        ADDL      ACC,XAR1              ; [CPU_] |1102| 
        ADD       ACC,#565 << 0         ; [CPU_] |1102| 
        MOVL      XAR4,ACC              ; [CPU_] |1102| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1102| 
$C$L166:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1103,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1103| 
        ADDL      ACC,XAR1              ; [CPU_] |1103| 
        MOVL      XAR4,ACC              ; [CPU_] |1103| 
        MOVB      XAR0,#28              ; [CPU_] |1103| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |1103| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1104,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1104| 
        ADDL      ACC,XAR1              ; [CPU_] |1104| 
        MOVL      XAR4,ACC              ; [CPU_] |1104| 
        MOVB      XAR0,#29              ; [CPU_] |1104| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1104| 
        MOV       *-SP[20],AL           ; [CPU_] |1104| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1106,column 5,is_stmt,isa 0
        TBIT      *+XAR2[3],#1          ; [CPU_] |1106| 
        B         $C$L170,TC            ; [CPU_] |1106| 
        ; branchcc occurs ; [] |1106| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1125,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |1125| 
        B         $C$L167,NTC           ; [CPU_] |1125| 
        ; branchcc occurs ; [] |1125| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1126,column 7,is_stmt,isa 0
        MOVB      XAR0,#9               ; [CPU_] |1126| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR2[AR0] << 16 ; [CPU_] |1126| 
        ADDU      ACC,*+XAR2[7]         ; [CPU_] |1126| 
        MOVL      XAR7,ACC              ; [CPU_] |1126| 
        MOVB      XAR0,#8               ; [CPU_] |1126| 
        MOV       ACC,*+XAR2[AR0] << 8  ; [CPU_] |1126| 
        MOVB      XAR0,#10              ; [CPU_] |1126| 
        ADDL      ACC,XAR7              ; [CPU_] |1126| 
        MOVL      XAR6,ACC              ; [CPU_] |1126| 
        MOV       T,#24                 ; [CPU_] |1126| 
        MOVU      ACC,*+XAR2[AR0]       ; [CPU_] |1126| 
        LSLL      ACC,T                 ; [CPU_] |1126| 
        ADDL      ACC,XAR6              ; [CPU_] |1126| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1127,column 7,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1127| 
        MOVZ      AR5,*-SP[5]           ; [CPU_] |1127| 
$C$DW$394	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$394, DW_AT_low_pc(0x00)
	.dwattr $C$DW$394, DW_AT_name("_setSDOlineRestBytes")
	.dwattr $C$DW$394, DW_AT_TI_call

        LCR       #_setSDOlineRestBytes ; [CPU_] |1127| 
        ; call occurs [#_setSDOlineRestBytes] ; [] |1127| 
        CMPB      AL,#0                 ; [CPU_] |1127| 
        B         $C$L167,EQ            ; [CPU_] |1127| 
        ; branchcc occurs ; [] |1127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1129,column 8,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1129| 
        MOV       *-SP[2],AR3           ; [CPU_] |1129| 
        MOV       AL,*-SP[20]           ; [CPU_] |1129| 
        MOVL      XAR4,XAR1             ; [CPU_] |1129| 
        MOV       *-SP[3],AL            ; [CPU_] |1129| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1129| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1129| 
$C$DW$395	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$395, DW_AT_low_pc(0x00)
	.dwattr $C$DW$395, DW_AT_name("_failedSDO")
	.dwattr $C$DW$395, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1129| 
        ; call occurs [#_failedSDO] ; [] |1129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1130,column 8,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1130| 
        B         $C$L224,UNC           ; [CPU_] |1130| 
        ; branch occurs ; [] |1130| 
$C$L167:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1134,column 6,is_stmt,isa 0
        MOVB      *-SP[16],#96,UNC      ; [CPU_] |1134| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1135,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1135| 
        MOVL      XAR6,ACC              ; [CPU_] |1135| 
        MOVB      ACC,#8                ; [CPU_] |1135| 
        CMPL      ACC,XAR6              ; [CPU_] |1135| 
        B         $C$L169,LOS           ; [CPU_] |1135| 
        ; branchcc occurs ; [] |1135| 
$C$L168:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1136,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1136| 
        SUBB      XAR4,#16              ; [CPU_U] |1136| 
        MOVZ      AR4,AR4               ; [CPU_] |1136| 
        MOVL      ACC,XAR6              ; [CPU_] |1136| 
        ADDL      XAR4,ACC              ; [CPU_] |1136| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1136| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1135,column 27,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1135| 
        MOVB      ACC,#8                ; [CPU_] |1135| 
        CMPL      ACC,XAR6              ; [CPU_] |1135| 
        B         $C$L168,HI            ; [CPU_] |1135| 
        ; branchcc occurs ; [] |1135| 
$C$L169:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1138,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1138| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1138| 
        MOVL      XAR4,XAR1             ; [CPU_] |1138| 
        SUBB      XAR5,#16              ; [CPU_U] |1138| 
        MOVZ      AR5,AR5               ; [CPU_] |1138| 
$C$DW$396	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$396, DW_AT_low_pc(0x00)
	.dwattr $C$DW$396, DW_AT_name("_sendSDO")
	.dwattr $C$DW$396, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1138| 
        ; call occurs [#_sendSDO] ; [] |1138| 
        B         $C$L223,UNC           ; [CPU_] |1138| 
        ; branch occurs ; [] |1138| 
$C$L170:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1108,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x000c  ; [CPU_] |1108| 
        MOVB      AH,#4                 ; [CPU_] |1108| 
        LSR       AL,2                  ; [CPU_] |1108| 
        SUB       AH,AL                 ; [CPU_] |1108| 
        MOVU      ACC,AH                ; [CPU_] |1108| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1108| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1110,column 6,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1110| 
        ADDB      XAR2,#7               ; [CPU_] |1110| 
        MOVL      XAR4,XAR1             ; [CPU_] |1110| 
        MOV       *-SP[1],AL            ; [CPU_] |1110| 
        MOVL      XAR5,XAR2             ; [CPU_] |1110| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1110| 
$C$DW$397	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$397, DW_AT_low_pc(0x00)
	.dwattr $C$DW$397, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$397, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |1110| 
        ; call occurs [#_SDOtoLine] ; [] |1110| 
        CMPB      AL,#0                 ; [CPU_] |1110| 
        B         $C$L171,EQ            ; [CPU_] |1110| 
        ; branchcc occurs ; [] |1110| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1112,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1112| 
        MOV       *-SP[2],AR3           ; [CPU_] |1112| 
        MOV       AL,*-SP[20]           ; [CPU_] |1112| 
        MOVL      XAR4,XAR1             ; [CPU_] |1112| 
        MOV       *-SP[3],AL            ; [CPU_] |1112| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1112| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1112| 
$C$DW$398	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$398, DW_AT_low_pc(0x00)
	.dwattr $C$DW$398, DW_AT_name("_failedSDO")
	.dwattr $C$DW$398, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1112| 
        ; call occurs [#_failedSDO] ; [] |1112| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1113,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1113| 
        B         $C$L224,UNC           ; [CPU_] |1113| 
        ; branch occurs ; [] |1113| 
$C$L171:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1117,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1117| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1117| 
        ADDL      ACC,XAR1              ; [CPU_] |1117| 
        ADD       ACC,#565 << 0         ; [CPU_] |1117| 
        MOVL      XAR4,ACC              ; [CPU_] |1117| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |1117| 
        MOVL      ACC,XAR1              ; [CPU_] |1117| 
        ADD       ACC,#5921 << 0        ; [CPU_] |1117| 
        MOVL      XAR4,ACC              ; [CPU_] |1117| 
        MOV       AL,AR6                ; [CPU_] |1117| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |1117| 
$C$DW$399	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$399, DW_AT_low_pc(0x00)
	.dwattr $C$DW$399, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$399, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |1117| 
        ; call occurs [#_DelAlarm] ; [] |1117| 
        MOV       T,#546                ; [CPU_] |1117| 
        MOVZ      AR6,AL                ; [CPU_] |1117| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1117| 
        ADDL      ACC,XAR1              ; [CPU_] |1117| 
        ADD       ACC,#565 << 0         ; [CPU_] |1117| 
        MOVL      XAR4,ACC              ; [CPU_] |1117| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1118,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1118| 
        MOVL      XAR6,*-SP[8]          ; [CPU_] |1118| 
        ADDL      ACC,XAR1              ; [CPU_] |1118| 
        MOVL      XAR4,ACC              ; [CPU_] |1118| 
        MOVB      XAR0,#30              ; [CPU_] |1118| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |1118| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1119,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1119| 
        ADDL      ACC,XAR1              ; [CPU_] |1119| 
        MOVL      XAR4,ACC              ; [CPU_] |1119| 
        MOVB      XAR0,#24              ; [CPU_] |1119| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |1119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1120,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1120| 
        ADDL      ACC,XAR1              ; [CPU_] |1120| 
        ADD       ACC,#283 << 1         ; [CPU_] |1120| 
        MOVL      XAR4,ACC              ; [CPU_] |1120| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1120| 
        B         $C$L172,EQ            ; [CPU_] |1120| 
        ; branchcc occurs ; [] |1120| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1120,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1120| 
        ADDL      ACC,XAR1              ; [CPU_] |1120| 
        ADD       ACC,#283 << 1         ; [CPU_] |1120| 
        MOVL      XAR4,ACC              ; [CPU_] |1120| 
        MOV       AL,*-SP[17]           ; [CPU_] |1120| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |1120| 
        MOVL      XAR4,XAR1             ; [CPU_] |1120| 
$C$DW$400	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$400, DW_AT_low_pc(0x00)
	.dwattr $C$DW$400, DW_AT_TI_call
	.dwattr $C$DW$400, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |1120| 
        ; call occurs [XAR7] ; [] |1120| 
$C$L172:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1121,column 6,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1121| 
        B         $C$L224,UNC           ; [CPU_] |1121| 
        ; branch occurs ; [] |1121| 
$C$L173:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1022,column 5,is_stmt,isa 0
        MOV       ACC,*+XAR2[5] << #8   ; [CPU_] |1022| 
        OR        AL,*+XAR2[4]          ; [CPU_] |1022| 
        MOVZ      AR3,AL                ; [CPU_] |1022| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1023,column 5,is_stmt,isa 0
        MOV       AL,*+XAR2[6]          ; [CPU_] |1023| 
        MOV       *-SP[20],AL           ; [CPU_] |1023| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1029,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L174,NEQ           ; [CPU_] |1029| 
        ; branchcc occurs ; [] |1029| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1030,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1030| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1030| 
        MOV       *-SP[3],#6802         ; [CPU_] |1030| 
$C$DW$401	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$401, DW_AT_low_pc(0x00)
	.dwattr $C$DW$401, DW_AT_name("_ssprintf")
	.dwattr $C$DW$401, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1030| 
        ; call occurs [#_ssprintf] ; [] |1030| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1032,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1032| 
        MOV       AH,#2048              ; [CPU_] |1032| 
        MOVL      XAR4,XAR1             ; [CPU_] |1032| 
        MOV       *-SP[2],AR3           ; [CPU_] |1032| 
        MOV       AL,*-SP[20]           ; [CPU_] |1032| 
        MOV       *-SP[3],AL            ; [CPU_] |1032| 
        MOV       AL,#33                ; [CPU_] |1032| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1032| 
$C$DW$402	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$402, DW_AT_low_pc(0x00)
	.dwattr $C$DW$402, DW_AT_name("_failedSDO")
	.dwattr $C$DW$402, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1032| 
        ; call occurs [#_failedSDO] ; [] |1032| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1033,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1033| 
        B         $C$L224,UNC           ; [CPU_] |1033| 
        ; branch occurs ; [] |1033| 
$C$L174:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1037,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1037| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOVL      XAR4,XAR1             ; [CPU_] |1037| 
        SUBB      XAR5,#5               ; [CPU_U] |1037| 
        MOVZ      AR5,AR5               ; [CPU_] |1037| 
$C$DW$403	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$403, DW_AT_low_pc(0x00)
	.dwattr $C$DW$403, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$403, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |1037| 
        ; call occurs [#_getSDOfreeLine] ; [] |1037| 
        CMPB      AL,#0                 ; [CPU_] |1037| 
        B         $C$L175,EQ            ; [CPU_] |1037| 
        ; branchcc occurs ; [] |1037| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1039,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1039| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1039| 
        MOV       *-SP[3],#6769         ; [CPU_] |1039| 
$C$DW$404	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$404, DW_AT_low_pc(0x00)
	.dwattr $C$DW$404, DW_AT_name("_ssprintf")
	.dwattr $C$DW$404, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1039| 
        ; call occurs [#_ssprintf] ; [] |1039| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1040,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1040| 
        MOV       AH,#2048              ; [CPU_] |1040| 
        MOVL      XAR4,XAR1             ; [CPU_] |1040| 
        MOV       *-SP[2],AR3           ; [CPU_] |1040| 
        MOV       AL,*-SP[20]           ; [CPU_] |1040| 
        MOV       *-SP[3],AL            ; [CPU_] |1040| 
        MOV       AL,#33                ; [CPU_] |1040| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1040| 
$C$DW$405	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$405, DW_AT_low_pc(0x00)
	.dwattr $C$DW$405, DW_AT_name("_failedSDO")
	.dwattr $C$DW$405, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1040| 
        ; call occurs [#_failedSDO] ; [] |1040| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1041,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1041| 
        B         $C$L224,UNC           ; [CPU_] |1041| 
        ; branch occurs ; [] |1041| 
$C$L175:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1043,column 5,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1043| 
        MOVB      *-SP[2],#3,UNC        ; [CPU_] |1043| 
        MOVL      XAR4,XAR1             ; [CPU_] |1043| 
        MOVZ      AR5,AR3               ; [CPU_] |1043| 
        MOV       AH,*-SP[18]           ; [CPU_] |1043| 
        MOV       AL,*-SP[5]            ; [CPU_] |1043| 
$C$DW$406	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$406, DW_AT_low_pc(0x00)
	.dwattr $C$DW$406, DW_AT_name("_initSDOline")
	.dwattr $C$DW$406, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |1043| 
        ; call occurs [#_initSDOline] ; [] |1043| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1045,column 5,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1045| 
        MOV       AL,*-SP[5]            ; [CPU_] |1045| 
$C$DW$407	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$407, DW_AT_low_pc(0x00)
	.dwattr $C$DW$407, DW_AT_name("_objdictToSDOline")
	.dwattr $C$DW$407, DW_AT_TI_call

        LCR       #_objdictToSDOline    ; [CPU_] |1045| 
        ; call occurs [#_objdictToSDOline] ; [] |1045| 
        MOVL      XAR2,ACC              ; [CPU_] |1045| 
        TEST      ACC                   ; [CPU_] |1045| 
        B         $C$L176,EQ            ; [CPU_] |1045| 
        ; branchcc occurs ; [] |1045| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1048,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1048| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1048| 
        MOV       *-SP[3],#6804         ; [CPU_] |1048| 
$C$DW$408	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$408, DW_AT_low_pc(0x00)
	.dwattr $C$DW$408, DW_AT_name("_ssprintf")
	.dwattr $C$DW$408, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1048| 
        ; call occurs [#_ssprintf] ; [] |1048| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1050,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1050| 
        MOVL      XAR4,XAR1             ; [CPU_] |1050| 
        MOV       *-SP[2],AR3           ; [CPU_] |1050| 
        MOV       AL,*-SP[20]           ; [CPU_] |1050| 
        MOV       *-SP[3],AL            ; [CPU_] |1050| 
        MOVL      ACC,XAR2              ; [CPU_] |1050| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1050| 
$C$DW$409	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$409, DW_AT_low_pc(0x00)
	.dwattr $C$DW$409, DW_AT_name("_failedSDO")
	.dwattr $C$DW$409, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1050| 
        ; call occurs [#_failedSDO] ; [] |1050| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1051,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1051| 
        B         $C$L224,UNC           ; [CPU_] |1051| 
        ; branch occurs ; [] |1051| 
$C$L176:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1055,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1055| 
        MOV       AL,*-SP[5]            ; [CPU_] |1055| 
        MOVL      XAR4,XAR1             ; [CPU_] |1055| 
        SUBB      XAR5,#8               ; [CPU_U] |1055| 
        MOVZ      AR5,AR5               ; [CPU_] |1055| 
$C$DW$410	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$410, DW_AT_low_pc(0x00)
	.dwattr $C$DW$410, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$410, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |1055| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |1055| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1056,column 5,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |1056| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |1056| 
        B         $C$L180,LO            ; [CPU_] |1056| 
        ; branchcc occurs ; [] |1056| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1072,column 6,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |1072| 
        SUB       AL,*-SP[8]            ; [CPU_] |1072| 
        LSL       AL,2                  ; [CPU_] |1072| 
        ORB       AL,#0x43              ; [CPU_] |1072| 
        MOV       *-SP[16],AL           ; [CPU_] |1072| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1073,column 6,is_stmt,isa 0
        AND       AL,AR3,#0x00ff        ; [CPU_] |1073| 
        MOV       *-SP[15],AL           ; [CPU_] |1073| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1074,column 6,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1074| 
        LSR       AL,8                  ; [CPU_] |1074| 
        MOV       *-SP[14],AL           ; [CPU_] |1074| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1075,column 6,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[13],AL           ; [CPU_] |1075| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1076,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1076| 
        MOV       AL,*-SP[5]            ; [CPU_] |1076| 
        SUBB      XAR4,#12              ; [CPU_U] |1076| 
        MOVZ      AR5,AR4               ; [CPU_] |1076| 
        MOV       *-SP[1],AL            ; [CPU_] |1076| 
        MOVL      XAR4,XAR1             ; [CPU_] |1076| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1076| 
$C$DW$411	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$411, DW_AT_low_pc(0x00)
	.dwattr $C$DW$411, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$411, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1076| 
        ; call occurs [#_lineToSDO] ; [] |1076| 
        CMPB      AL,#0                 ; [CPU_] |1076| 
        B         $C$L177,EQ            ; [CPU_] |1076| 
        ; branchcc occurs ; [] |1076| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1078,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1078| 
        MOV       *-SP[2],AR3           ; [CPU_] |1078| 
        MOV       AL,*-SP[20]           ; [CPU_] |1078| 
        MOVL      XAR4,XAR1             ; [CPU_] |1078| 
        MOV       *-SP[3],AL            ; [CPU_] |1078| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1078| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1078| 
$C$DW$412	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$412, DW_AT_low_pc(0x00)
	.dwattr $C$DW$412, DW_AT_name("_failedSDO")
	.dwattr $C$DW$412, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1078| 
        ; call occurs [#_failedSDO] ; [] |1078| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1079,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1079| 
        B         $C$L224,UNC           ; [CPU_] |1079| 
        ; branch occurs ; [] |1079| 
$C$L177:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1081,column 11,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |1081| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1081| 
        MOVL      XAR6,ACC              ; [CPU_] |1081| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1081,column 29,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1081| 
        CMPL      ACC,XAR6              ; [CPU_] |1081| 
        B         $C$L179,LOS           ; [CPU_] |1081| 
        ; branchcc occurs ; [] |1081| 
$C$L178:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1082,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1082| 
        SUBB      XAR4,#16              ; [CPU_U] |1082| 
        MOVZ      AR4,AR4               ; [CPU_] |1082| 
        MOVL      ACC,XAR6              ; [CPU_] |1082| 
        ADDL      XAR4,ACC              ; [CPU_] |1082| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1082| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1081,column 37,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1081| 
        MOVB      ACC,#8                ; [CPU_] |1081| 
        CMPL      ACC,XAR6              ; [CPU_] |1081| 
        B         $C$L178,HI            ; [CPU_] |1081| 
        ; branchcc occurs ; [] |1081| 
$C$L179:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1085,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1085| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1085| 
        MOVL      XAR4,XAR1             ; [CPU_] |1085| 
        SUBB      XAR5,#16              ; [CPU_U] |1085| 
        MOVZ      AR5,AR5               ; [CPU_] |1085| 
$C$DW$413	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$413, DW_AT_low_pc(0x00)
	.dwattr $C$DW$413, DW_AT_name("_sendSDO")
	.dwattr $C$DW$413, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1085| 
        ; call occurs [#_sendSDO] ; [] |1085| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1087,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |1087| 
        MOV       AL,*-SP[5]            ; [CPU_] |1087| 
$C$DW$414	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$414, DW_AT_low_pc(0x00)
	.dwattr $C$DW$414, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$414, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1087| 
        ; call occurs [#_resetSDOline] ; [] |1087| 
        B         $C$L223,UNC           ; [CPU_] |1087| 
        ; branch occurs ; [] |1087| 
$C$L180:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1059,column 6,is_stmt,isa 0
        MOVB      *-SP[16],#65,UNC      ; [CPU_] |1059| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1060,column 6,is_stmt,isa 0
        AND       AL,AR3,#0x00ff        ; [CPU_] |1060| 
        MOV       *-SP[15],AL           ; [CPU_] |1060| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1061,column 6,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1061| 
        LSR       AL,8                  ; [CPU_] |1061| 
        MOV       *-SP[14],AL           ; [CPU_] |1061| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1062,column 6,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[13],AL           ; [CPU_] |1062| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1063,column 6,is_stmt,isa 0
        MOV       AL,*-SP[8]            ; [CPU_] |1063| 
        MOV       *-SP[12],AL           ; [CPU_] |1063| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1064,column 6,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1064| 
        SFR       ACC,8                 ; [CPU_] |1064| 
        MOV       *-SP[11],AL           ; [CPU_] |1064| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1065,column 6,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |1065| 
        MOVH      *-SP[10],ACC << 0     ; [CPU_] |1065| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1066,column 6,is_stmt,isa 0
        MOV       T,#24                 ; [CPU_] |1066| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1066| 
        LSRL      ACC,T                 ; [CPU_] |1066| 
        MOV       *-SP[9],AL            ; [CPU_] |1066| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1068,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1068| 
        MOVL      XAR4,XAR1             ; [CPU_] |1068| 
        MOV       AH,*-SP[18]           ; [CPU_] |1068| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        SUBB      XAR5,#16              ; [CPU_U] |1068| 
        MOVZ      AR5,AR5               ; [CPU_] |1068| 
$C$DW$415	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$415, DW_AT_low_pc(0x00)
	.dwattr $C$DW$415, DW_AT_name("_sendSDO")
	.dwattr $C$DW$415, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1068| 
        ; call occurs [#_sendSDO] ; [] |1068| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1069,column 5,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |1069| 
        ; branch occurs ; [] |1069| 
$C$L181:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 891,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |891| 
        B         $C$L194,EQ            ; [CPU_] |891| 
        ; branchcc occurs ; [] |891| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 960,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L182,NEQ           ; [CPU_] |960| 
        ; branchcc occurs ; [] |960| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 961,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |961| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |961| 
        ADDL      ACC,XAR1              ; [CPU_] |961| 
        MOVL      XAR4,ACC              ; [CPU_] |961| 
        MOVB      XAR6,#0               ; [CPU_] |961| 
        MOVB      XAR0,#24              ; [CPU_] |961| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |961| 
        CMPB      AL,#2                 ; [CPU_] |961| 
        B         $C$L182,EQ            ; [CPU_] |961| 
        ; branchcc occurs ; [] |961| 
        MOVB      XAR6,#1               ; [CPU_] |961| 
$C$L182:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 962,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L183,EQ            ; [CPU_] |962| 
        ; branchcc occurs ; [] |962| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 963,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |963| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |963| 
        MOV       *-SP[3],#6789         ; [CPU_] |963| 
$C$DW$416	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$416, DW_AT_low_pc(0x00)
	.dwattr $C$DW$416, DW_AT_name("_ssprintf")
	.dwattr $C$DW$416, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |963| 
        ; call occurs [#_ssprintf] ; [] |963| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 964,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |964| 
        MOV       AH,#2048              ; [CPU_] |964| 
        MOVL      XAR4,XAR1             ; [CPU_] |964| 
        MOV       *-SP[2],#0            ; [CPU_] |964| 
        MOV       AL,#33                ; [CPU_] |964| 
        MOV       *-SP[3],#0            ; [CPU_] |964| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |964| 
$C$DW$417	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$417, DW_AT_low_pc(0x00)
	.dwattr $C$DW$417, DW_AT_name("_failedSDO")
	.dwattr $C$DW$417, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |964| 
        ; call occurs [#_failedSDO] ; [] |964| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 965,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |965| 
        B         $C$L224,UNC           ; [CPU_] |965| 
        ; branch occurs ; [] |965| 
$C$L183:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 968,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |968| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |968| 
        ADDL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,#565 << 0         ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |968| 
        B         $C$L184,EQ            ; [CPU_] |968| 
        ; branchcc occurs ; [] |968| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |968| 
        ADDL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,#565 << 0         ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |968| 
        MOVL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,#5921 << 0        ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        MOV       AL,AR6                ; [CPU_] |968| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |968| 
$C$DW$418	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$418, DW_AT_low_pc(0x00)
	.dwattr $C$DW$418, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$418, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |968| 
        ; call occurs [#_DelAlarm] ; [] |968| 
        MOV       T,#546                ; [CPU_] |968| 
        MOVZ      AR6,AL                ; [CPU_] |968| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |968| 
        ADDL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,#565 << 0         ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        MOVL      XAR5,#50880           ; [CPU_U] |968| 
        MOVB      XAR7,#0               ; [CPU_] |968| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |968| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |968| 
        MOVL      XAR4,XAR1             ; [CPU_] |968| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |968| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |968| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |968| 
$C$DW$419	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$419, DW_AT_low_pc(0x00)
	.dwattr $C$DW$419, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$419, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |968| 
        ; call occurs [#_SetAlarm] ; [] |968| 
        MOV       T,#546                ; [CPU_] |968| 
        MOVZ      AR6,AL                ; [CPU_] |968| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |968| 
        ADDL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,#565 << 0         ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |968| 
$C$L184:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 969,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |969| 
        ADDL      ACC,XAR1              ; [CPU_] |969| 
        MOVL      XAR4,ACC              ; [CPU_] |969| 
        MOVB      XAR0,#28              ; [CPU_] |969| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |969| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 970,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |970| 
        ADDL      ACC,XAR1              ; [CPU_] |970| 
        MOVL      XAR4,ACC              ; [CPU_] |970| 
        MOVB      XAR0,#29              ; [CPU_] |970| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |970| 
        MOV       *-SP[20],AL           ; [CPU_] |970| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 972,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |972| 
        ADDL      ACC,XAR1              ; [CPU_] |972| 
        MOVL      XAR4,ACC              ; [CPU_] |972| 
        MOVB      XAR0,#25              ; [CPU_] |972| 
        MOVZ      AR6,*+XAR4[AR0]       ; [CPU_] |972| 
        AND       AL,*+XAR2[3],#0x0010  ; [CPU_] |972| 
        LSR       AL,4                  ; [CPU_] |972| 
        MOVU      ACC,AL                ; [CPU_] |972| 
        CMPL      ACC,XAR6              ; [CPU_] |972| 
        B         $C$L185,EQ            ; [CPU_] |972| 
        ; branchcc occurs ; [] |972| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 973,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |973| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |973| 
        MOV       *-SP[3],#6790         ; [CPU_] |973| 
$C$DW$420	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$420, DW_AT_low_pc(0x00)
	.dwattr $C$DW$420, DW_AT_name("_ssprintf")
	.dwattr $C$DW$420, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |973| 
        ; call occurs [#_ssprintf] ; [] |973| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 974,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |974| 
        MOVL      XAR4,XAR1             ; [CPU_] |974| 
        MOV       *-SP[2],AR3           ; [CPU_] |974| 
        MOV       AL,*-SP[20]           ; [CPU_] |974| 
        MOV       *-SP[3],AL            ; [CPU_] |974| 
        MOV       ACC,#2566 << 15       ; [CPU_] |974| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |974| 
$C$DW$421	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$421, DW_AT_low_pc(0x00)
	.dwattr $C$DW$421, DW_AT_name("_failedSDO")
	.dwattr $C$DW$421, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |974| 
        ; call occurs [#_failedSDO] ; [] |974| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 975,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |975| 
        B         $C$L224,UNC           ; [CPU_] |975| 
        ; branch occurs ; [] |975| 
$C$L185:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 979,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |979| 
        MOV       AL,*-SP[5]            ; [CPU_] |979| 
        MOVL      XAR4,XAR1             ; [CPU_] |979| 
        SUBB      XAR5,#8               ; [CPU_U] |979| 
        MOVZ      AR5,AR5               ; [CPU_] |979| 
$C$DW$422	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$422, DW_AT_low_pc(0x00)
	.dwattr $C$DW$422, DW_AT_name("_getSDOlineRestBytes")
	.dwattr $C$DW$422, DW_AT_TI_call

        LCR       #_getSDOlineRestBytes ; [CPU_] |979| 
        ; call occurs [#_getSDOlineRestBytes] ; [] |979| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 980,column 5,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |980| 
        B         $C$L187,NEQ           ; [CPU_] |980| 
        ; branchcc occurs ; [] |980| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 983,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |983| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |983| 
        ADDL      ACC,XAR1              ; [CPU_] |983| 
        ADD       ACC,#565 << 0         ; [CPU_] |983| 
        MOVL      XAR4,ACC              ; [CPU_] |983| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |983| 
        MOVL      ACC,XAR1              ; [CPU_] |983| 
        ADD       ACC,#5921 << 0        ; [CPU_] |983| 
        MOVL      XAR4,ACC              ; [CPU_] |983| 
        MOV       AL,AR6                ; [CPU_] |983| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |983| 
$C$DW$423	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$423, DW_AT_low_pc(0x00)
	.dwattr $C$DW$423, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$423, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |983| 
        ; call occurs [#_DelAlarm] ; [] |983| 
        MOV       T,#546                ; [CPU_] |983| 
        MOVZ      AR6,AL                ; [CPU_] |983| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |983| 
        ADDL      ACC,XAR1              ; [CPU_] |983| 
        ADD       ACC,#565 << 0         ; [CPU_] |983| 
        MOVL      XAR4,ACC              ; [CPU_] |983| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |983| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 984,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |984| 
        ADDL      ACC,XAR1              ; [CPU_] |984| 
        MOVL      XAR4,ACC              ; [CPU_] |984| 
        MOVB      XAR0,#24              ; [CPU_] |984| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |984| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 985,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |985| 
        ADDL      ACC,XAR1              ; [CPU_] |985| 
        ADD       ACC,#283 << 1         ; [CPU_] |985| 
        MOVL      XAR4,ACC              ; [CPU_] |985| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |985| 
        B         $C$L186,EQ            ; [CPU_] |985| 
        ; branchcc occurs ; [] |985| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 985,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |985| 
        ADDL      ACC,XAR1              ; [CPU_] |985| 
        ADD       ACC,#283 << 1         ; [CPU_] |985| 
        MOVL      XAR4,ACC              ; [CPU_] |985| 
        MOV       AL,*-SP[17]           ; [CPU_] |985| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |985| 
        MOVL      XAR4,XAR1             ; [CPU_] |985| 
$C$DW$424	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$424, DW_AT_low_pc(0x00)
	.dwattr $C$DW$424, DW_AT_TI_call
	.dwattr $C$DW$424, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |985| 
        ; call occurs [XAR7] ; [] |985| 
$C$L186:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 986,column 6,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |986| 
        B         $C$L224,UNC           ; [CPU_] |986| 
        ; branch occurs ; [] |986| 
$C$L187:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 989,column 5,is_stmt,isa 0
        MOVB      ACC,#7                ; [CPU_] |989| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |989| 
        B         $C$L191,LO            ; [CPU_] |989| 
        ; branchcc occurs ; [] |989| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1003,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1003| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1003| 
        ADDL      ACC,XAR1              ; [CPU_] |1003| 
        MOVL      XAR4,ACC              ; [CPU_] |1003| 
        MOVB      XAR6,#0               ; [CPU_] |1003| 
        MOVB      XAR0,#25              ; [CPU_] |1003| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1003| 
        B         $C$L188,NEQ           ; [CPU_] |1003| 
        ; branchcc occurs ; [] |1003| 
        MOVB      XAR6,#1               ; [CPU_] |1003| 
$C$L188:    
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1003| 
        ADDL      ACC,XAR1              ; [CPU_] |1003| 
        MOVL      XAR4,ACC              ; [CPU_] |1003| 
        MOVB      XAR0,#25              ; [CPU_] |1003| 
        MOV       *+XAR4[AR0],AR6       ; [CPU_] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1004,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1004| 
        ADDL      ACC,XAR1              ; [CPU_] |1004| 
        MOVL      XAR4,ACC              ; [CPU_] |1004| 
        MOVB      XAR0,#25              ; [CPU_] |1004| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |1004| 
        MOVB      AH,#7                 ; [CPU_] |1004| 
        SUB       AH,*-SP[8]            ; [CPU_] |1004| 
        LSL       AH,1                  ; [CPU_] |1004| 
        OR        AH,AL                 ; [CPU_] |1004| 
        ORB       AH,#0x01              ; [CPU_] |1004| 
        MOV       *-SP[16],AH           ; [CPU_] |1004| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1005,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1005| 
        MOV       AL,*-SP[5]            ; [CPU_] |1005| 
        SUBB      XAR4,#15              ; [CPU_U] |1005| 
        MOVZ      AR5,AR4               ; [CPU_] |1005| 
        MOV       *-SP[1],AL            ; [CPU_] |1005| 
        MOVL      XAR4,XAR1             ; [CPU_] |1005| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1005| 
$C$DW$425	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$425, DW_AT_low_pc(0x00)
	.dwattr $C$DW$425, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$425, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |1005| 
        ; call occurs [#_lineToSDO] ; [] |1005| 
        CMPB      AL,#0                 ; [CPU_] |1005| 
        B         $C$L189,EQ            ; [CPU_] |1005| 
        ; branchcc occurs ; [] |1005| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1007,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1007| 
        MOV       *-SP[2],AR3           ; [CPU_] |1007| 
        MOV       AL,*-SP[20]           ; [CPU_] |1007| 
        MOVL      XAR4,XAR1             ; [CPU_] |1007| 
        MOV       *-SP[3],AL            ; [CPU_] |1007| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |1007| 
        MOV       ACC,#4096 << 15       ; [CPU_] |1007| 
$C$DW$426	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$426, DW_AT_low_pc(0x00)
	.dwattr $C$DW$426, DW_AT_name("_failedSDO")
	.dwattr $C$DW$426, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |1007| 
        ; call occurs [#_failedSDO] ; [] |1007| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1008,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |1008| 
        B         $C$L224,UNC           ; [CPU_] |1008| 
        ; branch occurs ; [] |1008| 
$C$L189:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1010,column 11,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |1010| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |1010| 
        MOVL      XAR6,ACC              ; [CPU_] |1010| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1010,column 29,is_stmt,isa 0
        MOVB      ACC,#8                ; [CPU_] |1010| 
        CMPL      ACC,XAR6              ; [CPU_] |1010| 
        B         $C$L193,LOS           ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
$C$L190:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1011,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1011| 
        SUBB      XAR4,#16              ; [CPU_U] |1011| 
        MOVZ      AR4,AR4               ; [CPU_] |1011| 
        MOVL      ACC,XAR6              ; [CPU_] |1011| 
        ADDL      XAR4,ACC              ; [CPU_] |1011| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1011| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1010,column 37,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1010| 
        MOVB      ACC,#8                ; [CPU_] |1010| 
        CMPL      ACC,XAR6              ; [CPU_] |1010| 
        B         $C$L190,HI            ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
        B         $C$L193,UNC           ; [CPU_] |1010| 
        ; branch occurs ; [] |1010| 
$C$L191:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 992,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |992| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |992| 
        ADDL      ACC,XAR1              ; [CPU_] |992| 
        MOVL      XAR4,ACC              ; [CPU_] |992| 
        MOVB      XAR6,#0               ; [CPU_] |992| 
        MOVB      XAR0,#25              ; [CPU_] |992| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |992| 
        B         $C$L192,NEQ           ; [CPU_] |992| 
        ; branchcc occurs ; [] |992| 
        MOVB      XAR6,#1               ; [CPU_] |992| 
$C$L192:    
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |992| 
        ADDL      ACC,XAR1              ; [CPU_] |992| 
        MOVL      XAR4,ACC              ; [CPU_] |992| 
        MOVB      XAR0,#25              ; [CPU_] |992| 
        MOV       *+XAR4[AR0],AR6       ; [CPU_] |992| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 993,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |993| 
        ADDL      ACC,XAR1              ; [CPU_] |993| 
        MOVL      XAR4,ACC              ; [CPU_] |993| 
        MOVB      XAR0,#25              ; [CPU_] |993| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |993| 
        MOV       *-SP[16],AL           ; [CPU_] |993| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 994,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |994| 
        MOV       AL,*-SP[5]            ; [CPU_] |994| 
        SUBB      XAR4,#15              ; [CPU_U] |994| 
        MOVZ      AR5,AR4               ; [CPU_] |994| 
        MOV       *-SP[1],AL            ; [CPU_] |994| 
        MOVL      XAR4,XAR1             ; [CPU_] |994| 
        MOVB      ACC,#7                ; [CPU_] |994| 
$C$DW$427	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$427, DW_AT_low_pc(0x00)
	.dwattr $C$DW$427, DW_AT_name("_lineToSDO")
	.dwattr $C$DW$427, DW_AT_TI_call

        LCR       #_lineToSDO           ; [CPU_] |994| 
        ; call occurs [#_lineToSDO] ; [] |994| 
        CMPB      AL,#0                 ; [CPU_] |994| 
        B         $C$L193,EQ            ; [CPU_] |994| 
        ; branchcc occurs ; [] |994| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 996,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |996| 
        MOV       *-SP[2],AR3           ; [CPU_] |996| 
        MOV       AL,*-SP[20]           ; [CPU_] |996| 
        MOVL      XAR4,XAR1             ; [CPU_] |996| 
        MOV       *-SP[3],AL            ; [CPU_] |996| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |996| 
        MOV       ACC,#4096 << 15       ; [CPU_] |996| 
$C$DW$428	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$428, DW_AT_low_pc(0x00)
	.dwattr $C$DW$428, DW_AT_name("_failedSDO")
	.dwattr $C$DW$428, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |996| 
        ; call occurs [#_failedSDO] ; [] |996| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 997,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |997| 
        B         $C$L224,UNC           ; [CPU_] |997| 
        ; branch occurs ; [] |997| 
$C$L193:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1014,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |1014| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |1014| 
        MOVL      XAR4,XAR1             ; [CPU_] |1014| 
        SUBB      XAR5,#16              ; [CPU_U] |1014| 
        MOVZ      AR5,AR5               ; [CPU_] |1014| 
$C$DW$429	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$429, DW_AT_low_pc(0x00)
	.dwattr $C$DW$429, DW_AT_name("_sendSDO")
	.dwattr $C$DW$429, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1014| 
        ; call occurs [#_sendSDO] ; [] |1014| 
        B         $C$L223,UNC           ; [CPU_] |1014| 
        ; branch occurs ; [] |1014| 
$C$L194:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 892,column 5,is_stmt,isa 0
        MOV       ACC,*+XAR2[5] << #8   ; [CPU_] |892| 
        OR        AL,*+XAR2[4]          ; [CPU_] |892| 
        MOVZ      AR3,AL                ; [CPU_] |892| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 893,column 5,is_stmt,isa 0
        MOV       AL,*+XAR2[6]          ; [CPU_] |893| 
        MOV       *-SP[20],AL           ; [CPU_] |893| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 900,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L195,NEQ           ; [CPU_] |900| 
        ; branchcc occurs ; [] |900| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 901,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |901| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |901| 
        MOV       *-SP[3],#6785         ; [CPU_] |901| 
$C$DW$430	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$430, DW_AT_low_pc(0x00)
	.dwattr $C$DW$430, DW_AT_name("_ssprintf")
	.dwattr $C$DW$430, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |901| 
        ; call occurs [#_ssprintf] ; [] |901| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 902,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |902| 
        MOV       AH,#2048              ; [CPU_] |902| 
        MOVL      XAR4,XAR1             ; [CPU_] |902| 
        MOV       *-SP[2],AR3           ; [CPU_] |902| 
        MOV       AL,*-SP[20]           ; [CPU_] |902| 
        MOV       *-SP[3],AL            ; [CPU_] |902| 
        MOV       AL,#33                ; [CPU_] |902| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |902| 
$C$DW$431	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$431, DW_AT_low_pc(0x00)
	.dwattr $C$DW$431, DW_AT_name("_failedSDO")
	.dwattr $C$DW$431, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |902| 
        ; call occurs [#_failedSDO] ; [] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 903,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |903| 
        B         $C$L224,UNC           ; [CPU_] |903| 
        ; branch occurs ; [] |903| 
$C$L195:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 907,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |907| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOVL      XAR4,XAR1             ; [CPU_] |907| 
        SUBB      XAR5,#5               ; [CPU_U] |907| 
        MOVZ      AR5,AR5               ; [CPU_] |907| 
$C$DW$432	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$432, DW_AT_low_pc(0x00)
	.dwattr $C$DW$432, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$432, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |907| 
        ; call occurs [#_getSDOfreeLine] ; [] |907| 
        CMPB      AL,#0                 ; [CPU_] |907| 
        B         $C$L196,EQ            ; [CPU_] |907| 
        ; branchcc occurs ; [] |907| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 909,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |909| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |909| 
        MOV       *-SP[3],#6786         ; [CPU_] |909| 
$C$DW$433	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$433, DW_AT_low_pc(0x00)
	.dwattr $C$DW$433, DW_AT_name("_ssprintf")
	.dwattr $C$DW$433, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |909| 
        ; call occurs [#_ssprintf] ; [] |909| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 910,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |910| 
        MOV       AH,#2048              ; [CPU_] |910| 
        MOVL      XAR4,XAR1             ; [CPU_] |910| 
        MOV       *-SP[2],AR3           ; [CPU_] |910| 
        MOV       AL,*-SP[20]           ; [CPU_] |910| 
        MOV       *-SP[3],AL            ; [CPU_] |910| 
        MOV       AL,#33                ; [CPU_] |910| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |910| 
$C$DW$434	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$434, DW_AT_low_pc(0x00)
	.dwattr $C$DW$434, DW_AT_name("_failedSDO")
	.dwattr $C$DW$434, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |910| 
        ; call occurs [#_failedSDO] ; [] |910| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 911,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |911| 
        B         $C$L224,UNC           ; [CPU_] |911| 
        ; branch occurs ; [] |911| 
$C$L196:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 913,column 5,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |913| 
        MOVB      *-SP[2],#2,UNC        ; [CPU_] |913| 
        MOVL      XAR4,XAR1             ; [CPU_] |913| 
        MOVZ      AR5,AR3               ; [CPU_] |913| 
        MOV       AH,*-SP[18]           ; [CPU_] |913| 
        MOV       AL,*-SP[5]            ; [CPU_] |913| 
$C$DW$435	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$435, DW_AT_low_pc(0x00)
	.dwattr $C$DW$435, DW_AT_name("_initSDOline")
	.dwattr $C$DW$435, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |913| 
        ; call occurs [#_initSDOline] ; [] |913| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 915,column 5,is_stmt,isa 0
        TBIT      *+XAR2[3],#1          ; [CPU_] |915| 
        B         $C$L197,TC            ; [CPU_] |915| 
        ; branchcc occurs ; [] |915| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 939,column 6,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |939| 
        B         $C$L200,NTC           ; [CPU_] |939| 
        ; branchcc occurs ; [] |939| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 940,column 7,is_stmt,isa 0
        MOVB      XAR0,#9               ; [CPU_] |940| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR2[AR0] << 16 ; [CPU_] |940| 
        ADDU      ACC,*+XAR2[7]         ; [CPU_] |940| 
        MOVL      XAR7,ACC              ; [CPU_] |940| 
        MOVB      XAR0,#8               ; [CPU_] |940| 
        MOV       ACC,*+XAR2[AR0] << 8  ; [CPU_] |940| 
        MOVB      XAR0,#10              ; [CPU_] |940| 
        ADDL      ACC,XAR7              ; [CPU_] |940| 
        MOVL      XAR6,ACC              ; [CPU_] |940| 
        MOV       T,#24                 ; [CPU_] |940| 
        MOVU      ACC,*+XAR2[AR0]       ; [CPU_] |940| 
        LSLL      ACC,T                 ; [CPU_] |940| 
        ADDL      ACC,XAR6              ; [CPU_] |940| 
        MOVL      *-SP[8],ACC           ; [CPU_] |940| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 941,column 7,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |941| 
        MOVZ      AR5,*-SP[5]           ; [CPU_] |941| 
$C$DW$436	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$436, DW_AT_low_pc(0x00)
	.dwattr $C$DW$436, DW_AT_name("_setSDOlineRestBytes")
	.dwattr $C$DW$436, DW_AT_TI_call

        LCR       #_setSDOlineRestBytes ; [CPU_] |941| 
        ; call occurs [#_setSDOlineRestBytes] ; [] |941| 
        CMPB      AL,#0                 ; [CPU_] |941| 
        B         $C$L200,EQ            ; [CPU_] |941| 
        ; branchcc occurs ; [] |941| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 943,column 8,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |943| 
        MOV       *-SP[2],AR3           ; [CPU_] |943| 
        MOV       AL,*-SP[20]           ; [CPU_] |943| 
        MOVL      XAR4,XAR1             ; [CPU_] |943| 
        MOV       *-SP[3],AL            ; [CPU_] |943| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |943| 
        MOV       ACC,#4096 << 15       ; [CPU_] |943| 
$C$DW$437	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$437, DW_AT_low_pc(0x00)
	.dwattr $C$DW$437, DW_AT_name("_failedSDO")
	.dwattr $C$DW$437, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |943| 
        ; call occurs [#_failedSDO] ; [] |943| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 944,column 8,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |944| 
        B         $C$L224,UNC           ; [CPU_] |944| 
        ; branch occurs ; [] |944| 
$C$L197:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 917,column 6,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x000c  ; [CPU_] |917| 
        MOVB      AH,#4                 ; [CPU_] |917| 
        LSR       AL,2                  ; [CPU_] |917| 
        SUB       AH,AL                 ; [CPU_] |917| 
        MOVU      ACC,AH                ; [CPU_] |917| 
        MOVL      *-SP[8],ACC           ; [CPU_] |917| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 919,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |919| 
        MOVL      XAR6,*-SP[8]          ; [CPU_] |919| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |919| 
        ADDL      ACC,XAR1              ; [CPU_] |919| 
        MOVL      XAR4,ACC              ; [CPU_] |919| 
        MOVB      XAR0,#30              ; [CPU_] |919| 
        MOVL      *+XAR4[AR0],XAR6      ; [CPU_] |919| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 920,column 6,is_stmt,isa 0
        ADDB      XAR2,#7               ; [CPU_] |920| 
        MOV       AL,*-SP[5]            ; [CPU_] |920| 
        MOVL      XAR4,XAR1             ; [CPU_] |920| 
        MOVL      XAR5,XAR2             ; [CPU_] |920| 
        MOV       *-SP[1],AL            ; [CPU_] |920| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |920| 
$C$DW$438	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$438, DW_AT_low_pc(0x00)
	.dwattr $C$DW$438, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$438, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |920| 
        ; call occurs [#_SDOtoLine] ; [] |920| 
        CMPB      AL,#0                 ; [CPU_] |920| 
        B         $C$L198,EQ            ; [CPU_] |920| 
        ; branchcc occurs ; [] |920| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 922,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |922| 
        MOV       *-SP[2],AR3           ; [CPU_] |922| 
        MOV       AL,*-SP[20]           ; [CPU_] |922| 
        MOVL      XAR4,XAR1             ; [CPU_] |922| 
        MOV       *-SP[3],AL            ; [CPU_] |922| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |922| 
        MOV       ACC,#4096 << 15       ; [CPU_] |922| 
$C$DW$439	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$439, DW_AT_low_pc(0x00)
	.dwattr $C$DW$439, DW_AT_name("_failedSDO")
	.dwattr $C$DW$439, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |922| 
        ; call occurs [#_failedSDO] ; [] |922| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 923,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |923| 
        B         $C$L224,UNC           ; [CPU_] |923| 
        ; branch occurs ; [] |923| 
$C$L198:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 929,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |929| 
        MOV       AL,*-SP[5]            ; [CPU_] |929| 
$C$DW$440	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$440, DW_AT_low_pc(0x00)
	.dwattr $C$DW$440, DW_AT_name("_SDOlineToObjdict")
	.dwattr $C$DW$440, DW_AT_TI_call

        LCR       #_SDOlineToObjdict    ; [CPU_] |929| 
        ; call occurs [#_SDOlineToObjdict] ; [] |929| 
        MOVL      XAR2,ACC              ; [CPU_] |929| 
        TEST      ACC                   ; [CPU_] |929| 
        B         $C$L199,EQ            ; [CPU_] |929| 
        ; branchcc occurs ; [] |929| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 931,column 7,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |931| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |931| 
        MOV       *-SP[3],#6788         ; [CPU_] |931| 
$C$DW$441	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$441, DW_AT_low_pc(0x00)
	.dwattr $C$DW$441, DW_AT_name("_ssprintf")
	.dwattr $C$DW$441, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |931| 
        ; call occurs [#_ssprintf] ; [] |931| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 932,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |932| 
        MOVL      XAR4,XAR1             ; [CPU_] |932| 
        MOV       *-SP[2],AR3           ; [CPU_] |932| 
        MOV       AL,*-SP[20]           ; [CPU_] |932| 
        MOV       *-SP[3],AL            ; [CPU_] |932| 
        MOVL      ACC,XAR2              ; [CPU_] |932| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |932| 
$C$DW$442	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$442, DW_AT_low_pc(0x00)
	.dwattr $C$DW$442, DW_AT_name("_failedSDO")
	.dwattr $C$DW$442, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |932| 
        ; call occurs [#_failedSDO] ; [] |932| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 933,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |933| 
        B         $C$L224,UNC           ; [CPU_] |933| 
        ; branch occurs ; [] |933| 
$C$L199:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 936,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |936| 
        MOV       AL,*-SP[5]            ; [CPU_] |936| 
$C$DW$443	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$443, DW_AT_low_pc(0x00)
	.dwattr $C$DW$443, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$443, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |936| 
        ; call occurs [#_resetSDOline] ; [] |936| 
$C$L200:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 949,column 5,is_stmt,isa 0
        MOVB      *-SP[16],#96,UNC      ; [CPU_] |949| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 950,column 5,is_stmt,isa 0
        AND       AL,AR3,#0x00ff        ; [CPU_] |950| 
        MOV       *-SP[15],AL           ; [CPU_] |950| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 951,column 5,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |951| 
        LSR       AL,8                  ; [CPU_] |951| 
        MOV       *-SP[14],AL           ; [CPU_] |951| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 952,column 5,is_stmt,isa 0
        MOV       AL,*-SP[20]           ; [CPU_] 
        MOV       *-SP[13],AL           ; [CPU_] |952| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 953,column 18,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |953| 
        MOVL      XAR6,ACC              ; [CPU_] |953| 
        MOVB      ACC,#8                ; [CPU_] |953| 
        CMPL      ACC,XAR6              ; [CPU_] |953| 
        B         $C$L202,LOS           ; [CPU_] |953| 
        ; branchcc occurs ; [] |953| 
$C$L201:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 954,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |954| 
        SUBB      XAR4,#16              ; [CPU_U] |954| 
        MOVZ      AR4,AR4               ; [CPU_] |954| 
        MOVL      ACC,XAR6              ; [CPU_] |954| 
        ADDL      XAR4,ACC              ; [CPU_] |954| 
        MOV       *+XAR4[0],#0          ; [CPU_] |954| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 953,column 26,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |953| 
        MOVB      ACC,#8                ; [CPU_] |953| 
        CMPL      ACC,XAR6              ; [CPU_] |953| 
        B         $C$L201,HI            ; [CPU_] |953| 
        ; branchcc occurs ; [] |953| 
$C$L202:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 955,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |955| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |955| 
        MOVL      XAR4,XAR1             ; [CPU_] |955| 
        SUBB      XAR5,#16              ; [CPU_U] |955| 
        MOVZ      AR5,AR5               ; [CPU_] |955| 
$C$DW$444	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$444, DW_AT_low_pc(0x00)
	.dwattr $C$DW$444, DW_AT_name("_sendSDO")
	.dwattr $C$DW$444, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |955| 
        ; call occurs [#_sendSDO] ; [] |955| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 956,column 4,is_stmt,isa 0
        B         $C$L223,UNC           ; [CPU_] |956| 
        ; branch occurs ; [] |956| 
$C$L203:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 785,column 4,is_stmt,isa 0
        MOV       AH,*-SP[19]           ; [CPU_] 
        CMPB      AH,#1                 ; [CPU_] |785| 
        B         $C$L213,EQ            ; [CPU_] |785| 
        ; branchcc occurs ; [] |785| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 840,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L204,NEQ           ; [CPU_] |840| 
        ; branchcc occurs ; [] |840| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 841,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |841| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |841| 
        ADDL      ACC,XAR1              ; [CPU_] |841| 
        MOVL      XAR4,ACC              ; [CPU_] |841| 
        MOVB      XAR6,#0               ; [CPU_] |841| 
        MOVB      XAR0,#24              ; [CPU_] |841| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |841| 
        CMPB      AL,#3                 ; [CPU_] |841| 
        B         $C$L204,EQ            ; [CPU_] |841| 
        ; branchcc occurs ; [] |841| 
        MOVB      XAR6,#1               ; [CPU_] |841| 
$C$L204:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 842,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L205,EQ            ; [CPU_] |842| 
        ; branchcc occurs ; [] |842| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 843,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |843| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |843| 
        MOV       *-SP[3],#6773         ; [CPU_] |843| 
$C$DW$445	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$445, DW_AT_low_pc(0x00)
	.dwattr $C$DW$445, DW_AT_name("_ssprintf")
	.dwattr $C$DW$445, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |843| 
        ; call occurs [#_ssprintf] ; [] |843| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 844,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |844| 
        MOV       AH,#2048              ; [CPU_] |844| 
        MOVL      XAR4,XAR1             ; [CPU_] |844| 
        MOV       *-SP[2],#0            ; [CPU_] |844| 
        MOV       AL,#33                ; [CPU_] |844| 
        MOV       *-SP[3],#0            ; [CPU_] |844| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |844| 
$C$DW$446	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$446, DW_AT_low_pc(0x00)
	.dwattr $C$DW$446, DW_AT_name("_failedSDO")
	.dwattr $C$DW$446, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |844| 
        ; call occurs [#_failedSDO] ; [] |844| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 845,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |845| 
        B         $C$L224,UNC           ; [CPU_] |845| 
        ; branch occurs ; [] |845| 
$C$L205:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 848,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |848| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |848| 
        ADDL      ACC,XAR1              ; [CPU_] |848| 
        ADD       ACC,#565 << 0         ; [CPU_] |848| 
        MOVL      XAR4,ACC              ; [CPU_] |848| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |848| 
        B         $C$L206,EQ            ; [CPU_] |848| 
        ; branchcc occurs ; [] |848| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |848| 
        ADDL      ACC,XAR1              ; [CPU_] |848| 
        ADD       ACC,#565 << 0         ; [CPU_] |848| 
        MOVL      XAR4,ACC              ; [CPU_] |848| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |848| 
        MOVL      ACC,XAR1              ; [CPU_] |848| 
        ADD       ACC,#5921 << 0        ; [CPU_] |848| 
        MOVL      XAR4,ACC              ; [CPU_] |848| 
        MOV       AL,AR6                ; [CPU_] |848| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |848| 
$C$DW$447	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$447, DW_AT_low_pc(0x00)
	.dwattr $C$DW$447, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$447, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |848| 
        ; call occurs [#_DelAlarm] ; [] |848| 
        MOV       T,#546                ; [CPU_] |848| 
        MOVZ      AR6,AL                ; [CPU_] |848| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |848| 
        ADDL      ACC,XAR1              ; [CPU_] |848| 
        ADD       ACC,#565 << 0         ; [CPU_] |848| 
        MOVL      XAR4,ACC              ; [CPU_] |848| 
        MOVL      XAR5,#50880           ; [CPU_U] |848| 
        MOVB      XAR7,#0               ; [CPU_] |848| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |848| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |848| 
        MOVL      XAR4,XAR1             ; [CPU_] |848| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |848| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |848| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |848| 
$C$DW$448	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$448, DW_AT_low_pc(0x00)
	.dwattr $C$DW$448, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$448, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |848| 
        ; call occurs [#_SetAlarm] ; [] |848| 
        MOV       T,#546                ; [CPU_] |848| 
        MOVZ      AR6,AL                ; [CPU_] |848| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |848| 
        ADDL      ACC,XAR1              ; [CPU_] |848| 
        ADD       ACC,#565 << 0         ; [CPU_] |848| 
        MOVL      XAR4,ACC              ; [CPU_] |848| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |848| 
$C$L206:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 849,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |849| 
        ADDL      ACC,XAR1              ; [CPU_] |849| 
        MOVL      XAR4,ACC              ; [CPU_] |849| 
        MOVB      XAR0,#28              ; [CPU_] |849| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |849| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 850,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |850| 
        ADDL      ACC,XAR1              ; [CPU_] |850| 
        MOVL      XAR4,ACC              ; [CPU_] |850| 
        MOVB      XAR0,#29              ; [CPU_] |850| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |850| 
        MOV       *-SP[20],AL           ; [CPU_] |850| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 852,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |852| 
        ADDL      ACC,XAR1              ; [CPU_] |852| 
        MOVL      XAR4,ACC              ; [CPU_] |852| 
        MOVB      XAR0,#25              ; [CPU_] |852| 
        MOVZ      AR6,*+XAR4[AR0]       ; [CPU_] |852| 
        AND       AL,*+XAR2[3],#0x0010  ; [CPU_] |852| 
        LSR       AL,4                  ; [CPU_] |852| 
        MOVU      ACC,AL                ; [CPU_] |852| 
        CMPL      ACC,XAR6              ; [CPU_] |852| 
        B         $C$L207,EQ            ; [CPU_] |852| 
        ; branchcc occurs ; [] |852| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 853,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |853| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |853| 
        MOV       *-SP[3],#6774         ; [CPU_] |853| 
$C$DW$449	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$449, DW_AT_low_pc(0x00)
	.dwattr $C$DW$449, DW_AT_name("_ssprintf")
	.dwattr $C$DW$449, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |853| 
        ; call occurs [#_ssprintf] ; [] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 854,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |854| 
        MOVL      XAR4,XAR1             ; [CPU_] |854| 
        MOV       *-SP[2],AR3           ; [CPU_] |854| 
        MOV       AL,*-SP[20]           ; [CPU_] |854| 
        MOV       *-SP[3],AL            ; [CPU_] |854| 
        MOV       ACC,#2566 << 15       ; [CPU_] |854| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |854| 
$C$DW$450	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$450, DW_AT_low_pc(0x00)
	.dwattr $C$DW$450, DW_AT_name("_failedSDO")
	.dwattr $C$DW$450, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |854| 
        ; call occurs [#_failedSDO] ; [] |854| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 855,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |855| 
        B         $C$L224,UNC           ; [CPU_] |855| 
        ; branch occurs ; [] |855| 
$C$L207:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 858,column 5,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x000e  ; [CPU_] |858| 
        MOVB      AH,#7                 ; [CPU_] |858| 
        LSR       AL,1                  ; [CPU_] |858| 
        SUB       AH,AL                 ; [CPU_] |858| 
        MOVU      ACC,AH                ; [CPU_] |858| 
        MOVL      *-SP[8],ACC           ; [CPU_] |858| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 860,column 5,is_stmt,isa 0
        MOVL      XAR5,XAR2             ; [CPU_] |860| 
        MOV       AL,*-SP[5]            ; [CPU_] |860| 
        MOVL      XAR4,XAR1             ; [CPU_] |860| 
        MOV       *-SP[1],AL            ; [CPU_] |860| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |860| 
        ADDB      XAR5,#4               ; [CPU_] |860| 
$C$DW$451	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$451, DW_AT_low_pc(0x00)
	.dwattr $C$DW$451, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$451, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |860| 
        ; call occurs [#_SDOtoLine] ; [] |860| 
        CMPB      AL,#0                 ; [CPU_] |860| 
        B         $C$L208,EQ            ; [CPU_] |860| 
        ; branchcc occurs ; [] |860| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 862,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |862| 
        MOV       *-SP[2],AR3           ; [CPU_] |862| 
        MOV       AL,*-SP[20]           ; [CPU_] |862| 
        MOVL      XAR4,XAR1             ; [CPU_] |862| 
        MOV       *-SP[3],AL            ; [CPU_] |862| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |862| 
        MOV       ACC,#4096 << 15       ; [CPU_] |862| 
$C$DW$452	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$452, DW_AT_low_pc(0x00)
	.dwattr $C$DW$452, DW_AT_name("_failedSDO")
	.dwattr $C$DW$452, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |862| 
        ; call occurs [#_failedSDO] ; [] |862| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 863,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |863| 
        B         $C$L224,UNC           ; [CPU_] |863| 
        ; branch occurs ; [] |863| 
$C$L208:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 866,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |866| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |866| 
        ADDL      ACC,XAR1              ; [CPU_] |866| 
        MOVL      XAR4,ACC              ; [CPU_] |866| 
        MOVB      XAR6,#0               ; [CPU_] |866| 
        MOVB      XAR0,#25              ; [CPU_] |866| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |866| 
        B         $C$L209,NEQ           ; [CPU_] |866| 
        ; branchcc occurs ; [] |866| 
        MOVB      XAR6,#1               ; [CPU_] |866| 
$C$L209:    
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |866| 
        ADDL      ACC,XAR1              ; [CPU_] |866| 
        MOVL      XAR4,ACC              ; [CPU_] |866| 
        MOVB      XAR0,#25              ; [CPU_] |866| 
        MOV       *+XAR4[AR0],AR6       ; [CPU_] |866| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 868,column 5,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |868| 
        B         $C$L212,TC            ; [CPU_] |868| 
        ; branchcc occurs ; [] |868| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 879,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |879| 
        ADDL      ACC,XAR1              ; [CPU_] |879| 
        MOVL      XAR4,ACC              ; [CPU_] |879| 
        MOVB      XAR0,#25              ; [CPU_] |879| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |879| 
        ORB       AL,#0x60              ; [CPU_] |879| 
        MOV       *-SP[16],AL           ; [CPU_] |879| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 880,column 19,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |880| 
        MOVL      XAR6,ACC              ; [CPU_] |880| 
        MOVB      ACC,#8                ; [CPU_] |880| 
        CMPL      ACC,XAR6              ; [CPU_] |880| 
        B         $C$L211,LOS           ; [CPU_] |880| 
        ; branchcc occurs ; [] |880| 
$C$L210:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 881,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |881| 
        SUBB      XAR4,#16              ; [CPU_U] |881| 
        MOVZ      AR4,AR4               ; [CPU_] |881| 
        MOVL      ACC,XAR6              ; [CPU_] |881| 
        ADDL      XAR4,ACC              ; [CPU_] |881| 
        MOV       *+XAR4[0],#0          ; [CPU_] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 880,column 27,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |880| 
        MOVB      ACC,#8                ; [CPU_] |880| 
        CMPL      ACC,XAR6              ; [CPU_] |880| 
        B         $C$L210,HI            ; [CPU_] |880| 
        ; branchcc occurs ; [] |880| 
$C$L211:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 882,column 6,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |882| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |882| 
        MOVL      XAR4,XAR1             ; [CPU_] |882| 
        SUBB      XAR5,#16              ; [CPU_U] |882| 
        MOVZ      AR5,AR5               ; [CPU_] |882| 
$C$DW$453	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$453, DW_AT_low_pc(0x00)
	.dwattr $C$DW$453, DW_AT_name("_sendSDO")
	.dwattr $C$DW$453, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |882| 
        ; call occurs [#_sendSDO] ; [] |882| 
        B         $C$L223,UNC           ; [CPU_] |882| 
        ; branch occurs ; [] |882| 
$C$L212:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 871,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |871| 
        ADDL      ACC,XAR1              ; [CPU_] |871| 
        ADD       ACC,#565 << 0         ; [CPU_] |871| 
        MOVL      XAR4,ACC              ; [CPU_] |871| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |871| 
        MOVL      ACC,XAR1              ; [CPU_] |871| 
        ADD       ACC,#5921 << 0        ; [CPU_] |871| 
        MOVL      XAR4,ACC              ; [CPU_] |871| 
        MOV       AL,AR6                ; [CPU_] |871| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |871| 
$C$DW$454	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$454, DW_AT_low_pc(0x00)
	.dwattr $C$DW$454, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$454, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |871| 
        ; call occurs [#_DelAlarm] ; [] |871| 
        MOV       T,#546                ; [CPU_] |871| 
        MOVZ      AR6,AL                ; [CPU_] |871| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |871| 
        ADDL      ACC,XAR1              ; [CPU_] |871| 
        ADD       ACC,#565 << 0         ; [CPU_] |871| 
        MOVL      XAR4,ACC              ; [CPU_] |871| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |871| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 872,column 7,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |872| 
        ADDL      ACC,XAR1              ; [CPU_] |872| 
        MOVL      XAR4,ACC              ; [CPU_] |872| 
        MOVB      XAR0,#24              ; [CPU_] |872| 
        MOVB      *+XAR4[AR0],#1,UNC    ; [CPU_] |872| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 873,column 6,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |873| 
        ADDL      ACC,XAR1              ; [CPU_] |873| 
        ADD       ACC,#283 << 1         ; [CPU_] |873| 
        MOVL      XAR4,ACC              ; [CPU_] |873| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |873| 
        B         $C$L223,EQ            ; [CPU_] |873| 
        ; branchcc occurs ; [] |873| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 873,column 38,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |873| 
        ADDL      ACC,XAR1              ; [CPU_] |873| 
        ADD       ACC,#283 << 1         ; [CPU_] |873| 
        MOVL      XAR4,ACC              ; [CPU_] |873| 
        MOV       AL,*-SP[17]           ; [CPU_] |873| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |873| 
        MOVL      XAR4,XAR1             ; [CPU_] |873| 
$C$DW$455	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$455, DW_AT_low_pc(0x00)
	.dwattr $C$DW$455, DW_AT_TI_call
	.dwattr $C$DW$455, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |873| 
        ; call occurs [XAR7] ; [] |873| 
        B         $C$L223,UNC           ; [CPU_] |873| 
        ; branch occurs ; [] |873| 
$C$L213:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 787,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L214,NEQ           ; [CPU_] |787| 
        ; branchcc occurs ; [] |787| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 788,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |788| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |788| 
        ADDL      ACC,XAR1              ; [CPU_] |788| 
        MOVL      XAR4,ACC              ; [CPU_] |788| 
        MOVB      XAR6,#0               ; [CPU_] |788| 
        MOVB      XAR0,#24              ; [CPU_] |788| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |788| 
        CMPB      AL,#2                 ; [CPU_] |788| 
        B         $C$L214,EQ            ; [CPU_] |788| 
        ; branchcc occurs ; [] |788| 
        MOVB      XAR6,#1               ; [CPU_] |788| 
$C$L214:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 789,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L215,EQ            ; [CPU_] |789| 
        ; branchcc occurs ; [] |789| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 790,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |790| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |790| 
        MOV       *-SP[3],#6768         ; [CPU_] |790| 
$C$DW$456	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$456, DW_AT_low_pc(0x00)
	.dwattr $C$DW$456, DW_AT_name("_ssprintf")
	.dwattr $C$DW$456, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |790| 
        ; call occurs [#_ssprintf] ; [] |790| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 792,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |792| 
        MOV       AH,#2048              ; [CPU_] |792| 
        MOVL      XAR4,XAR1             ; [CPU_] |792| 
        MOV       *-SP[2],#0            ; [CPU_] |792| 
        MOV       AL,#33                ; [CPU_] |792| 
        MOV       *-SP[3],#0            ; [CPU_] |792| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |792| 
$C$DW$457	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$457, DW_AT_low_pc(0x00)
	.dwattr $C$DW$457, DW_AT_name("_failedSDO")
	.dwattr $C$DW$457, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |792| 
        ; call occurs [#_failedSDO] ; [] |792| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 793,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |793| 
        B         $C$L224,UNC           ; [CPU_] |793| 
        ; branch occurs ; [] |793| 
$C$L215:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 796,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |796| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |796| 
        ADDL      ACC,XAR1              ; [CPU_] |796| 
        ADD       ACC,#565 << 0         ; [CPU_] |796| 
        MOVL      XAR4,ACC              ; [CPU_] |796| 
        CMP       *+XAR4[0],#-1         ; [CPU_] |796| 
        B         $C$L216,EQ            ; [CPU_] |796| 
        ; branchcc occurs ; [] |796| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |796| 
        ADDL      ACC,XAR1              ; [CPU_] |796| 
        ADD       ACC,#565 << 0         ; [CPU_] |796| 
        MOVL      XAR4,ACC              ; [CPU_] |796| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |796| 
        MOVL      ACC,XAR1              ; [CPU_] |796| 
        ADD       ACC,#5921 << 0        ; [CPU_] |796| 
        MOVL      XAR4,ACC              ; [CPU_] |796| 
        MOV       AL,AR6                ; [CPU_] |796| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |796| 
$C$DW$458	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$458, DW_AT_low_pc(0x00)
	.dwattr $C$DW$458, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$458, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |796| 
        ; call occurs [#_DelAlarm] ; [] |796| 
        MOV       T,#546                ; [CPU_] |796| 
        MOVZ      AR6,AL                ; [CPU_] |796| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |796| 
        ADDL      ACC,XAR1              ; [CPU_] |796| 
        ADD       ACC,#565 << 0         ; [CPU_] |796| 
        MOVL      XAR4,ACC              ; [CPU_] |796| 
        MOVL      XAR5,#50880           ; [CPU_U] |796| 
        MOVB      XAR7,#0               ; [CPU_] |796| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |796| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |796| 
        MOVL      XAR4,XAR1             ; [CPU_] |796| 
        MOVL      XAR5,#_SDOTimeoutAlarm ; [CPU_U] |796| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |796| 
        MOVU      ACC,*-SP[5]           ; [CPU_] |796| 
$C$DW$459	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$459, DW_AT_low_pc(0x00)
	.dwattr $C$DW$459, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$459, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |796| 
        ; call occurs [#_SetAlarm] ; [] |796| 
        MOV       T,#546                ; [CPU_] |796| 
        MOVZ      AR6,AL                ; [CPU_] |796| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |796| 
        ADDL      ACC,XAR1              ; [CPU_] |796| 
        ADD       ACC,#565 << 0         ; [CPU_] |796| 
        MOVL      XAR4,ACC              ; [CPU_] |796| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |796| 
$C$L216:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 798,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |798| 
        ADDL      ACC,XAR1              ; [CPU_] |798| 
        MOVL      XAR4,ACC              ; [CPU_] |798| 
        MOVB      XAR0,#28              ; [CPU_] |798| 
        MOVZ      AR3,*+XAR4[AR0]       ; [CPU_] |798| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 799,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |799| 
        ADDL      ACC,XAR1              ; [CPU_] |799| 
        MOVL      XAR4,ACC              ; [CPU_] |799| 
        MOVB      XAR0,#29              ; [CPU_] |799| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |799| 
        MOV       *-SP[20],AL           ; [CPU_] |799| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 801,column 5,is_stmt,isa 0
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |801| 
        ADDL      ACC,XAR1              ; [CPU_] |801| 
        MOVL      XAR4,ACC              ; [CPU_] |801| 
        MOVB      XAR0,#25              ; [CPU_] |801| 
        MOVZ      AR6,*+XAR4[AR0]       ; [CPU_] |801| 
        AND       AL,*+XAR2[3],#0x0010  ; [CPU_] |801| 
        LSR       AL,4                  ; [CPU_] |801| 
        MOVU      ACC,AL                ; [CPU_] |801| 
        CMPL      ACC,XAR6              ; [CPU_] |801| 
        B         $C$L217,EQ            ; [CPU_] |801| 
        ; branchcc occurs ; [] |801| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 802,column 6,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |802| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |802| 
        MOV       *-SP[3],#6770         ; [CPU_] |802| 
$C$DW$460	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$460, DW_AT_low_pc(0x00)
	.dwattr $C$DW$460, DW_AT_name("_ssprintf")
	.dwattr $C$DW$460, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |802| 
        ; call occurs [#_ssprintf] ; [] |802| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 803,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |803| 
        MOVL      XAR4,XAR1             ; [CPU_] |803| 
        MOV       *-SP[2],AR3           ; [CPU_] |803| 
        MOV       AL,*-SP[20]           ; [CPU_] |803| 
        MOV       *-SP[3],AL            ; [CPU_] |803| 
        MOV       ACC,#2566 << 15       ; [CPU_] |803| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |803| 
$C$DW$461	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$461, DW_AT_low_pc(0x00)
	.dwattr $C$DW$461, DW_AT_name("_failedSDO")
	.dwattr $C$DW$461, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |803| 
        ; call occurs [#_failedSDO] ; [] |803| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 804,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |804| 
        B         $C$L224,UNC           ; [CPU_] |804| 
        ; branch occurs ; [] |804| 
$C$L217:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 807,column 5,is_stmt,isa 0
        AND       AL,*+XAR2[3],#0x000e  ; [CPU_] |807| 
        MOVB      AH,#7                 ; [CPU_] |807| 
        LSR       AL,1                  ; [CPU_] |807| 
        SUB       AH,AL                 ; [CPU_] |807| 
        MOVU      ACC,AH                ; [CPU_] |807| 
        MOVL      *-SP[8],ACC           ; [CPU_] |807| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 809,column 5,is_stmt,isa 0
        MOVL      XAR5,XAR2             ; [CPU_] |809| 
        MOV       AL,*-SP[5]            ; [CPU_] |809| 
        MOVL      XAR4,XAR1             ; [CPU_] |809| 
        MOV       *-SP[1],AL            ; [CPU_] |809| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |809| 
        ADDB      XAR5,#4               ; [CPU_] |809| 
$C$DW$462	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$462, DW_AT_low_pc(0x00)
	.dwattr $C$DW$462, DW_AT_name("_SDOtoLine")
	.dwattr $C$DW$462, DW_AT_TI_call

        LCR       #_SDOtoLine           ; [CPU_] |809| 
        ; call occurs [#_SDOtoLine] ; [] |809| 
        CMPB      AL,#0                 ; [CPU_] |809| 
        B         $C$L218,EQ            ; [CPU_] |809| 
        ; branchcc occurs ; [] |809| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 811,column 6,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |811| 
        MOV       *-SP[2],AR3           ; [CPU_] |811| 
        MOV       AL,*-SP[20]           ; [CPU_] |811| 
        MOVL      XAR4,XAR1             ; [CPU_] |811| 
        MOV       *-SP[3],AL            ; [CPU_] |811| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |811| 
        MOV       ACC,#4096 << 15       ; [CPU_] |811| 
$C$DW$463	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$463, DW_AT_low_pc(0x00)
	.dwattr $C$DW$463, DW_AT_name("_failedSDO")
	.dwattr $C$DW$463, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |811| 
        ; call occurs [#_failedSDO] ; [] |811| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 812,column 6,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |812| 
        B         $C$L224,UNC           ; [CPU_] |812| 
        ; branch occurs ; [] |812| 
$C$L218:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 815,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |815| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |815| 
        ADDL      ACC,XAR1              ; [CPU_] |815| 
        MOVL      XAR4,ACC              ; [CPU_] |815| 
        MOVB      XAR0,#25              ; [CPU_] |815| 
        MOV       ACC,*+XAR4[AR0] << #4 ; [CPU_] |815| 
        ORB       AL,#0x20              ; [CPU_] |815| 
        MOV       *-SP[16],AL           ; [CPU_] |815| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 816,column 18,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |816| 
        MOVL      XAR6,ACC              ; [CPU_] |816| 
        MOVB      ACC,#8                ; [CPU_] |816| 
        CMPL      ACC,XAR6              ; [CPU_] |816| 
        B         $C$L220,LOS           ; [CPU_] |816| 
        ; branchcc occurs ; [] |816| 
$C$L219:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 817,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |817| 
        SUBB      XAR4,#16              ; [CPU_U] |817| 
        MOVZ      AR4,AR4               ; [CPU_] |817| 
        MOVL      ACC,XAR6              ; [CPU_] |817| 
        ADDL      XAR4,ACC              ; [CPU_] |817| 
        MOV       *+XAR4[0],#0          ; [CPU_] |817| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 816,column 26,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |816| 
        MOVB      ACC,#8                ; [CPU_] |816| 
        CMPL      ACC,XAR6              ; [CPU_] |816| 
        B         $C$L219,HI            ; [CPU_] |816| 
        ; branchcc occurs ; [] |816| 
$C$L220:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 819,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |819| 
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       AH,*-SP[18]           ; [CPU_] |819| 
        MOVL      XAR4,XAR1             ; [CPU_] |819| 
        SUBB      XAR5,#16              ; [CPU_U] |819| 
        MOVZ      AR5,AR5               ; [CPU_] |819| 
$C$DW$464	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$464, DW_AT_low_pc(0x00)
	.dwattr $C$DW$464, DW_AT_name("_sendSDO")
	.dwattr $C$DW$464, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |819| 
        ; call occurs [#_sendSDO] ; [] |819| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 821,column 5,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |821| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |821| 
        ADDL      ACC,XAR1              ; [CPU_] |821| 
        MOVL      XAR4,ACC              ; [CPU_] |821| 
        MOVB      XAR6,#0               ; [CPU_] |821| 
        MOVB      XAR0,#25              ; [CPU_] |821| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |821| 
        B         $C$L221,NEQ           ; [CPU_] |821| 
        ; branchcc occurs ; [] |821| 
        MOVB      XAR6,#1               ; [CPU_] |821| 
$C$L221:    
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |821| 
        ADDL      ACC,XAR1              ; [CPU_] |821| 
        MOVL      XAR4,ACC              ; [CPU_] |821| 
        MOVB      XAR0,#25              ; [CPU_] |821| 
        MOV       *+XAR4[AR0],AR6       ; [CPU_] |821| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 823,column 5,is_stmt,isa 0
        TBIT      *+XAR2[3],#0          ; [CPU_] |823| 
        B         $C$L223,NTC           ; [CPU_] |823| 
        ; branchcc occurs ; [] |823| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 826,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |826| 
        MOV       AL,*-SP[5]            ; [CPU_] |826| 
$C$DW$465	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$465, DW_AT_low_pc(0x00)
	.dwattr $C$DW$465, DW_AT_name("_SDOlineToObjdict")
	.dwattr $C$DW$465, DW_AT_TI_call

        LCR       #_SDOlineToObjdict    ; [CPU_] |826| 
        ; call occurs [#_SDOlineToObjdict] ; [] |826| 
        MOVL      XAR2,ACC              ; [CPU_] |826| 
        TEST      ACC                   ; [CPU_] |826| 
        B         $C$L222,EQ            ; [CPU_] |826| 
        ; branchcc occurs ; [] |826| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 828,column 7,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |828| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |828| 
        MOV       *-SP[3],#6740         ; [CPU_] |828| 
$C$DW$466	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$466, DW_AT_low_pc(0x00)
	.dwattr $C$DW$466, DW_AT_name("_ssprintf")
	.dwattr $C$DW$466, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |828| 
        ; call occurs [#_ssprintf] ; [] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 829,column 7,is_stmt,isa 0
        MOV       AL,*-SP[19]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |829| 
        MOVL      XAR4,XAR1             ; [CPU_] |829| 
        MOV       *-SP[2],AR3           ; [CPU_] |829| 
        MOV       AL,*-SP[20]           ; [CPU_] |829| 
        MOV       *-SP[3],AL            ; [CPU_] |829| 
        MOVL      ACC,XAR2              ; [CPU_] |829| 
        MOVZ      AR5,*-SP[18]          ; [CPU_] |829| 
$C$DW$467	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$467, DW_AT_low_pc(0x00)
	.dwattr $C$DW$467, DW_AT_name("_failedSDO")
	.dwattr $C$DW$467, DW_AT_TI_call

        LCR       #_failedSDO           ; [CPU_] |829| 
        ; call occurs [#_failedSDO] ; [] |829| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 830,column 7,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |830| 
        B         $C$L224,UNC           ; [CPU_] |830| 
        ; branch occurs ; [] |830| 
$C$L222:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 833,column 6,is_stmt,isa 0
        MOVL      XAR4,XAR1             ; [CPU_] |833| 
        MOV       AL,*-SP[5]            ; [CPU_] |833| 
$C$DW$468	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$468, DW_AT_low_pc(0x00)
	.dwattr $C$DW$468, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$468, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |833| 
        ; call occurs [#_resetSDOline] ; [] |833| 
$C$L223:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1743,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1743 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1743| 
$C$L224:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1744,column 1,is_stmt,isa 0
        SUBB      SP,#22                ; [CPU_U] 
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
$C$DW$469	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$469, DW_AT_low_pc(0x00)
	.dwattr $C$DW$469, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$237, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$237, DW_AT_TI_end_line(0x6d0)
	.dwattr $C$DW$237, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$237

	.sect	".text"
	.clink
	.global	_GetSDOClientFromNodeId

$C$DW$470	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$470, DW_AT_name("GetSDOClientFromNodeId")
	.dwattr $C$DW$470, DW_AT_low_pc(_GetSDOClientFromNodeId)
	.dwattr $C$DW$470, DW_AT_high_pc(0x00)
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_GetSDOClientFromNodeId")
	.dwattr $C$DW$470, DW_AT_external
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$470, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$470, DW_AT_TI_begin_line(0x6de)
	.dwattr $C$DW$470, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$470, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1759,column 1,is_stmt,address _GetSDOClientFromNodeId,isa 0

	.dwfde $C$DW$CIE, _GetSDOClientFromNodeId
$C$DW$471	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$471, DW_AT_name("d")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$471, DW_AT_location[DW_OP_reg12]

$C$DW$472	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$472, DW_AT_name("nodeId")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$472, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1758 | UNS8 GetSDOClientFromNodeId( CO_Data* d, UNS8 nodeId ) //ÒÔ  nodeId ÕÒ
;     | SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetSDOClientFromNodeId       FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetSDOClientFromNodeId:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR4   assigned to _d
$C$DW$473	.dwtag  DW_TAG_variable
	.dwattr $C$DW$473, DW_AT_name("d")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$473, DW_AT_location[DW_OP_reg12]

;* PL    assigned to _nodeId
$C$DW$474	.dwtag  DW_TAG_variable
	.dwattr $C$DW$474, DW_AT_name("nodeId")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$474, DW_AT_location[DW_OP_reg2]

;* PH    assigned to _SDOfound
$C$DW$475	.dwtag  DW_TAG_variable
	.dwattr $C$DW$475, DW_AT_name("SDOfound")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_SDOfound")
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$475, DW_AT_location[DW_OP_reg3]

;* AR5   assigned to _CliNbr
$C$DW$476	.dwtag  DW_TAG_variable
	.dwattr $C$DW$476, DW_AT_name("CliNbr")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_CliNbr")
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$476, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _lastIndex
$C$DW$477	.dwtag  DW_TAG_variable
	.dwattr $C$DW$477, DW_AT_name("lastIndex")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$477, DW_AT_location[DW_OP_reg4]

;* AR7   assigned to _offset
$C$DW$478	.dwtag  DW_TAG_variable
	.dwattr $C$DW$478, DW_AT_name("offset")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$478, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _nodeIdServer
$C$DW$479	.dwtag  DW_TAG_variable
	.dwattr $C$DW$479, DW_AT_name("nodeIdServer")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_nodeIdServer")
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$479, DW_AT_location[DW_OP_reg16]

        MOV       PL,AL                 ; [CPU_] |1759| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1760,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 1760 | UNS8 SDOfound = 0;                                                     
; 1761 | UNS8 CliNbr;                                                           
; 1762 | UNS16 lastIndex;                                                       
; 1763 | UNS16 offset;                                                          
; 1764 | UNS8 nodeIdServer;                                                     
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |1760| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1766,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1766 | offset = d->firstIndex->SDO_CLT;                                       
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |1766| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |1766| 
        MOVZ      AR7,*+XAR5[1]         ; [CPU_] |1766| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1767,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1767 | lastIndex = d->lastIndex->SDO_CLT;                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |1767| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |1767| 
        MOVZ      AR0,*+XAR5[1]         ; [CPU_] |1767| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1768,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1768 | if (offset == 0) {                                                     
;----------------------------------------------------------------------
        MOV       AH,AR7                ; [CPU_] 
        B         $C$L225,NEQ           ; [CPU_] |1768| 
        ; branchcc occurs ; [] |1768| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1769,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1769 | MSG_ERR(0x1AC6, "No SDO client index found for nodeId ", nodeId);      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1769| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1769| 
        MOV       *-SP[3],#6854         ; [CPU_] |1769| 
$C$DW$480	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$480, DW_AT_low_pc(0x00)
	.dwattr $C$DW$480, DW_AT_name("_ssprintf")
	.dwattr $C$DW$480, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1769| 
        ; call occurs [#_ssprintf] ; [] |1769| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1770,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1770 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1770| 
        B         $C$L231,UNC           ; [CPU_] |1770| 
        ; branch occurs ; [] |1770| 
$C$L225:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1772,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1772 | CliNbr = 0;                                                            
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1772| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1773,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1773 | while (offset <= lastIndex) {                                          
;----------------------------------------------------------------------
        MOV       AH,AR0                ; [CPU_] 
        CMP       AH,AR7                ; [CPU_] |1773| 
        B         $C$L229,LO            ; [CPU_] |1773| 
        ; branchcc occurs ; [] |1773| 
        CLRC      SXM                   ; [CPU_] 
$C$L226:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1774,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1774 | if (d->objdict[offset].bSubCount <= 3) {                               
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |1774| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |1774| 
        MOVL      XAR6,ACC              ; [CPU_] |1774| 
        MOV       AH,*+XAR6[2]          ; [CPU_] |1774| 
        CMPB      AH,#3                 ; [CPU_] |1774| 
        B         $C$L227,HI            ; [CPU_] |1774| 
        ; branchcc occurs ; [] |1774| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1775,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1775 | MSG_ERR(0x1AC8, "Sub 3  not found at index ", 0x1280 + CliNbr);        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1775| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1775| 
        MOV       *-SP[3],#6856         ; [CPU_] |1775| 
$C$DW$481	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$481, DW_AT_low_pc(0x00)
	.dwattr $C$DW$481, DW_AT_name("_ssprintf")
	.dwattr $C$DW$481, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1775| 
        ; call occurs [#_ssprintf] ; [] |1775| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1776,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1776 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1776| 
        B         $C$L231,UNC           ; [CPU_] |1776| 
        ; branch occurs ; [] |1776| 
$C$L227:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1779,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1779 | nodeIdServer = *((UNS8*) d->objdict[offset].pSubindex[3].pObject); //Ob
;     | jDict_obj1280_Node_ID_of_the_SDO_Server                                
; 1780 | MSG_WAR(0x1AD2, "index : ", 0x1280 + CliNbr);                          
; 1781 | MSG_WAR(0x1AD3, "nodeIdServer : ", nodeIdServer);                      
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |1779| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |1779| 
        MOVL      XAR6,ACC              ; [CPU_] |1779| 
        MOVB      ACC,#22               ; [CPU_] |1779| 
        ADDL      ACC,*+XAR6[0]         ; [CPU_] |1779| 
        MOVL      XAR6,ACC              ; [CPU_] |1779| 
        MOVL      XAR6,*+XAR6[0]        ; [CPU_] |1779| 
        MOVZ      AR6,*+XAR6[0]         ; [CPU_] |1779| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1783,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1783 | if(nodeIdServer == nodeId) { // ÕÒµ½ Í¨ÐÅ nodeIdServer Îª  ÐèÒªµÄ nodeI
;     | d                                                                      
; 1784 |         SDOfound = 1;                                                  
; 1785 |         break;                                                         
; 1787 | offset++;                                                              
;----------------------------------------------------------------------
        MOVZ      AR6,AR6               ; [CPU_] |1783| 
        MOVU      ACC,PL                ; [CPU_] |1783| 
        CMPL      ACC,XAR6              ; [CPU_] |1783| 
        B         $C$L228,EQ            ; [CPU_] |1783| 
        ; branchcc occurs ; [] |1783| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1788,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1788 | CliNbr++;                                                              
; 1790 | if (!SDOfound) {                                                       
; 1791 | MSG_WAR(0x1AC9, "SDO No preset client found to communicate with node :
;     | ", nodeId);                                                            
; 1792 | return 0xFE;                                                           
; 1794 | MSG_WAR(0x3AD0,"        SDO client defined at index  : ", 0x1280 + CliN
;     | br);                                                                   
;----------------------------------------------------------------------
        ADDB      XAR5,#1               ; [CPU_] |1788| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1773,column 9,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |1773| 
        MOV       AH,AR0                ; [CPU_] |1773| 
        CMP       AH,AR7                ; [CPU_] |1773| 
        B         $C$L226,HIS           ; [CPU_] |1773| 
        ; branchcc occurs ; [] |1773| 
        B         $C$L229,UNC           ; [CPU_] |1773| 
        ; branch occurs ; [] |1773| 
$C$L228:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1784,column 4,is_stmt,isa 0
        MOV       PH,#1                 ; [CPU_] |1784| 
$C$L229:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1796,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1796 | return CliNbr;                                                         
;----------------------------------------------------------------------
        MOV       AH,PH                 ; [CPU_] 
        B         $C$L230,EQ            ; [CPU_] |1796| 
        ; branchcc occurs ; [] |1796| 
        MOV       AL,AR5                ; [CPU_] |1796| 
        B         $C$L231,UNC           ; [CPU_] |1796| 
        ; branch occurs ; [] |1796| 
$C$L230:    
        MOVB      AL,#254               ; [CPU_] |1796| 
$C$L231:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1797,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$482	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$482, DW_AT_low_pc(0x00)
	.dwattr $C$DW$482, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$470, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$470, DW_AT_TI_end_line(0x705)
	.dwattr $C$DW$470, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$470

	.sect	".text"
	.clink
	.global	_OthertoCharCpy

$C$DW$483	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$483, DW_AT_name("OthertoCharCpy")
	.dwattr $C$DW$483, DW_AT_low_pc(_OthertoCharCpy)
	.dwattr $C$DW$483, DW_AT_high_pc(0x00)
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_OthertoCharCpy")
	.dwattr $C$DW$483, DW_AT_external
	.dwattr $C$DW$483, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$483, DW_AT_TI_begin_line(0x718)
	.dwattr $C$DW$483, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$483, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1817,column 1,is_stmt,address _OthertoCharCpy,isa 0

	.dwfde $C$DW$CIE, _OthertoCharCpy
$C$DW$484	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$484, DW_AT_name("BytesCnt")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_BytesCnt")
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$484, DW_AT_location[DW_OP_reg0]

$C$DW$485	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$485, DW_AT_name("pTarget")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_pTarget")
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$485, DW_AT_location[DW_OP_reg12]

$C$DW$486	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$486, DW_AT_name("pSource")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$486, DW_AT_location[DW_OP_reg14]

$C$DW$487	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$487, DW_AT_name("dataType")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$487, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 1816 | void OthertoCharCpy(int BytesCnt,void * pTarget,void * pSource,int data
;     | Type) // ÆäËüÀàÐÍ Êý¾Ý ×ª»»µ½ ×Ö·û ÐÍ ¿½±´                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OthertoCharCpy               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_OthertoCharCpy:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* PH    assigned to _BytesCnt
$C$DW$488	.dwtag  DW_TAG_variable
	.dwattr $C$DW$488, DW_AT_name("BytesCnt")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_BytesCnt")
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$488, DW_AT_location[DW_OP_reg3]

;* AR5   assigned to _pSource
$C$DW$489	.dwtag  DW_TAG_variable
	.dwattr $C$DW$489, DW_AT_name("pSource")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$489, DW_AT_location[DW_OP_reg14]

;* AR2   assigned to _dataType
$C$DW$490	.dwtag  DW_TAG_variable
	.dwattr $C$DW$490, DW_AT_name("dataType")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$490, DW_AT_location[DW_OP_reg8]

;* PL    assigned to _i
$C$DW$491	.dwtag  DW_TAG_variable
	.dwattr $C$DW$491, DW_AT_name("i")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$491, DW_AT_location[DW_OP_reg2]

;* AR6   assigned to _j
$C$DW$492	.dwtag  DW_TAG_variable
	.dwattr $C$DW$492, DW_AT_name("j")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$492, DW_AT_location[DW_OP_reg16]

;* T     assigned to _dx
$C$DW$493	.dwtag  DW_TAG_variable
	.dwattr $C$DW$493, DW_AT_name("dx")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_dx")
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$493, DW_AT_location[DW_OP_reg22]

;* AR0   assigned to _dx
$C$DW$494	.dwtag  DW_TAG_variable
	.dwattr $C$DW$494, DW_AT_name("dx")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_dx")
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$494, DW_AT_location[DW_OP_reg4]

;----------------------------------------------------------------------
; 1818 | int i,j;                                                               
;----------------------------------------------------------------------
        MOV       PH,AL                 ; [CPU_] |1817| 
        MOVZ      AR2,AH                ; [CPU_] |1817| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1821,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1821 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOV       PL,#0                 ; [CPU_] |1821| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1822,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 1822 | for (j = 0 ; j < BytesCnt ; j++) { // ×î´ó 1024bytes , ÓÉ SDO_MAX_LENGT
;     | H_TRANSFER ¶¨                                                          
; 1823 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
; 1824 | //# ifdef CANOPEN_BIG_ENDIAN                                           
; 1825 | //              if (dataType == 0 && endianize)                        
; 1826 | //                      d->transfers[line].data[count - 1 - j] = ((char
;     |  *)data)[j];                                                           
; 1827 | //              else /* String of bytes. */                            
; 1828 | //                      d->transfers[line].data[j] = ((char *)data)[j];
; 1829 | //#  else                                                              
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |1822| 
        CMP       AL,AR6                ; [CPU_] |1822| 
        B         $C$L236,LEQ           ; [CPU_] |1822| 
        ; branchcc occurs ; [] |1822| 
$C$L232:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1830,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1830 | switch(dataType)                                                       
; 1832 |         case    int16 :                                                
; 1833 |         case    uint16:                                                
; 1835 |                 int dx = ((int *)pSource)[j/2];                        
; 1836 |                 ((char *)pTarget)[i++] = (dx & 0x0FF) ;                
; 1837 |                 j++;                                                   
; 1838 |                 ((char *)pTarget)[i++] = (dx>>8) & 0x0FF ;             
; 1839 |                 break;                                                 
; 1841 |         case    int32 :                                                
; 1842 |         case    uint32:                                                
; 1843 |         case    real32:                                                
; 1845 |                 long dx = ((long *)pSource)[j/4];                      
; 1846 |                 ((char *)pTarget)[i++] = (dx & 0x0FF) ;                
; 1847 |                 j++;                                                   
; 1848 |                 ((char *)pTarget)[i++] = (dx>>8) & 0x0FF ;             
; 1849 |                 j++;                                                   
; 1850 |                 ((char *)pTarget)[i++] = (dx>>16) & 0x0FF ;            
; 1851 |                 j++;                                                   
; 1852 |                 ((char *)pTarget)[i++] = (dx>>24) & 0x0FF ;            
; 1853 |                 break;                                                 
; 1855 |         case    boolean:                                               
; 1856 |         case    int8  :                                                
; 1857 |         case    uint8 :                                                
; 1858 |         default:                                                       
;----------------------------------------------------------------------
        MOV       AH,AR2                ; [CPU_] |1830| 
        CMPB      AH,#3                 ; [CPU_] |1830| 
        B         $C$L234,EQ            ; [CPU_] |1830| 
        ; branchcc occurs ; [] |1830| 
        CMPB      AH,#4                 ; [CPU_] |1830| 
        B         $C$L233,EQ            ; [CPU_] |1830| 
        ; branchcc occurs ; [] |1830| 
        CMPB      AH,#6                 ; [CPU_] |1830| 
        B         $C$L234,EQ            ; [CPU_] |1830| 
        ; branchcc occurs ; [] |1830| 
        ADDB      AH,#-7                ; [CPU_] |1830| 
        CMPB      AH,#1                 ; [CPU_] |1830| 
        B         $C$L233,LOS           ; [CPU_] |1830| 
        ; branchcc occurs ; [] |1830| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1859,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1859 | ((char *)pTarget)[i++] = ((char *)pSource)[j]; // ×î¶à 32 bytes        
;----------------------------------------------------------------------
        MOV       T,PL                  ; [CPU_] |1859| 
        MOVL      ACC,XAR5              ; [CPU_] |1859| 
        SETC      SXM                   ; [CPU_] 
        MOV       PL,#1                 ; [CPU_] |1859| 
        ADD       ACC,AR6               ; [CPU_] |1859| 
        MOVL      XAR7,ACC              ; [CPU_] |1859| 
        MOV       AL,PL                 ; [CPU_] |1859| 
        ADD       AL,T                  ; [CPU_] |1859| 
        MOV       PL,AL                 ; [CPU_] |1859| 
        MOVL      ACC,XAR4              ; [CPU_] |1859| 
        ADD       ACC,T                 ; [CPU_] |1859| 
        MOVL      XAR0,ACC              ; [CPU_] |1859| 
        MOV       AL,*XAR7              ; [CPU_] |1859| 
        MOV       *+XAR0[0],AL          ; [CPU_] |1859| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1860,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1860 | break;                                                                 
; 1862 | //((char *)pTarget)[i++] = ((char *)pSource)[j]; // ×î¶à 32 bytes      
; 1863 | //#  endif                                                             
;----------------------------------------------------------------------
        B         $C$L235,UNC           ; [CPU_] |1860| 
        ; branch occurs ; [] |1860| 
$C$L233:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1845,column 13,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] |1845| 
        SETC      SXM                   ; [CPU_] 
        ASR       AL,1                  ; [CPU_] |1845| 
        LSR       AL,14                 ; [CPU_] |1845| 
        ADD       AL,AR6                ; [CPU_] |1845| 
        ASR       AL,2                  ; [CPU_] |1845| 
        MOV       ACC,AL << 1           ; [CPU_] |1845| 
        ADDL      ACC,XAR5              ; [CPU_] |1845| 
        MOVL      XAR7,ACC              ; [CPU_] |1845| 
        MOVL      XAR0,*+XAR7[0]        ; [CPU_] |1845| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1846,column 5,is_stmt,isa 0
        MOV       T,PL                  ; [CPU_] |1846| 
        MOV       PL,#1                 ; [CPU_] |1846| 
        MOV       AL,PL                 ; [CPU_] |1846| 
        ADD       AL,T                  ; [CPU_] |1846| 
        MOV       PL,AL                 ; [CPU_] |1846| 
        MOVL      ACC,XAR4              ; [CPU_] |1846| 
        ADD       ACC,T                 ; [CPU_] |1846| 
        MOVL      XAR7,ACC              ; [CPU_] |1846| 
        MOV       AL,AR0                ; [CPU_] |1846| 
        ANDB      AL,#0xff              ; [CPU_] |1846| 
        MOV       *+XAR7[0],AL          ; [CPU_] |1846| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1847,column 5,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1847| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1848,column 5,is_stmt,isa 0
        MOV       T,#1                  ; [CPU_] |1848| 
        MOV       AL,T                  ; [CPU_] |1848| 
        ADD       AL,PL                 ; [CPU_] |1848| 
        MOV       T,AL                  ; [CPU_] |1848| 
        MOVL      ACC,XAR4              ; [CPU_] |1848| 
        ADD       ACC,PL                ; [CPU_] |1848| 
        MOV       PL,T                  ; [CPU_] |1848| 
        MOVL      XAR7,ACC              ; [CPU_] |1848| 
        MOVL      ACC,XAR0              ; [CPU_] |1848| 
        SFR       ACC,8                 ; [CPU_] |1848| 
        ANDB      AL,#0xff              ; [CPU_] |1848| 
        MOV       *+XAR7[0],AL          ; [CPU_] |1848| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1849,column 5,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1849| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1850,column 5,is_stmt,isa 0
        MOV       T,#1                  ; [CPU_] |1850| 
        MOV       AL,T                  ; [CPU_] |1850| 
        ADD       AL,PL                 ; [CPU_] |1850| 
        MOV       T,AL                  ; [CPU_] |1850| 
        MOVL      ACC,XAR4              ; [CPU_] |1850| 
        ADD       ACC,PL                ; [CPU_] |1850| 
        MOVL      XAR7,ACC              ; [CPU_] |1850| 
        MOV       PL,T                  ; [CPU_] |1850| 
        MOVL      ACC,XAR0              ; [CPU_] |1850| 
        ANDB      AH,#0xff              ; [CPU_] |1850| 
        MOV       *+XAR7[0],AH          ; [CPU_] |1850| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1851,column 5,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1851| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1852,column 5,is_stmt,isa 0
        MOV       T,#24                 ; [CPU_] |1852| 
        MOVL      ACC,XAR0              ; [CPU_] |1852| 
        ASRL      ACC,T                 ; [CPU_] |1852| 
        MOV       T,#1                  ; [CPU_] |1852| 
        ANDB      AL,#0xff              ; [CPU_] |1852| 
        MOVZ      AR0,AL                ; [CPU_] |1852| 
        MOV       AL,T                  ; [CPU_] |1852| 
        ADD       AL,PL                 ; [CPU_] |1852| 
        MOV       T,AL                  ; [CPU_] |1852| 
        MOVL      ACC,XAR4              ; [CPU_] |1852| 
        ADD       ACC,PL                ; [CPU_] |1852| 
        MOVL      XAR7,ACC              ; [CPU_] |1852| 
        MOV       PL,T                  ; [CPU_] |1852| 
        MOV       *+XAR7[0],AR0         ; [CPU_] |1852| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1853,column 5,is_stmt,isa 0
        B         $C$L235,UNC           ; [CPU_] |1853| 
        ; branch occurs ; [] |1853| 
$C$L234:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1835,column 12,is_stmt,isa 0
        MOV       AH,AR6                ; [CPU_] |1835| 
        MOV       AL,AH                 ; [CPU_] |1835| 
        LSR       AL,15                 ; [CPU_] |1835| 
        MOVZ      AR7,AL                ; [CPU_] |1835| 
        ADD       AR7,AH                ; [CPU_] |1835| 
        MOV       AH,AR7                ; [CPU_] |1835| 
        ASR       AH,1                  ; [CPU_] |1835| 
        MOVZ      AR7,AH                ; [CPU_] |1835| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR5              ; [CPU_] |1835| 
        ADD       ACC,AR7               ; [CPU_] |1835| 
        MOVL      XAR7,ACC              ; [CPU_] |1835| 
        MOV       T,*+XAR7[0]           ; [CPU_] |1835| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1836,column 5,is_stmt,isa 0
        MOVZ      AR0,PL                ; [CPU_] |1836| 
        MOV       PL,#1                 ; [CPU_] |1836| 
        MOV       AL,PL                 ; [CPU_] |1836| 
        ADD       AL,AR0                ; [CPU_] |1836| 
        MOV       PL,AL                 ; [CPU_] |1836| 
        MOVL      ACC,XAR4              ; [CPU_] |1836| 
        ADD       ACC,AR0               ; [CPU_] |1836| 
        MOVL      XAR7,ACC              ; [CPU_] |1836| 
        AND       AL,T,#0x00ff          ; [CPU_] |1836| 
        MOV       *+XAR7[0],AL          ; [CPU_] |1836| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1837,column 5,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1837| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1838,column 5,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |1838| 
        ADD       AL,PL                 ; [CPU_] |1838| 
        MOVZ      AR0,AL                ; [CPU_] |1838| 
        MOVL      ACC,XAR4              ; [CPU_] |1838| 
        ADD       ACC,PL                ; [CPU_] |1838| 
        MOVL      XAR7,ACC              ; [CPU_] |1838| 
        MOV       PL,AR0                ; [CPU_] |1838| 
        MOV       AL,T                  ; [CPU_] |1838| 
        ASR       AL,8                  ; [CPU_] |1838| 
        ANDB      AL,#0xff              ; [CPU_] |1838| 
        MOV       *+XAR7[0],AL          ; [CPU_] |1838| 
$C$L235:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1822,column 16,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |1822| 
        MOV       AL,PH                 ; [CPU_] |1822| 
        CMP       AL,AR6                ; [CPU_] |1822| 
        B         $C$L232,GT            ; [CPU_] |1822| 
        ; branchcc occurs ; [] |1822| 
$C$L236:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1865,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$495	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$495, DW_AT_low_pc(0x00)
	.dwattr $C$DW$495, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$483, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$483, DW_AT_TI_end_line(0x749)
	.dwattr $C$DW$483, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$483

	.sect	".text"
	.clink

$C$DW$496	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$496, DW_AT_name("_writeNetworkDict")
	.dwattr $C$DW$496, DW_AT_low_pc(__writeNetworkDict)
	.dwattr $C$DW$496, DW_AT_high_pc(0x00)
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("__writeNetworkDict")
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$496, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$496, DW_AT_TI_begin_line(0x74c)
	.dwattr $C$DW$496, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$496, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1869,column 1,is_stmt,address __writeNetworkDict,isa 0

	.dwfde $C$DW$CIE, __writeNetworkDict
$C$DW$497	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$497, DW_AT_name("d")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$497, DW_AT_location[DW_OP_reg12]

$C$DW$498	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$498, DW_AT_name("nodeId")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$498, DW_AT_location[DW_OP_breg20 -29]

$C$DW$499	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$499, DW_AT_name("index")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$499, DW_AT_location[DW_OP_breg20 -30]

$C$DW$500	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$500, DW_AT_name("subIndex")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$500, DW_AT_location[DW_OP_breg20 -31]

$C$DW$501	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$501, DW_AT_name("count")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$501, DW_AT_location[DW_OP_reg0]

$C$DW$502	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$502, DW_AT_name("dataType")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$502, DW_AT_location[DW_OP_breg20 -32]

$C$DW$503	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$503, DW_AT_name("data")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$503, DW_AT_location[DW_OP_reg14]

$C$DW$504	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$504, DW_AT_name("Callback")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$504, DW_AT_location[DW_OP_breg20 -34]

$C$DW$505	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$505, DW_AT_name("endianize")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_endianize")
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$505, DW_AT_location[DW_OP_breg20 -35]

$C$DW$506	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$506, DW_AT_name("useBlockMode")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$506, DW_AT_location[DW_OP_breg20 -36]

;----------------------------------------------------------------------
; 1868 | INLINE UNS8 _writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,UNS
;     | 8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callb
;     | ack, UNS8 endianize, UNS8 useBlockMode)                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __writeNetworkDict            FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 14 Auto,  8 SOE     *
;***************************************************************

__writeNetworkDict:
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
        ADDB      SP,#18                ; [CPU_U] 
	.dwcfi	cfa_offset, -28
;* AR3   assigned to _d
$C$DW$507	.dwtag  DW_TAG_variable
	.dwattr $C$DW$507, DW_AT_name("d")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$507, DW_AT_location[DW_OP_reg10]

;* AR6   assigned to _nodeId
$C$DW$508	.dwtag  DW_TAG_variable
	.dwattr $C$DW$508, DW_AT_name("nodeId")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$508, DW_AT_location[DW_OP_reg16]

$C$DW$509	.dwtag  DW_TAG_variable
	.dwattr $C$DW$509, DW_AT_name("index")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$509, DW_AT_location[DW_OP_breg20 -14]

$C$DW$510	.dwtag  DW_TAG_variable
	.dwattr $C$DW$510, DW_AT_name("subIndex")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$510, DW_AT_location[DW_OP_breg20 -15]

;* AR2   assigned to _count
$C$DW$511	.dwtag  DW_TAG_variable
	.dwattr $C$DW$511, DW_AT_name("count")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$511, DW_AT_location[DW_OP_reg8]

$C$DW$512	.dwtag  DW_TAG_variable
	.dwattr $C$DW$512, DW_AT_name("dataType")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$512, DW_AT_location[DW_OP_breg20 -16]

;* AR1   assigned to _data
$C$DW$513	.dwtag  DW_TAG_variable
	.dwattr $C$DW$513, DW_AT_name("data")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$513, DW_AT_location[DW_OP_reg6]

$C$DW$514	.dwtag  DW_TAG_variable
	.dwattr $C$DW$514, DW_AT_name("useBlockMode")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$514, DW_AT_location[DW_OP_breg20 -17]

$C$DW$515	.dwtag  DW_TAG_variable
	.dwattr $C$DW$515, DW_AT_name("line")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$515, DW_AT_location[DW_OP_breg20 -5]

$C$DW$516	.dwtag  DW_TAG_variable
	.dwattr $C$DW$516, DW_AT_name("CliNbr")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_CliNbr")
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$516, DW_AT_location[DW_OP_breg20 -18]

;* AR0   assigned to _i
$C$DW$517	.dwtag  DW_TAG_variable
	.dwattr $C$DW$517, DW_AT_name("i")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$517, DW_AT_location[DW_OP_reg4]

$C$DW$518	.dwtag  DW_TAG_variable
	.dwattr $C$DW$518, DW_AT_name("buf")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_buf")
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$518, DW_AT_location[DW_OP_breg20 -13]

;----------------------------------------------------------------------
; 1870 | UNS8 err;                                                              
; 1871 | UNS8 line;                                                             
; 1872 | UNS8 CliNbr;                                                           
; 1873 | //UNS32 j;                                                             
; 1874 | UNS8 i;                                                                
; 1875 | UNS8 buf[8];                                                           
; 1877 | MSG_WAR(0x3AC0, "Send SDO to write in the dictionary of node : ", nodeI
;     | d);                                                                    
; 1878 | MSG_WAR(0x3AC1, "                                   At index : ", index
;     | );                                                                     
; 1879 | MSG_WAR(0x3AC2, "                                   subIndex : ", subIn
;     | dex);                                                                  
; 1880 | MSG_WAR(0x3AC3, "                                   nb bytes : ", count
;     | );                                                                     
;----------------------------------------------------------------------
        MOVZ      AR7,*-SP[36]          ; [CPU_] |1869| 
        MOVZ      AR6,*-SP[30]          ; [CPU_] |1869| 
        MOV       *-SP[17],AR7          ; [CPU_] |1869| 
        MOVZ      AR7,*-SP[32]          ; [CPU_] |1869| 
        MOVL      XAR2,ACC              ; [CPU_] |1869| 
        MOV       *-SP[14],AR6          ; [CPU_] |1869| 
        MOVL      XAR1,XAR5             ; [CPU_] |1869| 
        MOV       *-SP[16],AR7          ; [CPU_] |1869| 
        MOVZ      AR7,*-SP[31]          ; [CPU_] |1869| 
        MOVL      XAR3,XAR4             ; [CPU_] |1869| 
        MOV32     R4H,*-SP[34]          ; [CPU_] |1869| 
        MOVZ      AR6,*-SP[29]          ; [CPU_] |1869| 
        MOV       *-SP[15],AR7          ; [CPU_] |1869| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1882,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1882 | if(count > SDO_MAX_LENGTH_TRANSFER ) {// ÄÚ´æÒç³ö. SDOABT_OUT_OF_MEMORY
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#512             ; [CPU_U] |1882| 
        MOVL      ACC,XAR4              ; [CPU_] |1882| 
        CMPL      ACC,XAR2              ; [CPU_] |1882| 
        B         $C$L237,HIS           ; [CPU_] |1882| 
        ; branchcc occurs ; [] |1882| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1883,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1883 | ssprintf("\n SDO_err:RAM_OVERFLOW,count=%ul>512",count);        // SDO
;     | ×î³¤ ³¬³ö 512 £¬µ÷ÓÃ³ö´í                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |1883| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1883| 
        MOVL      *-SP[4],XAR2          ; [CPU_] |1883| 
$C$DW$519	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$519, DW_AT_low_pc(0x00)
	.dwattr $C$DW$519, DW_AT_name("_ssprintf")
	.dwattr $C$DW$519, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1883| 
        ; call occurs [#_ssprintf] ; [] |1883| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1884,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1884 | return 0xFF; // Added by wuyj 2018.08.14                               
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1884| 
        B         $C$L250,UNC           ; [CPU_] |1884| 
        ; branch occurs ; [] |1884| 
$C$L237:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1887,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1887 | CliNbr = GetSDOClientFromNodeId( d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë,
;     |  ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE                                   
; 1888 | if(CliNbr >= 0xFE) // FF-->no Client, FE-->there Client,but no nodeId  
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |1887| 
        MOV       AL,AR6                ; [CPU_] |1887| 
$C$DW$520	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$520, DW_AT_low_pc(0x00)
	.dwattr $C$DW$520, DW_AT_name("_GetSDOClientFromNodeId")
	.dwattr $C$DW$520, DW_AT_TI_call

        LCR       #_GetSDOClientFromNodeId ; [CPU_] |1887| 
        ; call occurs [#_GetSDOClientFromNodeId] ; [] |1887| 
        CMPB      AL,#254               ; [CPU_] |1887| 
        MOV       *-SP[18],AL           ; [CPU_] |1887| 
        B         $C$L250,HIS           ; [CPU_] |1887| 
        ; branchcc occurs ; [] |1887| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1889,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1889 | return CliNbr;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1891,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1891 | err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);  //  ·Ç¸´Î», ·ÇÖÕÖ
;     | ¹, Ôò·µ»Ø 0,  ²¢È¡»Ø ¸Ã SDO ÐÐºÅ                                       
; 1892 | if (!err) {  // ÔÚÊ¹ÓÃ Ôò·µ»Ø, ÎÞ ´íÎó, ±íÊ¾ SDO ÒÑ¿ªÊ¼                
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1891| 
        MOVB      AH,#2                 ; [CPU_] |1891| 
        MOVL      XAR4,XAR3             ; [CPU_] |1891| 
        SUBB      XAR5,#5               ; [CPU_U] |1891| 
        MOVZ      AR5,AR5               ; [CPU_] |1891| 
$C$DW$521	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$521, DW_AT_low_pc(0x00)
	.dwattr $C$DW$521, DW_AT_name("_getSDOlineOnUse")
	.dwattr $C$DW$521, DW_AT_TI_call

        LCR       #_getSDOlineOnUse     ; [CPU_] |1891| 
        ; call occurs [#_getSDOlineOnUse] ; [] |1891| 
        CMPB      AL,#0                 ; [CPU_] |1891| 
        B         $C$L238,NEQ           ; [CPU_] |1891| 
        ; branchcc occurs ; [] |1891| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1893,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1893 | MSG_ERR(0x1AC4, "SDO error : yet established with node : ", nodeId);   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1893| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1893| 
        MOV       *-SP[3],#6852         ; [CPU_] |1893| 
$C$DW$522	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$522, DW_AT_low_pc(0x00)
	.dwattr $C$DW$522, DW_AT_name("_ssprintf")
	.dwattr $C$DW$522, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1893| 
        ; call occurs [#_ssprintf] ; [] |1893| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1894,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1894 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1894| 
        B         $C$L250,UNC           ; [CPU_] |1894| 
        ; branch occurs ; [] |1894| 
$C$L238:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1897,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1897 | err = getSDOfreeLine( d, SDO_CLIENT, &line ); // È¡ ÐÂ SDO ÐÐ,²¢Éè whoa
;     | mi                                                                     
; 1898 | if (err) { // ÓÐ´íÎó, ±íÊ¾ ÒÑÎÞ SDO ÐÐ Ôò·µ»Ø                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1897| 
        MOVB      AL,#2                 ; [CPU_] |1897| 
        SUBB      XAR5,#5               ; [CPU_U] |1897| 
        MOVZ      AR5,AR5               ; [CPU_] |1897| 
$C$DW$523	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$523, DW_AT_low_pc(0x00)
	.dwattr $C$DW$523, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$523, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |1897| 
        ; call occurs [#_getSDOfreeLine] ; [] |1897| 
        CMPB      AL,#0                 ; [CPU_] |1897| 
        B         $C$L239,EQ            ; [CPU_] |1897| 
        ; branchcc occurs ; [] |1897| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1899,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1899 | MSG_ERR(0x1AC5, "SDO error : No line free, Aborted for node : ", nodeId
;     | );                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1899| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1899| 
        MOV       *-SP[3],#6853         ; [CPU_] |1899| 
$C$DW$524	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$524, DW_AT_low_pc(0x00)
	.dwattr $C$DW$524, DW_AT_name("_ssprintf")
	.dwattr $C$DW$524, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1899| 
        ; call occurs [#_ssprintf] ; [] |1899| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1900,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1900 | return (0xFF);                                                         
; 1902 | else                                                                   
; 1903 | MSG_WAR(0x3AE1, "Transmission on line : ", line);                      
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1900| 
        B         $C$L250,UNC           ; [CPU_] |1900| 
        ; branch occurs ; [] |1900| 
$C$L239:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1904,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1904 | if(useBlockMode) { // ¿éÄ£Ê½ Ôò³õÊ¼ SDO ÐÐÎª ¿é ÏÂÔØ ×´Ì¬              
; 1905 |         initSDOline(d, line, CliNbr, index, subIndex, SDO_BLOCK_DOWNLOA
;     | D_IN_PROGRESS);// ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Ê×Ö¡ ×´Ì¬                           
; 1906 |         d->transfers[line].objsize = count; // ±£´æ ´óÐ¡               
; 1908 | else  // ¿ìËÙÄ£Ê½, Ôò ³õÊ¼ SDO ÐÐÎª ¿ìËÙÏÂÔØ ×´Ì¬                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[17]           ; [CPU_] 
        B         $C$L240,NEQ           ; [CPU_] |1904| 
        ; branchcc occurs ; [] |1904| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1909,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1909 | initSDOline(d, line, CliNbr, index, subIndex, SDO_DOWNLOAD_IN_PROGRESS)
;     | ;// ÓÐ³¬Ê±Éè¨, ÉèÖÃ Ê×Ö¡ ×´Ì¬                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[15]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1909| 
        MOVB      *-SP[2],#2,UNC        ; [CPU_] |1909| 
        MOVL      XAR4,XAR3             ; [CPU_] |1909| 
        MOV       AH,*-SP[18]           ; [CPU_] |1909| 
        MOVZ      AR5,*-SP[14]          ; [CPU_] |1909| 
        MOV       AL,*-SP[5]            ; [CPU_] |1909| 
$C$DW$525	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$525, DW_AT_low_pc(0x00)
	.dwattr $C$DW$525, DW_AT_name("_initSDOline")
	.dwattr $C$DW$525, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |1909| 
        ; call occurs [#_initSDOline] ; [] |1909| 
        B         $C$L241,UNC           ; [CPU_] |1909| 
        ; branch occurs ; [] |1909| 
$C$L240:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1905,column 6,is_stmt,isa 0
        MOV       AL,*-SP[15]           ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |1905| 
        MOVB      *-SP[2],#4,UNC        ; [CPU_] |1905| 
        MOVL      XAR4,XAR3             ; [CPU_] |1905| 
        MOV       AH,*-SP[18]           ; [CPU_] |1905| 
        MOVZ      AR5,*-SP[14]          ; [CPU_] |1905| 
        MOV       AL,*-SP[5]            ; [CPU_] |1905| 
$C$DW$526	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$526, DW_AT_low_pc(0x00)
	.dwattr $C$DW$526, DW_AT_name("_initSDOline")
	.dwattr $C$DW$526, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |1905| 
        ; call occurs [#_initSDOline] ; [] |1905| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1906,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1906| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1906| 
        ADDL      ACC,XAR3              ; [CPU_] |1906| 
        ADD       ACC,#275 << 1         ; [CPU_] |1906| 
        MOVL      XAR4,ACC              ; [CPU_] |1906| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |1906| 
$C$L241:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1910,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1910 | d->transfers[line].count = count;                                      
;----------------------------------------------------------------------
        MOV       T,#546                ; [CPU_] |1910| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1910| 
        ADDL      ACC,XAR3              ; [CPU_] |1910| 
        MOVL      XAR4,ACC              ; [CPU_] |1910| 
        MOVB      XAR0,#30              ; [CPU_] |1910| 
        MOVL      *+XAR4[AR0],XAR2      ; [CPU_] |1910| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1911,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1911 | d->transfers[line].dataType = dataType;                                
; 1913 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
;----------------------------------------------------------------------
        MOVZ      AR6,*-SP[16]          ; [CPU_] |1911| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1911| 
        ADDL      ACC,XAR3              ; [CPU_] |1911| 
        ADD       ACC,#141 << 2         ; [CPU_] |1911| 
        MOVL      XAR4,ACC              ; [CPU_] |1911| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1911| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1914,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1914 | OthertoCharCpy(count,d->transfers[line].data,data,dataType); //CANOPEN_
;     | BIG_ENDIAN                                                             
;----------------------------------------------------------------------
        MOVL      XAR5,XAR1             ; [CPU_] |1914| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1914| 
        ADDL      ACC,XAR3              ; [CPU_] |1914| 
        ADDB      ACC,#34               ; [CPU_] |1914| 
        MOVL      XAR4,ACC              ; [CPU_] |1914| 
        MOV       AL,AR2                ; [CPU_] |1914| 
        MOV       AH,AR6                ; [CPU_] |1914| 
$C$DW$527	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$527, DW_AT_low_pc(0x00)
	.dwattr $C$DW$527, DW_AT_name("_OthertoCharCpy")
	.dwattr $C$DW$527, DW_AT_TI_call

        LCR       #_OthertoCharCpy      ; [CPU_] |1914| 
        ; call occurs [#_OthertoCharCpy] ; [] |1914| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1916,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1916 | if(useBlockMode) {                                                     
; 1917 |         buf[0] = (6 << 5) | (1 << 1 );   /* CCS = 6 , CC = 0 , S = 1 ,
;     | CS = 0 */                                                              
; 1918 |         for (i = 0 ; i < 4 ; i++)                                      
; 1919 |                 buf[i+4] = (UNS8)((count >> (i<<3))); /* i*8 */        
; 1921 | else {                                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[17]           ; [CPU_] 
        B         $C$L246,NEQ           ; [CPU_] |1916| 
        ; branchcc occurs ; [] |1916| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1923,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1923 | if (count <= 4) { /* Expedited transfer */                             
; 1924 |         buf[0] = (UNS8)((1 << 5) | ((4 - count) << 2) | 3);            
; 1925 |         for (i = 4 ; i < 8 ; i++)                                      
; 1926 |                 buf[i] = d->transfers[line].data[i - 4];               
; 1927 |         d->transfers[line].offset = count;                             
; 1929 | else { /** Normal transfer */                                          
;----------------------------------------------------------------------
        MOVB      ACC,#4                ; [CPU_] |1923| 
        CMPL      ACC,XAR2              ; [CPU_] |1923| 
        B         $C$L243,HIS           ; [CPU_] |1923| 
        ; branchcc occurs ; [] |1923| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1930,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1930 | buf[0] = (1 << 5) | 1;                                                 
;----------------------------------------------------------------------
        MOVB      *-SP[13],#33,UNC      ; [CPU_] |1930| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1931,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1931 | for (i = 0 ; i < 4 ; i++)                                              
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |1931| 
        MOV       AL,AR0                ; [CPU_] |1931| 
        CMPB      AL,#4                 ; [CPU_] |1931| 
        B         $C$L248,HIS           ; [CPU_] |1931| 
        ; branchcc occurs ; [] |1931| 
$C$L242:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1932,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1932 | buf[i+4] = (UNS8)((count >> (i<<3))); /* i*8 */                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1932| 
        MOV       ACC,AR0 << #3         ; [CPU_] |1932| 
        MOV       T,AL                  ; [CPU_] |1932| 
        MOVL      ACC,XAR2              ; [CPU_] |1932| 
        SUBB      XAR4,#13              ; [CPU_U] |1932| 
        LSRL      ACC,T                 ; [CPU_] |1932| 
        MOVZ      AR4,AR4               ; [CPU_] |1932| 
        MOVL      XAR6,ACC              ; [CPU_] |1932| 
        MOVB      XAR1,#4               ; [CPU_] |1932| 
        MOV       AL,AR0                ; [CPU_] |1932| 
        ADD       AR1,AL                ; [CPU_] |1932| 
        MOV       *+XAR4[AR1],AR6       ; [CPU_] |1932| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1931,column 28,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1931| 
        MOV       AL,AR0                ; [CPU_] |1931| 
        CMPB      AL,#4                 ; [CPU_] |1931| 
        B         $C$L242,LO            ; [CPU_] |1931| 
        ; branchcc occurs ; [] |1931| 
        B         $C$L248,UNC           ; [CPU_] |1931| 
        ; branch occurs ; [] |1931| 
$C$L243:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1924,column 7,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |1924| 
        SUB       AL,AR2                ; [CPU_] |1924| 
        MOV       ACC,AL << #2          ; [CPU_] |1924| 
        ORB       AL,#0x23              ; [CPU_] |1924| 
        MOV       *-SP[13],AL           ; [CPU_] |1924| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1925,column 20,is_stmt,isa 0
        MOVB      XAR0,#4               ; [CPU_] |1925| 
        MOV       AL,AR0                ; [CPU_] |1925| 
        CMPB      AL,#8                 ; [CPU_] |1925| 
        B         $C$L245,HIS           ; [CPU_] |1925| 
        ; branchcc occurs ; [] |1925| 
        MOV       T,#546                ; [CPU_] |1926| 
$C$L244:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1926,column 8,is_stmt,isa 0
        MOVZ      AR4,AR0               ; [CPU_] |1926| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1926| 
        ADDL      ACC,XAR3              ; [CPU_] |1926| 
        SUBB      XAR4,#4               ; [CPU_U] |1926| 
        ADDU      ACC,AR4               ; [CPU_] |1926| 
        MOVZ      AR4,SP                ; [CPU_] |1926| 
        ADDB      ACC,#34               ; [CPU_] |1926| 
        MOVL      XAR7,ACC              ; [CPU_] |1926| 
        SUBB      XAR4,#13              ; [CPU_U] |1926| 
        MOVZ      AR4,AR4               ; [CPU_] |1926| 
        MOV       AL,*XAR7              ; [CPU_] |1926| 
        MOV       *+XAR4[AR0],AL        ; [CPU_] |1926| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1925,column 28,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1925| 
        MOV       AL,AR0                ; [CPU_] |1925| 
        CMPB      AL,#8                 ; [CPU_] |1925| 
        B         $C$L244,LO            ; [CPU_] |1925| 
        ; branchcc occurs ; [] |1925| 
$C$L245:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1927,column 7,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |1927| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1927| 
        ADDL      ACC,XAR3              ; [CPU_] |1927| 
        MOVL      XAR4,ACC              ; [CPU_] |1927| 
        MOVB      XAR0,#32              ; [CPU_] |1927| 
        MOVL      *+XAR4[AR0],XAR2      ; [CPU_] |1927| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1928,column 6,is_stmt,isa 0
        B         $C$L248,UNC           ; [CPU_] |1928| 
        ; branch occurs ; [] |1928| 
$C$L246:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1917,column 6,is_stmt,isa 0
        MOVB      *-SP[13],#194,UNC     ; [CPU_] |1917| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1918,column 20,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1918| 
        MOV       AL,AR0                ; [CPU_] |1918| 
        CMPB      AL,#4                 ; [CPU_] |1918| 
        B         $C$L248,HIS           ; [CPU_] |1918| 
        ; branchcc occurs ; [] |1918| 
$C$L247:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1919,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1919| 
        MOV       ACC,AR0 << #3         ; [CPU_] |1919| 
        MOV       T,AL                  ; [CPU_] |1919| 
        MOVL      ACC,XAR2              ; [CPU_] |1919| 
        SUBB      XAR4,#13              ; [CPU_U] |1919| 
        LSRL      ACC,T                 ; [CPU_] |1919| 
        MOVZ      AR4,AR4               ; [CPU_] |1919| 
        MOVL      XAR6,ACC              ; [CPU_] |1919| 
        MOVB      XAR1,#4               ; [CPU_] |1919| 
        MOV       AL,AR0                ; [CPU_] |1919| 
        ADD       AR1,AL                ; [CPU_] |1919| 
        MOV       *+XAR4[AR1],AR6       ; [CPU_] |1919| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1918,column 28,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1918| 
        MOV       AL,AR0                ; [CPU_] |1918| 
        CMPB      AL,#4                 ; [CPU_] |1918| 
        B         $C$L247,LO            ; [CPU_] |1918| 
        ; branchcc occurs ; [] |1918| 
$C$L248:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1935,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1935 | buf[1] = index & 0xFF;        /* LSB */                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[14]           ; [CPU_] 
        AND       AH,AL,#0x00ff         ; [CPU_] |1935| 
        MOV       *-SP[12],AH           ; [CPU_] |1935| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1936,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1936 | buf[2] = (index >> 8) & 0xFF; /* MSB */                                
;----------------------------------------------------------------------
        LSR       AL,8                  ; [CPU_] |1936| 
        MOV       *-SP[11],AL           ; [CPU_] |1936| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1937,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1937 | buf[3] = subIndex;                                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[15]           ; [CPU_] 
        MOV       *-SP[10],AL           ; [CPU_] |1937| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1939,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1939 | d->transfers[line].Callback = Callback; // ÉèÖÃ SDO »Øµ÷º¯Êý, SDO ½áÊøÊ
;     | ±µ÷ÓÃ                                                                  
;----------------------------------------------------------------------
        MOV       T,#546                ; [CPU_] |1939| 
        MPYXU     ACC,T,*-SP[5]         ; [CPU_] |1939| 
        ADDL      ACC,XAR3              ; [CPU_] |1939| 
        ADD       ACC,#283 << 1         ; [CPU_] |1939| 
        MOVL      XAR4,ACC              ; [CPU_] |1939| 
        MOV32     *+XAR4[0],R4H         ; [CPU_] |1939| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1941,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1941 | err = sendSDO(d, SDO_CLIENT, CliNbr, buf);                             
; 1942 | if (err) {                                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1941| 
        MOVB      AL,#2                 ; [CPU_] |1941| 
        MOV       AH,*-SP[18]           ; [CPU_] |1941| 
        SUBB      XAR5,#13              ; [CPU_U] |1941| 
        MOVL      XAR4,XAR3             ; [CPU_] |1941| 
        MOVZ      AR5,AR5               ; [CPU_] |1941| 
$C$DW$528	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$528, DW_AT_low_pc(0x00)
	.dwattr $C$DW$528, DW_AT_name("_sendSDO")
	.dwattr $C$DW$528, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |1941| 
        ; call occurs [#_sendSDO] ; [] |1941| 
        CMPB      AL,#0                 ; [CPU_] |1941| 
        B         $C$L249,EQ            ; [CPU_] |1941| 
        ; branchcc occurs ; [] |1941| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1943,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1943 | MSG_ERR(0x1AD1, "SDO error while sending SDO to node: ", nodeId);      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1943| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1943| 
        MOV       *-SP[3],#6865         ; [CPU_] |1943| 
$C$DW$529	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$529, DW_AT_low_pc(0x00)
	.dwattr $C$DW$529, DW_AT_name("_ssprintf")
	.dwattr $C$DW$529, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1943| 
        ; call occurs [#_ssprintf] ; [] |1943| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1945,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1945 | resetSDOline(d, line);                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |1945| 
        MOV       AL,*-SP[5]            ; [CPU_] |1945| 
$C$DW$530	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$530, DW_AT_low_pc(0x00)
	.dwattr $C$DW$530, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$530, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |1945| 
        ; call occurs [#_resetSDOline] ; [] |1945| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1946,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1946 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |1946| 
        B         $C$L250,UNC           ; [CPU_] |1946| 
        ; branch occurs ; [] |1946| 
$C$L249:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1950,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1950 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1950| 
$C$L250:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1951,column 1,is_stmt,isa 0
        SUBB      SP,#18                ; [CPU_U] 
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
$C$DW$531	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$531, DW_AT_low_pc(0x00)
	.dwattr $C$DW$531, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$496, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$496, DW_AT_TI_end_line(0x79f)
	.dwattr $C$DW$496, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$496

	.sect	".text"
	.clink
	.global	_writeNetworkDict

$C$DW$532	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$532, DW_AT_name("writeNetworkDict")
	.dwattr $C$DW$532, DW_AT_low_pc(_writeNetworkDict)
	.dwattr $C$DW$532, DW_AT_high_pc(0x00)
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_writeNetworkDict")
	.dwattr $C$DW$532, DW_AT_external
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$532, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$532, DW_AT_TI_begin_line(0x7b9)
	.dwattr $C$DW$532, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$532, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1978,column 1,is_stmt,address _writeNetworkDict,isa 0

	.dwfde $C$DW$CIE, _writeNetworkDict
$C$DW$533	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$533, DW_AT_name("d")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$533, DW_AT_location[DW_OP_reg12]

$C$DW$534	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$534, DW_AT_name("nodeId")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$534, DW_AT_location[DW_OP_breg20 -15]

$C$DW$535	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$535, DW_AT_name("index")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$535, DW_AT_location[DW_OP_breg20 -16]

$C$DW$536	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$536, DW_AT_name("subIndex")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$536, DW_AT_location[DW_OP_breg20 -17]

$C$DW$537	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$537, DW_AT_name("count")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$537, DW_AT_location[DW_OP_reg0]

$C$DW$538	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$538, DW_AT_name("dataType")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$538, DW_AT_location[DW_OP_breg20 -18]

$C$DW$539	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$539, DW_AT_name("data")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$539, DW_AT_location[DW_OP_reg14]

$C$DW$540	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$540, DW_AT_name("useBlockMode")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$540, DW_AT_location[DW_OP_breg20 -19]

;----------------------------------------------------------------------
; 1977 | UNS8 writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,UNS8 subInd
;     | ex, UNS32 count, UNS8 dataType, void *data, UNS8 useBlockMode)         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _writeNetworkDict             FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            8 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_writeNetworkDict:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* PH    assigned to _nodeId
$C$DW$541	.dwtag  DW_TAG_variable
	.dwattr $C$DW$541, DW_AT_name("nodeId")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$541, DW_AT_location[DW_OP_reg3]

;* AR6   assigned to _index
$C$DW$542	.dwtag  DW_TAG_variable
	.dwattr $C$DW$542, DW_AT_name("index")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$542, DW_AT_location[DW_OP_reg16]

;* AR0   assigned to _subIndex
$C$DW$543	.dwtag  DW_TAG_variable
	.dwattr $C$DW$543, DW_AT_name("subIndex")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$543, DW_AT_location[DW_OP_reg4]

;* AR7   assigned to _dataType
$C$DW$544	.dwtag  DW_TAG_variable
	.dwattr $C$DW$544, DW_AT_name("dataType")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$544, DW_AT_location[DW_OP_reg18]

;* PL    assigned to _useBlockMode
$C$DW$545	.dwtag  DW_TAG_variable
	.dwattr $C$DW$545, DW_AT_name("useBlockMode")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$545, DW_AT_location[DW_OP_reg2]

        MOV       PH,*-SP[15]           ; [CPU_] |1978| 
        MOVZ      AR6,*-SP[16]          ; [CPU_] |1978| 
        MOV       PL,*-SP[19]           ; [CPU_] |1978| 
        MOVZ      AR7,*-SP[18]          ; [CPU_] |1978| 
        MOVZ      AR0,*-SP[17]          ; [CPU_] |1978| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1979,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1979 | return _writeNetworkDict (d, nodeId, index, subIndex, count, dataType,
;     | data, NULL, 1, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, no
;     | deId²»Í¬: 0xFE                                                         
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |1979| 
        MOVH      *-SP[1],P             ; [CPU_] |1979| 
        MOV       *-SP[2],AR6           ; [CPU_] |1979| 
        MOV       *-SP[3],AR0           ; [CPU_] |1979| 
        MOV       *-SP[4],AR7           ; [CPU_] |1979| 
        MOVL      *-SP[6],XAR2          ; [CPU_] |1979| 
        MOVB      *-SP[7],#1,UNC        ; [CPU_] |1979| 
        MOV       *-SP[8],P             ; [CPU_] |1979| 
$C$DW$546	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$546, DW_AT_low_pc(0x00)
	.dwattr $C$DW$546, DW_AT_name("__writeNetworkDict")
	.dwattr $C$DW$546, DW_AT_TI_call

        LCR       #__writeNetworkDict   ; [CPU_] |1979| 
        ; call occurs [#__writeNetworkDict] ; [] |1979| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 1981,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$547	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$547, DW_AT_low_pc(0x00)
	.dwattr $C$DW$547, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$532, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$532, DW_AT_TI_end_line(0x7bd)
	.dwattr $C$DW$532, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$532

	.sect	".text"
	.clink
	.global	_writeNetworkDictCallBack

$C$DW$548	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$548, DW_AT_name("writeNetworkDictCallBack")
	.dwattr $C$DW$548, DW_AT_low_pc(_writeNetworkDictCallBack)
	.dwattr $C$DW$548, DW_AT_high_pc(0x00)
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_writeNetworkDictCallBack")
	.dwattr $C$DW$548, DW_AT_external
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$548, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$548, DW_AT_TI_begin_line(0x7ce)
	.dwattr $C$DW$548, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$548, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2000,column 1,is_stmt,address _writeNetworkDictCallBack,isa 0

	.dwfde $C$DW$CIE, _writeNetworkDictCallBack
$C$DW$549	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$549, DW_AT_name("d")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$549, DW_AT_location[DW_OP_reg12]

$C$DW$550	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$550, DW_AT_name("nodeId")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$550, DW_AT_location[DW_OP_breg20 -15]

$C$DW$551	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$551, DW_AT_name("index")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$551, DW_AT_location[DW_OP_breg20 -16]

$C$DW$552	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$552, DW_AT_name("subIndex")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$552, DW_AT_location[DW_OP_breg20 -17]

$C$DW$553	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$553, DW_AT_name("count")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$553, DW_AT_location[DW_OP_reg0]

$C$DW$554	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$554, DW_AT_name("dataType")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$554, DW_AT_location[DW_OP_breg20 -18]

$C$DW$555	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$555, DW_AT_name("data")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$555, DW_AT_location[DW_OP_reg14]

$C$DW$556	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$556, DW_AT_name("Callback")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$556, DW_AT_location[DW_OP_breg20 -20]

$C$DW$557	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$557, DW_AT_name("useBlockMode")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$557, DW_AT_location[DW_OP_breg20 -21]

;----------------------------------------------------------------------
; 1998 | UNS8 writeNetworkDictCallBack (CO_Data* d, UNS8 nodeId, UNS16 index,   
; 1999 | UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Ca
;     | llback, UNS8 useBlockMode)                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _writeNetworkDictCallBack     FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            8 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_writeNetworkDictCallBack:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* T     assigned to _nodeId
$C$DW$558	.dwtag  DW_TAG_variable
	.dwattr $C$DW$558, DW_AT_name("nodeId")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$558, DW_AT_location[DW_OP_reg22]

;* AR6   assigned to _index
$C$DW$559	.dwtag  DW_TAG_variable
	.dwattr $C$DW$559, DW_AT_name("index")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$559, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _subIndex
$C$DW$560	.dwtag  DW_TAG_variable
	.dwattr $C$DW$560, DW_AT_name("subIndex")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$560, DW_AT_location[DW_OP_reg18]

;* PL    assigned to _dataType
$C$DW$561	.dwtag  DW_TAG_variable
	.dwattr $C$DW$561, DW_AT_name("dataType")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$561, DW_AT_location[DW_OP_reg2]

;* AR3   assigned to _Callback
$C$DW$562	.dwtag  DW_TAG_variable
	.dwattr $C$DW$562, DW_AT_name("Callback")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$562, DW_AT_location[DW_OP_reg10]

;* PH    assigned to _useBlockMode
$C$DW$563	.dwtag  DW_TAG_variable
	.dwattr $C$DW$563, DW_AT_name("useBlockMode")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$563, DW_AT_location[DW_OP_reg3]

        MOV       T,*-SP[15]            ; [CPU_] |2000| 
        MOVZ      AR6,*-SP[16]          ; [CPU_] |2000| 
        MOVZ      AR7,*-SP[17]          ; [CPU_] |2000| 
        MOV       PH,*-SP[21]           ; [CPU_] |2000| 
        MOV       PL,*-SP[18]           ; [CPU_] |2000| 
        MOVL      XAR3,*-SP[20]         ; [CPU_] |2000| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2001,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2001 | return _writeNetworkDict (d, nodeId, index, subIndex, count, dataType,
;     | data, Callback, 1, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF
;     | , nodeId²»Í¬: 0xFE                                                     
;----------------------------------------------------------------------
        MOV       *-SP[1],T             ; [CPU_] |2001| 
        MOV       *-SP[2],AR6           ; [CPU_] |2001| 
        MOV       *-SP[3],AR7           ; [CPU_] |2001| 
        MOV       *-SP[4],P             ; [CPU_] |2001| 
        MOVL      *-SP[6],XAR3          ; [CPU_] |2001| 
        MOVB      *-SP[7],#1,UNC        ; [CPU_] |2001| 
        MOVH      *-SP[8],P             ; [CPU_] |2001| 
$C$DW$564	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$564, DW_AT_low_pc(0x00)
	.dwattr $C$DW$564, DW_AT_name("__writeNetworkDict")
	.dwattr $C$DW$564, DW_AT_TI_call

        LCR       #__writeNetworkDict   ; [CPU_] |2001| 
        ; call occurs [#__writeNetworkDict] ; [] |2001| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2002,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$565	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$565, DW_AT_low_pc(0x00)
	.dwattr $C$DW$565, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$548, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$548, DW_AT_TI_end_line(0x7d2)
	.dwattr $C$DW$548, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$548

	.sect	".text"
	.clink
	.global	_writeNetworkDictCallBackAI

$C$DW$566	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$566, DW_AT_name("writeNetworkDictCallBackAI")
	.dwattr $C$DW$566, DW_AT_low_pc(_writeNetworkDictCallBackAI)
	.dwattr $C$DW$566, DW_AT_high_pc(0x00)
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_writeNetworkDictCallBackAI")
	.dwattr $C$DW$566, DW_AT_external
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$566, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$566, DW_AT_TI_begin_line(0x7d4)
	.dwattr $C$DW$566, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$566, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2006,column 1,is_stmt,address _writeNetworkDictCallBackAI,isa 0

	.dwfde $C$DW$CIE, _writeNetworkDictCallBackAI
$C$DW$567	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$567, DW_AT_name("d")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$567, DW_AT_location[DW_OP_reg12]

$C$DW$568	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$568, DW_AT_name("nodeId")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$568, DW_AT_location[DW_OP_breg20 -27]

$C$DW$569	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$569, DW_AT_name("index")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$569, DW_AT_location[DW_OP_breg20 -28]

$C$DW$570	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$570, DW_AT_name("subIndex")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$570, DW_AT_location[DW_OP_breg20 -29]

$C$DW$571	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$571, DW_AT_name("count")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$571, DW_AT_location[DW_OP_reg0]

$C$DW$572	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$572, DW_AT_name("dataType")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$572, DW_AT_location[DW_OP_breg20 -30]

$C$DW$573	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$573, DW_AT_name("data")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$573, DW_AT_location[DW_OP_reg14]

$C$DW$574	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$574, DW_AT_name("Callback")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$574, DW_AT_location[DW_OP_breg20 -32]

$C$DW$575	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$575, DW_AT_name("endianize")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_endianize")
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$575, DW_AT_location[DW_OP_breg20 -33]

$C$DW$576	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$576, DW_AT_name("useBlockMode")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$576, DW_AT_location[DW_OP_breg20 -34]

;----------------------------------------------------------------------
; 2004 | UNS8 writeNetworkDictCallBackAI (CO_Data* d, UNS8 nodeId, UNS16 index, 
; 2005 | UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Ca
;     | llback, UNS8 endianize, UNS8 useBlockMode)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _writeNetworkDictCallBackAI   FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            8 Parameter,  4 Auto, 12 SOE     *
;***************************************************************

_writeNetworkDictCallBackAI:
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
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -26
;* AR1   assigned to _d
$C$DW$577	.dwtag  DW_TAG_variable
	.dwattr $C$DW$577, DW_AT_name("d")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$577, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _nodeId
$C$DW$578	.dwtag  DW_TAG_variable
	.dwattr $C$DW$578, DW_AT_name("nodeId")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$578, DW_AT_location[DW_OP_reg10]

$C$DW$579	.dwtag  DW_TAG_variable
	.dwattr $C$DW$579, DW_AT_name("index")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$579, DW_AT_location[DW_OP_breg20 -9]

$C$DW$580	.dwtag  DW_TAG_variable
	.dwattr $C$DW$580, DW_AT_name("subIndex")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$580, DW_AT_location[DW_OP_breg20 -10]

;* AR2   assigned to _dataType
$C$DW$581	.dwtag  DW_TAG_variable
	.dwattr $C$DW$581, DW_AT_name("dataType")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$581, DW_AT_location[DW_OP_reg8]

$C$DW$582	.dwtag  DW_TAG_variable
	.dwattr $C$DW$582, DW_AT_name("endianize")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_endianize")
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$582, DW_AT_location[DW_OP_breg20 -11]

$C$DW$583	.dwtag  DW_TAG_variable
	.dwattr $C$DW$583, DW_AT_name("useBlockMode")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$583, DW_AT_location[DW_OP_breg20 -12]

;* AL    assigned to _ret
$C$DW$584	.dwtag  DW_TAG_variable
	.dwattr $C$DW$584, DW_AT_name("ret")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_ret")
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$584, DW_AT_location[DW_OP_reg0]

;* AR7   assigned to _lastIndex
$C$DW$585	.dwtag  DW_TAG_variable
	.dwattr $C$DW$585, DW_AT_name("lastIndex")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$585, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _offset
$C$DW$586	.dwtag  DW_TAG_variable
	.dwattr $C$DW$586, DW_AT_name("offset")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$586, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 2007 | UNS8 ret;                                                              
; 2008 | UNS16 lastIndex;                                                       
; 2009 | UNS16 offset;                                                          
; 2010 | UNS8 nodeIdServer;                                                     
; 2011 | //UNS8 i;                                                              
;----------------------------------------------------------------------
        MOVZ      AR6,*-SP[28]          ; [CPU_] |2006| 
        MOV       *-SP[9],AR6           ; [CPU_] |2006| 
        MOVZ      AR6,*-SP[29]          ; [CPU_] |2006| 
        MOV       *-SP[10],AR6          ; [CPU_] |2006| 
        MOVZ      AR6,*-SP[34]          ; [CPU_] |2006| 
        MOV32     R4H,XAR5              ; [CPU_] |2006| 
        MOV32     R5H,ACC               ; [CPU_] |2006| 
        MOVZ      AR3,*-SP[27]          ; [CPU_] |2006| 
        MOV       *-SP[12],AR6          ; [CPU_] |2006| 
        MOVZ      AR6,*-SP[33]          ; [CPU_] |2006| 
        MOVL      XAR1,XAR4             ; [CPU_] |2006| 
        MOVZ      AR2,*-SP[30]          ; [CPU_] |2006| 
        MOV32     R6H,*-SP[32]          ; [CPU_] |2006| 
        MOV       *-SP[11],AR6          ; [CPU_] |2006| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2013,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2013 | ret = _writeNetworkDict (d, nodeId, index, subIndex, count, dataType, d
;     | ata, Callback, endianize, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿
;     | Í»§0xFF, nodeId²»Í¬: 0xFE                                              
; 2014 | if(ret == 0xFE) // 0xFE ±í nodeId ²»Í¬ ,Èô nodeIdServer==0 ÔòÖØÉè nodeI
;     | d ÔÙ SDO Í¨ÐÅ                                                          
; 2016 |         offset = d->firstIndex->SDO_CLT;                               
; 2017 |         lastIndex = d->lastIndex->SDO_CLT;                             
; 2018 |         if (offset == 0)                                               
; 2020 |                 MSG_ERR(0x1AC6, " No SDO client index found", 0);      
; 2021 |                 return 0xFF;                                           
; 2023 |         //i = 0;                                                       
; 2024 |         while (offset <= lastIndex)                                    
; 2026 |                 if (d->objdict[offset].bSubCount <= 3)                 
; 2028 |                         MSG_ERR(0x1AC8, "Sub 3 not found at index ", 0x
;     | 1280 + i);                                                             
; 2029 |                         return 0xFF;                                   
; 2031 |                 nodeIdServer = *(UNS8*) d->objdict[offset].pSubindex[3]
;     | .pObject;                                                              
; 2032 |                 if(nodeIdServer == 0) // nodeIdServer ==0 Éè nodeId ºóÔ
;     | ÙÍ¨ÐÅ                                                                  
; 2034 |                         *(UNS32*)d->objdict[offset].pSubindex[1].pObjec
;     | t = (UNS32)(0x600 + nodeId);                                           
; 2035 |                         *(UNS32*)d->objdict[offset].pSubindex[2].pObjec
;     | t = (UNS32)(0x580 + nodeId);                                           
; 2036 |                         *(UNS8*) d->objdict[offset].pSubindex[3].pObjec
;     | t = nodeId;                                                            
; 2037 |                         return _writeNetworkDict (d, nodeId, index, sub
;     | Index, count, dataType, data, Callback, endianize, useBlockMode);//SDO 
;     | Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE                     
; 2039 |                 offset++;                                              
; 2041 |         return 0xFF;                                                   
; 2043 | else if(ret == 0)                                                      
; 2045 |         return 0;                                                      
; 2047 | else                                                                   
;----------------------------------------------------------------------
        MOV       *-SP[1],AR3           ; [CPU_] |2013| 
        MOV       AL,*-SP[9]            ; [CPU_] |2013| 
        MOV       *-SP[2],AL            ; [CPU_] |2013| 
        MOV       AL,*-SP[10]           ; [CPU_] |2013| 
        MOV       *-SP[3],AL            ; [CPU_] |2013| 
        MOV       *-SP[4],AR2           ; [CPU_] |2013| 
        MOV32     *-SP[6],R6H           ; [CPU_] |2013| 
        MOV       AL,*-SP[11]           ; [CPU_] |2013| 
        MOV       *-SP[7],AL            ; [CPU_] |2013| 
        MOV       AL,*-SP[12]           ; [CPU_] |2013| 
        MOV       *-SP[8],AL            ; [CPU_] |2013| 
        MOV32     ACC,R5H               ; [CPU_] |2013| 
$C$DW$587	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$587, DW_AT_low_pc(0x00)
	.dwattr $C$DW$587, DW_AT_name("__writeNetworkDict")
	.dwattr $C$DW$587, DW_AT_TI_call

        LCR       #__writeNetworkDict   ; [CPU_] |2013| 
        ; call occurs [#__writeNetworkDict] ; [] |2013| 
        CMPB      AL,#254               ; [CPU_] |2013| 
        B         $C$L252,EQ            ; [CPU_] |2013| 
        ; branchcc occurs ; [] |2013| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2049,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2049 | return 0xFF;                                                           
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |2049| 
        B         $C$L251,EQ            ; [CPU_] |2049| 
        ; branchcc occurs ; [] |2049| 
        MOVB      AL,#255               ; [CPU_] |2049| 
        B         $C$L258,UNC           ; [CPU_] |2049| 
        ; branch occurs ; [] |2049| 
$C$L251:    
        MOVB      AL,#0                 ; [CPU_] |2049| 
        B         $C$L258,UNC           ; [CPU_] |2049| 
        ; branch occurs ; [] |2049| 
$C$L252:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2016,column 3,is_stmt,isa 0
        MOVB      XAR0,#12              ; [CPU_] |2016| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |2016| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |2016| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2017,column 3,is_stmt,isa 0
        MOVB      XAR0,#14              ; [CPU_] |2017| 
        MOVL      XAR4,*+XAR1[AR0]      ; [CPU_] |2017| 
        MOVZ      AR7,*+XAR4[1]         ; [CPU_] |2017| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2018,column 3,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L253,NEQ           ; [CPU_] |2018| 
        ; branchcc occurs ; [] |2018| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2020,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2020| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2020| 
        MOV       *-SP[3],#6854         ; [CPU_] |2020| 
$C$DW$588	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$588, DW_AT_low_pc(0x00)
	.dwattr $C$DW$588, DW_AT_name("_ssprintf")
	.dwattr $C$DW$588, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2020| 
        ; call occurs [#_ssprintf] ; [] |2020| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2021,column 4,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2021| 
        B         $C$L258,UNC           ; [CPU_] |2021| 
        ; branch occurs ; [] |2021| 
$C$L253:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2024,column 10,is_stmt,isa 0
        MOV       AL,AR7                ; [CPU_] 
        CMP       AL,AR6                ; [CPU_] |2024| 
        B         $C$L257,LO            ; [CPU_] |2024| 
        ; branchcc occurs ; [] |2024| 
        CLRC      SXM                   ; [CPU_] 
$C$L254:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2026,column 4,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2026| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |2026| 
        MOVL      XAR4,ACC              ; [CPU_] |2026| 
        MOV       AL,*+XAR4[2]          ; [CPU_] |2026| 
        CMPB      AL,#3                 ; [CPU_] |2026| 
        B         $C$L255,HI            ; [CPU_] |2026| 
        ; branchcc occurs ; [] |2026| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2028,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2028| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2028| 
        MOV       *-SP[3],#6856         ; [CPU_] |2028| 
$C$DW$589	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$589, DW_AT_low_pc(0x00)
	.dwattr $C$DW$589, DW_AT_name("_ssprintf")
	.dwattr $C$DW$589, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2028| 
        ; call occurs [#_ssprintf] ; [] |2028| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2029,column 5,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2029| 
        B         $C$L258,UNC           ; [CPU_] |2029| 
        ; branch occurs ; [] |2029| 
$C$L255:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2031,column 4,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2031| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |2031| 
        MOVL      XAR4,ACC              ; [CPU_] |2031| 
        MOVB      ACC,#22               ; [CPU_] |2031| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2031| 
        MOVL      XAR4,ACC              ; [CPU_] |2031| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2031| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |2031| 
        B         $C$L256,NEQ           ; [CPU_] |2031| 
        ; branchcc occurs ; [] |2031| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2034,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2034| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |2034| 
        MOVL      XAR4,ACC              ; [CPU_] |2034| 
        MOVB      ACC,#10               ; [CPU_] |2034| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2034| 
        MOVL      XAR4,ACC              ; [CPU_] |2034| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2034| 
        MOV       AL,#1536              ; [CPU_] |2034| 
        ADD       AL,AR3                ; [CPU_] |2034| 
        MOVU      ACC,AL                ; [CPU_] |2034| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |2034| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2035,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2035| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |2035| 
        MOVL      XAR4,ACC              ; [CPU_] |2035| 
        MOVB      ACC,#16               ; [CPU_] |2035| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2035| 
        MOVL      XAR4,ACC              ; [CPU_] |2035| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2035| 
        MOV       AL,#1408              ; [CPU_] |2035| 
        ADD       AL,AR3                ; [CPU_] |2035| 
        MOVU      ACC,AL                ; [CPU_] |2035| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |2035| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2036,column 5,is_stmt,isa 0
        MOV       ACC,AR6 << 2          ; [CPU_] |2036| 
        ADDL      ACC,*+XAR1[2]         ; [CPU_] |2036| 
        MOVL      XAR4,ACC              ; [CPU_] |2036| 
        MOVB      ACC,#22               ; [CPU_] |2036| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2036| 
        MOVL      XAR4,ACC              ; [CPU_] |2036| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2036| 
        MOV       *+XAR4[0],AR3         ; [CPU_] |2036| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2037,column 5,is_stmt,isa 0
        MOV       *-SP[1],AR3           ; [CPU_] |2037| 
        MOV32     XAR5,R4H              ; [CPU_] |2037| 
        MOVL      XAR4,XAR1             ; [CPU_] |2037| 
        MOV       AL,*-SP[9]            ; [CPU_] |2037| 
        MOV       *-SP[2],AL            ; [CPU_] |2037| 
        MOV       AL,*-SP[10]           ; [CPU_] |2037| 
        MOV       *-SP[3],AL            ; [CPU_] |2037| 
        MOV       *-SP[4],AR2           ; [CPU_] |2037| 
        MOV32     *-SP[6],R6H           ; [CPU_] |2037| 
        MOV       AL,*-SP[11]           ; [CPU_] |2037| 
        MOV       *-SP[7],AL            ; [CPU_] |2037| 
        MOV       AL,*-SP[12]           ; [CPU_] |2037| 
        MOV       *-SP[8],AL            ; [CPU_] |2037| 
        MOV32     ACC,R5H               ; [CPU_] |2037| 
$C$DW$590	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$590, DW_AT_low_pc(0x00)
	.dwattr $C$DW$590, DW_AT_name("__writeNetworkDict")
	.dwattr $C$DW$590, DW_AT_TI_call

        LCR       #__writeNetworkDict   ; [CPU_] |2037| 
        ; call occurs [#__writeNetworkDict] ; [] |2037| 
        B         $C$L258,UNC           ; [CPU_] |2037| 
        ; branch occurs ; [] |2037| 
$C$L256:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2024,column 10,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |2024| 
        MOV       AL,AR7                ; [CPU_] |2024| 
        CMP       AL,AR6                ; [CPU_] |2024| 
        B         $C$L254,HIS           ; [CPU_] |2024| 
        ; branchcc occurs ; [] |2024| 
$C$L257:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2041,column 3,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2041| 
$C$L258:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2051,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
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
$C$DW$591	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$591, DW_AT_low_pc(0x00)
	.dwattr $C$DW$591, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$566, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$566, DW_AT_TI_end_line(0x803)
	.dwattr $C$DW$566, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$566

	.sect	".text"
	.clink

$C$DW$592	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$592, DW_AT_name("_readNetworkDict")
	.dwattr $C$DW$592, DW_AT_low_pc(__readNetworkDict)
	.dwattr $C$DW$592, DW_AT_high_pc(0x00)
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("__readNetworkDict")
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$592, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$592, DW_AT_TI_begin_line(0x812)
	.dwattr $C$DW$592, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$592, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2067,column 1,is_stmt,address __readNetworkDict,isa 0

	.dwfde $C$DW$CIE, __readNetworkDict
$C$DW$593	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$593, DW_AT_name("d")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$593, DW_AT_location[DW_OP_reg12]

$C$DW$594	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$594, DW_AT_name("nodeId")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$594, DW_AT_location[DW_OP_reg0]

$C$DW$595	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$595, DW_AT_name("index")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$595, DW_AT_location[DW_OP_reg1]

$C$DW$596	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$596, DW_AT_name("subIndex")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$596, DW_AT_location[DW_OP_breg20 -27]

$C$DW$597	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$597, DW_AT_name("dataType")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$597, DW_AT_location[DW_OP_breg20 -28]

$C$DW$598	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$598, DW_AT_name("Callback")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$598, DW_AT_location[DW_OP_reg14]

$C$DW$599	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$599, DW_AT_name("useBlockMode")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$599, DW_AT_location[DW_OP_breg20 -29]

;----------------------------------------------------------------------
; 2066 | INLINE UNS8 _readNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index, UNS
;     | 8 subIndex, UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode) /
;     | / SDO ÉÏÔØ Êý¾Ý                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __readNetworkDict             FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 12 Auto,  8 SOE     *
;***************************************************************

__readNetworkDict:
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
        ADDB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -26
;* AR2   assigned to _d
$C$DW$600	.dwtag  DW_TAG_variable
	.dwattr $C$DW$600, DW_AT_name("d")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$600, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _index
$C$DW$601	.dwtag  DW_TAG_variable
	.dwattr $C$DW$601, DW_AT_name("index")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$601, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _subIndex
$C$DW$602	.dwtag  DW_TAG_variable
	.dwattr $C$DW$602, DW_AT_name("subIndex")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$602, DW_AT_location[DW_OP_reg10]

$C$DW$603	.dwtag  DW_TAG_variable
	.dwattr $C$DW$603, DW_AT_name("dataType")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$603, DW_AT_location[DW_OP_breg20 -13]

$C$DW$604	.dwtag  DW_TAG_variable
	.dwattr $C$DW$604, DW_AT_name("useBlockMode")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$604, DW_AT_location[DW_OP_breg20 -14]

;* AR0   assigned to _i
$C$DW$605	.dwtag  DW_TAG_variable
	.dwattr $C$DW$605, DW_AT_name("i")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$605, DW_AT_location[DW_OP_reg4]

$C$DW$606	.dwtag  DW_TAG_variable
	.dwattr $C$DW$606, DW_AT_name("CliNbr")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_CliNbr")
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$606, DW_AT_location[DW_OP_breg20 -15]

$C$DW$607	.dwtag  DW_TAG_variable
	.dwattr $C$DW$607, DW_AT_name("line")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$607, DW_AT_location[DW_OP_breg20 -4]

$C$DW$608	.dwtag  DW_TAG_variable
	.dwattr $C$DW$608, DW_AT_name("data")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$608, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 2068 | UNS8 err;                                                              
; 2069 | UNS8 i;                                                                
; 2070 | UNS8 CliNbr;                                                           
; 2071 | UNS8 line;// SDO ÉÏÔØ Êý¾Ý                                             
; 2072 | UNS8 data[8];                                                          
; 2074 | MSG_WAR(0x3AD5, "Send SDO to read in the dictionary of node : ", nodeId
;     | );                                                                     
; 2075 | MSG_WAR(0x3AD6, "                                  At index : ", index)
;     | ;                                                                      
; 2076 | MSG_WAR(0x3AD7, "                                  subIndex : ", subInd
;     | ex);                                                                   
;----------------------------------------------------------------------
        MOVZ      AR1,AH                ; [CPU_] |2067| 
        MOV32     R4H,XAR5              ; [CPU_] |2067| 
        MOVZ      AR7,*-SP[29]          ; [CPU_] |2067| 
        MOVZ      AR6,*-SP[28]          ; [CPU_] |2067| 
        MOVL      XAR2,XAR4             ; [CPU_] |2067| 
        MOVZ      AR3,*-SP[27]          ; [CPU_] |2067| 
        MOV       *-SP[14],AR7          ; [CPU_] |2067| 
        MOV       *-SP[13],AR6          ; [CPU_] |2067| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2079,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2079 | CliNbr = GetSDOClientFromNodeId( d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë,
;     |  ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE                                   
; 2080 | if(CliNbr >= 0xFE) // 0xFF-->ÎÞClient, 0xFE-->nodeId ²»Í¬              
;----------------------------------------------------------------------
$C$DW$609	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$609, DW_AT_low_pc(0x00)
	.dwattr $C$DW$609, DW_AT_name("_GetSDOClientFromNodeId")
	.dwattr $C$DW$609, DW_AT_TI_call

        LCR       #_GetSDOClientFromNodeId ; [CPU_] |2079| 
        ; call occurs [#_GetSDOClientFromNodeId] ; [] |2079| 
        CMPB      AL,#254               ; [CPU_] |2079| 
        MOV       *-SP[15],AL           ; [CPU_] |2079| 
        B         $C$L266,HIS           ; [CPU_] |2079| 
        ; branchcc occurs ; [] |2079| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2081,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2081 | return CliNbr;                                                         
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2084,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2084 | err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);// È·ÈÏ ¸Ã ¿Í»§ ·Ç¸
;     | ´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø ¸Ã SDO ÐÐºÅ                                   
; 2085 | if (!err) { // ÎÞ´íÎó ±íÊ¾ SDO ÔÚÓÃ, Ðè·µ»Ø                            
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |2084| 
        MOVB      AH,#2                 ; [CPU_] |2084| 
        MOVL      XAR4,XAR2             ; [CPU_] |2084| 
        SUBB      XAR5,#4               ; [CPU_U] |2084| 
        MOVZ      AR5,AR5               ; [CPU_] |2084| 
$C$DW$610	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$610, DW_AT_low_pc(0x00)
	.dwattr $C$DW$610, DW_AT_name("_getSDOlineOnUse")
	.dwattr $C$DW$610, DW_AT_TI_call

        LCR       #_getSDOlineOnUse     ; [CPU_] |2084| 
        ; call occurs [#_getSDOlineOnUse] ; [] |2084| 
        CMPB      AL,#0                 ; [CPU_] |2084| 
        B         $C$L259,NEQ           ; [CPU_] |2084| 
        ; branchcc occurs ; [] |2084| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2086,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2086 | MSG_ERR(0x1AD8, "SDO error : yet established with node : ", nodeId);   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2086| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2086| 
        MOV       *-SP[3],#6872         ; [CPU_] |2086| 
$C$DW$611	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$611, DW_AT_low_pc(0x00)
	.dwattr $C$DW$611, DW_AT_name("_ssprintf")
	.dwattr $C$DW$611, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2086| 
        ; call occurs [#_ssprintf] ; [] |2086| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2087,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2087 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |2087| 
        B         $C$L266,UNC           ; [CPU_] |2087| 
        ; branch occurs ; [] |2087| 
$C$L259:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2090,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2090 | err = getSDOfreeLine( d, SDO_CLIENT, &line );// È¡ ÐÂ SDO ÐÐ, ²¢Éè whoa
;     | mi                                                                     
; 2091 | if (err) {                                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |2090| 
        MOVB      AL,#2                 ; [CPU_] |2090| 
        SUBB      XAR5,#4               ; [CPU_U] |2090| 
        MOVZ      AR5,AR5               ; [CPU_] |2090| 
$C$DW$612	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$612, DW_AT_low_pc(0x00)
	.dwattr $C$DW$612, DW_AT_name("_getSDOfreeLine")
	.dwattr $C$DW$612, DW_AT_TI_call

        LCR       #_getSDOfreeLine      ; [CPU_] |2090| 
        ; call occurs [#_getSDOfreeLine] ; [] |2090| 
        CMPB      AL,#0                 ; [CPU_] |2090| 
        B         $C$L260,EQ            ; [CPU_] |2090| 
        ; branchcc occurs ; [] |2090| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2092,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2092 | MSG_ERR(0x1AD9, "SDO error : No line free,Aborted for node : ", nodeId)
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2092| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2092| 
        MOV       *-SP[3],#6873         ; [CPU_] |2092| 
$C$DW$613	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$613, DW_AT_low_pc(0x00)
	.dwattr $C$DW$613, DW_AT_name("_ssprintf")
	.dwattr $C$DW$613, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2092| 
        ; call occurs [#_ssprintf] ; [] |2092| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2093,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2093 | return (0xFF);                                                         
; 2095 | else                                                                   
; 2096 | MSG_WAR(0x3AE0, "Transmission on line : ", line);                      
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |2093| 
        B         $C$L266,UNC           ; [CPU_] |2093| 
        ; branch occurs ; [] |2093| 
$C$L260:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2098,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 2098 | if(useBlockMode) { // ¿éÄ£Ê½                                           
; 2099 |         initSDOline(d, line, CliNbr, index, subIndex, SDO_BLOCK_UPLOAD_
;     | IN_PROGRESS);// ÉèÎª ¿éÉÏÔØ ×´Ì¬                                       
; 2101 |         d->transfers[line].dataType = dataType;                        
; 2102 |         data[0] = (5 << 5) | SDO_BCS_INITIATE_UPLOAD_REQUEST;          
; 2103 |         data[1] = index & 0xFF;        /* LSB */                       
; 2104 |         data[2] = (index >> 8) & 0xFF; /* MSB */                       
; 2105 |         data[3] = subIndex;                                            
; 2106 |         data[4] = SDO_BLOCK_SIZE;                                      
; 2107 |         for (i = 5 ; i < 8 ; i++)                                      
; 2108 |                 data[i] = 0;                                           
; 2110 | else {                                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[14]           ; [CPU_] 
        B         $C$L262,NEQ           ; [CPU_] |2098| 
        ; branchcc occurs ; [] |2098| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2111,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2111 | initSDOline(d, line, CliNbr, index, subIndex, SDO_UPLOAD_IN_PROGRESS);/
;     | / ÉèÎª ¿ìËÙÉÏÔØ ×´Ì¬                                                   
;----------------------------------------------------------------------
        MOV       *-SP[1],AR3           ; [CPU_] |2111| 
        MOVB      *-SP[2],#3,UNC        ; [CPU_] |2111| 
        MOVL      XAR4,XAR2             ; [CPU_] |2111| 
        MOVZ      AR5,AR1               ; [CPU_] |2111| 
        MOV       AL,*-SP[4]            ; [CPU_] |2111| 
        MOV       AH,*-SP[15]           ; [CPU_] |2111| 
$C$DW$614	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$614, DW_AT_low_pc(0x00)
	.dwattr $C$DW$614, DW_AT_name("_initSDOline")
	.dwattr $C$DW$614, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |2111| 
        ; call occurs [#_initSDOline] ; [] |2111| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2113,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2113 | d->transfers[line].dataType = dataType;                                
;----------------------------------------------------------------------
        MOV       T,#546                ; [CPU_] |2113| 
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2113| 
        ADDL      ACC,XAR2              ; [CPU_] |2113| 
        ADD       ACC,#141 << 2         ; [CPU_] |2113| 
        MOVL      XAR4,ACC              ; [CPU_] |2113| 
        MOV       AL,*-SP[13]           ; [CPU_] |2113| 
        MOV       *+XAR4[0],AL          ; [CPU_] |2113| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2114,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2114 | data[0] = (2 << 5);                                                    
;----------------------------------------------------------------------
        MOVB      *-SP[12],#64,UNC      ; [CPU_] |2114| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2115,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2115 | data[1] = index & 0xFF;        /* LSB */                               
;----------------------------------------------------------------------
        AND       AL,AR1,#0x00ff        ; [CPU_] |2115| 
        MOV       *-SP[11],AL           ; [CPU_] |2115| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2116,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2116 | data[2] = (index >> 8) & 0xFF; /* MSB */                               
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |2116| 
        LSR       AL,8                  ; [CPU_] |2116| 
        MOV       *-SP[10],AL           ; [CPU_] |2116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2117,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2117 | data[3] = subIndex;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[9],AR3           ; [CPU_] |2117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2118,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 2118 | for (i = 4 ; i < 8 ; i++)                                              
;----------------------------------------------------------------------
        MOVB      XAR0,#4               ; [CPU_] |2118| 
        MOV       AL,AR0                ; [CPU_] |2118| 
        CMPB      AL,#8                 ; [CPU_] |2118| 
        B         $C$L264,HIS           ; [CPU_] |2118| 
        ; branchcc occurs ; [] |2118| 
$C$L261:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2119,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 2119 | data[i] = 0;                                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |2119| 
        SUBB      XAR4,#12              ; [CPU_U] |2119| 
        MOVZ      AR4,AR4               ; [CPU_] |2119| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |2119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2118,column 27,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |2118| 
        MOV       AL,AR0                ; [CPU_] |2118| 
        CMPB      AL,#8                 ; [CPU_] |2118| 
        B         $C$L261,LO            ; [CPU_] |2118| 
        ; branchcc occurs ; [] |2118| 
        B         $C$L264,UNC           ; [CPU_] |2118| 
        ; branch occurs ; [] |2118| 
$C$L262:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2099,column 6,is_stmt,isa 0
        MOV       *-SP[1],AR3           ; [CPU_] |2099| 
        MOVB      *-SP[2],#5,UNC        ; [CPU_] |2099| 
        MOVL      XAR4,XAR2             ; [CPU_] |2099| 
        MOVZ      AR5,AR1               ; [CPU_] |2099| 
        MOV       AL,*-SP[4]            ; [CPU_] |2099| 
        MOV       AH,*-SP[15]           ; [CPU_] |2099| 
$C$DW$615	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$615, DW_AT_low_pc(0x00)
	.dwattr $C$DW$615, DW_AT_name("_initSDOline")
	.dwattr $C$DW$615, DW_AT_TI_call

        LCR       #_initSDOline         ; [CPU_] |2099| 
        ; call occurs [#_initSDOline] ; [] |2099| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2101,column 6,is_stmt,isa 0
        MOV       T,#546                ; [CPU_] |2101| 
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2101| 
        ADDL      ACC,XAR2              ; [CPU_] |2101| 
        ADD       ACC,#141 << 2         ; [CPU_] |2101| 
        MOVL      XAR4,ACC              ; [CPU_] |2101| 
        MOV       AL,*-SP[13]           ; [CPU_] |2101| 
        MOV       *+XAR4[0],AL          ; [CPU_] |2101| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2102,column 6,is_stmt,isa 0
        MOVB      *-SP[12],#160,UNC     ; [CPU_] |2102| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2103,column 6,is_stmt,isa 0
        AND       AL,AR1,#0x00ff        ; [CPU_] |2103| 
        MOV       *-SP[11],AL           ; [CPU_] |2103| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2104,column 6,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] |2104| 
        LSR       AL,8                  ; [CPU_] |2104| 
        MOV       *-SP[10],AL           ; [CPU_] |2104| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2105,column 6,is_stmt,isa 0
        MOV       *-SP[9],AR3           ; [CPU_] |2105| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2106,column 6,is_stmt,isa 0
        MOVB      *-SP[8],#32,UNC       ; [CPU_] |2106| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2107,column 19,is_stmt,isa 0
        MOVB      XAR0,#5               ; [CPU_] |2107| 
        MOV       AL,AR0                ; [CPU_] |2107| 
        CMPB      AL,#8                 ; [CPU_] |2107| 
        B         $C$L264,HIS           ; [CPU_] |2107| 
        ; branchcc occurs ; [] |2107| 
$C$L263:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2108,column 7,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |2108| 
        SUBB      XAR4,#12              ; [CPU_U] |2108| 
        MOVZ      AR4,AR4               ; [CPU_] |2108| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |2108| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2107,column 27,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |2107| 
        MOV       AL,AR0                ; [CPU_] |2107| 
        CMPB      AL,#8                 ; [CPU_] |2107| 
        B         $C$L263,LO            ; [CPU_] |2107| 
        ; branchcc occurs ; [] |2107| 
$C$L264:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2121 | d->transfers[line].Callback = Callback; // ÉèÖÃ SDO »Øµ÷º¯Êý, SDO ½áÊøÊ
;     | ±µ÷ÓÃ                                                                  
;----------------------------------------------------------------------
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2121| 
        ADDL      ACC,XAR2              ; [CPU_] |2121| 
        ADD       ACC,#283 << 1         ; [CPU_] |2121| 
        MOVL      XAR4,ACC              ; [CPU_] |2121| 
        MOV32     *+XAR4[0],R4H         ; [CPU_] |2121| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2122,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2122 | err = sendSDO(d, SDO_CLIENT, CliNbr, data);                            
; 2123 | if (err) {                                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |2122| 
        MOVB      AL,#2                 ; [CPU_] |2122| 
        MOV       AH,*-SP[15]           ; [CPU_] |2122| 
        SUBB      XAR5,#12              ; [CPU_U] |2122| 
        MOVL      XAR4,XAR2             ; [CPU_] |2122| 
        MOVZ      AR5,AR5               ; [CPU_] |2122| 
$C$DW$616	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$616, DW_AT_low_pc(0x00)
	.dwattr $C$DW$616, DW_AT_name("_sendSDO")
	.dwattr $C$DW$616, DW_AT_TI_call

        LCR       #_sendSDO             ; [CPU_] |2122| 
        ; call occurs [#_sendSDO] ; [] |2122| 
        CMPB      AL,#0                 ; [CPU_] |2122| 
        B         $C$L265,EQ            ; [CPU_] |2122| 
        ; branchcc occurs ; [] |2122| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2124,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2124 | MSG_ERR(0x1AE5, " Err while sending SDO to node : ", nodeId);          
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2124| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2124| 
        MOV       *-SP[3],#6885         ; [CPU_] |2124| 
$C$DW$617	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$617, DW_AT_low_pc(0x00)
	.dwattr $C$DW$617, DW_AT_name("_ssprintf")
	.dwattr $C$DW$617, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2124| 
        ; call occurs [#_ssprintf] ; [] |2124| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2126,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2126 | resetSDOline(d, line);                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |2126| 
        MOV       AL,*-SP[4]            ; [CPU_] |2126| 
$C$DW$618	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$618, DW_AT_low_pc(0x00)
	.dwattr $C$DW$618, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$618, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |2126| 
        ; call occurs [#_resetSDOline] ; [] |2126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2127,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2127 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |2127| 
        B         $C$L266,UNC           ; [CPU_] |2127| 
        ; branch occurs ; [] |2127| 
$C$L265:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2129,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2129 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |2129| 
$C$L266:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2130,column 1,is_stmt,isa 0
        SUBB      SP,#16                ; [CPU_U] 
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
$C$DW$619	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$619, DW_AT_low_pc(0x00)
	.dwattr $C$DW$619, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$592, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$592, DW_AT_TI_end_line(0x852)
	.dwattr $C$DW$592, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$592

	.sect	".text"
	.clink
	.global	_readNetworkDict

$C$DW$620	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$620, DW_AT_name("readNetworkDict")
	.dwattr $C$DW$620, DW_AT_low_pc(_readNetworkDict)
	.dwattr $C$DW$620, DW_AT_high_pc(0x00)
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_readNetworkDict")
	.dwattr $C$DW$620, DW_AT_external
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$620, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$620, DW_AT_TI_begin_line(0x860)
	.dwattr $C$DW$620, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$620, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2145,column 1,is_stmt,address _readNetworkDict,isa 0

	.dwfde $C$DW$CIE, _readNetworkDict
$C$DW$621	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$621, DW_AT_name("d")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$621, DW_AT_location[DW_OP_reg12]

$C$DW$622	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$622, DW_AT_name("nodeId")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$622, DW_AT_location[DW_OP_reg0]

$C$DW$623	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$623, DW_AT_name("index")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$623, DW_AT_location[DW_OP_reg1]

$C$DW$624	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$624, DW_AT_name("subIndex")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$624, DW_AT_location[DW_OP_reg14]

$C$DW$625	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$625, DW_AT_name("dataType")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$625, DW_AT_location[DW_OP_breg20 -9]

$C$DW$626	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$626, DW_AT_name("useBlockMode")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$626, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 2144 | UNS8 readNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subInd
;     | ex, UNS8 dataType, UNS8 useBlockMode)                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _readNetworkDict              FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_readNetworkDict:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR5   assigned to _subIndex
$C$DW$627	.dwtag  DW_TAG_variable
	.dwattr $C$DW$627, DW_AT_name("subIndex")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$627, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _dataType
$C$DW$628	.dwtag  DW_TAG_variable
	.dwattr $C$DW$628, DW_AT_name("dataType")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$628, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _useBlockMode
$C$DW$629	.dwtag  DW_TAG_variable
	.dwattr $C$DW$629, DW_AT_name("useBlockMode")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$629, DW_AT_location[DW_OP_reg18]

        MOVZ      AR6,*-SP[9]           ; [CPU_] |2145| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |2145| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2146,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2146 | return _readNetworkDict (d, nodeId, index, subIndex, dataType, NULL, us
;     | eBlockMode); // SDO ÉÏÔØ Êý¾Ý                                          
;----------------------------------------------------------------------
        MOV       *-SP[1],AR5           ; [CPU_] |2146| 
        MOVB      XAR5,#0               ; [CPU_] |2146| 
        MOV       *-SP[2],AR6           ; [CPU_] |2146| 
        MOV       *-SP[3],AR7           ; [CPU_] |2146| 
$C$DW$630	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$630, DW_AT_low_pc(0x00)
	.dwattr $C$DW$630, DW_AT_name("__readNetworkDict")
	.dwattr $C$DW$630, DW_AT_TI_call

        LCR       #__readNetworkDict    ; [CPU_] |2146| 
        ; call occurs [#__readNetworkDict] ; [] |2146| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2147,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$631	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$631, DW_AT_low_pc(0x00)
	.dwattr $C$DW$631, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$620, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$620, DW_AT_TI_end_line(0x863)
	.dwattr $C$DW$620, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$620

	.sect	".text"
	.clink
	.global	_readNetworkDictCallbackAI

$C$DW$632	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$632, DW_AT_name("readNetworkDictCallbackAI")
	.dwattr $C$DW$632, DW_AT_low_pc(_readNetworkDictCallbackAI)
	.dwattr $C$DW$632, DW_AT_high_pc(0x00)
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_readNetworkDictCallbackAI")
	.dwattr $C$DW$632, DW_AT_external
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$632, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$632, DW_AT_TI_begin_line(0x877)
	.dwattr $C$DW$632, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$632, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2168,column 1,is_stmt,address _readNetworkDictCallbackAI,isa 0

	.dwfde $C$DW$CIE, _readNetworkDictCallbackAI
$C$DW$633	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$633, DW_AT_name("d")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$633, DW_AT_location[DW_OP_reg12]

$C$DW$634	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$634, DW_AT_name("nodeId")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$634, DW_AT_location[DW_OP_reg0]

$C$DW$635	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$635, DW_AT_name("index")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$635, DW_AT_location[DW_OP_reg1]

$C$DW$636	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$636, DW_AT_name("subIndex")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$636, DW_AT_location[DW_OP_breg20 -17]

$C$DW$637	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$637, DW_AT_name("dataType")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$637, DW_AT_location[DW_OP_breg20 -18]

$C$DW$638	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$638, DW_AT_name("Callback")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$638, DW_AT_location[DW_OP_reg14]

$C$DW$639	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$639, DW_AT_name("useBlockMode")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$639, DW_AT_location[DW_OP_breg20 -19]

;----------------------------------------------------------------------
; 2167 | UNS8 readNetworkDictCallbackAI (CO_Data* d, UNS8 nodeId, UNS16 index, U
;     | NS8 subIndex, UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _readNetworkDictCallbackAI    FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  3 Auto,  8 SOE     *
;***************************************************************

_readNetworkDictCallbackAI:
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
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR2   assigned to _d
$C$DW$640	.dwtag  DW_TAG_variable
	.dwattr $C$DW$640, DW_AT_name("d")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$640, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _nodeId
$C$DW$641	.dwtag  DW_TAG_variable
	.dwattr $C$DW$641, DW_AT_name("nodeId")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$641, DW_AT_location[DW_OP_reg6]

$C$DW$642	.dwtag  DW_TAG_variable
	.dwattr $C$DW$642, DW_AT_name("index")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$642, DW_AT_location[DW_OP_breg20 -4]

$C$DW$643	.dwtag  DW_TAG_variable
	.dwattr $C$DW$643, DW_AT_name("subIndex")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$643, DW_AT_location[DW_OP_breg20 -5]

$C$DW$644	.dwtag  DW_TAG_variable
	.dwattr $C$DW$644, DW_AT_name("dataType")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$644, DW_AT_location[DW_OP_breg20 -6]

;* AR3   assigned to _useBlockMode
$C$DW$645	.dwtag  DW_TAG_variable
	.dwattr $C$DW$645, DW_AT_name("useBlockMode")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_useBlockMode")
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$645, DW_AT_location[DW_OP_reg10]

;* AL    assigned to _ret
$C$DW$646	.dwtag  DW_TAG_variable
	.dwattr $C$DW$646, DW_AT_name("ret")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_ret")
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$646, DW_AT_location[DW_OP_reg0]

;* AR7   assigned to _lastIndex
$C$DW$647	.dwtag  DW_TAG_variable
	.dwattr $C$DW$647, DW_AT_name("lastIndex")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$647, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _offset
$C$DW$648	.dwtag  DW_TAG_variable
	.dwattr $C$DW$648, DW_AT_name("offset")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$648, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 2169 | UNS8 ret;                                                              
; 2170 | UNS16 lastIndex;                                                       
; 2171 | UNS16 offset;                                                          
; 2172 | UNS8 nodeIdServer;                                                     
; 2173 | //UNS8 i;                                                              
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |2168| 
        MOV32     R4H,XAR5              ; [CPU_] |2168| 
        MOVL      XAR2,XAR4             ; [CPU_] |2168| 
        MOVZ      AR7,*-SP[17]          ; [CPU_] |2168| 
        MOVZ      AR6,*-SP[18]          ; [CPU_] |2168| 
        MOVZ      AR3,*-SP[19]          ; [CPU_] |2168| 
        MOV       *-SP[4],AH            ; [CPU_] |2168| 
        MOV       *-SP[5],AR7           ; [CPU_] |2168| 
        MOV       *-SP[6],AR6           ; [CPU_] |2168| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2175 | ret = _readNetworkDict (d, nodeId, index, subIndex, dataType, Callback,
;     |  useBlockMode);                                                        
; 2176 | if(ret == 0xFE)                                                        
; 2178 |         offset = d->firstIndex->SDO_CLT;                               
; 2179 |         lastIndex = d->lastIndex->SDO_CLT;                             
; 2180 |         if (offset == 0)                                               
; 2182 |                 MSG_ERR(0x1AC6, " No SDO client index found", 0);      
; 2183 |                 return 0xFF;                                           
; 2185 |         //i = 0;                                                       
; 2186 |         while (offset <= lastIndex)                                    
; 2188 |                 if (d->objdict[offset].bSubCount <= 3)                 
; 2190 |                         MSG_ERR(0x1AC8, "Sub 3  not found at index ", 0
;     | x1280 + i);                                                            
; 2191 |                         return 0xFF;                                   
; 2193 |                 nodeIdServer = *(UNS8*) d->objdict[offset].pSubindex[3]
;     | .pObject;                                                              
; 2194 |                 if(nodeIdServer == 0)                                  
; 2196 |                         *(UNS32*)d->objdict[offset].pSubindex[1].pObjec
;     | t = (UNS32)(0x600 + nodeId);                                           
; 2197 |                         *(UNS32*)d->objdict[offset].pSubindex[2].pObjec
;     | t = (UNS32)(0x580 + nodeId);                                           
; 2198 |                         *(UNS8*) d->objdict[offset].pSubindex[3].pObjec
;     | t = nodeId;                                                            
; 2199 |                         return _readNetworkDict (d, nodeId, index, subI
;     | ndex, dataType, Callback, useBlockMode);                               
; 2201 |                 offset++;                                              
; 2203 |         return 0xFF;                                                   
; 2205 | else if(ret == 0)                                                      
; 2207 |         return 0;                                                      
; 2209 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] 
        MOV       *-SP[1],AL            ; [CPU_] |2175| 
        MOV       AL,AR1                ; [CPU_] |2175| 
        MOV       *-SP[2],AR6           ; [CPU_] |2175| 
        MOV       *-SP[3],AR3           ; [CPU_] |2175| 
$C$DW$649	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$649, DW_AT_low_pc(0x00)
	.dwattr $C$DW$649, DW_AT_name("__readNetworkDict")
	.dwattr $C$DW$649, DW_AT_TI_call

        LCR       #__readNetworkDict    ; [CPU_] |2175| 
        ; call occurs [#__readNetworkDict] ; [] |2175| 
        CMPB      AL,#254               ; [CPU_] |2175| 
        B         $C$L268,EQ            ; [CPU_] |2175| 
        ; branchcc occurs ; [] |2175| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2211,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2211 | return 0xFF;                                                           
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |2211| 
        B         $C$L267,EQ            ; [CPU_] |2211| 
        ; branchcc occurs ; [] |2211| 
        MOVB      AL,#255               ; [CPU_] |2211| 
        B         $C$L274,UNC           ; [CPU_] |2211| 
        ; branch occurs ; [] |2211| 
$C$L267:    
        MOVB      AL,#0                 ; [CPU_] |2211| 
        B         $C$L274,UNC           ; [CPU_] |2211| 
        ; branch occurs ; [] |2211| 
$C$L268:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2178,column 3,is_stmt,isa 0
        MOVB      XAR0,#12              ; [CPU_] |2178| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |2178| 
        MOVZ      AR6,*+XAR4[1]         ; [CPU_] |2178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2179,column 3,is_stmt,isa 0
        MOVB      XAR0,#14              ; [CPU_] |2179| 
        MOVL      XAR4,*+XAR2[AR0]      ; [CPU_] |2179| 
        MOVZ      AR7,*+XAR4[1]         ; [CPU_] |2179| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2180,column 3,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L269,NEQ           ; [CPU_] |2180| 
        ; branchcc occurs ; [] |2180| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2182,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2182| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2182| 
        MOV       *-SP[3],#6854         ; [CPU_] |2182| 
$C$DW$650	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$650, DW_AT_low_pc(0x00)
	.dwattr $C$DW$650, DW_AT_name("_ssprintf")
	.dwattr $C$DW$650, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2182| 
        ; call occurs [#_ssprintf] ; [] |2182| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2183,column 4,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2183| 
        B         $C$L274,UNC           ; [CPU_] |2183| 
        ; branch occurs ; [] |2183| 
$C$L269:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2186,column 10,is_stmt,isa 0
        MOV       AL,AR7                ; [CPU_] 
        CMP       AL,AR6                ; [CPU_] |2186| 
        B         $C$L273,LO            ; [CPU_] |2186| 
        ; branchcc occurs ; [] |2186| 
        CLRC      SXM                   ; [CPU_] 
$C$L270:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2188,column 4,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2188| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |2188| 
        MOVL      XAR4,ACC              ; [CPU_] |2188| 
        MOV       AL,*+XAR4[2]          ; [CPU_] |2188| 
        CMPB      AL,#3                 ; [CPU_] |2188| 
        B         $C$L271,HI            ; [CPU_] |2188| 
        ; branchcc occurs ; [] |2188| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2190,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2190| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2190| 
        MOV       *-SP[3],#6856         ; [CPU_] |2190| 
$C$DW$651	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$651, DW_AT_low_pc(0x00)
	.dwattr $C$DW$651, DW_AT_name("_ssprintf")
	.dwattr $C$DW$651, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2190| 
        ; call occurs [#_ssprintf] ; [] |2190| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2191,column 5,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2191| 
        B         $C$L274,UNC           ; [CPU_] |2191| 
        ; branch occurs ; [] |2191| 
$C$L271:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2193,column 4,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2193| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |2193| 
        MOVL      XAR4,ACC              ; [CPU_] |2193| 
        MOVB      ACC,#22               ; [CPU_] |2193| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2193| 
        MOVL      XAR4,ACC              ; [CPU_] |2193| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2193| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |2193| 
        B         $C$L272,NEQ           ; [CPU_] |2193| 
        ; branchcc occurs ; [] |2193| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2196,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2196| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |2196| 
        MOVL      XAR4,ACC              ; [CPU_] |2196| 
        MOVB      ACC,#10               ; [CPU_] |2196| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2196| 
        MOVL      XAR4,ACC              ; [CPU_] |2196| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2196| 
        MOV       AL,#1536              ; [CPU_] |2196| 
        ADD       AL,AR1                ; [CPU_] |2196| 
        MOVU      ACC,AL                ; [CPU_] |2196| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |2196| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2197,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |2197| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |2197| 
        MOVL      XAR4,ACC              ; [CPU_] |2197| 
        MOVB      ACC,#16               ; [CPU_] |2197| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2197| 
        MOVL      XAR4,ACC              ; [CPU_] |2197| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2197| 
        MOV       AL,#1408              ; [CPU_] |2197| 
        ADD       AL,AR1                ; [CPU_] |2197| 
        MOVU      ACC,AL                ; [CPU_] |2197| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |2197| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2198,column 5,is_stmt,isa 0
        MOV       ACC,AR6 << 2          ; [CPU_] |2198| 
        ADDL      ACC,*+XAR2[2]         ; [CPU_] |2198| 
        MOVL      XAR4,ACC              ; [CPU_] |2198| 
        MOVB      ACC,#22               ; [CPU_] |2198| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |2198| 
        MOVL      XAR4,ACC              ; [CPU_] |2198| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |2198| 
        MOV       *+XAR4[0],AR1         ; [CPU_] |2198| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2199,column 5,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] 
        MOV32     XAR5,R4H              ; [CPU_] |2199| 
        MOVL      XAR4,XAR2             ; [CPU_] |2199| 
        MOV       *-SP[1],AL            ; [CPU_] |2199| 
        MOV       AL,*-SP[6]            ; [CPU_] |2199| 
        MOV       *-SP[2],AL            ; [CPU_] |2199| 
        MOV       AL,AR1                ; [CPU_] |2199| 
        MOV       *-SP[3],AR3           ; [CPU_] |2199| 
        MOV       AH,*-SP[4]            ; [CPU_] |2199| 
$C$DW$652	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$652, DW_AT_low_pc(0x00)
	.dwattr $C$DW$652, DW_AT_name("__readNetworkDict")
	.dwattr $C$DW$652, DW_AT_TI_call

        LCR       #__readNetworkDict    ; [CPU_] |2199| 
        ; call occurs [#__readNetworkDict] ; [] |2199| 
        B         $C$L274,UNC           ; [CPU_] |2199| 
        ; branch occurs ; [] |2199| 
$C$L272:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2186,column 10,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |2186| 
        MOV       AL,AR7                ; [CPU_] |2186| 
        CMP       AL,AR6                ; [CPU_] |2186| 
        B         $C$L270,HIS           ; [CPU_] |2186| 
        ; branchcc occurs ; [] |2186| 
$C$L273:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2203,column 3,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |2203| 
$C$L274:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2213,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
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
$C$DW$653	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$653, DW_AT_low_pc(0x00)
	.dwattr $C$DW$653, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$632, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$632, DW_AT_TI_end_line(0x8a5)
	.dwattr $C$DW$632, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$632

	.sect	".text"
	.clink
	.global	_ChartoOtherCpy

$C$DW$654	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$654, DW_AT_name("ChartoOtherCpy")
	.dwattr $C$DW$654, DW_AT_low_pc(_ChartoOtherCpy)
	.dwattr $C$DW$654, DW_AT_high_pc(0x00)
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_ChartoOtherCpy")
	.dwattr $C$DW$654, DW_AT_external
	.dwattr $C$DW$654, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$654, DW_AT_TI_begin_line(0x8b5)
	.dwattr $C$DW$654, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$654, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2230,column 1,is_stmt,address _ChartoOtherCpy,isa 0

	.dwfde $C$DW$CIE, _ChartoOtherCpy
$C$DW$655	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$655, DW_AT_name("BytesCnt")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_BytesCnt")
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$655, DW_AT_location[DW_OP_reg0]

$C$DW$656	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$656, DW_AT_name("pTarget")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_pTarget")
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$656, DW_AT_location[DW_OP_reg12]

$C$DW$657	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$657, DW_AT_name("pSource")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$657, DW_AT_location[DW_OP_reg14]

$C$DW$658	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$658, DW_AT_name("dataType")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$658, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 2229 | void ChartoOtherCpy(int BytesCnt,void * pTarget,void * pSource,int data
;     | Type) //  ×Ö·û ×ª»»µ½ ÆäËüÀàÐÍÊý¾Ý  ¿½±´                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ChartoOtherCpy               FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  4 SOE     *
;***************************************************************

_ChartoOtherCpy:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR2   assigned to _BytesCnt
$C$DW$659	.dwtag  DW_TAG_variable
	.dwattr $C$DW$659, DW_AT_name("BytesCnt")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_BytesCnt")
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$659, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _pTarget
$C$DW$660	.dwtag  DW_TAG_variable
	.dwattr $C$DW$660, DW_AT_name("pTarget")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_pTarget")
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$660, DW_AT_location[DW_OP_reg12]

;* AR3   assigned to _dataType
$C$DW$661	.dwtag  DW_TAG_variable
	.dwattr $C$DW$661, DW_AT_name("dataType")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$661, DW_AT_location[DW_OP_reg10]

;* T     assigned to _i
$C$DW$662	.dwtag  DW_TAG_variable
	.dwattr $C$DW$662, DW_AT_name("i")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$662, DW_AT_location[DW_OP_reg22]

;* AR0   assigned to _j
$C$DW$663	.dwtag  DW_TAG_variable
	.dwattr $C$DW$663, DW_AT_name("j")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$663, DW_AT_location[DW_OP_reg4]

;* AR7   assigned to _dx
$C$DW$664	.dwtag  DW_TAG_variable
	.dwattr $C$DW$664, DW_AT_name("dx")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_dx")
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$664, DW_AT_location[DW_OP_reg18]

$C$DW$665	.dwtag  DW_TAG_variable
	.dwattr $C$DW$665, DW_AT_name("dx")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_dx")
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$665, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 2231 | int i,j;                                                               
; 2233 | //      #warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"       
;----------------------------------------------------------------------
        MOVZ      AR3,AH                ; [CPU_] |2230| 
        MOVZ      AR2,AL                ; [CPU_] |2230| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2234 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |2234| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2235,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 2235 | for  ( j = 0 ; j < BytesCnt ; j++) {                                   
; 2236 | //# ifdef CANOPEN_BIG_ENDIAN                                           
; 2237 | //              if (d->transfers[line].dataType != visible_string)     
; 2238 | //                      ( (char *) data)[BytesCnt - 1 - j] = d->transfe
;     | rs[line].data[j];                                                      
; 2239 | //              else /* String of bytes. */                            
; 2240 | //                      ( (char *) data)[j] = d->transfers[line].data[j
;     | ]; // ×î´ó 32 bytes                                                    
; 2241 | //# else                                                               
; 2242 |         //( (char *) data)[i++] = d->transfers[line].data[j]; // char Ò
;     | Ô 8bits ±íÊ¾Ê±ÕýÈ·, È¡Êý¾Ý , ÓÉÓÚ  data ÊÇ UNS8, ËùÒÔ ÕýÈ·             
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |2235| 
        CMP       AL,AR0                ; [CPU_] |2235| 
        B         $C$L279,LEQ           ; [CPU_] |2235| 
        ; branchcc occurs ; [] |2235| 
$C$L275:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2243,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2243 | switch(dataType)                                                       
; 2245 |         case    int16 :                                                
; 2246 |         case    uint16:                                                
; 2248 |                 int dx;                                                
; 2249 |                 dx = (((char *)pSource)[j+1] & 0x0FF);                 
; 2250 |                 dx <<=8;                                               
; 2251 |                 dx |= (((char *)pSource)[j] & 0x0FF);                  
; 2252 |                 j++;                                                   
; 2253 |                 ( (int *) pTarget)[i++] = dx;                          
; 2254 |                 break;                                                 
; 2256 |         case    int32 :                                                
; 2257 |         case    uint32:                                                
; 2258 |         case    real32:                                                
; 2260 |                 long dx=0L;                                            
; 2261 |                 dx = (((char *)pSource)[j+3] & 0x0FF);                 
; 2262 |                 dx <<=8;                                               
; 2263 |                 dx |= (((char *)pSource)[j+2] & 0x0FF);                
; 2264 |                 dx <<=8;                                               
; 2265 |                 dx |= (((char *)pSource)[j+1] & 0x0FF);                
; 2266 |                 dx <<=8;                                               
; 2267 |                 dx |= (((char *)pSource)[j] & 0x0FF);                  
; 2268 |                 j += 3;                                                
; 2269 |                 ( (long *) pTarget)[i++] = dx;                         
; 2270 |                 break;                                                 
; 2272 |         case    boolean:                                               
; 2273 |         case    int8  :                                                
; 2274 |         case    uint8 :                                                
; 2275 |         default:                                                       
;----------------------------------------------------------------------
        MOV       AH,AR3                ; [CPU_] |2243| 
        CMPB      AH,#3                 ; [CPU_] |2243| 
        B         $C$L277,EQ            ; [CPU_] |2243| 
        ; branchcc occurs ; [] |2243| 
        CMPB      AH,#4                 ; [CPU_] |2243| 
        B         $C$L276,EQ            ; [CPU_] |2243| 
        ; branchcc occurs ; [] |2243| 
        CMPB      AH,#6                 ; [CPU_] |2243| 
        B         $C$L277,EQ            ; [CPU_] |2243| 
        ; branchcc occurs ; [] |2243| 
        ADDB      AH,#-7                ; [CPU_] |2243| 
        CMPB      AH,#1                 ; [CPU_] |2243| 
        B         $C$L276,LOS           ; [CPU_] |2243| 
        ; branchcc occurs ; [] |2243| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2276,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 2276 | ( (char *) pTarget)[i++] = ((char *)pSource)[j];                       
;----------------------------------------------------------------------
        MOV       PL,T                  ; [CPU_] |2276| 
        MOVL      ACC,XAR5              ; [CPU_] |2276| 
        SETC      SXM                   ; [CPU_] 
        MOV       T,#1                  ; [CPU_] |2276| 
        ADD       ACC,AR0               ; [CPU_] |2276| 
        MOVL      XAR7,ACC              ; [CPU_] |2276| 
        MOV       AL,T                  ; [CPU_] |2276| 
        ADD       AL,PL                 ; [CPU_] |2276| 
        MOV       T,AL                  ; [CPU_] |2276| 
        MOVL      ACC,XAR4              ; [CPU_] |2276| 
        ADD       ACC,PL                ; [CPU_] |2276| 
        MOVL      XAR6,ACC              ; [CPU_] |2276| 
        MOV       AL,*XAR7              ; [CPU_] |2276| 
        MOV       *+XAR6[0],AL          ; [CPU_] |2276| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2277,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 2277 | break;                                                                 
; 2280 | //# endif                                                              
;----------------------------------------------------------------------
        B         $C$L278,UNC           ; [CPU_] |2277| 
        ; branch occurs ; [] |2277| 
$C$L276:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2261,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2261| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR0               ; [CPU_] |2261| 
        MOVL      XAR6,ACC              ; [CPU_] |2261| 
        MOV       AL,*+XAR6[3]          ; [CPU_] |2261| 
        ANDB      AL,#0xff              ; [CPU_] |2261| 
        MOV       ACC,AL                ; [CPU_] |2261| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2262,column 5,is_stmt,isa 0
        LSL       ACC,8                 ; [CPU_] |2262| 
        MOVL      *-SP[2],ACC           ; [CPU_] |2262| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2263,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2263| 
        ADD       ACC,AR0               ; [CPU_] |2263| 
        MOVL      XAR6,ACC              ; [CPU_] |2263| 
        MOV       AL,*+XAR6[2]          ; [CPU_] |2263| 
        ANDB      AL,#0xff              ; [CPU_] |2263| 
        MOV       ACC,AL                ; [CPU_] |2263| 
        MOVL      P,ACC                 ; [CPU_] |2263| 
        MOV       AL,*-SP[2]            ; [CPU_] |2263| 
        OR        AL,PL                 ; [CPU_] |2263| 
        MOV       *-SP[2],AL            ; [CPU_] |2263| 
        MOV       AL,*-SP[1]            ; [CPU_] |2263| 
        OR        AL,PH                 ; [CPU_] |2263| 
        MOV       *-SP[1],AL            ; [CPU_] |2263| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2264,column 5,is_stmt,isa 0
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        LSL       ACC,8                 ; [CPU_] |2264| 
        MOVL      *-SP[2],ACC           ; [CPU_] |2264| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2265,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2265| 
        ADD       ACC,AR0               ; [CPU_] |2265| 
        MOVL      XAR6,ACC              ; [CPU_] |2265| 
        MOV       AL,*+XAR6[1]          ; [CPU_] |2265| 
        ANDB      AL,#0xff              ; [CPU_] |2265| 
        MOV       ACC,AL                ; [CPU_] |2265| 
        MOVL      P,ACC                 ; [CPU_] |2265| 
        MOV       AL,*-SP[2]            ; [CPU_] |2265| 
        OR        AL,PL                 ; [CPU_] |2265| 
        MOV       *-SP[2],AL            ; [CPU_] |2265| 
        MOV       AL,*-SP[1]            ; [CPU_] |2265| 
        OR        AL,PH                 ; [CPU_] |2265| 
        MOV       *-SP[1],AL            ; [CPU_] |2265| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2266,column 5,is_stmt,isa 0
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        LSL       ACC,8                 ; [CPU_] |2266| 
        MOVL      *-SP[2],ACC           ; [CPU_] |2266| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2267,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2267| 
        ADD       ACC,AR0               ; [CPU_] |2267| 
        MOVL      XAR6,ACC              ; [CPU_] |2267| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |2267| 
        ANDB      AL,#0xff              ; [CPU_] |2267| 
        MOV       ACC,AL                ; [CPU_] |2267| 
        MOVL      P,ACC                 ; [CPU_] |2267| 
        MOV       AL,*-SP[2]            ; [CPU_] |2267| 
        OR        AL,PL                 ; [CPU_] |2267| 
        MOV       *-SP[2],AL            ; [CPU_] |2267| 
        MOV       AL,*-SP[1]            ; [CPU_] |2267| 
        OR        AL,PH                 ; [CPU_] |2267| 
        MOV       *-SP[1],AL            ; [CPU_] |2267| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2268,column 5,is_stmt,isa 0
        ADDB      XAR0,#3               ; [CPU_] |2268| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2269,column 5,is_stmt,isa 0
        MOVZ      AR6,T                 ; [CPU_] |2269| 
        MOV       T,#1                  ; [CPU_] |2269| 
        MOV       AL,T                  ; [CPU_] |2269| 
        ADD       AL,AR6                ; [CPU_] |2269| 
        MOV       T,AL                  ; [CPU_] |2269| 
        MOV       ACC,AR6 << 1          ; [CPU_] |2269| 
        ADDL      ACC,XAR4              ; [CPU_] |2269| 
        MOVL      XAR6,ACC              ; [CPU_] |2269| 
        MOVL      ACC,*-SP[2]           ; [CPU_] |2269| 
        MOVL      *+XAR6[0],ACC         ; [CPU_] |2269| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2270,column 5,is_stmt,isa 0
        B         $C$L278,UNC           ; [CPU_] |2270| 
        ; branch occurs ; [] |2270| 
$C$L277:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2249,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2249| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR0               ; [CPU_] |2249| 
        MOVL      XAR6,ACC              ; [CPU_] |2249| 
        AND       AL,*+XAR6[1],#0x00ff  ; [CPU_] |2249| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2250,column 5,is_stmt,isa 0
        LSL       AL,8                  ; [CPU_] |2250| 
        MOVZ      AR7,AL                ; [CPU_] |2250| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2251,column 5,is_stmt,isa 0
        MOVL      ACC,XAR5              ; [CPU_] |2251| 
        ADD       ACC,AR0               ; [CPU_] |2251| 
        MOVL      XAR6,ACC              ; [CPU_] |2251| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |2251| 
        ANDB      AL,#0xff              ; [CPU_] |2251| 
        OR        AR7,AL                ; [CPU_] |2251| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2252,column 5,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |2252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2253,column 5,is_stmt,isa 0
        MOV       PL,T                  ; [CPU_] |2253| 
        MOV       T,#1                  ; [CPU_] |2253| 
        MOV       AL,T                  ; [CPU_] |2253| 
        ADD       AL,PL                 ; [CPU_] |2253| 
        MOV       T,AL                  ; [CPU_] |2253| 
        MOVL      ACC,XAR4              ; [CPU_] |2253| 
        ADD       ACC,PL                ; [CPU_] |2253| 
        MOVL      XAR6,ACC              ; [CPU_] |2253| 
        MOV       *+XAR6[0],AR7         ; [CPU_] |2253| 
$C$L278:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2235,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |2235| 
        MOV       AL,AR2                ; [CPU_] |2235| 
        CMP       AL,AR0                ; [CPU_] |2235| 
        B         $C$L275,GT            ; [CPU_] |2235| 
        ; branchcc occurs ; [] |2235| 
$C$L279:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2282,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$666	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$666, DW_AT_low_pc(0x00)
	.dwattr $C$DW$666, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$654, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$654, DW_AT_TI_end_line(0x8ea)
	.dwattr $C$DW$654, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$654

	.sect	".text"
	.clink
	.global	_getWriteResultNetworkDict

$C$DW$667	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$667, DW_AT_name("getWriteResultNetworkDict")
	.dwattr $C$DW$667, DW_AT_low_pc(_getWriteResultNetworkDict)
	.dwattr $C$DW$667, DW_AT_high_pc(0x00)
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_getWriteResultNetworkDict")
	.dwattr $C$DW$667, DW_AT_external
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$667, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$667, DW_AT_TI_begin_line(0x928)
	.dwattr $C$DW$667, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$667, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2345,column 1,is_stmt,address _getWriteResultNetworkDict,isa 0

	.dwfde $C$DW$CIE, _getWriteResultNetworkDict
$C$DW$668	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$668, DW_AT_name("d")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$668, DW_AT_location[DW_OP_reg12]

$C$DW$669	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$669, DW_AT_name("nodeId")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$669, DW_AT_location[DW_OP_reg0]

$C$DW$670	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$670, DW_AT_name("abortCode")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$670, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 2344 | UNS8 getWriteResultNetworkDict (CO_Data* d, UNS8 nodeId, UNS32 * abortC
;     | ode)                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getWriteResultNetworkDict    FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  1 Auto,  4 SOE     *
;***************************************************************

_getWriteResultNetworkDict:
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
;* AR1   assigned to _d
$C$DW$671	.dwtag  DW_TAG_variable
	.dwattr $C$DW$671, DW_AT_name("d")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$671, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _abortCode
$C$DW$672	.dwtag  DW_TAG_variable
	.dwattr $C$DW$672, DW_AT_name("abortCode")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$672, DW_AT_location[DW_OP_reg8]

$C$DW$673	.dwtag  DW_TAG_variable
	.dwattr $C$DW$673, DW_AT_name("line")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_line")
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$673, DW_AT_location[DW_OP_breg20 -4]

;* AL    assigned to _CliNbr
$C$DW$674	.dwtag  DW_TAG_variable
	.dwattr $C$DW$674, DW_AT_name("CliNbr")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_CliNbr")
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$674, DW_AT_location[DW_OP_reg0]

        MOVL      XAR2,XAR5             ; [CPU_] |2345| 
        MOVL      XAR1,XAR4             ; [CPU_] |2345| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2346,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 2346 | UNS8 line = 0;                                                         
; 2347 | UNS8 err;                                                              
; 2348 | UNS8 CliNbr;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |2346| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2349,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2349 | * abortCode = 0;                                                       
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |2349| 
        MOVL      *+XAR2[0],XAR6        ; [CPU_] |2349| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2352 | CliNbr = GetSDOClientFromNodeId(d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë,
;     | ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE                                    
; 2353 | if(CliNbr >= 0xFE)                                                     
;----------------------------------------------------------------------
$C$DW$675	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$675, DW_AT_low_pc(0x00)
	.dwattr $C$DW$675, DW_AT_name("_GetSDOClientFromNodeId")
	.dwattr $C$DW$675, DW_AT_TI_call

        LCR       #_GetSDOClientFromNodeId ; [CPU_] |2352| 
        ; call occurs [#_GetSDOClientFromNodeId] ; [] |2352| 
        CMPB      AL,#254               ; [CPU_] |2352| 
        B         $C$L280,LO            ; [CPU_] |2352| 
        ; branchcc occurs ; [] |2352| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2354,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2354 | return SDO_ABORTED_INTERNAL;                                           
;----------------------------------------------------------------------
        MOVB      AL,#133               ; [CPU_] |2354| 
        B         $C$L283,UNC           ; [CPU_] |2354| 
        ; branch occurs ; [] |2354| 
$C$L280:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2357,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2357 | err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);// È·ÈÏ ¸Ã ¿Í»§ ·Ç¸
;     | ´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø SDO ÐÐºÅ                                      
; 2358 | if (err) {                                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |2357| 
        MOVB      AH,#2                 ; [CPU_] |2357| 
        MOVL      XAR4,XAR1             ; [CPU_] |2357| 
        SUBB      XAR5,#4               ; [CPU_U] |2357| 
        MOVZ      AR5,AR5               ; [CPU_] |2357| 
$C$DW$676	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$676, DW_AT_low_pc(0x00)
	.dwattr $C$DW$676, DW_AT_name("_getSDOlineOnUse")
	.dwattr $C$DW$676, DW_AT_TI_call

        LCR       #_getSDOlineOnUse     ; [CPU_] |2357| 
        ; call occurs [#_getSDOlineOnUse] ; [] |2357| 
        CMPB      AL,#0                 ; [CPU_] |2357| 
        B         $C$L281,EQ            ; [CPU_] |2357| 
        ; branchcc occurs ; [] |2357| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2359,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2359 | MSG_ERR(0x1AF1, "SDO error : No line for node : ", nodeId);            
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |2359| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |2359| 
        MOV       *-SP[3],#6897         ; [CPU_] |2359| 
$C$DW$677	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$677, DW_AT_low_pc(0x00)
	.dwattr $C$DW$677, DW_AT_name("_ssprintf")
	.dwattr $C$DW$677, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |2359| 
        ; call occurs [#_ssprintf] ; [] |2359| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2360,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 2360 | return SDO_ABORTED_INTERNAL;                                           
;----------------------------------------------------------------------
        MOVB      AL,#133               ; [CPU_] |2360| 
        B         $C$L283,UNC           ; [CPU_] |2360| 
        ; branch occurs ; [] |2360| 
$C$L281:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2362,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2362 | * abortCode = d->transfers[line].abortCode;                            
;----------------------------------------------------------------------
        MOV       T,#546                ; [CPU_] |2362| 
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2362| 
        ADDL      ACC,XAR1              ; [CPU_] |2362| 
        MOVL      XAR4,ACC              ; [CPU_] |2362| 
        MOVB      XAR0,#26              ; [CPU_] |2362| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |2362| 
        MOVL      *+XAR2[0],ACC         ; [CPU_] |2362| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2363,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 2363 | if (d->transfers[line].state != SDO_FINISHED)                          
;----------------------------------------------------------------------
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2363| 
        ADDL      ACC,XAR1              ; [CPU_] |2363| 
        MOVL      XAR4,ACC              ; [CPU_] |2363| 
        MOVB      XAR0,#24              ; [CPU_] |2363| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |2363| 
        CMPB      AL,#1                 ; [CPU_] |2363| 
        B         $C$L282,EQ            ; [CPU_] |2363| 
        ; branchcc occurs ; [] |2363| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2364,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 2364 | return d->transfers[line].state;                                       
;----------------------------------------------------------------------
        MPYXU     ACC,T,*-SP[4]         ; [CPU_] |2364| 
        ADDL      ACC,XAR1              ; [CPU_] |2364| 
        MOVL      XAR4,ACC              ; [CPU_] |2364| 
        MOVB      XAR0,#24              ; [CPU_] |2364| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |2364| 
        B         $C$L283,UNC           ; [CPU_] |2364| 
        ; branch occurs ; [] |2364| 
$C$L282:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2365,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 2365 | resetSDOline(d, line);                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,XAR1             ; [CPU_] |2365| 
        MOV       AL,*-SP[4]            ; [CPU_] |2365| 
$C$DW$678	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$678, DW_AT_low_pc(0x00)
	.dwattr $C$DW$678, DW_AT_name("_resetSDOline")
	.dwattr $C$DW$678, DW_AT_TI_call

        LCR       #_resetSDOline        ; [CPU_] |2365| 
        ; call occurs [#_resetSDOline] ; [] |2365| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2366 | return SDO_FINISHED;                                                   
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |2366| 
$C$L283:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/sdo.c",line 2367,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$679	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$679, DW_AT_low_pc(0x00)
	.dwattr $C$DW$679, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$667, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/sdo.c")
	.dwattr $C$DW$667, DW_AT_TI_end_line(0x93f)
	.dwattr $C$DW$667, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$667

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" ERR_0x%hX",10,0
	.align	2
$C$FSL2:	.string	10," SDO_err:RAM_OVERFLOW,count=%ul>512",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ssprintf
	.global	_DelAlarm
	.global	_canSend
	.global	_SetAlarm
	.global	__getODentry
	.global	_memset
	.global	__setODentry

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$680	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$680, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$680, DW_AT_const_value(0x00)

$C$DW$681	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$681, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$681, DW_AT_const_value(0x01)

$C$DW$682	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$682, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$682, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$683, DW_AT_name("cob_id")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$684, DW_AT_name("rtr")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$685, DW_AT_name("len")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$686, DW_AT_name("data")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$687, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$688, DW_AT_name("csSDO")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$689, DW_AT_name("csEmergency")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$690, DW_AT_name("csSYNC")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$691, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$692, DW_AT_name("csPDO")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$693, DW_AT_name("csLSS")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$694, DW_AT_name("errCode")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$695, DW_AT_name("errRegMask")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$696, DW_AT_name("active")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$697	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$697, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$698	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$33)

$C$DW$699	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)

$C$DW$T$111	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$111, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$111, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$700	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$33)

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
$C$DW$701	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$33)

$C$DW$702	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$6)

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
$C$DW$703	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$33)

$C$DW$704	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$6)

$C$DW$705	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$49)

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
$C$DW$706	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$33)

$C$DW$707	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$11)

$C$DW$708	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$6)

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
$C$DW$709	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$33)

$C$DW$710	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$6)

$C$DW$711	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$11)

$C$DW$712	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

$C$DW$713	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$2)

$C$DW$T$104	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$713)

$C$DW$T$105	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$T$105, DW_AT_address_class(0x20)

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
$C$DW$714	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$714, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$715	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$715)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$716	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$716, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$717	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$717, DW_AT_upper_bound(0x1ff)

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

$C$DW$718	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$718)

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
$C$DW$719	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$6)

$C$DW$720	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$3)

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
$C$DW$721	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$33)

$C$DW$722	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$28)

$C$DW$723	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$6)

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

$C$DW$T$106	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$106, DW_AT_name("size_t")
	.dwattr $C$DW$T$106, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$106, DW_AT_language(DW_LANG_C)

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

$C$DW$724	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$5)

$C$DW$T$112	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$724)

$C$DW$T$113	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$T$113, DW_AT_address_class(0x20)


$C$DW$T$83	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$83, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$725	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$725, DW_AT_name("Error_free")
	.dwattr $C$DW$725, DW_AT_const_value(0x00)

$C$DW$726	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$726, DW_AT_name("Error_occurred")
	.dwattr $C$DW$726, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$727	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$727, DW_AT_name("Initialisation")
	.dwattr $C$DW$727, DW_AT_const_value(0x00)

$C$DW$728	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$728, DW_AT_name("Disconnected")
	.dwattr $C$DW$728, DW_AT_const_value(0x01)

$C$DW$729	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$729, DW_AT_name("Connecting")
	.dwattr $C$DW$729, DW_AT_const_value(0x02)

$C$DW$730	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$730, DW_AT_name("Preparing")
	.dwattr $C$DW$730, DW_AT_const_value(0x02)

$C$DW$731	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$731, DW_AT_name("Stopped")
	.dwattr $C$DW$731, DW_AT_const_value(0x04)

$C$DW$732	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$732, DW_AT_name("Operational")
	.dwattr $C$DW$732, DW_AT_const_value(0x05)

$C$DW$733	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$733, DW_AT_name("Pre_operational")
	.dwattr $C$DW$733, DW_AT_const_value(0x7f)

$C$DW$734	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$734, DW_AT_name("Unknown_state")
	.dwattr $C$DW$734, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$735	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$735, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$736, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$737, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$738, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$739, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$740, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$741, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$742	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$742)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$743, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$744, DW_AT_name("objdict")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$745, DW_AT_name("PDO_status")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$746, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$747, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$748, DW_AT_name("sendTimer")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$749, DW_AT_name("firstIndex")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$750, DW_AT_name("lastIndex")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$751, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$752, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$753, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$754, DW_AT_name("transfers")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$755, DW_AT_name("nodeState")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$756, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$757, DW_AT_name("initialisation")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$758, DW_AT_name("preOperational")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$759, DW_AT_name("operational")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$760, DW_AT_name("stopped")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$761, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$762, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$763, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$764, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$765, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$766, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$767, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$768, DW_AT_name("heartbeatError")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$769, DW_AT_name("NMTable")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$770, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$771, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$772, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$773, DW_AT_name("nodeguardError")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$774, DW_AT_name("GuardTime")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$775, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$776, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$777, DW_AT_name("syncTimer")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$778, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$779, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$780, DW_AT_name("post_sync")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$781, DW_AT_name("post_TPDO")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$782, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$783, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$784, DW_AT_name("toggle")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$785, DW_AT_name("canHandle")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$786, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$787, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$788, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$789, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$790, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$791, DW_AT_name("dcf_status")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$792, DW_AT_name("dcf_size")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$793, DW_AT_name("dcf_data")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$794, DW_AT_name("error_state")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$795, DW_AT_name("error_history_size")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$796, DW_AT_name("error_number")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$797, DW_AT_name("error_first_element")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$798, DW_AT_name("error_register")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$799, DW_AT_name("error_cobid")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$800, DW_AT_name("error_data")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$801, DW_AT_name("post_emcy")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$802, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$803, DW_AT_name("event_timer")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$804, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$805, DW_AT_name("last_message")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$806, DW_AT_name("CliServNbr")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$807, DW_AT_name("whoami")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$808, DW_AT_name("state")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$809, DW_AT_name("toggle")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$810, DW_AT_name("abortCode")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$811, DW_AT_name("index")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$812, DW_AT_name("subIndex")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$813, DW_AT_name("count")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$814, DW_AT_name("offset")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$815, DW_AT_name("data")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$816, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$817, DW_AT_name("blksize")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$818, DW_AT_name("ackseq")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$819, DW_AT_name("objsize")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$820, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$821, DW_AT_name("seqno")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$822, DW_AT_name("endfield")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$823, DW_AT_name("rxstep")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$824, DW_AT_name("tmpData")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$825, DW_AT_name("dataType")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$826, DW_AT_name("timer")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$827, DW_AT_name("Callback")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$828	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$828, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$829, DW_AT_name("pSubindex")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$830, DW_AT_name("bSubCount")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$831, DW_AT_name("index")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$832	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$832)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$833	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$11)

$C$DW$834	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$57)

$C$DW$835	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$76)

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
$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$836, DW_AT_name("bAccessType")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$837, DW_AT_name("bDataType")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$838, DW_AT_name("size")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$839, DW_AT_name("pObject")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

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

$C$DW$840	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$840, DW_AT_name("AL")
	.dwattr $C$DW$840, DW_AT_location[DW_OP_reg0]

$C$DW$841	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$841, DW_AT_name("AH")
	.dwattr $C$DW$841, DW_AT_location[DW_OP_reg1]

$C$DW$842	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$842, DW_AT_name("PL")
	.dwattr $C$DW$842, DW_AT_location[DW_OP_reg2]

$C$DW$843	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$843, DW_AT_name("PH")
	.dwattr $C$DW$843, DW_AT_location[DW_OP_reg3]

$C$DW$844	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$844, DW_AT_name("SP")
	.dwattr $C$DW$844, DW_AT_location[DW_OP_reg20]

$C$DW$845	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$845, DW_AT_name("XT")
	.dwattr $C$DW$845, DW_AT_location[DW_OP_reg21]

$C$DW$846	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$846, DW_AT_name("T")
	.dwattr $C$DW$846, DW_AT_location[DW_OP_reg22]

$C$DW$847	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$847, DW_AT_name("ST0")
	.dwattr $C$DW$847, DW_AT_location[DW_OP_reg23]

$C$DW$848	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$848, DW_AT_name("ST1")
	.dwattr $C$DW$848, DW_AT_location[DW_OP_reg24]

$C$DW$849	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$849, DW_AT_name("PC")
	.dwattr $C$DW$849, DW_AT_location[DW_OP_reg25]

$C$DW$850	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$850, DW_AT_name("RPC")
	.dwattr $C$DW$850, DW_AT_location[DW_OP_reg26]

$C$DW$851	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$851, DW_AT_name("FP")
	.dwattr $C$DW$851, DW_AT_location[DW_OP_reg28]

$C$DW$852	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$852, DW_AT_name("DP")
	.dwattr $C$DW$852, DW_AT_location[DW_OP_reg29]

$C$DW$853	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$853, DW_AT_name("SXM")
	.dwattr $C$DW$853, DW_AT_location[DW_OP_reg30]

$C$DW$854	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$854, DW_AT_name("PM")
	.dwattr $C$DW$854, DW_AT_location[DW_OP_reg31]

$C$DW$855	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$855, DW_AT_name("OVM")
	.dwattr $C$DW$855, DW_AT_location[DW_OP_regx 0x20]

$C$DW$856	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$856, DW_AT_name("PAGE0")
	.dwattr $C$DW$856, DW_AT_location[DW_OP_regx 0x21]

$C$DW$857	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$857, DW_AT_name("AMODE")
	.dwattr $C$DW$857, DW_AT_location[DW_OP_regx 0x22]

$C$DW$858	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$858, DW_AT_name("INTM")
	.dwattr $C$DW$858, DW_AT_location[DW_OP_regx 0x23]

$C$DW$859	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$859, DW_AT_name("IFR")
	.dwattr $C$DW$859, DW_AT_location[DW_OP_regx 0x24]

$C$DW$860	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$860, DW_AT_name("IER")
	.dwattr $C$DW$860, DW_AT_location[DW_OP_regx 0x25]

$C$DW$861	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$861, DW_AT_name("V")
	.dwattr $C$DW$861, DW_AT_location[DW_OP_regx 0x26]

$C$DW$862	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$862, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$862, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$863	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$863, DW_AT_name("VOL")
	.dwattr $C$DW$863, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$864	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$864, DW_AT_name("AR0")
	.dwattr $C$DW$864, DW_AT_location[DW_OP_reg4]

$C$DW$865	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$865, DW_AT_name("XAR0")
	.dwattr $C$DW$865, DW_AT_location[DW_OP_reg5]

$C$DW$866	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$866, DW_AT_name("AR1")
	.dwattr $C$DW$866, DW_AT_location[DW_OP_reg6]

$C$DW$867	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$867, DW_AT_name("XAR1")
	.dwattr $C$DW$867, DW_AT_location[DW_OP_reg7]

$C$DW$868	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$868, DW_AT_name("AR2")
	.dwattr $C$DW$868, DW_AT_location[DW_OP_reg8]

$C$DW$869	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$869, DW_AT_name("XAR2")
	.dwattr $C$DW$869, DW_AT_location[DW_OP_reg9]

$C$DW$870	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$870, DW_AT_name("AR3")
	.dwattr $C$DW$870, DW_AT_location[DW_OP_reg10]

$C$DW$871	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$871, DW_AT_name("XAR3")
	.dwattr $C$DW$871, DW_AT_location[DW_OP_reg11]

$C$DW$872	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$872, DW_AT_name("AR4")
	.dwattr $C$DW$872, DW_AT_location[DW_OP_reg12]

$C$DW$873	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$873, DW_AT_name("XAR4")
	.dwattr $C$DW$873, DW_AT_location[DW_OP_reg13]

$C$DW$874	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$874, DW_AT_name("AR5")
	.dwattr $C$DW$874, DW_AT_location[DW_OP_reg14]

$C$DW$875	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$875, DW_AT_name("XAR5")
	.dwattr $C$DW$875, DW_AT_location[DW_OP_reg15]

$C$DW$876	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$876, DW_AT_name("AR6")
	.dwattr $C$DW$876, DW_AT_location[DW_OP_reg16]

$C$DW$877	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$877, DW_AT_name("XAR6")
	.dwattr $C$DW$877, DW_AT_location[DW_OP_reg17]

$C$DW$878	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$878, DW_AT_name("AR7")
	.dwattr $C$DW$878, DW_AT_location[DW_OP_reg18]

$C$DW$879	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$879, DW_AT_name("XAR7")
	.dwattr $C$DW$879, DW_AT_location[DW_OP_reg19]

$C$DW$880	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$880, DW_AT_name("R0HL")
	.dwattr $C$DW$880, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$881	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$881, DW_AT_name("R0H")
	.dwattr $C$DW$881, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$882	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$882, DW_AT_name("R1HL")
	.dwattr $C$DW$882, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$883	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$883, DW_AT_name("R1H")
	.dwattr $C$DW$883, DW_AT_location[DW_OP_regx 0x30]

$C$DW$884	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$884, DW_AT_name("R2HL")
	.dwattr $C$DW$884, DW_AT_location[DW_OP_regx 0x33]

$C$DW$885	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$885, DW_AT_name("R2H")
	.dwattr $C$DW$885, DW_AT_location[DW_OP_regx 0x34]

$C$DW$886	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$886, DW_AT_name("R3HL")
	.dwattr $C$DW$886, DW_AT_location[DW_OP_regx 0x37]

$C$DW$887	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$887, DW_AT_name("R3H")
	.dwattr $C$DW$887, DW_AT_location[DW_OP_regx 0x38]

$C$DW$888	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$888, DW_AT_name("R4HL")
	.dwattr $C$DW$888, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$889	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$889, DW_AT_name("R4H")
	.dwattr $C$DW$889, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$890	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$890, DW_AT_name("R5HL")
	.dwattr $C$DW$890, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$891	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$891, DW_AT_name("R5H")
	.dwattr $C$DW$891, DW_AT_location[DW_OP_regx 0x40]

$C$DW$892	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$892, DW_AT_name("R6HL")
	.dwattr $C$DW$892, DW_AT_location[DW_OP_regx 0x43]

$C$DW$893	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$893, DW_AT_name("R6H")
	.dwattr $C$DW$893, DW_AT_location[DW_OP_regx 0x44]

$C$DW$894	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$894, DW_AT_name("R7HL")
	.dwattr $C$DW$894, DW_AT_location[DW_OP_regx 0x47]

$C$DW$895	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$895, DW_AT_name("R7H")
	.dwattr $C$DW$895, DW_AT_location[DW_OP_regx 0x48]

$C$DW$896	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$896, DW_AT_name("RBL")
	.dwattr $C$DW$896, DW_AT_location[DW_OP_regx 0x49]

$C$DW$897	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$897, DW_AT_name("RB")
	.dwattr $C$DW$897, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$898	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$898, DW_AT_name("STFL")
	.dwattr $C$DW$898, DW_AT_location[DW_OP_regx 0x27]

$C$DW$899	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$899, DW_AT_name("STF")
	.dwattr $C$DW$899, DW_AT_location[DW_OP_regx 0x28]

$C$DW$900	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$900, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$900, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

