;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:04 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

;**************************************************************
;* FUNCTION SYNONYMS                                          *
;**************************************************************
	.global	_lifeGuardInit
_lifeGuardInit	.set _heartbeatInit

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("canSend")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_canSend")
	.dwattr $C$DW$1, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$71)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$102)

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
	.dwattr $C$DW$7, DW_AT_name("SetAlarm")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$33)

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$13)

$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$104)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$13)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$7


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("RegisterSetODentryCallBack")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_RegisterSetODentryCallBack")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$33)

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$11)

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$6)

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$74)

	.dwendtag $C$DW$13

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/lifegrd.if F:/iECHO_LASER_cut/realease/lifegrd.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\139082 
	.sect	".text"
	.clink
	.global	_getNodeState

$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("getNodeState")
	.dwattr $C$DW$18, DW_AT_low_pc(_getNodeState)
	.dwattr $C$DW$18, DW_AT_high_pc(0x00)
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_getNodeState")
	.dwattr $C$DW$18, DW_AT_external
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$18, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$18, DW_AT_TI_begin_line(0x33)
	.dwattr $C$DW$18, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$18, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 52,column 1,is_stmt,address _getNodeState,isa 0

	.dwfde $C$DW$CIE, _getNodeState
$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_name("d")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg12]

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_name("nodeId")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  51 | e_nodeState getNodeState (CO_Data* d, UNS8 nodeId)                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getNodeState                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getNodeState:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _nodeId
$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("nodeId")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg16]

;* AL    assigned to _networkNodeState
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("networkNodeState")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_networkNodeState")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg0]

        MOVZ      AR6,AL                ; [CPU_] |52| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 53,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
;  53 | e_nodeState networkNodeState = Unknown_state;                          
;  54 | #if NMT_MAX_NODE_ID>0                                                  
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |53| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 55,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  55 | if(nodeId < NMT_MAX_NODE_ID)                                           
;----------------------------------------------------------------------
        MOV       AH,AR6                ; [CPU_] 
        CMPB      AH,#128               ; [CPU_] |55| 
        B         $C$L1,HIS             ; [CPU_] |55| 
        ; branchcc occurs ; [] |55| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 56,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  56 | networkNodeState = d->NMTable[nodeId];                                 
;  57 | #endif                                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |56| 
        ADDU      ACC,AR6               ; [CPU_] |56| 
        ADD       ACC,#2757 << 1        ; [CPU_] |56| 
        MOVL      XAR4,ACC              ; [CPU_] |56| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |56| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 58,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  58 | return networkNodeState;                                               
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 59,column 1,is_stmt,isa 0
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$18, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$18, DW_AT_TI_end_line(0x3b)
	.dwattr $C$DW$18, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$18

	.sect	".text"
	.clink
	.global	_ConsumerHeartbeatAlarm

$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("ConsumerHeartbeatAlarm")
	.dwattr $C$DW$24, DW_AT_low_pc(_ConsumerHeartbeatAlarm)
	.dwattr $C$DW$24, DW_AT_high_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_ConsumerHeartbeatAlarm")
	.dwattr $C$DW$24, DW_AT_external
	.dwattr $C$DW$24, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$24, DW_AT_TI_begin_line(0x44)
	.dwattr $C$DW$24, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$24, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 69,column 1,is_stmt,address _ConsumerHeartbeatAlarm,isa 0

	.dwfde $C$DW$CIE, _ConsumerHeartbeatAlarm
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_name("d")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg12]

$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_name("id")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  68 | void ConsumerHeartbeatAlarm(CO_Data* d, UNS32 id) // ÐÄÌø ³¬Ê± Ôò Çå³¬Ê
;     | ± ¾ä±ú, ¶Ï¿ªÁ¬½Ó,µ÷³ö´í»Øµ÷º¯Êý                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ConsumerHeartbeatAlarm       FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ConsumerHeartbeatAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _d
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("d")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$27, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _id
$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("id")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$28, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _nodeId
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("nodeId")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg16]

        MOVL      P,XAR4                ; [CPU_] |69| 
        MOVL      XAR7,ACC              ; [CPU_] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 70,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  70 | UNS8 nodeId = (UNS8)(((d->ConsumerHeartbeatEntries[id]) & (UNS32)0x00FF
;     | 0000) >> (UNS8)16);                                                    
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |70| 
        ADD       ACC,#43 << 7          ; [CPU_] |70| 
        MOVL      XAR4,ACC              ; [CPU_] |70| 
        MOVL      ACC,XAR7              ; [CPU_] |70| 
        LSL       ACC,1                 ; [CPU_] |70| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |70| 
        MOVL      XAR5,ACC              ; [CPU_] |70| 
        MOVL      ACC,*+XAR5[0]         ; [CPU_] |70| 
        ANDB      AH,#0xff              ; [CPU_] |70| 
        MOVZ      AR6,AH                ; [CPU_] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 74,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | d->ConsumerHeartBeatTimers[id]=TIMER_NONE; // Çå³ý Ïû·ÑÕß ÐÄÌø »Øµ÷º¯Êý
;     |  ¾ä±ú                                                                  
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |74| 
        ADD       ACC,#2753 << 1        ; [CPU_] |74| 
        MOVL      XAR4,ACC              ; [CPU_] |74| 
        MOVL      ACC,XAR7              ; [CPU_] |74| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |74| 
        MOVL      XAR5,ACC              ; [CPU_] |74| 
        MOV       *+XAR5[0],#-1         ; [CPU_] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 77,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  77 | d->NMTable[nodeId] = Disconnected;  // ¶Ï¿ªÁ¬½Ó                        
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |77| 
        ADDU      ACC,AR6               ; [CPU_] |77| 
        ADD       ACC,#2757 << 1        ; [CPU_] |77| 
        MOVL      XAR4,ACC              ; [CPU_] |77| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 79,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  79 | (*d->heartbeatError)(d, nodeId); // ÏÔÊ¾ HeartbeatErr, ÒÔÇ°Îª ¿Õ º¯Êý,
;     |   µ÷ Ïû·ÑÕß ÐÄÌø ³ö´í »Øµ÷º¯Êý,                                        
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |79| 
        ADD       ACC,#689 << 3         ; [CPU_] |79| 
        MOVL      XAR4,ACC              ; [CPU_] |79| 
        MOV       AL,AR6                ; [CPU_] |79| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |79| 
        MOVL      XAR4,P                ; [CPU_] |79| 
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_TI_call
	.dwattr $C$DW$30, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |79| 
        ; call occurs [XAR7] ; [] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 80,column 1,is_stmt,isa 0
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$24, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$24, DW_AT_TI_end_line(0x50)
	.dwattr $C$DW$24, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$24

	.sect	".text"
	.clink
	.global	_proceedNODE_GUARD

$C$DW$32	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$32, DW_AT_name("proceedNODE_GUARD")
	.dwattr $C$DW$32, DW_AT_low_pc(_proceedNODE_GUARD)
	.dwattr $C$DW$32, DW_AT_high_pc(0x00)
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_proceedNODE_GUARD")
	.dwattr $C$DW$32, DW_AT_external
	.dwattr $C$DW$32, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$32, DW_AT_TI_begin_line(0x53)
	.dwattr $C$DW$32, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$32, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 84,column 1,is_stmt,address _proceedNODE_GUARD,isa 0

	.dwfde $C$DW$CIE, _proceedNODE_GUARD
$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_name("d")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$33, DW_AT_location[DW_OP_reg12]

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_name("m")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$34, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
;  83 | void proceedNODE_GUARD(CO_Data* d, Message* m ) //  ÐÄÌø »ò ÊØ»¤(Ô¶³Ì)½
;     | ÓÊÕ,  É¾³ý ³¬Ê±, Ö´ÐÐ ³¬Ê± »Øµ÷º¯Êý,  ²»Ö§³Ö Ô¶ ³Ì,  ½ÓÊÕ 0x700+NOD_ID 
;     | (½Úµã±£»¤ (Ô¶³Ì), ÐÄÌø) ºóµÄÏìÓ¦                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _proceedNODE_GUARD            FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  8 SOE     *
;***************************************************************

_proceedNODE_GUARD:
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
;* AR5   assigned to _m
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("m")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg14]

