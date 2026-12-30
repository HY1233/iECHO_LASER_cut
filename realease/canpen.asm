;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:09 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/driver/canpen.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_get_inputs+0,32
	.bits	0,16			; _get_inputs @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_timer_interrupt+0,32
	.bits	0,16			; _timer_interrupt @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("initTimer")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_initTimer")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("setNodeId")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_setNodeId")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$33)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$3

	.global	_get_inputs
_get_inputs:	.usect	".ebss",1,1,0
$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("get_inputs")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_get_inputs")
	.dwattr $C$DW$6, DW_AT_location[DW_OP_addr _get_inputs]
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$6, DW_AT_external

	.global	_CanbnodeID
_CanbnodeID:	.usect	".ebss",1,1,0
$C$DW$7	.dwtag  DW_TAG_variable
	.dwattr $C$DW$7, DW_AT_name("CanbnodeID")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_CanbnodeID")
	.dwattr $C$DW$7, DW_AT_location[DW_OP_addr _CanbnodeID]
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$7, DW_AT_external

	.global	_timer_interrupt
_timer_interrupt:	.usect	".ebss",1,1,0
$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("timer_interrupt")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_timer_interrupt")
	.dwattr $C$DW$8, DW_AT_location[DW_OP_addr _timer_interrupt]
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("canInit")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_canInit")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$33)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$9


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("setState")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_setState")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$33)

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$49)

	.dwendtag $C$DW$13

	.global	_inputs
_inputs:	.usect	".ebss",1,1,0
$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("inputs")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_inputs")
	.dwattr $C$DW$16, DW_AT_location[DW_OP_addr _inputs]
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$16, DW_AT_external

	.global	_CananodeID
_CananodeID:	.usect	".ebss",1,1,0
$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("CananodeID")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_CananodeID")
	.dwattr $C$DW$17, DW_AT_location[DW_OP_addr _CananodeID]
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$17, DW_AT_external

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("ObjDict_Data")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_ObjDict_Data")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external

$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("CanaObjDict_Data")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_CanaObjDict_Data")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/canpen.if F:/iECHO_LASER_cut/realease/canpen.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\135402 
	.sect	".text"
	.clink
	.global	_canopeninit

$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("canopeninit")
	.dwattr $C$DW$20, DW_AT_low_pc(_canopeninit)
	.dwattr $C$DW$20, DW_AT_high_pc(0x00)
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_canopeninit")
	.dwattr $C$DW$20, DW_AT_external
	.dwattr $C$DW$20, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/driver/canpen.c")
	.dwattr $C$DW$20, DW_AT_TI_begin_line(0x72)
	.dwattr $C$DW$20, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$20, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 115,column 1,is_stmt,address _canopeninit,isa 0

	.dwfde $C$DW$CIE, _canopeninit
$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_name("bitrate")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_bitrate")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg0]

$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_name("canAnodeid")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_canAnodeid")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg12]

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_name("canBnodeid")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_canBnodeid")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 114 | void canopeninit(uint32_t bitrate,unsigned char canAnodeid,unsigned cha
;     | r canBnodeid) // ¶Ô delta µç»ú, Ö»¶Ô canb ³õÊ¼»¯£¬  ³õÊ¼»¯ CanOpen     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canopeninit                  FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_canopeninit:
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
;* AR3   assigned to _bitrate
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("bitrate")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_bitrate")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$24, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _canAnodeid
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("canAnodeid")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_canAnodeid")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _canBnodeid
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("canBnodeid")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_canBnodeid")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 116 | #define CANA    1                                                      
; 117 | #define CANB    0                                                      
;----------------------------------------------------------------------
        MOVZ      AR1,AR5               ; [CPU_] |115| 
        MOVZ      AR2,AR4               ; [CPU_] |115| 
        MOVL      XAR3,ACC              ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 118,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | canInit(CANA,&CanaObjDict_Data,bitrate);   // messBuf Ê×Î²Ö¸ÕëÏàµÈ, Ö¸Ï