;* AR3   assigned to _nodeId
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("nodeId")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _newNodeState
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("newNodeState")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_newNodeState")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg6]

;* AR1   assigned to _index
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("index")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg6]

;* AH    assigned to _ConsumerHeartBeat_nodeId
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("ConsumerHeartBeat_nodeId")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_ConsumerHeartBeat_nodeId")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg1]

;* AR2   assigned to _time
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("time")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_time")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg8]

        MOV32     R4H,XAR4              ; [CPU_] |84| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 85,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  85 | UNS8 nodeId = (UNS8) GET_NODE_ID((*m));                                
;----------------------------------------------------------------------
        AND       AL,*+XAR5[0],#0x007f  ; [CPU_] |85| 
        MOVZ      AR3,AL                ; [CPU_] |85| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 87,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  87 | if((m->rtr == 1) ) // ÊÕµ½  Ô¶³Ì Ö¡  ÊÇ½Úµã ÊØ»¤. ÐèÒª ·¢ËÍ Ó¦´ð node g
;     | uarding request                                                        
;  90 |               return; // Ô¶³Ì Ö¡ ²»´¦Àí                                
;  91 | //    /* Receiving a NMT NodeGuarding (request of the state by the mast
;     | er)                                                                    
;  92 | //    Only answer to the NMT NodeGuarding request,  the master is not c
;     | hecked (not implemented) */                                            
;  93 | //    if (nodeId == *d->bDeviceNodeId ) // node_id ÊÇ±¾»ú ID, Ôò·¢ËÍ   
;  94 | //      {                                                              
;  95 | //        Message msg;                                                 
;  96 | //        UNS16 tmp = *d->bDeviceNodeId + 0x700;                       
;  97 | //        msg.cob_id = UNS16_LE(tmp);                                  
;  98 | //        msg.len = (UNS8)0x01;                                        
;  99 | //        msg.rtr = 0;                                                 
; 100 | //        msg.data[0] = d->nodeState;                                  
; 101 | //        if (d->toggle)                                               
; 102 | //          {                                                          
; 103 | //            msg.data[0] |= 0x80 ;                                    
; 104 | //            d->toggle = 0 ;                                          
; 105 | //          }                                                          
; 106 | //        else                                                         
; 107 | //          d->toggle = 1 ;                                            
; 108 | //        /* send the nodeguard response. */                           
; 109 | //        MSG_WAR(0x3130, "Sending NMT Nodeguard to master, state: ", d
;     | ->nodeState);                                                          
; 110 | //        canSend(d->canHandle,&msg ); // proceedNODE_GUARD Ô¶³Ì Ó¦´ð Î
;     | Þ³¬ Ê± ÉèÖÃ                                                            
; 111 | //      }                                                              
; 113 |   else /* Not a request CAN, ±¾µØ Ö¡, ÆäËü½ÚµãµÄ Ó¦´ð, Ö»×ö ½ÓÊÕ³¬Ê± ¼ì
;     | ²â   */                                                                
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[1]          ; [CPU_] |87| 
        CMPB      AL,#1                 ; [CPU_] |87| 
        B         $C$L7,EQ              ; [CPU_] |87| 
        ; branchcc occurs ; [] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 115,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | e_nodeState newNodeState = (e_nodeState) ((*m).data[0] & 0x7F); // È¡ÐÅ
;     | Ï¢ µÄ½Úµã×´Ì¬                                                          
; 116 | MSG_WAR(0x3110, "Received NMT nodeId : ", nodeId);                     
; 119 |     // »Ö¸´ ½Úµã ÊÙÃü                                                  
;----------------------------------------------------------------------
        AND       AL,*+XAR5[3],#0x007f  ; [CPU_] |115| 
        MOVZ      AR1,AL                ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 120,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | d->nodeGuardStatus[nodeId] = *d->LifeTimeFactor; // »Ö¸´ ½Úµã ÊÙÃü .   
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |120| 
        ADDU      ACC,AR3               ; [CPU_] |120| 
        ADD       ACC,#2889 << 1        ; [CPU_] |120| 
        MOVL      XAR4,ACC              ; [CPU_] |120| 
        MOV32     ACC,R4H               ; [CPU_] |120| 
        ADD       ACC,#361 << 4         ; [CPU_] |120| 
        MOVL      XAR5,ACC              ; [CPU_] |120| 
        MOVL      XAR7,*+XAR5[0]        ; [CPU_] |120| 
        MOV       AL,*XAR7              ; [CPU_] |120| 
        MOV       *+XAR4[0],AL          ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 123,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | if (d->NMTable[nodeId] != newNodeState) // ±£´æ ÐÂ ×´Ì¬ µ½ NMTable     
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |123| 
        ADDU      ACC,AR3               ; [CPU_] |123| 
        ADD       ACC,#2757 << 1        ; [CPU_] |123| 
        MOVL      XAR4,ACC              ; [CPU_] |123| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |123| 
        MOVU      ACC,AR1               ; [CPU_] |123| 
        CMPL      ACC,XAR6              ; [CPU_] |123| 
        B         $C$L2,EQ              ; [CPU_] |123| 
        ; branchcc occurs ; [] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 125,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | (*d->post_SlaveStateChange)(d, nodeId, newNodeState); // ×´Ì¬ÇÐ»»ÏÔÊ¾,
;     | ÒÔÇ°Îª ¿Õº¯Êý                                                          
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |125| 
        ADD       ACC,#2959 << 1        ; [CPU_] |125| 
        MOVL      XAR4,ACC              ; [CPU_] |125| 
        MOV       AL,AR3                ; [CPU_] |125| 
        MOV       AH,AR1                ; [CPU_] |125| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |125| 
        MOV32     XAR4,R4H              ; [CPU_] |125| 