;     | òÆðÊ¼µØÖ·,data »Øµ÷º¯Êý  ÉèÖÃ                                          
;----------------------------------------------------------------------
        MOVB      XAR5,#1               ; [CPU_] |118| 
        MOVL      XAR4,#_CanaObjDict_Data ; [CPU_U] |118| 
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_name("_canInit")
	.dwattr $C$DW$27, DW_AT_TI_call

        LCR       #_canInit             ; [CPU_] |118| 
        ; call occurs [#_canInit] ; [] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 119,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | canInit(CANB,&ObjDict_Data,bitrate);   // // messBuf Ê×Î²Ö¸ÕëÏàµÈ, Ö¸Ïò
;     | ÆðÊ¼µØÖ·,data »Øµ÷º¯Êý  ÉèÖÃ                                           
; 120 |       #undef  CANA                                                     
; 121 |       #undef  CANB                                                     
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |119| 
        MOVL      XAR4,#_ObjDict_Data   ; [CPU_U] |119| 
        MOVL      ACC,XAR3              ; [CPU_] |119| 
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_name("_canInit")
	.dwattr $C$DW$28, DW_AT_TI_call

        LCR       #_canInit             ; [CPU_] |119| 
        ; call occurs [#_canInit] ; [] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 122,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | initTimer(1);                      // CANA Æô¶¯ bAlarmChkStart+1 ¶øÒÓ.
;     |  Start timer for the CANopen stack                                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |122| 
$C$DW$29	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$29, DW_AT_low_pc(0x00)
	.dwattr $C$DW$29, DW_AT_name("_initTimer")
	.dwattr $C$DW$29, DW_AT_TI_call

        LCR       #_initTimer           ; [CPU_] |122| 
        ; call occurs [#_initTimer] ; [] |122| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 123,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | initTimer(0);                      // CANB Æô¶¯ bAlarmChkStart+1 ¶øÒÓ.
;     |  Start timer for the CANopen stack                                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |123| 
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_name("_initTimer")
	.dwattr $C$DW$30, DW_AT_TI_call

        LCR       #_initTimer           ; [CPU_] |123| 
        ; call occurs [#_initTimer] ; [] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 124,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | CananodeID = canAnodeid;                      // µ½È«¾Ö±äÁ¿ CananodeID
;     | ÖÐ , Read node ID first,                                               
;----------------------------------------------------------------------
        MOVW      DP,#_CananodeID       ; [CPU_U] 
        MOV       @_CananodeID,AR2      ; [CPU_] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 125,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | setNodeId (&CanaObjDict_Data, CananodeID); // CANa                     
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanaObjDict_Data ; [CPU_U] |125| 
        MOV       AL,@_CananodeID       ; [CPU_] |125| 
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_name("_setNodeId")
	.dwattr $C$DW$31, DW_AT_TI_call

        LCR       #_setNodeId           ; [CPU_] |125| 
        ; call occurs [#_setNodeId] ; [] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 126,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | CanbnodeID = canBnodeid;                              // µ½È«¾Ö±äÁ¿ Can
;     | bnodeID ÖÐ, Read node ID first,                                        
;----------------------------------------------------------------------
        MOVW      DP,#_CanbnodeID       ; [CPU_U] 
        MOV       @_CanbnodeID,AR1      ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 127,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | setNodeId (&ObjDict_Data, CanbnodeID); // CANb                         
; 128 | //--- ÉèÖÃ Í¬²½ÐÅºÅ 3ms, Ö»Éè host, slave ²»ÐèÒªÉèÖÃ, canb ÊÇÖ÷Õ¾ ---  
;----------------------------------------------------------------------
        MOVL      XAR4,#_ObjDict_Data   ; [CPU_U] |127| 
        MOV       AL,@_CanbnodeID       ; [CPU_] |127| 
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_name("_setNodeId")
	.dwattr $C$DW$32, DW_AT_TI_call

        LCR       #_setNodeId           ; [CPU_] |127| 
        ; call occurs [#_setNodeId] ; [] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 129,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | *ObjDict_Data.Sync_Cycle_Period = 0x03;       //ÉèÖÃ syn ÖÜÆÚ          
;----------------------------------------------------------------------
        MOVW      DP,#_ObjDict_Data+5910 ; [CPU_U] 
        MOVL      XAR4,@_ObjDict_Data+5910 ; [CPU_] |129| 
        MOVB      ACC,#3                ; [CPU_] |129| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 130,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | *ObjDict_Data.COB_ID_Sync = (*ObjDict_Data.COB_ID_Sync & 0x40000000uL);
;     |  // Æô¶¯ syn                                                           
; 132 | // ×¢: Ö÷»úÃ»ÓÐ ×´Ì¬ µÄÏÞÖ¹                                            
;----------------------------------------------------------------------
        MOVL      XAR4,@_ObjDict_Data+5908 ; [CPU_] |130| 
        AND       *+XAR4[0],#0          ; [CPU_] |130| 
        AND       *+XAR4[1],#16384      ; [CPU_] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 133,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | setState(&CanaObjDict_Data, Initialisation);  // CANa  ÉèÎª³õÊ¼×´Ì¬, ²¢
;     |  Í¨±¨½Úµã´Ó³õÊ¼»¯Ì¬½øÈëÅäÖÃÌ¬, Ã¶¾ÙÁ¿ Initialisation, Init the state , 
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |133| 
        MOVL      XAR4,#_CanaObjDict_Data ; [CPU_U] |133| 
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_name("_setState")
	.dwattr $C$DW$33, DW_AT_TI_call

        LCR       #_setState            ; [CPU_] |133| 
        ; call occurs [#_setState] ; [] |133| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 134,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | setState(&ObjDict_Data, Initialisation);      // CANb  ÉèÎª³õÊ¼×´Ì¬, ²¢
;     |  Í¨±¨½Úµã´Ó³õÊ¼»¯Ì¬½øÈëÅäÖÃÌ¬, Ã¶¾ÙÁ¿ Initialisation, Init the state , 
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |134| 
        MOVL      XAR4,#_ObjDict_Data   ; [CPU_U] |134| 
$C$DW$34	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$34, DW_AT_low_pc(0x00)
	.dwattr $C$DW$34, DW_AT_name("_setState")
	.dwattr $C$DW$34, DW_AT_TI_call

        LCR       #_setState            ; [CPU_] |134| 
        ; call occurs [#_setState] ; [] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/driver/canpen.c",line 136,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$35	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$35, DW_AT_low_pc(0x00)
	.dwattr $C$DW$35, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$20, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/driver/canpen.c")
	.dwattr $C$DW$20, DW_AT_TI_end_line(0x88)
	.dwattr $C$DW$20, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$20

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_initTimer
	.global	_setNodeId
	.global	_canInit
	.global	_setState
	.global	_ObjDict_Data
	.global	_CanaObjDict_Data

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$36	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$36, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$36, DW_AT_const_value(0x00)

$C$DW$37	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$37, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$37, DW_AT_const_value(0x01)

$C$DW$38	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$38, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$38, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$39	.dwtag  DW_TAG_member
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$39, DW_AT_name("cob_id")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$39, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$39, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$40	.dwtag  DW_TAG_member
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$40, DW_AT_name("rtr")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$40, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$40, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$41	.dwtag  DW_TAG_member
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$41, DW_AT_name("len")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$41, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$41, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$42	.dwtag  DW_TAG_member
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$42, DW_AT_name("data")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$42, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$42, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("Message")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$43	.dwtag  DW_TAG_member
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$43, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$43, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$43, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$44	.dwtag  DW_TAG_member
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$44, DW_AT_name("csSDO")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$44, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$44, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$45	.dwtag  DW_TAG_member
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$45, DW_AT_name("csEmergency")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$45, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$45, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$46	.dwtag  DW_TAG_member
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$46, DW_AT_name("csSYNC")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$46, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$46, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$47	.dwtag  DW_TAG_member
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$47, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$47, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$47, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$48	.dwtag  DW_TAG_member
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$48, DW_AT_name("csPDO")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$48, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$48, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$49	.dwtag  DW_TAG_member
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$49, DW_AT_name("csLSS")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$49, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$49, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$50	.dwtag  DW_TAG_member
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$50, DW_AT_name("errCode")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$50, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$50, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$51	.dwtag  DW_TAG_member
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$51, DW_AT_name("errRegMask")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$51, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$51, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$52, DW_AT_name("active")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$53	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$53, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$33)

$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$33)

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
$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$33)

$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$6)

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
$C$DW$59	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$33)

$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$6)

$C$DW$61	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$49)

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
$C$DW$62	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$33)

$C$DW$63	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$11)

$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$6)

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
$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$33)

$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$6)

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$11)

$C$DW$68	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$6)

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
$C$DW$69	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$69, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$70	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$70)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$71	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$71, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$72	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$72, DW_AT_upper_bound(0x1ff)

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

$C$DW$73	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$73)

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
$C$DW$74	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$6)

$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$3)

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
$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$33)

$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$28)

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$6)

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
$C$DW$79	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$79, DW_AT_name("Error_free")
	.dwattr $C$DW$79, DW_AT_const_value(0x00)

$C$DW$80	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$80, DW_AT_name("Error_occurred")
	.dwattr $C$DW$80, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$81	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$81, DW_AT_name("Initialisation")
	.dwattr $C$DW$81, DW_AT_const_value(0x00)

$C$DW$82	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$82, DW_AT_name("Disconnected")
	.dwattr $C$DW$82, DW_AT_const_value(0x01)

$C$DW$83	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$83, DW_AT_name("Connecting")
	.dwattr $C$DW$83, DW_AT_const_value(0x02)

$C$DW$84	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$84, DW_AT_name("Preparing")
	.dwattr $C$DW$84, DW_AT_const_value(0x02)

$C$DW$85	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$85, DW_AT_name("Stopped")
	.dwattr $C$DW$85, DW_AT_const_value(0x04)