$C$DW$41	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$41, DW_AT_low_pc(0x00)
	.dwattr $C$DW$41, DW_AT_TI_call
	.dwattr $C$DW$41, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |125| 
        ; call occurs [XAR7] ; [] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 126,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | d->NMTable[nodeId] = newNodeState; // ±£´æ µ½½Úµã ×´Ì¬ ÁÐ±í ÖÐ         
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |126| 
        ADDU      ACC,AR3               ; [CPU_] |126| 
        ADD       ACC,#2757 << 1        ; [CPU_] |126| 
        MOVL      XAR4,ACC              ; [CPU_] |126| 
        MOV       *+XAR4[0],AR1         ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 127,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | if(d->NMTable[nodeId] == Pre_operational &&  d->NMTNodeIniStep[nodeId]
;     | == 0x30) // ÒÑÅäÖÃÍê³É , µ«Î´³É¹¦                                      
; 128 | { // ÖØÅäÖÃ                                                            
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |127| 
        ADDU      ACC,AR3               ; [CPU_] |127| 
        ADD       ACC,#2757 << 1        ; [CPU_] |127| 
        MOVL      XAR4,ACC              ; [CPU_] |127| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |127| 
        CMPB      AL,#127               ; [CPU_] |127| 
        B         $C$L2,NEQ             ; [CPU_] |127| 
        ; branchcc occurs ; [] |127| 
        MOV32     ACC,R4H               ; [CPU_] |127| 
        ADDU      ACC,AR3               ; [CPU_] |127| 
        ADD       ACC,#2821 << 1        ; [CPU_] |127| 
        MOVL      XAR4,ACC              ; [CPU_] |127| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |127| 
        CMPB      AL,#48                ; [CPU_] |127| 
        B         $C$L2,NEQ             ; [CPU_] |127| 
        ; branchcc occurs ; [] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 129,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | d->NMTNodeIniStep[nodeId] = 26;       // ³õÊ¼²½Öè ´Ó 0 ²½¿ªÊ¼.         
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |129| 
        ADDU      ACC,AR3               ; [CPU_] |129| 
        ADD       ACC,#2821 << 1        ; [CPU_] |129| 
        MOVL      XAR4,ACC              ; [CPU_] |129| 
        MOVB      *+XAR4[0],#26,UNC     ; [CPU_] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 130,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | (*d->post_SlaveBootup)(d, nodeId); // SlaveBootup,Æô¶¯ÅäÖÃ ,¼ì²â ÊÇ·ñÓÐ
;     | ÐÂ½Úµã, »ò nodeId ³åÍ», ¿Õº¯Êý                                         
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |130| 
        ADD       ACC,#1479 << 2        ; [CPU_] |130| 
        MOVL      XAR4,ACC              ; [CPU_] |130| 
        MOV       AL,AR3                ; [CPU_] |130| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |130| 
        MOV32     XAR4,R4H              ; [CPU_] |130| 
$C$DW$42	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$42, DW_AT_low_pc(0x00)
	.dwattr $C$DW$42, DW_AT_TI_call
	.dwattr $C$DW$42, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |130| 
        ; call occurs [XAR7] ; [] |130| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 135,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | if ( d->NMTable[nodeId] == Initialisation) // Æô¶¯Ê±Ö»ÓÐÒ»´Î, BootUp  ½
;     | Úµã ÔÚ³õÊ¼ Ì¬ Ôòµ÷ÓÃ post_SlaveBootup »Øµ÷ º¯Êý                        
; 138 |     //ssprintf("\n 0x3100,Bootup%hX ",nodeId);                         
; 139 |     //MSG_WAR(0x3100, "The NMT is a bootup from node : ", nodeId);     
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |135| 
        ADDU      ACC,AR3               ; [CPU_] |135| 
        ADD       ACC,#2757 << 1        ; [CPU_] |135| 
        MOVL      XAR4,ACC              ; [CPU_] |135| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |135| 
        B         $C$L3,NEQ             ; [CPU_] |135| 
        ; branchcc occurs ; [] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 141,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | d->NMTNodeIniStep[nodeId] = 0;        // ³õÊ¼²½Öè ´Ó 0 ²½¿ªÊ¼.         
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |141| 
        ADDU      ACC,AR3               ; [CPU_] |141| 
        ADD       ACC,#2821 << 1        ; [CPU_] |141| 
        MOVL      XAR4,ACC              ; [CPU_] |141| 
        MOV       *+XAR4[0],#0          ; [CPU_] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 142,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | (*d->post_SlaveBootup)(d, nodeId); // SlaveBootup,Æô¶¯ÅäÖÃ ,¼ì²â ÊÇ·ñÓÐ
;     | ÐÂ½Úµã, »ò nodeId ³åÍ», ¿Õº¯Êý                                         
; 144 | // ²éÕÒ ¸Ã·¢ËÍÕß ÐÄÌø ³¬Ê±Ê±¼ä ¿ÉÒÔÉèÎª 3s, ²¢¶Ô ÖØÉè ³¬Ê± ¾¯±¨        
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |142| 
        ADD       ACC,#1479 << 2        ; [CPU_] |142| 
        MOVL      XAR4,ACC              ; [CPU_] |142| 
        MOV       AL,AR3                ; [CPU_] |142| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |142| 
        MOV32     XAR4,R4H              ; [CPU_] |142| 
$C$DW$43	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$43, DW_AT_low_pc(0x00)
	.dwattr $C$DW$43, DW_AT_TI_call
	.dwattr $C$DW$43, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |142| 
        ; call occurs [XAR7] ; [] |142| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 145,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | if( d->NMTable[nodeId] != Unknown_state )  // ½Úµã·Ç Î´ÖªÌ¬ , Ïû·Ñ ÐÄÌø
;     |                                                                        
; 147 |   UNS8 index, ConsumerHeartBeat_nodeId ;                               
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |145| 
        ADDU      ACC,AR3               ; [CPU_] |145| 
        ADD       ACC,#2757 << 1        ; [CPU_] |145| 
        MOVL      XAR4,ACC              ; [CPU_] |145| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |145| 
        CMPB      AL,#15                ; [CPU_] |145| 
        B         $C$L7,EQ              ; [CPU_] |145| 
        ; branchcc occurs ; [] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 148,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ ) 
; 149 |   { // nodeId Îª½ÓÊÕµÄ Id                                              
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |148| 
        B         $C$L6,UNC             ; [CPU_] |148| 
        ; branch occurs ; [] |148| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 150,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | ConsumerHeartBeat_nodeId = (UNS8)( ((d->ConsumerHeartbeatEntries[index]
;     | ) & (UNS32)0x00FF0000) >> (UNS8)16 ); // È¡Ïû·Ñ ½Úµã                   
;----------------------------------------------------------------------
        MOV32     XAR4,R4H              ; [CPU_] |150| 
        MOVL      ACC,XAR4              ; [CPU_] |150| 
        ADD       ACC,#43 << 7          ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR1 << 1          ; [CPU_] |150| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |150| 
        ANDB      AH,#0xff              ; [CPU_] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 151,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | if ( nodeId == ConsumerHeartBeat_nodeId ) // Óë ½Úµã Í¬ , Çå³¬Ê±       
;----------------------------------------------------------------------
        MOVZ      AR6,AR3               ; [CPU_] |151| 
        MOVU      ACC,AH                ; [CPU_] |151| 
        CMPL      ACC,XAR6              ; [CPU_] |151| 
        B         $C$L5,NEQ             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 153,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | TIMEVAL time = ( (d->ConsumerHeartbeatEntries[index]) & (UNS32)0x0000FF
;     | FF ) ; // ÖØÉè³¬Ê± Ê±¼ä                                                
;----------------------------------------------------------------------
        MOV32     XAR4,R4H              ; [CPU_] |153| 
        MOVL      ACC,XAR4              ; [CPU_] |153| 
        ADD       ACC,#43 << 7          ; [CPU_] |153| 
        MOVL      XAR4,ACC              ; [CPU_] |153| 
        MOV       ACC,AR1 << 1          ; [CPU_] |153| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |153| 
        MOVL      XAR4,ACC              ; [CPU_] |153| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |153| 
        ANDB      AH,#0                 ; [CPU_] |153| 
        MOVL      XAR2,ACC              ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 155,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | DelAlarm(d->ConsumerHeartBeatTimers[index],d->canHandle ); // d->Consum
;     | erHeartBeatTimers[index] Ê±ÖÓÐòºÅ                                      
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |155| 
        ADD       ACC,#2753 << 1        ; [CPU_] |155| 
        MOVL      XAR4,ACC              ; [CPU_] |155| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |155| 
        MOV32     XAR4,R4H              ; [CPU_] |155| 
        MOVL      ACC,XAR4              ; [CPU_] |155| 
        ADD       ACC,#5921 << 0        ; [CPU_] |155| 
        MOVL      XAR4,ACC              ; [CPU_] |155| 
        MOV       AL,*+XAR5[AR1]        ; [CPU_] |155| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |155| 
$C$DW$44	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$44, DW_AT_low_pc(0x00)
	.dwattr $C$DW$44, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$44, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |155| 
        ; call occurs [#_DelAlarm] ; [] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 156,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | d->ConsumerHeartBeatTimers[index] = SetAlarm(d, index, &ConsumerHeartbe
;     | atAlarm, MS_TO_TIMEVAL(time), 0); // ÉèÖÃ µ¥´Î ConsumerHeartbeatAlarm ±
;     | ¨¾¯, Ê±¼ä, µ¥´Î                                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#1000            ; [CPU_U] |156| 
        MOVB      XAR6,#0               ; [CPU_] |156| 
        MOVL      XT,XAR4               ; [CPU_] |156| 
        MOVU      ACC,AR1               ; [CPU_] |156| 
        MOVL      XAR5,#_ConsumerHeartbeatAlarm ; [CPU_U] |156| 
        MOV32     XAR4,R4H              ; [CPU_] |156| 
        IMPYXUL   P,XT,XAR2             ; [CPU_] |156| 
        MOVL      *-SP[2],P             ; [CPU_] |156| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |156| 
$C$DW$45	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$45, DW_AT_low_pc(0x00)
	.dwattr $C$DW$45, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$45, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |156| 
        ; call occurs [#_SetAlarm] ; [] |156| 
        MOVZ      AR6,AL                ; [CPU_] |156| 
        MOV32     ACC,R4H               ; [CPU_] |156| 
        ADD       ACC,#2753 << 1        ; [CPU_] |156| 
        MOVL      XAR4,ACC              ; [CPU_] |156| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |156| 
        MOV       *+XAR4[AR1],AR6       ; [CPU_] |156| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 148,column 70,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |148| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 148,column 34,is_stmt,isa 0
        MOV32     ACC,R4H               ; [CPU_] |148| 
        ADD       ACC,#2751 << 1        ; [CPU_] |148| 
        MOVL      XAR4,ACC              ; [CPU_] |148| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |148| 
        MOV       AL,AR1                ; [CPU_] |148| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |148| 
        B         $C$L4,LO              ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 161,column 1,is_stmt,isa 0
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
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$32, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$32, DW_AT_TI_end_line(0xa1)
	.dwattr $C$DW$32, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$32

	.sect	".text"
	.clink
	.global	_ProducerHeartbeatAlarm

$C$DW$47	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$47, DW_AT_name("ProducerHeartbeatAlarm")
	.dwattr $C$DW$47, DW_AT_low_pc(_ProducerHeartbeatAlarm)
	.dwattr $C$DW$47, DW_AT_high_pc(0x00)
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_ProducerHeartbeatAlarm")
	.dwattr $C$DW$47, DW_AT_external
	.dwattr $C$DW$47, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$47, DW_AT_TI_begin_line(0xaa)
	.dwattr $C$DW$47, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$47, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 171,column 1,is_stmt,address _ProducerHeartbeatAlarm,isa 0

	.dwfde $C$DW$CIE, _ProducerHeartbeatAlarm
$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_name("d")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg12]

$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_name("id")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 170 | void ProducerHeartbeatAlarm(CO_Data* d, UNS32 id) // ·¢ËÍ ÐÄÌø, ÓÐÊ±¼ä
;     | ¼ä¸ô Ôò  ·¢ ËÍ ÐÄÌø                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ProducerHeartbeatAlarm       FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 11 Auto,  2 SOE     *
;***************************************************************

_ProducerHeartbeatAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR1   assigned to _d
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("d")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _tmp
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("tmp")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg0]