$C$DW$86	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$86, DW_AT_name("Operational")
	.dwattr $C$DW$86, DW_AT_const_value(0x05)

$C$DW$87	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$87, DW_AT_name("Pre_operational")
	.dwattr $C$DW$87, DW_AT_const_value(0x7f)

$C$DW$88	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$88, DW_AT_name("Unknown_state")
	.dwattr $C$DW$88, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$89	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$89, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$90, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$91, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$92, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$93, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$94, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$95, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$96	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$96)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$97, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$98, DW_AT_name("objdict")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$99, DW_AT_name("PDO_status")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$100, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$101, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$102, DW_AT_name("sendTimer")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$103, DW_AT_name("firstIndex")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$104, DW_AT_name("lastIndex")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$105, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$106, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$107, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$108, DW_AT_name("transfers")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$109, DW_AT_name("nodeState")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$110, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$111, DW_AT_name("initialisation")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$112, DW_AT_name("preOperational")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$113, DW_AT_name("operational")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$114, DW_AT_name("stopped")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$115, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$116, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$117, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$118, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$119, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$120, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$122, DW_AT_name("heartbeatError")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$123, DW_AT_name("NMTable")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$124, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$125, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$126, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$127, DW_AT_name("nodeguardError")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$128, DW_AT_name("GuardTime")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$129, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$130, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$131, DW_AT_name("syncTimer")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$132, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$133, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$134, DW_AT_name("post_sync")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$135, DW_AT_name("post_TPDO")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$136, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$137, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$138, DW_AT_name("toggle")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$139, DW_AT_name("canHandle")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$140, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$141, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$142, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$143, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$144, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$145, DW_AT_name("dcf_status")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$146, DW_AT_name("dcf_size")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$147, DW_AT_name("dcf_data")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$148, DW_AT_name("error_state")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$149, DW_AT_name("error_history_size")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$150, DW_AT_name("error_number")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$151, DW_AT_name("error_first_element")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$152, DW_AT_name("error_register")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$153, DW_AT_name("error_cobid")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$154, DW_AT_name("error_data")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$155, DW_AT_name("post_emcy")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$156, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$157, DW_AT_name("event_timer")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$158, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$159, DW_AT_name("last_message")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$160, DW_AT_name("CliServNbr")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$161, DW_AT_name("whoami")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$162, DW_AT_name("state")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$163, DW_AT_name("toggle")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$164, DW_AT_name("abortCode")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$165, DW_AT_name("index")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$166, DW_AT_name("subIndex")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$167, DW_AT_name("count")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$168, DW_AT_name("offset")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$169, DW_AT_name("data")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$170, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$171, DW_AT_name("blksize")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$172, DW_AT_name("ackseq")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$173, DW_AT_name("objsize")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$174, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$175, DW_AT_name("seqno")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$176, DW_AT_name("endfield")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$177, DW_AT_name("rxstep")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$178, DW_AT_name("tmpData")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$179, DW_AT_name("dataType")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$180, DW_AT_name("timer")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$181, DW_AT_name("Callback")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$182	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$182, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$183, DW_AT_name("pSubindex")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$184, DW_AT_name("bSubCount")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$185, DW_AT_name("index")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$186	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$186)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$187	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$11)