$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("msg")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_msg")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_breg20 -11]

        MOVL      XAR1,XAR4             ; [CPU_] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 172,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | if(*d->ProducerHeartBeatTime) // Éú²ú ÐÄÌø,  Ê±¼ä ²»Îª 0 ,  Ôò  ·¢ ËÍ Ð
;     | ÄÌø                                                                    
; 174 |     Message msg;                                                       
; 180 |     UNS16 tmp = *d->bDeviceNodeId + 0x700; // 0x0E, NODE_GUARD, Éú²úÕß·
;     | ¢ËÍ                                                                    
; 181 |     msg.cob_id = UNS16_LE(tmp);                                        
; 182 |     msg.len = (UNS8)0x01;                                              
; 183 |     msg.rtr = 0;                                                       
; 184 |     msg.data[0] = d->nodeState; /* No toggle for heartbeat !*/         
; 185 | //        msg.timevalue = 0;    // ÎÞ·¢ËÍ³¬Ê±                          
; 187 |     MSG_WAR(0x3130, " Producing heartbeat: ", d->nodeState);           
; 188 |     canSend(d->canHandle,&msg );  // ProducerHeartbeatAlarm , ·¢ËÍ Hear
;     | tbeat                                                                  
; 190 |   }else{                                                               
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |172| 
        ADD       ACC,#1377 << 2        ; [CPU_] |172| 
        MOVL      XAR4,ACC              ; [CPU_] |172| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |172| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |172| 
        B         $C$L8,NEQ             ; [CPU_] |172| 
        ; branchcc occurs ; [] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 191,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | d->ProducerHeartBeatTimer = DelAlarm(d->ProducerHeartBeatTimer,d->canHa
;     | ndle); // ·µ»Ø -1; TIMER_NONE                                          
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |191| 
        ADD       ACC,#2755 << 1        ; [CPU_] |191| 
        MOVL      XAR4,ACC              ; [CPU_] |191| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |191| 
        MOVL      ACC,XAR1              ; [CPU_] |191| 
        ADD       ACC,#5921 << 0        ; [CPU_] |191| 
        MOVL      XAR4,ACC              ; [CPU_] |191| 
        MOV       AL,AR6                ; [CPU_] |191| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |191| 
$C$DW$53	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$53, DW_AT_low_pc(0x00)
	.dwattr $C$DW$53, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$53, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |191| 
        ; call occurs [#_DelAlarm] ; [] |191| 
        MOVZ      AR6,AL                ; [CPU_] |191| 
        MOVL      ACC,XAR1              ; [CPU_] |191| 
        ADD       ACC,#2755 << 1        ; [CPU_] |191| 
        MOVL      XAR4,ACC              ; [CPU_] |191| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |191| 
        B         $C$L9,UNC             ; [CPU_] |191| 
        ; branch occurs ; [] |191| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 180,column 17,is_stmt,isa 0
        MOVL      XAR4,*+XAR1[0]        ; [CPU_] |180| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |180| 
        ADD       AL,#1792              ; [CPU_] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 181,column 7,is_stmt,isa 0
        MOV       *-SP[11],AL           ; [CPU_] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 182,column 7,is_stmt,isa 0
        MOVB      *-SP[9],#1,UNC        ; [CPU_] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 183,column 7,is_stmt,isa 0
        MOV       *-SP[10],#0           ; [CPU_] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 184,column 7,is_stmt,isa 0
        MOVL      ACC,XAR1              ; [CPU_] |184| 
        ADD       ACC,#2741 << 1        ; [CPU_] |184| 
        MOVL      XAR7,ACC              ; [CPU_] |184| 
        MOV       AL,*XAR7              ; [CPU_] |184| 
        MOV       *-SP[8],AL            ; [CPU_] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 188,column 7,is_stmt,isa 0
        MOVL      ACC,XAR1              ; [CPU_] |188| 
        ADD       ACC,#5921 << 0        ; [CPU_] |188| 
        MOVL      XAR4,ACC              ; [CPU_] |188| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |188| 
        MOVZ      AR4,SP                ; [CPU_] |188| 
        SUBB      XAR4,#11              ; [CPU_U] |188| 
        MOVZ      AR4,AR4               ; [CPU_] |188| 
$C$DW$54	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$54, DW_AT_low_pc(0x00)
	.dwattr $C$DW$54, DW_AT_name("_canSend")
	.dwattr $C$DW$54, DW_AT_TI_call

        LCR       #_canSend             ; [CPU_] |188| 
        ; call occurs [#_canSend] ; [] |188| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 193,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$55	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$55, DW_AT_low_pc(0x00)
	.dwattr $C$DW$55, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$47, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$47, DW_AT_TI_end_line(0xc1)
	.dwattr $C$DW$47, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$47

	.sect	".text"
	.clink
	.global	_OnHeartbeatProducerUpdate

$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("OnHeartbeatProducerUpdate")
	.dwattr $C$DW$56, DW_AT_low_pc(_OnHeartbeatProducerUpdate)
	.dwattr $C$DW$56, DW_AT_high_pc(0x00)
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_OnHeartbeatProducerUpdate")
	.dwattr $C$DW$56, DW_AT_external
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$56, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$56, DW_AT_TI_begin_line(0x112)
	.dwattr $C$DW$56, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$56, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 275,column 1,is_stmt,address _OnHeartbeatProducerUpdate,isa 0

	.dwfde $C$DW$CIE, _OnHeartbeatProducerUpdate
$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_name("d")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_reg12]

$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_name("unused_indextable")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_unused_indextable")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_reg14]

$C$DW$59	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$59, DW_AT_name("unused_bSubindex")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_unused_bSubindex")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 274 | UNS32 OnHeartbeatProducerUpdate(CO_Data* d, const indextable * unused_i
;     | ndextable, UNS8 unused_bSubindex)                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OnHeartbeatProducerUpdate    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_OnHeartbeatProducerUpdate:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _d
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("d")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg8]

        MOVL      XAR2,XAR4             ; [CPU_] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 276,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | heartbeatStop(d); // Í£Ö¹ ÐÄÌø                                         