$C$DW$188	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$57)

$C$DW$189	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$76)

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
$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$190, DW_AT_name("bAccessType")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$191, DW_AT_name("bDataType")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$192, DW_AT_name("size")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$193, DW_AT_name("pObject")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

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

$C$DW$194	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$194, DW_AT_name("AL")
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg0]

$C$DW$195	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$195, DW_AT_name("AH")
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg1]

$C$DW$196	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$196, DW_AT_name("PL")
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg2]

$C$DW$197	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$197, DW_AT_name("PH")
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg3]

$C$DW$198	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$198, DW_AT_name("SP")
	.dwattr $C$DW$198, DW_AT_location[DW_OP_reg20]

$C$DW$199	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$199, DW_AT_name("XT")
	.dwattr $C$DW$199, DW_AT_location[DW_OP_reg21]

$C$DW$200	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$200, DW_AT_name("T")
	.dwattr $C$DW$200, DW_AT_location[DW_OP_reg22]

$C$DW$201	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$201, DW_AT_name("ST0")
	.dwattr $C$DW$201, DW_AT_location[DW_OP_reg23]

$C$DW$202	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$202, DW_AT_name("ST1")
	.dwattr $C$DW$202, DW_AT_location[DW_OP_reg24]

$C$DW$203	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$203, DW_AT_name("PC")
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg25]

$C$DW$204	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$204, DW_AT_name("RPC")
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg26]

$C$DW$205	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$205, DW_AT_name("FP")
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg28]

$C$DW$206	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$206, DW_AT_name("DP")
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg29]

$C$DW$207	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$207, DW_AT_name("SXM")
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg30]

$C$DW$208	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$208, DW_AT_name("PM")
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg31]

$C$DW$209	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$209, DW_AT_name("OVM")
	.dwattr $C$DW$209, DW_AT_location[DW_OP_regx 0x20]

$C$DW$210	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$210, DW_AT_name("PAGE0")
	.dwattr $C$DW$210, DW_AT_location[DW_OP_regx 0x21]

$C$DW$211	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$211, DW_AT_name("AMODE")
	.dwattr $C$DW$211, DW_AT_location[DW_OP_regx 0x22]

$C$DW$212	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$212, DW_AT_name("INTM")
	.dwattr $C$DW$212, DW_AT_location[DW_OP_regx 0x23]