;----------------------------------------------------------------------
$C$DW$61	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$61, DW_AT_low_pc(0x00)
	.dwattr $C$DW$61, DW_AT_name("_heartbeatStop")
	.dwattr $C$DW$61, DW_AT_TI_call

        LCR       #_heartbeatStop       ; [CPU_] |276| 
        ; call occurs [#_heartbeatStop] ; [] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 277,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | heartbeatInit(d); // ÐÄÌø³õÊ¼»¯                                        
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |277| 
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_name("_heartbeatInit")
	.dwattr $C$DW$62, DW_AT_TI_call

        LCR       #_heartbeatInit       ; [CPU_] |277| 
        ; call occurs [#_heartbeatInit] ; [] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 278,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 279,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$63	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$63, DW_AT_low_pc(0x00)
	.dwattr $C$DW$63, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$56, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$56, DW_AT_TI_end_line(0x117)
	.dwattr $C$DW$56, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$56

	.sect	".text"
	.clink
	.global	_heartbeatInit

$C$DW$64	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$64, DW_AT_name("heartbeatInit")
	.dwattr $C$DW$64, DW_AT_low_pc(_heartbeatInit)
	.dwattr $C$DW$64, DW_AT_high_pc(0x00)
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_heartbeatInit")
	.dwattr $C$DW$64, DW_AT_external
	.dwattr $C$DW$64, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$64, DW_AT_TI_begin_line(0x119)
	.dwattr $C$DW$64, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$64, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 282,column 1,is_stmt,address _heartbeatInit,isa 0

	.dwfde $C$DW$CIE, _heartbeatInit
$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_name("d")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 281 | void heartbeatInit(CO_Data* d) // ÐÄÌø³õÊ¼»¯                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _heartbeatInit                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_heartbeatInit:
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
;* AR2   assigned to _d
$C$DW$66	.dwtag  DW_TAG_variable
	.dwattr $C$DW$66, DW_AT_name("d")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _index
$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("index")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _time
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("time")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_time")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _time
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("time")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_time")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 284 | UNS8 index; /* Index to scan the table of heartbeat consumers */       
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 285,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | RegisterSetODentryCallBack(d, 0x1017, 0x00, &OnHeartbeatProducerUpdate)
;     | ; /* ÉèÉú²úÕßÐÄÌø»Øµ÷º¯Êý,  ÉèÖÃ 1017 »Øµ÷º¯Êý , heartbeat time,Éú²úÕß 
;     | ÐÄÌøÊ±¼ä ¼ä¸ô */                                                       
;----------------------------------------------------------------------
        MOV       AL,#4119              ; [CPU_] |285| 
        MOVL      XAR5,#_OnHeartbeatProducerUpdate ; [CPU_U] |285| 
        MOVB      AH,#0                 ; [CPU_] |285| 
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_name("_RegisterSetODentryCallBack")
	.dwattr $C$DW$70, DW_AT_TI_call

        LCR       #_RegisterSetODentryCallBack ; [CPU_] |285| 
        ; call occurs [#_RegisterSetODentryCallBack] ; [] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 287,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | d->toggle = 0;                                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |287| 
        ADD       ACC,#185 << 5         ; [CPU_] |287| 
        MOVL      XAR4,ACC              ; [CPU_] |287| 
        MOV       *+XAR4[0],#0          ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 289,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ )
;     | // Ïû·Ñ Õß ÐÄÌø ³¬Ê± ³õÊ¼»¯                                            
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |289| 
        B         $C$L12,UNC            ; [CPU_] |289| 
        ; branch occurs ; [] |289| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 291,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | TIMEVAL time = (UNS16) ( (d->ConsumerHeartbeatEntries[index]) & (UNS32)
;     | 0x0000FFFF ) ;                                                         
; 292 | if ( time ) // ÓÐÊ±¼ä ÔòÉè³¬Ê±                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |291| 
        ADD       ACC,#43 << 7          ; [CPU_] |291| 
        MOVL      XAR4,ACC              ; [CPU_] |291| 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR1 << 1          ; [CPU_] |291| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |291| 
        MOVL      XAR4,ACC              ; [CPU_] |291| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |291| 
        CMPB      AL,#0                 ; [CPU_] |291| 
        B         $C$L11,EQ             ; [CPU_] |291| 
        ; branchcc occurs ; [] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 294,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | d->ConsumerHeartBeatTimers[index] = SetAlarm(d, index, &ConsumerHeartbe
;     | atAlarm, MS_TO_TIMEVAL(time), 0);// ÉèÖÃ µ¥´Î ConsumerHeartbeatAlarm ±¨
;     | ¾¯ , Ê±¼ä, µ¥´Î                                                        
;----------------------------------------------------------------------
        MOV       T,#1000               ; [CPU_] |294| 
        MPYXU     P,T,AL                ; [CPU_] |294| 
        MOVB      XAR6,#0               ; [CPU_] |294| 
        MOVL      XAR4,XAR2             ; [CPU_] |294| 
        MOVL      XAR5,#_ConsumerHeartbeatAlarm ; [CPU_U] |294| 
        MOVL      *-SP[2],P             ; [CPU_] |294| 
        MOVU      ACC,AR1               ; [CPU_] |294| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |294| 
$C$DW$71	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$71, DW_AT_low_pc(0x00)
	.dwattr $C$DW$71, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$71, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |294| 
        ; call occurs [#_SetAlarm] ; [] |294| 
        MOVZ      AR6,AL                ; [CPU_] |294| 
        MOVL      ACC,XAR2              ; [CPU_] |294| 
        ADD       ACC,#2753 << 1        ; [CPU_] |294| 
        MOVL      XAR4,ACC              ; [CPU_] |294| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |294| 
        MOV       *+XAR4[AR1],AR6       ; [CPU_] |294| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 289,column 64,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |289| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 289,column 28,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |289| 
        ADD       ACC,#2751 << 1        ; [CPU_] |289| 
        MOVL      XAR4,ACC              ; [CPU_] |289| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |289| 
        MOV       AL,AR1                ; [CPU_] |289| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |289| 
        B         $C$L10,LO             ; [CPU_] |289| 
        ; branchcc occurs ; [] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 298,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | if ( *d->ProducerHeartBeatTime ) // ÉèÖÃ ÐÄÌøÖÜÆÚ, Éú²ú ÐÄÌø           
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |298| 
        ADD       ACC,#1377 << 2        ; [CPU_] |298| 
        MOVL      XAR4,ACC              ; [CPU_] |298| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |298| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |298| 
        B         $C$L13,EQ             ; [CPU_] |298| 
        ; branchcc occurs ; [] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 300,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | TIMEVAL time = *d->ProducerHeartBeatTime;                              
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |300| 
        ADD       ACC,#1377 << 2        ; [CPU_] |300| 
        MOVL      XAR4,ACC              ; [CPU_] |300| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |300| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 301,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | d->ProducerHeartBeatTimer = SetAlarm(d, 0, &ProducerHeartbeatAlarm, MS_
;     | TO_TIMEVAL(time), MS_TO_TIMEVAL(time));// ÉèÖÃ Ñ­»· ProducerHeartbeatAl
;     | arm ±¨¾¯ , Ê±¼ä, Ñ­»·                                                  
;----------------------------------------------------------------------
        MOV       T,#1000               ; [CPU_] |301| 
        MOVL      XAR5,#_ProducerHeartbeatAlarm ; [CPU_U] |301| 
        MPYXU     ACC,T,AR6             ; [CPU_] |301| 
        MOVL      XAR4,XAR2             ; [CPU_] |301| 
        MOVL      *-SP[2],ACC           ; [CPU_] |301| 
        MPYXU     ACC,T,AR6             ; [CPU_] |301| 
        MOVL      *-SP[4],ACC           ; [CPU_] |301| 
        MOVB      ACC,#0                ; [CPU_] |301| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_SetAlarm")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_SetAlarm            ; [CPU_] |301| 
        ; call occurs [#_SetAlarm] ; [] |301| 
        MOVZ      AR6,AL                ; [CPU_] |301| 
        MOVL      ACC,XAR2              ; [CPU_] |301| 
        ADD       ACC,#2755 << 1        ; [CPU_] |301| 
        MOVL      XAR4,ACC              ; [CPU_] |301| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |301| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 303,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$64, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$64, DW_AT_TI_end_line(0x12f)
	.dwattr $C$DW$64, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$64

	.sect	".text"
	.clink
	.global	_heartbeatStop

$C$DW$74	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$74, DW_AT_name("heartbeatStop")
	.dwattr $C$DW$74, DW_AT_low_pc(_heartbeatStop)
	.dwattr $C$DW$74, DW_AT_high_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_heartbeatStop")
	.dwattr $C$DW$74, DW_AT_external
	.dwattr $C$DW$74, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$74, DW_AT_TI_begin_line(0x14e)
	.dwattr $C$DW$74, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$74, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 335,column 1,is_stmt,address _heartbeatStop,isa 0

	.dwfde $C$DW$CIE, _heartbeatStop
$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_name("d")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 334 | void heartbeatStop(CO_Data* d)                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _heartbeatStop                FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_heartbeatStop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _d
$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("d")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _index
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("index")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 336 | UNS8 index;                                                            
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 337,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ ) 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |337| 
        B         $C$L15,UNC            ; [CPU_] |337| 
        ; branch occurs ; [] |337| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 339,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | d->ConsumerHeartBeatTimers[index] = DelAlarm(d->ConsumerHeartBeatTimers
;     | [index],d->canHandle);                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |339| 
        ADD       ACC,#2753 << 1        ; [CPU_] |339| 
        MOVL      XAR4,ACC              ; [CPU_] |339| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |339| 
        MOVL      ACC,XAR2              ; [CPU_] |339| 
        ADD       ACC,#5921 << 0        ; [CPU_] |339| 
        MOVL      XAR4,ACC              ; [CPU_] |339| 
        MOV       AL,*+XAR5[AR1]        ; [CPU_] |339| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |339| 
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |339| 
        ; call occurs [#_DelAlarm] ; [] |339| 
        MOVZ      AR6,AL                ; [CPU_] |339| 
        MOVL      ACC,XAR2              ; [CPU_] |339| 
        ADD       ACC,#2753 << 1        ; [CPU_] |339| 
        MOVL      XAR4,ACC              ; [CPU_] |339| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |339| 
        MOV       *+XAR4[AR1],AR6       ; [CPU_] |339| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 337,column 64,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |337| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 337,column 28,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |337| 
        ADD       ACC,#2751 << 1        ; [CPU_] |337| 
        MOVL      XAR4,ACC              ; [CPU_] |337| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |337| 
        MOV       AL,AR1                ; [CPU_] |337| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |337| 
        B         $C$L14,LO             ; [CPU_] |337| 
        ; branchcc occurs ; [] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 342,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | d->ProducerHeartBeatTimer = DelAlarm(d->ProducerHeartBeatTimer,d->canHa
;     | ndle);                                                                 
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |342| 
        ADD       ACC,#2755 << 1        ; [CPU_] |342| 
        MOVL      XAR4,ACC              ; [CPU_] |342| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |342| 
        MOVL      ACC,XAR2              ; [CPU_] |342| 
        ADD       ACC,#5921 << 0        ; [CPU_] |342| 
        MOVL      XAR4,ACC              ; [CPU_] |342| 
        MOV       AL,AR6                ; [CPU_] |342| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |342| 
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |342| 
        ; call occurs [#_DelAlarm] ; [] |342| 
        MOVZ      AR6,AL                ; [CPU_] |342| 
        MOVL      ACC,XAR2              ; [CPU_] |342| 
        ADD       ACC,#2755 << 1        ; [CPU_] |342| 
        MOVL      XAR4,ACC              ; [CPU_] |342| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 343,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$74, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$74, DW_AT_TI_end_line(0x157)
	.dwattr $C$DW$74, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$74

	.sect	".text"
	.clink
	.global	_nodeguardStop

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("nodeguardStop")
	.dwattr $C$DW$81, DW_AT_low_pc(_nodeguardStop)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_nodeguardStop")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0x159)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 346,column 1,is_stmt,address _nodeguardStop,isa 0

	.dwfde $C$DW$CIE, _nodeguardStop
$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("d")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 345 | void nodeguardStop(CO_Data* d)                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _nodeguardStop                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_nodeguardStop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _d
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("d")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg8]

        MOVL      XAR2,XAR4             ; [CPU_] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 347,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | d->GuardTimeTimer = DelAlarm(d->GuardTimeTimer,d->canHandle);          
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |347| 
        ADD       ACC,#2885 << 1        ; [CPU_] |347| 
        MOVL      XAR4,ACC              ; [CPU_] |347| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |347| 
        MOVL      ACC,XAR2              ; [CPU_] |347| 
        ADD       ACC,#5921 << 0        ; [CPU_] |347| 
        MOVL      XAR4,ACC              ; [CPU_] |347| 
        MOV       AL,AR6                ; [CPU_] |347| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |347| 
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_name("_DelAlarm")
	.dwattr $C$DW$84, DW_AT_TI_call

        LCR       #_DelAlarm            ; [CPU_] |347| 
        ; call occurs [#_DelAlarm] ; [] |347| 
        MOVZ      AR6,AL                ; [CPU_] |347| 
        MOVL      ACC,XAR2              ; [CPU_] |347| 
        ADD       ACC,#2885 << 1        ; [CPU_] |347| 
        MOVL      XAR4,ACC              ; [CPU_] |347| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 348,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0x15c)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

	.sect	".text"
	.clink
	.global	_lifeGuardStop

$C$DW$86	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$86, DW_AT_name("lifeGuardStop")
	.dwattr $C$DW$86, DW_AT_low_pc(_lifeGuardStop)
	.dwattr $C$DW$86, DW_AT_high_pc(0x00)
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_lifeGuardStop")
	.dwattr $C$DW$86, DW_AT_external
	.dwattr $C$DW$86, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$86, DW_AT_TI_begin_line(0x166)
	.dwattr $C$DW$86, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$86, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 359,column 1,is_stmt,address _lifeGuardStop,isa 0

	.dwfde $C$DW$CIE, _lifeGuardStop
$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_name("d")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 358 | void lifeGuardStop(CO_Data* d)                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _lifeGuardStop                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_lifeGuardStop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _d
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("d")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg8]

        MOVL      XAR2,XAR4             ; [CPU_] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 360,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | heartbeatStop(d);                                                      
;----------------------------------------------------------------------
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_name("_heartbeatStop")
	.dwattr $C$DW$89, DW_AT_TI_call

        LCR       #_heartbeatStop       ; [CPU_] |360| 
        ; call occurs [#_heartbeatStop] ; [] |360| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 361,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | nodeguardStop(d);                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |361| 
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_name("_nodeguardStop")
	.dwattr $C$DW$90, DW_AT_TI_call

        LCR       #_nodeguardStop       ; [CPU_] |361| 
        ; call occurs [#_nodeguardStop] ; [] |361| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 362,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$86, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$86, DW_AT_TI_end_line(0x16a)
	.dwattr $C$DW$86, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$86

	.sect	".text"
	.clink
	.global	__heartbeatError

$C$DW$92	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$92, DW_AT_name("_heartbeatError")
	.dwattr $C$DW$92, DW_AT_low_pc(__heartbeatError)
	.dwattr $C$DW$92, DW_AT_high_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("__heartbeatError")
	.dwattr $C$DW$92, DW_AT_external
	.dwattr $C$DW$92, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$92, DW_AT_TI_begin_line(0x16d)
	.dwattr $C$DW$92, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$92, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 365,column 51,is_stmt,address __heartbeatError,isa 0

	.dwfde $C$DW$CIE, __heartbeatError
$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("d")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg12]

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("heartbeatID")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_heartbeatID")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg0]


;***************************************************************
;* FNAME: __heartbeatError              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__heartbeatError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 365,column 52,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | void _heartbeatError(CO_Data* d, UNS8 heartbeatID){} //heartbeatError ¿
;     | Õº¯Êý                                                                  
;----------------------------------------------------------------------
$C$DW$95	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$95, DW_AT_low_pc(0x00)
	.dwattr $C$DW$95, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$92, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$92, DW_AT_TI_end_line(0x16d)
	.dwattr $C$DW$92, DW_AT_TI_end_column(0x34)
	.dwendentry
	.dwendtag $C$DW$92

	.sect	".text"
	.clink
	.global	_Cana_heartbeatError

$C$DW$96	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$96, DW_AT_name("Cana_heartbeatError")
	.dwattr $C$DW$96, DW_AT_low_pc(_Cana_heartbeatError)
	.dwattr $C$DW$96, DW_AT_high_pc(0x00)
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_Cana_heartbeatError")
	.dwattr $C$DW$96, DW_AT_external
	.dwattr $C$DW$96, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$96, DW_AT_TI_begin_line(0x16e)
	.dwattr $C$DW$96, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$96, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 366,column 55,is_stmt,address _Cana_heartbeatError,isa 0

	.dwfde $C$DW$CIE, _Cana_heartbeatError
$C$DW$97	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$97, DW_AT_name("d")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg12]

$C$DW$98	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$98, DW_AT_name("heartbeatID")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_heartbeatID")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg0]


;***************************************************************
;* FNAME: _Cana_heartbeatError          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Cana_heartbeatError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 366,column 56,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | void Cana_heartbeatError(CO_Data* d, UNS8 heartbeatID){} //Canaheartbea
;     | tError ¿Õº¯Êý                                                          
;----------------------------------------------------------------------
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$96, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$96, DW_AT_TI_end_line(0x16e)
	.dwattr $C$DW$96, DW_AT_TI_end_column(0x38)
	.dwendentry
	.dwendtag $C$DW$96

	.sect	".text"
	.clink
	.global	__post_SlaveBootup

$C$DW$100	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$100, DW_AT_name("_post_SlaveBootup")
	.dwattr $C$DW$100, DW_AT_low_pc(__post_SlaveBootup)
	.dwattr $C$DW$100, DW_AT_high_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("__post_SlaveBootup")
	.dwattr $C$DW$100, DW_AT_external
	.dwattr $C$DW$100, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$100, DW_AT_TI_begin_line(0x16f)
	.dwattr $C$DW$100, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$100, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 367,column 49,is_stmt,address __post_SlaveBootup,isa 0

	.dwfde $C$DW$CIE, __post_SlaveBootup
$C$DW$101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$101, DW_AT_name("d")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg12]

$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_name("SlaveID")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_SlaveID")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg0]


;***************************************************************
;* FNAME: __post_SlaveBootup            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__post_SlaveBootup:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 367,column 50,is_stmt,isa 0
;----------------------------------------------------------------------
; 367 | void _post_SlaveBootup(CO_Data* d, UNS8 SlaveID){}   // post_SlaveBootu
;     | p  ¿Õº¯Êý                                                              
;----------------------------------------------------------------------
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$100, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$100, DW_AT_TI_end_line(0x16f)
	.dwattr $C$DW$100, DW_AT_TI_end_column(0x32)
	.dwendentry
	.dwendtag $C$DW$100

	.sect	".text"
	.clink
	.global	__post_SlaveStateChange

$C$DW$104	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$104, DW_AT_name("_post_SlaveStateChange")
	.dwattr $C$DW$104, DW_AT_low_pc(__post_SlaveStateChange)
	.dwattr $C$DW$104, DW_AT_high_pc(0x00)
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("__post_SlaveStateChange")
	.dwattr $C$DW$104, DW_AT_external
	.dwattr $C$DW$104, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$104, DW_AT_TI_begin_line(0x170)
	.dwattr $C$DW$104, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$104, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 368,column 79,is_stmt,address __post_SlaveStateChange,isa 0

	.dwfde $C$DW$CIE, __post_SlaveStateChange
$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("d")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg12]

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_name("nodeId")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg0]

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("newNodeState")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_newNodeState")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg1]


;***************************************************************
;* FNAME: __post_SlaveStateChange       FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__post_SlaveStateChange:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 368,column 80,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | void _post_SlaveStateChange(CO_Data* d, UNS8 nodeId, e_nodeState newNod
;     | eState){} //post_SlaveStateChange  ¿Õº¯Êý                              
;----------------------------------------------------------------------
$C$DW$108	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$108, DW_AT_low_pc(0x00)
	.dwattr $C$DW$108, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$104, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$104, DW_AT_TI_end_line(0x170)
	.dwattr $C$DW$104, DW_AT_TI_end_column(0x50)
	.dwendentry
	.dwendtag $C$DW$104

	.sect	".text"
	.clink
	.global	__nodeguardError

$C$DW$109	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$109, DW_AT_name("_nodeguardError")
	.dwattr $C$DW$109, DW_AT_low_pc(__nodeguardError)
	.dwattr $C$DW$109, DW_AT_high_pc(0x00)
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("__nodeguardError")
	.dwattr $C$DW$109, DW_AT_external
	.dwattr $C$DW$109, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$109, DW_AT_TI_begin_line(0x171)
	.dwattr $C$DW$109, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$109, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 369,column 42,is_stmt,address __nodeguardError,isa 0

	.dwfde $C$DW$CIE, __nodeguardError
$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("d")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg12]

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_name("id")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg0]


;***************************************************************
;* FNAME: __nodeguardError              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__nodeguardError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/lifegrd.c",line 369,column 43,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | void _nodeguardError(CO_Data* d, UNS8 id){} //nodeguardError  ¿Õº¯Êý   
;----------------------------------------------------------------------
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$109, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/lifegrd.c")
	.dwattr $C$DW$109, DW_AT_TI_end_line(0x171)
	.dwattr $C$DW$109, DW_AT_TI_end_column(0x2b)
	.dwendentry
	.dwendtag $C$DW$109

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_canSend
	.global	_DelAlarm
	.global	_SetAlarm
	.global	_RegisterSetODentryCallBack

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$113	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$113, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$113, DW_AT_const_value(0x00)

$C$DW$114	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$114, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$114, DW_AT_const_value(0x01)

$C$DW$115	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$115, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$115, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$116, DW_AT_name("cob_id")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$117, DW_AT_name("rtr")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$118, DW_AT_name("len")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$119, DW_AT_name("data")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$120, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$121, DW_AT_name("csSDO")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$122, DW_AT_name("csEmergency")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$123, DW_AT_name("csSYNC")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$124, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$125, DW_AT_name("csPDO")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$126, DW_AT_name("csLSS")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$127, DW_AT_name("errCode")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$128, DW_AT_name("errRegMask")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$129, DW_AT_name("active")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$130	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$130, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$131	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$33)