$C$DW$213	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$213, DW_AT_name("IFR")
	.dwattr $C$DW$213, DW_AT_location[DW_OP_regx 0x24]

$C$DW$214	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$214, DW_AT_name("IER")
	.dwattr $C$DW$214, DW_AT_location[DW_OP_regx 0x25]

$C$DW$215	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$215, DW_AT_name("V")
	.dwattr $C$DW$215, DW_AT_location[DW_OP_regx 0x26]

$C$DW$216	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$216, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$216, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$217	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$217, DW_AT_name("VOL")
	.dwattr $C$DW$217, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$218	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$218, DW_AT_name("AR0")
	.dwattr $C$DW$218, DW_AT_location[DW_OP_reg4]

$C$DW$219	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$219, DW_AT_name("XAR0")
	.dwattr $C$DW$219, DW_AT_location[DW_OP_reg5]

$C$DW$220	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$220, DW_AT_name("AR1")
	.dwattr $C$DW$220, DW_AT_location[DW_OP_reg6]

$C$DW$221	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$221, DW_AT_name("XAR1")
	.dwattr $C$DW$221, DW_AT_location[DW_OP_reg7]

$C$DW$222	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$222, DW_AT_name("AR2")
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg8]

$C$DW$223	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$223, DW_AT_name("XAR2")
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg9]

$C$DW$224	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$224, DW_AT_name("AR3")
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg10]

$C$DW$225	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$225, DW_AT_name("XAR3")
	.dwattr $C$DW$225, DW_AT_location[DW_OP_reg11]

$C$DW$226	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$226, DW_AT_name("AR4")
	.dwattr $C$DW$226, DW_AT_location[DW_OP_reg12]

$C$DW$227	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$227, DW_AT_name("XAR4")
	.dwattr $C$DW$227, DW_AT_location[DW_OP_reg13]

$C$DW$228	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$228, DW_AT_name("AR5")
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg14]

$C$DW$229	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$229, DW_AT_name("XAR5")
	.dwattr $C$DW$229, DW_AT_location[DW_OP_reg15]

$C$DW$230	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$230, DW_AT_name("AR6")
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg16]

$C$DW$231	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$231, DW_AT_name("XAR6")
	.dwattr $C$DW$231, DW_AT_location[DW_OP_reg17]

$C$DW$232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$232, DW_AT_name("AR7")
	.dwattr $C$DW$232, DW_AT_location[DW_OP_reg18]

$C$DW$233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$233, DW_AT_name("XAR7")
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg19]

$C$DW$234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$234, DW_AT_name("R0HL")
	.dwattr $C$DW$234, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$235, DW_AT_name("R0H")
	.dwattr $C$DW$235, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$236, DW_AT_name("R1HL")
	.dwattr $C$DW$236, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$237, DW_AT_name("R1H")
	.dwattr $C$DW$237, DW_AT_location[DW_OP_regx 0x30]

$C$DW$238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$238, DW_AT_name("R2HL")
	.dwattr $C$DW$238, DW_AT_location[DW_OP_regx 0x33]

$C$DW$239	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$239, DW_AT_name("R2H")
	.dwattr $C$DW$239, DW_AT_location[DW_OP_regx 0x34]

$C$DW$240	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$240, DW_AT_name("R3HL")
	.dwattr $C$DW$240, DW_AT_location[DW_OP_regx 0x37]

$C$DW$241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$241, DW_AT_name("R3H")
	.dwattr $C$DW$241, DW_AT_location[DW_OP_regx 0x38]

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("R4HL")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("R4H")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("R5HL")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("R5H")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_regx 0x40]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("R6HL")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_regx 0x43]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("R6H")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_regx 0x44]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("R7HL")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_regx 0x47]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("R7H")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_regx 0x48]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("RBL")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_regx 0x49]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("RB")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("STFL")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_regx 0x27]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("STF")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_regx 0x28]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