$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)

$C$DW$T$104	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$104, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$33)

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
$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$33)

$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$6)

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
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$33)

$C$DW$137	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$6)

$C$DW$138	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$49)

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
$C$DW$139	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$33)

$C$DW$140	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$11)

$C$DW$141	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$6)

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
$C$DW$142	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$33)

$C$DW$143	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$6)

$C$DW$144	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$11)

$C$DW$145	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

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
$C$DW$146	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$146, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$147	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$147)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$148	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$148, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$149	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$149, DW_AT_upper_bound(0x1ff)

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

$C$DW$150	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$150)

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
$C$DW$151	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$6)

$C$DW$152	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$3)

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
$C$DW$153	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$33)

$C$DW$154	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$28)

$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$6)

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


$C$DW$T$83	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$83, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$156	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$156, DW_AT_name("Error_free")
	.dwattr $C$DW$156, DW_AT_const_value(0x00)

$C$DW$157	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$157, DW_AT_name("Error_occurred")
	.dwattr $C$DW$157, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$158	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$158, DW_AT_name("Initialisation")
	.dwattr $C$DW$158, DW_AT_const_value(0x00)

$C$DW$159	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$159, DW_AT_name("Disconnected")
	.dwattr $C$DW$159, DW_AT_const_value(0x01)

$C$DW$160	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$160, DW_AT_name("Connecting")
	.dwattr $C$DW$160, DW_AT_const_value(0x02)

$C$DW$161	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$161, DW_AT_name("Preparing")
	.dwattr $C$DW$161, DW_AT_const_value(0x02)

$C$DW$162	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$162, DW_AT_name("Stopped")
	.dwattr $C$DW$162, DW_AT_const_value(0x04)

$C$DW$163	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$163, DW_AT_name("Operational")
	.dwattr $C$DW$163, DW_AT_const_value(0x05)

$C$DW$164	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$164, DW_AT_name("Pre_operational")
	.dwattr $C$DW$164, DW_AT_const_value(0x7f)

$C$DW$165	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$165, DW_AT_name("Unknown_state")
	.dwattr $C$DW$165, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$166	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$166, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$167, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$168, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$169, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$170, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$171, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$172, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$173	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$173)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$174, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$175, DW_AT_name("objdict")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$176, DW_AT_name("PDO_status")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$177, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$178, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$179, DW_AT_name("sendTimer")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$180, DW_AT_name("firstIndex")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$181, DW_AT_name("lastIndex")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$182, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$183, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$184, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$185, DW_AT_name("transfers")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$186, DW_AT_name("nodeState")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$187, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$188, DW_AT_name("initialisation")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$189, DW_AT_name("preOperational")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$190, DW_AT_name("operational")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$191, DW_AT_name("stopped")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$192, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$193, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$194, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$195, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$196, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$197, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$198, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$199, DW_AT_name("heartbeatError")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$200, DW_AT_name("NMTable")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$201, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$202, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$203, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$204, DW_AT_name("nodeguardError")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$205, DW_AT_name("GuardTime")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$206, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$207, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$208, DW_AT_name("syncTimer")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$209, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$210, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$211, DW_AT_name("post_sync")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$212, DW_AT_name("post_TPDO")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$213, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$214, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$215, DW_AT_name("toggle")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$216, DW_AT_name("canHandle")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$217, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$218, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$219, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$220, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$221, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$222, DW_AT_name("dcf_status")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$223, DW_AT_name("dcf_size")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$224, DW_AT_name("dcf_data")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$225, DW_AT_name("error_state")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$226, DW_AT_name("error_history_size")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$227, DW_AT_name("error_number")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$228, DW_AT_name("error_first_element")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$229, DW_AT_name("error_register")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$230, DW_AT_name("error_cobid")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$231, DW_AT_name("error_data")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$232, DW_AT_name("post_emcy")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$233, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$234, DW_AT_name("event_timer")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$235, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$236, DW_AT_name("last_message")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$237, DW_AT_name("CliServNbr")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$238, DW_AT_name("whoami")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$239, DW_AT_name("state")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$240, DW_AT_name("toggle")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$241, DW_AT_name("abortCode")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$242, DW_AT_name("index")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$243, DW_AT_name("subIndex")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$244, DW_AT_name("count")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$245, DW_AT_name("offset")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$246, DW_AT_name("data")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$247, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$248, DW_AT_name("blksize")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$249, DW_AT_name("ackseq")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$250, DW_AT_name("objsize")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$251, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$252, DW_AT_name("seqno")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$253, DW_AT_name("endfield")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$254, DW_AT_name("rxstep")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$255, DW_AT_name("tmpData")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$256, DW_AT_name("dataType")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$257, DW_AT_name("timer")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$258, DW_AT_name("Callback")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$259	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$259, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$260, DW_AT_name("pSubindex")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$261, DW_AT_name("bSubCount")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$262, DW_AT_name("index")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$263	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$263)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$264	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$11)

$C$DW$265	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$57)

$C$DW$266	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$76)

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
$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$267, DW_AT_name("bAccessType")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$268, DW_AT_name("bDataType")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$269, DW_AT_name("size")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$270, DW_AT_name("pObject")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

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

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("AL")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_reg0]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("AH")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_reg1]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("PL")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_reg2]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("PH")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_reg3]

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("SP")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_reg20]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("XT")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg21]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("T")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg22]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("ST0")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_reg23]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("ST1")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_reg24]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("PC")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg25]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("RPC")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_reg26]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("FP")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_reg28]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("DP")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_reg29]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("SXM")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_reg30]

$C$DW$285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$285, DW_AT_name("PM")
	.dwattr $C$DW$285, DW_AT_location[DW_OP_reg31]

$C$DW$286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$286, DW_AT_name("OVM")
	.dwattr $C$DW$286, DW_AT_location[DW_OP_regx 0x20]

$C$DW$287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$287, DW_AT_name("PAGE0")
	.dwattr $C$DW$287, DW_AT_location[DW_OP_regx 0x21]

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("AMODE")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_regx 0x22]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("INTM")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_regx 0x23]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("IFR")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_regx 0x24]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("IER")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_regx 0x25]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("V")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_regx 0x26]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("VOL")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("AR0")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_reg4]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("XAR0")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_reg5]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("AR1")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_reg6]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("XAR1")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_reg7]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("AR2")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg8]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("XAR2")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_reg9]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("AR3")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg10]

$C$DW$302	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$302, DW_AT_name("XAR3")
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg11]

$C$DW$303	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$303, DW_AT_name("AR4")
	.dwattr $C$DW$303, DW_AT_location[DW_OP_reg12]

$C$DW$304	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$304, DW_AT_name("XAR4")
	.dwattr $C$DW$304, DW_AT_location[DW_OP_reg13]

$C$DW$305	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$305, DW_AT_name("AR5")
	.dwattr $C$DW$305, DW_AT_location[DW_OP_reg14]

$C$DW$306	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$306, DW_AT_name("XAR5")
	.dwattr $C$DW$306, DW_AT_location[DW_OP_reg15]

$C$DW$307	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$307, DW_AT_name("AR6")
	.dwattr $C$DW$307, DW_AT_location[DW_OP_reg16]

$C$DW$308	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$308, DW_AT_name("XAR6")
	.dwattr $C$DW$308, DW_AT_location[DW_OP_reg17]

$C$DW$309	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$309, DW_AT_name("AR7")
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg18]

$C$DW$310	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$310, DW_AT_name("XAR7")
	.dwattr $C$DW$310, DW_AT_location[DW_OP_reg19]

$C$DW$311	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$311, DW_AT_name("R0HL")
	.dwattr $C$DW$311, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$312	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$312, DW_AT_name("R0H")
	.dwattr $C$DW$312, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$313	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$313, DW_AT_name("R1HL")
	.dwattr $C$DW$313, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$314	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$314, DW_AT_name("R1H")
	.dwattr $C$DW$314, DW_AT_location[DW_OP_regx 0x30]

$C$DW$315	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$315, DW_AT_name("R2HL")
	.dwattr $C$DW$315, DW_AT_location[DW_OP_regx 0x33]

$C$DW$316	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$316, DW_AT_name("R2H")
	.dwattr $C$DW$316, DW_AT_location[DW_OP_regx 0x34]

$C$DW$317	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$317, DW_AT_name("R3HL")
	.dwattr $C$DW$317, DW_AT_location[DW_OP_regx 0x37]

$C$DW$318	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$318, DW_AT_name("R3H")
	.dwattr $C$DW$318, DW_AT_location[DW_OP_regx 0x38]

$C$DW$319	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$319, DW_AT_name("R4HL")
	.dwattr $C$DW$319, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$320	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$320, DW_AT_name("R4H")
	.dwattr $C$DW$320, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$321	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$321, DW_AT_name("R5HL")
	.dwattr $C$DW$321, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$322	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$322, DW_AT_name("R5H")
	.dwattr $C$DW$322, DW_AT_location[DW_OP_regx 0x40]

$C$DW$323	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$323, DW_AT_name("R6HL")
	.dwattr $C$DW$323, DW_AT_location[DW_OP_regx 0x43]

$C$DW$324	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$324, DW_AT_name("R6H")
	.dwattr $C$DW$324, DW_AT_location[DW_OP_regx 0x44]

$C$DW$325	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$325, DW_AT_name("R7HL")
	.dwattr $C$DW$325, DW_AT_location[DW_OP_regx 0x47]

$C$DW$326	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$326, DW_AT_name("R7H")
	.dwattr $C$DW$326, DW_AT_location[DW_OP_regx 0x48]

$C$DW$327	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$327, DW_AT_name("RBL")
	.dwattr $C$DW$327, DW_AT_location[DW_OP_regx 0x49]

$C$DW$328	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$328, DW_AT_name("RB")
	.dwattr $C$DW$328, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$329	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$329, DW_AT_name("STFL")
	.dwattr $C$DW$329, DW_AT_location[DW_OP_regx 0x27]

$C$DW$330	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$330, DW_AT_name("STF")
	.dwattr $C$DW$330, DW_AT_location[DW_OP_regx 0x28]

$C$DW$331	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$331, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$331, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

