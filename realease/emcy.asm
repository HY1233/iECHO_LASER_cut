;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:04 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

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
	.dwattr $C$DW$4, DW_AT_name("RegisterSetODentryCallBack")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_RegisterSetODentryCallBack")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$33)

$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$11)

$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$6)

$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$74)

	.dwendtag $C$DW$4


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("memcpy")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$3)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$106)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$107)

	.dwendtag $C$DW$9

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/emcy.if F:/iECHO_LASER_cut/realease/emcy.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\241242 
	.sect	".text"
	.clink
	.global	_OnNumberOfErrorsUpdate

$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("OnNumberOfErrorsUpdate")
	.dwattr $C$DW$13, DW_AT_low_pc(_OnNumberOfErrorsUpdate)
	.dwattr $C$DW$13, DW_AT_high_pc(0x00)
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_OnNumberOfErrorsUpdate")
	.dwattr $C$DW$13, DW_AT_external
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$13, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$13, DW_AT_TI_begin_line(0x3b)
	.dwattr $C$DW$13, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$13, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 60,column 1,is_stmt,address _OnNumberOfErrorsUpdate,isa 0

	.dwfde $C$DW$CIE, _OnNumberOfErrorsUpdate
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_name("d")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$14, DW_AT_location[DW_OP_reg12]

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_name("unsused_indextable")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_unsused_indextable")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg14]

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_name("unsused_bSubindex")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_unsused_bSubindex")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  59 | UNS32 OnNumberOfErrorsUpdate(CO_Data* d, const indextable * unsused_ind
;     | extable, UNS8 unsused_bSubindex)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OnNumberOfErrorsUpdate       FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_OnNumberOfErrorsUpdate:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _d
$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("d")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$17, DW_AT_location[DW_OP_reg2]

;* AR6   assigned to _index
$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("index")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
;  61 | UNS8 index;                                                            
;  62 | // if 0, reset Pre-defined Error Field                                 
;  63 | // else, don't change and give an abort message (eeror code: 0609 0030h
;     | )                                                                      
;----------------------------------------------------------------------
        MOVL      P,XAR4                ; [CPU_] |60| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 64,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  64 | if (*d->error_number == 0)                                             
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |64| 
        ADD       ACC,#1485 << 2        ; [CPU_] |64| 
        MOVL      XAR4,ACC              ; [CPU_] |64| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |64| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |64| 
        B         $C$L3,NEQ             ; [CPU_] |64| 
        ; branchcc occurs ; [] |64| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 65,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
;  65 | for (index = 0; index < d->error_history_size; ++index)                
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |65| 
        CLRC      SXM                   ; [CPU_] 
        B         $C$L2,UNC             ; [CPU_] |65| 
        ; branch occurs ; [] |65| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 66,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | *(d->error_first_element + index) = 0;          /* clear all the fields
;     |  in Pre-defined Error Field (1003h) */                                 
;  67 | else                                                                   
;  68 | ;// abort message                                                      
;----------------------------------------------------------------------
        MOVZ      AR7,AR6               ; [CPU_] |66| 
        MOVL      ACC,P                 ; [CPU_] |66| 
        ADD       ACC,#2971 << 1        ; [CPU_] |66| 
        MOVL      XAR4,ACC              ; [CPU_] |66| 
        MOV       ACC,AR7 << 1          ; [CPU_] |66| 
        MOVB      XAR7,#0               ; [CPU_] |66| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |66| 
        MOVL      XAR5,ACC              ; [CPU_] |66| 
        MOVL      *+XAR5[0],XAR7        ; [CPU_] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 65,column 50,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |65| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 65,column 19,is_stmt,isa 0
        MOVL      ACC,P                 ; [CPU_] |65| 
        ADD       ACC,#5939 << 0        ; [CPU_] |65| 
        MOVL      XAR4,ACC              ; [CPU_] |65| 
        MOV       AL,AR6                ; [CPU_] |65| 
        CMP       AL,*+XAR4[0]          ; [CPU_] |65| 
        B         $C$L1,LO              ; [CPU_] |65| 
        ; branchcc occurs ; [] |65| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 69,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  69 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 70,column 1,is_stmt,isa 0
$C$DW$19	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$19, DW_AT_low_pc(0x00)
	.dwattr $C$DW$19, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$13, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$13, DW_AT_TI_end_line(0x46)
	.dwattr $C$DW$13, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$13

	.sect	".text"
	.clink
	.global	_emergencyInit

$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("emergencyInit")
	.dwattr $C$DW$20, DW_AT_low_pc(_emergencyInit)
	.dwattr $C$DW$20, DW_AT_high_pc(0x00)
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_emergencyInit")
	.dwattr $C$DW$20, DW_AT_external
	.dwattr $C$DW$20, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$20, DW_AT_TI_begin_line(0x4d)
	.dwattr $C$DW$20, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$20, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 78,column 1,is_stmt,address _emergencyInit,isa 0

	.dwfde $C$DW$CIE, _emergencyInit
$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_name("d")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  77 | void emergencyInit(CO_Data* d) /*  OnNumberOfErrorsUpdate 函数  */     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _emergencyInit                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_emergencyInit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _d
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("d")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg8]

        MOVL      XAR2,XAR4             ; [CPU_] |78| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 79,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  79 | RegisterSetODentryCallBack(d, 0x1003, 0x00, &OnNumberOfErrorsUpdate); /
;     | *setODentry-1003 回调 OnNumberOfErrorsUpdate  设置( 注册) 回调函数 ,Pre
;     | -define 错误场--数组 */                                                
;----------------------------------------------------------------------
        MOV       AL,#4099              ; [CPU_] |79| 
        MOVL      XAR5,#_OnNumberOfErrorsUpdate ; [CPU_U] |79| 
        MOVB      AH,#0                 ; [CPU_] |79| 
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_name("_RegisterSetODentryCallBack")
	.dwattr $C$DW$23, DW_AT_TI_call

        LCR       #_RegisterSetODentryCallBack ; [CPU_] |79| 
        ; call occurs [#_RegisterSetODentryCallBack] ; [] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 81,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  81 | *d->error_number = 0;                                                  
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |81| 
        ADD       ACC,#1485 << 2        ; [CPU_] |81| 
        MOVL      XAR4,ACC              ; [CPU_] |81| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |81| 
        MOV       *+XAR4[0],#0          ; [CPU_] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 82,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$20, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$20, DW_AT_TI_end_line(0x52)
	.dwattr $C$DW$20, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$20

	.sect	".text"
	.clink
	.global	_emergencyStop

$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("emergencyStop")
	.dwattr $C$DW$25, DW_AT_low_pc(_emergencyStop)
	.dwattr $C$DW$25, DW_AT_high_pc(0x00)
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_emergencyStop")
	.dwattr $C$DW$25, DW_AT_external
	.dwattr $C$DW$25, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$25, DW_AT_TI_begin_line(0x59)
	.dwattr $C$DW$25, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$25, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 90,column 1,is_stmt,address _emergencyStop,isa 0

	.dwfde $C$DW$CIE, _emergencyStop
$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_name("d")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  89 | void emergencyStop(CO_Data* d) /* 空函数 */                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _emergencyStop                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_emergencyStop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 92,column 1,is_stmt,isa 0
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$25, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$25, DW_AT_TI_end_line(0x5c)
	.dwattr $C$DW$25, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$25

	.sect	".text"
	.clink
	.global	_sendEMCY

$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("sendEMCY")
	.dwattr $C$DW$28, DW_AT_low_pc(_sendEMCY)
	.dwattr $C$DW$28, DW_AT_high_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_sendEMCY")
	.dwattr $C$DW$28, DW_AT_external
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$28, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$28, DW_AT_TI_begin_line(0x66)
	.dwattr $C$DW$28, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$28, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 103,column 1,is_stmt,address _sendEMCY,isa 0

	.dwfde $C$DW$CIE, _sendEMCY
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_name("d")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg12]

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_name("errCode")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg0]

$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_name("errRegister")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_errRegister")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg1]

$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_name("Specific")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_Specific")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_reg14]

$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_name("SpecificLength")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_SpecificLength")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$33, DW_AT_location[DW_OP_breg20 -19]

;----------------------------------------------------------------------
; 102 | UNS8 sendEMCY(CO_Data* d, UNS16 errCode, UNS8 errRegister, const void *
;     | Specific, UNS8 SpecificLength)                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sendEMCY                     FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 11 Auto,  4 SOE     *
;***************************************************************

_sendEMCY:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -18
;* AR3   assigned to _d
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("d")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$34, DW_AT_location[DW_OP_reg10]

;* AR6   assigned to _errCode
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("errCode")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg16]

;* PL    assigned to _errRegister
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("errRegister")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_errRegister")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg2]

;* AR5   assigned to _Specific
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("Specific")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_Specific")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg14]

;* AR1   assigned to _SpecificLength
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("SpecificLength")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_SpecificLength")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg6]

$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("m")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 104 | Message m;                                                             
; 106 | MSG_WAR(0x3051, "sendEMCY", 0);                                        
;----------------------------------------------------------------------
        MOVL      XAR3,XAR4             ; [CPU_] |103| 
        MOV       PL,AH                 ; [CPU_] |103| 
        MOVZ      AR6,AL                ; [CPU_] |103| 
        MOVZ      AR1,*-SP[19]          ; [CPU_] |103| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 108,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | m.cob_id = (UNS16)(*(UNS32*)d->error_cobid);                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |108| 
        ADD       ACC,#2973 << 1        ; [CPU_] |108| 
        MOVL      XAR4,ACC              ; [CPU_] |108| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |108| 
        MOV       AL,*XAR7              ; [CPU_] |108| 
        MOV       *-SP[11],AL           ; [CPU_] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 109,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | m.rtr = NOT_A_REQUEST;                                                 
;----------------------------------------------------------------------
        MOV       *-SP[10],#0           ; [CPU_] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | m.Data[0] = errCode & 0xFF;        /* LSB */                           
;----------------------------------------------------------------------
        AND       AL,AR6,#0x00ff        ; [CPU_] |110| 
        MOV       *-SP[8],AL            ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 111,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | m.Data[1] = (errCode >> 8) & 0xFF; /* MSB */                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |111| 
        SUBB      XAR4,#8               ; [CPU_U] |111| 
        MOVZ      AR4,AR4               ; [CPU_] |111| 
        MOV       AL,AR6                ; [CPU_] |111| 
        LSR       AL,8                  ; [CPU_] |111| 
        MOV       *+XAR4[1],AL          ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | m.Data[2] = errRegister;                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |112| 
        SUBB      XAR4,#8               ; [CPU_U] |112| 
        MOVZ      AR4,AR4               ; [CPU_] |112| 
        MOV       *+XAR4[2],P           ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 114,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | if(Specific==NULL)                                                     
; 116 |   m.Data[3] = 0;                /* Manufacturer specific Error Field om
;     | itted */                                                               
; 117 |   m.Data[4] = 0;                                                       
; 118 |   m.Data[5] = 0;                                                       
; 119 |   m.Data[6] = 0;                                                       
; 120 |   m.Data[7] = 0;                                                       
; 121 |   SpecificLength = 5;                                                  
; 123 | else                                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] 
        B         $C$L5,EQ              ; [CPU_] |114| 
        ; branchcc occurs ; [] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 125,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | if(SpecificLength>5) SpecificLength = 5;                               
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#5                 ; [CPU_] |125| 
        B         $C$L4,LOS             ; [CPU_] |125| 
        ; branchcc occurs ; [] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 125,column 32,is_stmt,isa 0
        MOVB      XAR1,#5               ; [CPU_] |125| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 126,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | memcpy(&m.Data[3],Specific,SpecificLength);                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |126| 
        SUBB      XAR4,#8               ; [CPU_U] |126| 
        MOVZ      AR4,AR4               ; [CPU_] |126| 
        MOVU      ACC,AR1               ; [CPU_] |126| 
        ADDB      XAR4,#3               ; [CPU_] |126| 
$C$DW$40	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$40, DW_AT_low_pc(0x00)
	.dwattr $C$DW$40, DW_AT_name("_memcpy")
	.dwattr $C$DW$40, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |126| 
        ; call occurs [#_memcpy] ; [] |126| 
        B         $C$L6,UNC             ; [CPU_] |126| 
        ; branch occurs ; [] |126| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 116,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |116| 
        SUBB      XAR4,#8               ; [CPU_U] |116| 
        MOVZ      AR4,AR4               ; [CPU_] |116| 
        MOV       *+XAR4[3],#0          ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 117,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |117| 
        SUBB      XAR4,#8               ; [CPU_U] |117| 
        MOVZ      AR4,AR4               ; [CPU_] |117| 
        MOV       *+XAR4[4],#0          ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 118,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |118| 
        SUBB      XAR4,#8               ; [CPU_U] |118| 
        MOVZ      AR4,AR4               ; [CPU_] |118| 
        MOV       *+XAR4[5],#0          ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 119,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |119| 
        SUBB      XAR4,#8               ; [CPU_U] |119| 
        MOVZ      AR4,AR4               ; [CPU_] |119| 
        MOV       *+XAR4[6],#0          ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 120,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |120| 
        SUBB      XAR4,#8               ; [CPU_U] |120| 
        MOVZ      AR4,AR4               ; [CPU_] |120| 
        MOV       *+XAR4[7],#0          ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 121,column 4,is_stmt,isa 0
        MOVB      XAR1,#5               ; [CPU_] |121| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 128,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | m.len = SpecificLength + 3;                                            
; 129 | //      m.timevalue = 0;        // 无超时设置                          
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |128| 
        ADD       AL,AR1                ; [CPU_] |128| 
        MOV       *-SP[9],AL            ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 130,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | return canSend(d->canHandle,&m);        // sendEMCY 无超时设置         
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |130| 
        ADD       ACC,#5921 << 0        ; [CPU_] |130| 
        MOVL      XAR4,ACC              ; [CPU_] |130| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |130| 
        MOVZ      AR4,SP                ; [CPU_] |130| 
        SUBB      XAR4,#11              ; [CPU_U] |130| 
        MOVZ      AR4,AR4               ; [CPU_] |130| 
$C$DW$41	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$41, DW_AT_low_pc(0x00)
	.dwattr $C$DW$41, DW_AT_name("_canSend")
	.dwattr $C$DW$41, DW_AT_TI_call

        LCR       #_canSend             ; [CPU_] |130| 
        ; call occurs [#_canSend] ; [] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 131,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$42	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$42, DW_AT_low_pc(0x00)
	.dwattr $C$DW$42, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$28, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$28, DW_AT_TI_end_line(0x83)
	.dwattr $C$DW$28, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$28

	.sect	".text"
	.clink
	.global	_EMCY_setError

$C$DW$43	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$43, DW_AT_name("EMCY_setError")
	.dwattr $C$DW$43, DW_AT_low_pc(_EMCY_setError)
	.dwattr $C$DW$43, DW_AT_high_pc(0x00)
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_EMCY_setError")
	.dwattr $C$DW$43, DW_AT_external
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$43, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$43, DW_AT_TI_begin_line(0x8d)
	.dwattr $C$DW$43, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$43, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 142,column 1,is_stmt,address _EMCY_setError,isa 0

	.dwfde $C$DW$CIE, _EMCY_setError
$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_name("d")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg12]

$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_name("errCode")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg0]

$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_name("errRegMask")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg1]

$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_name("addInfo")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_addInfo")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 141 | UNS8 EMCY_setError(CO_Data* d, UNS16 errCode, UNS8 errRegMask, UNS16 ad
;     | dInfo)                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EMCY_setError                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_EMCY_setError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* PL    assigned to _d
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("d")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _errCode
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("errCode")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg18]

;* AR0   assigned to _errRegMask
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("errRegMask")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg4]

;* AR5   assigned to _addInfo
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("addInfo")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_addInfo")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg14]

;* T     assigned to _index
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("index")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_reg22]

;* AR0   assigned to _errRegister_tmp
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("errRegister_tmp")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_errRegister_tmp")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg4]

;----------------------------------------------------------------------
; 143 | UNS8 index;                                                            
; 144 | UNS8 errRegister_tmp;                                                  
;----------------------------------------------------------------------
        MOVZ      AR0,AH                ; [CPU_] |142| 
        MOVZ      AR7,AL                ; [CPU_] |142| 
        MOVL      P,XAR4                ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 146,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | for (index = 0; index < EMCY_MAX_ERRORS; ++index)                      
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |146| 
        MOV       AL,T                  ; [CPU_] |146| 
        CMPB      AL,#8                 ; [CPU_] |146| 
        B         $C$L10,HIS            ; [CPU_] |146| 
        ; branchcc occurs ; [] |146| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 148,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | if (d->error_data[index].errCode == errCode)            /* error alread
;     | y registered */                                                        
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |148| 
        MPYU      ACC,T,AL              ; [CPU_] |148| 
        ADDL      ACC,P                 ; [CPU_] |148| 
        ADD       ACC,#1487 << 2        ; [CPU_] |148| 
        MOVL      XAR6,ACC              ; [CPU_] |148| 
        MOVZ      AR6,*+XAR6[0]         ; [CPU_] |148| 
        MOVU      ACC,AR7               ; [CPU_] |148| 
        CMPL      ACC,XAR6              ; [CPU_] |148| 
        B         $C$L8,EQ              ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 146,column 43,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |146| 
        CMPB      AL,#8                 ; [CPU_] |146| 
        MOV       T,AL                  ; [CPU_] |146| 
        B         $C$L7,LO              ; [CPU_] |146| 
        ; branchcc occurs ; [] |146| 
        B         $C$L10,UNC            ; [CPU_] |146| 
        ; branch occurs ; [] |146| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 150,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | if (d->error_data[index].active)                                       
; 152 |         MSG_WAR(0x3052, "EMCY message already sent", 0);               
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |150| 
        MPYU      ACC,T,AL              ; [CPU_] |150| 
        ADDL      ACC,P                 ; [CPU_] |150| 
        ADD       ACC,#2975 << 1        ; [CPU_] |150| 
        MOVL      XAR6,ACC              ; [CPU_] |150| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |150| 
        B         $C$L9,EQ              ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 153,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |153| 
        B         $C$L21,UNC            ; [CPU_] |153| 
        ; branch occurs ; [] |153| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 154,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | } else d->error_data[index].active = 1;         /* set as active error
;     | */                                                                     
; 155 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |154| 
        MPYU      ACC,T,AL              ; [CPU_] |154| 
        ADDL      ACC,P                 ; [CPU_] |154| 
        ADD       ACC,#2975 << 1        ; [CPU_] |154| 
        MOVL      XAR6,ACC              ; [CPU_] |154| 
        MOVB      *+XAR6[0],#1,UNC      ; [CPU_] |154| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 159,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | if (index == EMCY_MAX_ERRORS)           /* if errCode not already regis
;     | tered */                                                               
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#8                 ; [CPU_] |159| 
        B         $C$L12,NEQ            ; [CPU_] |159| 
        ; branchcc occurs ; [] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 160,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | for (index = 0; index < EMCY_MAX_ERRORS; ++index) if (d->error_data[ind
;     | ex].active == 0) break;  /* find first inactive error */               
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |160| 
        MOV       AL,T                  ; [CPU_] |160| 
        CMPB      AL,#8                 ; [CPU_] |160| 
        B         $C$L12,HIS            ; [CPU_] |160| 
        ; branchcc occurs ; [] |160| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 160,column 91,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |160| 
        MPYU      ACC,T,AL              ; [CPU_] |160| 
        ADDL      ACC,P                 ; [CPU_] |160| 
        ADD       ACC,#2975 << 1        ; [CPU_] |160| 
        MOVL      XAR6,ACC              ; [CPU_] |160| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |160| 
        B         $C$L12,EQ             ; [CPU_] |160| 
        ; branchcc occurs ; [] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 160,column 44,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |160| 
        CMPB      AL,#8                 ; [CPU_] |160| 
        MOV       T,AL                  ; [CPU_] |160| 
        B         $C$L11,LO             ; [CPU_] |160| 
        ; branchcc occurs ; [] |160| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 162,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | if (index == EMCY_MAX_ERRORS)           /* error_data full */          
; 164 |         MSG_ERR(0x3053, " error_data full ", 0);                       
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#8                 ; [CPU_] |162| 
        B         $C$L13,NEQ            ; [CPU_] |162| 
        ; branchcc occurs ; [] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 165,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |165| 
        B         $C$L21,UNC            ; [CPU_] |165| 
        ; branch occurs ; [] |165| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 168,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | d->error_data[index].errCode = errCode;                                
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |168| 
        MPYU      ACC,T,AL              ; [CPU_] |168| 
        ADDL      ACC,P                 ; [CPU_] |168| 
        ADD       ACC,#1487 << 2        ; [CPU_] |168| 
        MOVL      XAR6,ACC              ; [CPU_] |168| 
        MOV       *+XAR6[0],AR7         ; [CPU_] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 169,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 169 | d->error_data[index].errRegMask = errRegMask;                          
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |169| 
        MPYU      ACC,T,AL              ; [CPU_] |169| 
        ADDL      ACC,P                 ; [CPU_] |169| 
        ADD       ACC,#5949 << 0        ; [CPU_] |169| 
        MOVL      XAR6,ACC              ; [CPU_] |169| 
        MOV       *+XAR6[0],AR0         ; [CPU_] |169| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | d->error_data[index].active = 1;                                       
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |170| 
        MPYU      ACC,T,AL              ; [CPU_] |170| 
        ADDL      ACC,P                 ; [CPU_] |170| 
        ADD       ACC,#2975 << 1        ; [CPU_] |170| 
        MOVL      XAR6,ACC              ; [CPU_] |170| 
        MOVB      *+XAR6[0],#1,UNC      ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 173,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 173 | d->error_state = Error_occurred;                                       
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |173| 
        ADD       ACC,#2969 << 1        ; [CPU_] |173| 
        MOVL      XAR4,ACC              ; [CPU_] |173| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |173| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 176,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | for (index = 0, errRegister_tmp = 0; index < EMCY_MAX_ERRORS; ++index) 
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |176| 
        MOVZ      AR0,T                 ; [CPU_] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 176,column 39,is_stmt,isa 0
        MOV       AH,T                  ; [CPU_] 
        CMPB      AH,#8                 ; [CPU_] |176| 
        B         $C$L16,HIS            ; [CPU_] |176| 
        ; branchcc occurs ; [] |176| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 177,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | if (d->error_data[index].active == 1) errRegister_tmp |= d->error_data[
;     | index].errRegMask;                                                     
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |177| 
        MPYU      ACC,T,AL              ; [CPU_] |177| 
        ADDL      ACC,P                 ; [CPU_] |177| 
        ADD       ACC,#2975 << 1        ; [CPU_] |177| 
        MOVL      XAR6,ACC              ; [CPU_] |177| 
        MOV       AH,*+XAR6[0]          ; [CPU_] |177| 
        CMPB      AH,#1                 ; [CPU_] |177| 
        B         $C$L15,NEQ            ; [CPU_] |177| 
        ; branchcc occurs ; [] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 177,column 41,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |177| 
        MPYU      ACC,T,AL              ; [CPU_] |177| 
        ADDL      ACC,P                 ; [CPU_] |177| 
        ADD       ACC,#5949 << 0        ; [CPU_] |177| 
        MOVL      XAR6,ACC              ; [CPU_] |177| 
        MOV       AH,AR0                ; [CPU_] |177| 
        OR        AH,*+XAR6[0]          ; [CPU_] |177| 
        MOVZ      AR0,AH                ; [CPU_] |177| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 176,column 64,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |176| 
        MOV       T,AL                  ; [CPU_] |176| 
        MOV       AH,T                  ; [CPU_] |176| 
        CMPB      AH,#8                 ; [CPU_] |176| 
        B         $C$L14,LO             ; [CPU_] |176| 
        ; branchcc occurs ; [] |176| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | *d->error_register = errRegister_tmp;                                  
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |178| 
        ADD       ACC,#743 << 3         ; [CPU_] |178| 
        MOVL      XAR4,ACC              ; [CPU_] |178| 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |178| 
        MOV       *+XAR6[0],AR0         ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 181,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | for (index = d->error_history_size - 1; index > 0; --index)            
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |181| 
        ADD       ACC,#5939 << 0        ; [CPU_] |181| 
        MOVL      XAR4,ACC              ; [CPU_] |181| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |181| 
        ADDB      AL,#-1                ; [CPU_] |181| 
        MOV       T,AL                  ; [CPU_] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 181,column 42,is_stmt,isa 0
        MOV       AH,T                  ; [CPU_] 
        B         $C$L18,EQ             ; [CPU_] |181| 
        ; branchcc occurs ; [] |181| 
        CLRC      SXM                   ; [CPU_] 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 182,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | *(d->error_first_element + index) = *(d->error_first_element + index -
;     | 1);                                                                    
;----------------------------------------------------------------------
        MOVZ      AR6,T                 ; [CPU_] |182| 
        MOVL      ACC,P                 ; [CPU_] |182| 
        ADD       ACC,#2971 << 1        ; [CPU_] |182| 
        MOVL      XAR4,ACC              ; [CPU_] |182| 
        MOV       ACC,AR6 << 1          ; [CPU_] |182| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |182| 
        SUBB      ACC,#2                ; [CPU_] |182| 
        MOVL      XAR6,ACC              ; [CPU_] |182| 
        MOVL      XAR0,*+XAR6[0]        ; [CPU_] |182| 
        MOVZ      AR6,T                 ; [CPU_] |182| 
        MOVL      ACC,P                 ; [CPU_] |182| 
        ADD       ACC,#2971 << 1        ; [CPU_] |182| 
        MOVL      XAR4,ACC              ; [CPU_] |182| 
        MOV       ACC,AR6 << 1          ; [CPU_] |182| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |182| 
        MOVL      XAR6,ACC              ; [CPU_] |182| 
        MOVL      *+XAR6[0],XAR0        ; [CPU_] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 181,column 53,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#-1                ; [CPU_] |181| 
        MOV       T,AL                  ; [CPU_] |181| 
        MOV       AH,T                  ; [CPU_] |181| 
        B         $C$L17,NEQ            ; [CPU_] |181| 
        ; branchcc occurs ; [] |181| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | *(d->error_first_element) = errCode | ((UNS32)addInfo << 16);          
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR5 << 16         ; [CPU_] |183| 
        OR        ACC,AR7               ; [CPU_] |183| 
        MOVL      XAR6,ACC              ; [CPU_] |183| 
        MOVL      ACC,P                 ; [CPU_] |183| 
        ADD       ACC,#2971 << 1        ; [CPU_] |183| 
        MOVL      XAR4,ACC              ; [CPU_] |183| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |183| 
        MOVL      *+XAR5[0],XAR6        ; [CPU_] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | if(*d->error_number < d->error_history_size) ++(*d->error_number);     
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |184| 
        ADD       ACC,#5939 << 0        ; [CPU_] |184| 
        MOVL      XAR4,ACC              ; [CPU_] |184| 
        MOVL      ACC,P                 ; [CPU_] |184| 
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |184| 
        ADD       ACC,#1485 << 2        ; [CPU_] |184| 
        MOVL      XAR4,ACC              ; [CPU_] |184| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |184| 
        MOV       AH,AR6                ; [CPU_] |184| 
        CMP       AH,*+XAR5[0]          ; [CPU_] |184| 
        B         $C$L19,LOS            ; [CPU_] |184| 
        ; branchcc occurs ; [] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 184,column 47,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | if (d->CurrentCommunicationState.csEmergency)                          
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |184| 
        ADD       ACC,#1485 << 2        ; [CPU_] |184| 
        MOVL      XAR4,ACC              ; [CPU_] |184| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |184| 
        INC       *+XAR5[0]             ; [CPU_] |184| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 188,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | return sendEMCY(d, errCode, *d->error_register, NULL, 0);              
; 189 | else return 1;                                                         
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |188| 
        ADD       ACC,#5485 << 0        ; [CPU_] |188| 
        MOVL      XAR4,ACC              ; [CPU_] |188| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |188| 
        B         $C$L20,EQ             ; [CPU_] |188| 
        ; branchcc occurs ; [] |188| 
        MOVL      ACC,P                 ; [CPU_] |188| 
        ADD       ACC,#743 << 3         ; [CPU_] |188| 
        MOVL      XAR4,ACC              ; [CPU_] |188| 
        MOV       *-SP[1],#0            ; [CPU_] |188| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |188| 
        MOV       AL,AR7                ; [CPU_] |188| 
        MOVL      XAR4,P                ; [CPU_] |188| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |188| 
        MOVB      XAR5,#0               ; [CPU_] |188| 
$C$DW$54	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$54, DW_AT_low_pc(0x00)
	.dwattr $C$DW$54, DW_AT_name("_sendEMCY")
	.dwattr $C$DW$54, DW_AT_TI_call

        LCR       #_sendEMCY            ; [CPU_] |188| 
        ; call occurs [#_sendEMCY] ; [] |188| 
        B         $C$L21,UNC            ; [CPU_] |188| 
        ; branch occurs ; [] |188| 
$C$L20:    
        MOVB      AL,#1                 ; [CPU_] |188| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 190,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$55	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$55, DW_AT_low_pc(0x00)
	.dwattr $C$DW$55, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$43, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$43, DW_AT_TI_end_line(0xbe)
	.dwattr $C$DW$43, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$43

	.sect	".text"
	.clink
	.global	_EMCY_errorRecovered

$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("EMCY_errorRecovered")
	.dwattr $C$DW$56, DW_AT_low_pc(_EMCY_errorRecovered)
	.dwattr $C$DW$56, DW_AT_high_pc(0x00)
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_EMCY_errorRecovered")
	.dwattr $C$DW$56, DW_AT_external
	.dwattr $C$DW$56, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$56, DW_AT_TI_begin_line(0xc8)
	.dwattr $C$DW$56, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$56, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 201,column 1,is_stmt,address _EMCY_errorRecovered,isa 0

	.dwfde $C$DW$CIE, _EMCY_errorRecovered
$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_name("d")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_reg12]

$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_name("errCode")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 200 | void EMCY_errorRecovered(CO_Data* d, UNS16 errCode)                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EMCY_errorRecovered          FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_EMCY_errorRecovered:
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
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("d")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg8]

;* AR7   assigned to _errCode
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("errCode")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg18]

;* T     assigned to _index
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("index")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg22]

;* AR1   assigned to _errRegister_tmp
$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("errRegister_tmp")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_errRegister_tmp")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _anyActiveError
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("anyActiveError")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_anyActiveError")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 202 | UNS8 index;                                                            
; 203 | UNS8 errRegister_tmp;                                                  
;----------------------------------------------------------------------
        MOVZ      AR7,AL                ; [CPU_] |201| 
        MOVL      XAR2,XAR4             ; [CPU_] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 204,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | UNS8 anyActiveError = 0;                                               
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 206,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 206 | for (index = 0; index < EMCY_MAX_ERRORS; ++index)                      
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |206| 
        MOV       AH,T                  ; [CPU_] |206| 
        CMPB      AH,#8                 ; [CPU_] |206| 
        B         $C$L23,HIS            ; [CPU_] |206| 
        ; branchcc occurs ; [] |206| 
        MOV       PH,#0                 ; [CPU_] |207| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 207,column 48,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | if (d->error_data[index].errCode == errCode) break;             /* find
;     |  the position of the error */                                          
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |207| 
        MPYU      ACC,T,AL              ; [CPU_] |207| 
        ADDL      ACC,XAR2              ; [CPU_] |207| 
        ADD       ACC,#1487 << 2        ; [CPU_] |207| 
        MOVL      XAR4,ACC              ; [CPU_] |207| 
        MOVU      ACC,AR7               ; [CPU_] |207| 
        MOV       PL,*+XAR4[0]          ; [CPU_] |207| 
        CMPL      ACC,P                 ; [CPU_] |207| 
        B         $C$L23,EQ             ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 206,column 43,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |206| 
        MOV       T,AL                  ; [CPU_] |206| 
        MOV       AH,T                  ; [CPU_] |206| 
        CMPB      AH,#8                 ; [CPU_] |206| 
        B         $C$L22,LO             ; [CPU_] |206| 
        ; branchcc occurs ; [] |206| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | if ((index != EMCY_MAX_ERRORS) && (d->error_data[index].active == 1))  
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#8                 ; [CPU_] |210| 
        B         $C$L28,EQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
        MOVB      AL,#3                 ; [CPU_] |210| 
        MPYU      ACC,T,AL              ; [CPU_] |210| 
        ADDL      ACC,XAR2              ; [CPU_] |210| 
        ADD       ACC,#2975 << 1        ; [CPU_] |210| 
        MOVL      XAR4,ACC              ; [CPU_] |210| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |210| 
        CMPB      AL,#1                 ; [CPU_] |210| 
        B         $C$L28,NEQ            ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 212,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | d->error_data[index].active = 0;                                       
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |212| 
        MPYU      ACC,T,AL              ; [CPU_] |212| 
        ADDL      ACC,XAR2              ; [CPU_] |212| 
        ADD       ACC,#2975 << 1        ; [CPU_] |212| 
        MOVL      XAR4,ACC              ; [CPU_] |212| 
        MOV       *+XAR4[0],#0          ; [CPU_] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 215,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 215 | for (index = 0, errRegister_tmp = 0; index < EMCY_MAX_ERRORS; ++index) 
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |215| 
        MOVZ      AR1,T                 ; [CPU_] |215| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 215,column 40,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        CMPB      AL,#8                 ; [CPU_] |215| 
        B         $C$L26,HIS            ; [CPU_] |215| 
        ; branchcc occurs ; [] |215| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 216,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 216 | if (d->error_data[index].active == 1)                                  
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |216| 
        MPYU      ACC,T,AL              ; [CPU_] |216| 
        ADDL      ACC,XAR2              ; [CPU_] |216| 
        ADD       ACC,#2975 << 1        ; [CPU_] |216| 
        MOVL      XAR4,ACC              ; [CPU_] |216| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |216| 
        CMPB      AL,#1                 ; [CPU_] |216| 
        B         $C$L25,NEQ            ; [CPU_] |216| 
        ; branchcc occurs ; [] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 218,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | anyActiveError = 1;                                                    
;----------------------------------------------------------------------
        MOVB      XAR6,#1               ; [CPU_] |218| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 219,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | errRegister_tmp |= d->error_data[index].errRegMask;                    
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |219| 
        MPYU      ACC,T,AL              ; [CPU_] |219| 
        ADDL      ACC,XAR2              ; [CPU_] |219| 
        ADD       ACC,#5949 << 0        ; [CPU_] |219| 
        MOVL      XAR4,ACC              ; [CPU_] |219| 
        MOV       AL,AR1                ; [CPU_] |219| 
        OR        AL,*+XAR4[0]          ; [CPU_] |219| 
        MOVZ      AR1,AL                ; [CPU_] |219| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 215,column 65,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |215| 
        CMPB      AL,#8                 ; [CPU_] |215| 
        MOV       T,AL                  ; [CPU_] |215| 
        B         $C$L24,LO             ; [CPU_] |215| 
        ; branchcc occurs ; [] |215| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 221,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | if(anyActiveError == 0)                                                
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L27,NEQ            ; [CPU_] |221| 
        ; branchcc occurs ; [] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 223,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | d->error_state = Error_free;                                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |223| 
        ADD       ACC,#2969 << 1        ; [CPU_] |223| 
        MOVL      XAR4,ACC              ; [CPU_] |223| 
        MOV       *+XAR4[0],#0          ; [CPU_] |223| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 225,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | if (d->CurrentCommunicationState.csEmergency)                          
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |225| 
        ADD       ACC,#5485 << 0        ; [CPU_] |225| 
        MOVL      XAR4,ACC              ; [CPU_] |225| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |225| 
        B         $C$L27,EQ             ; [CPU_] |225| 
        ; branchcc occurs ; [] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 226,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | sendEMCY(d, 0x0000, 0x00, NULL, 0);                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |226| 
        MOVB      AL,#0                 ; [CPU_] |226| 
        MOVL      XAR4,XAR2             ; [CPU_] |226| 
        MOVB      XAR5,#0               ; [CPU_] |226| 
        MOVB      AH,#0                 ; [CPU_] |226| 
$C$DW$64	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$64, DW_AT_low_pc(0x00)
	.dwattr $C$DW$64, DW_AT_name("_sendEMCY")
	.dwattr $C$DW$64, DW_AT_TI_call

        LCR       #_sendEMCY            ; [CPU_] |226| 
        ; call occurs [#_sendEMCY] ; [] |226| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 228,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | *d->error_register = errRegister_tmp;                                  
; 230 | else                                                                   
; 231 | MSG_WAR(0x3054, "recovered error was not active", 0);                  
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |228| 
        ADD       ACC,#743 << 3         ; [CPU_] |228| 
        MOVL      XAR4,ACC              ; [CPU_] |228| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |228| 
        MOV       *+XAR4[0],AR1         ; [CPU_] |228| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 232,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$56, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$56, DW_AT_TI_end_line(0xe8)
	.dwattr $C$DW$56, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$56

	.sect	".text"
	.clink
	.global	_proceedEMCY

$C$DW$66	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$66, DW_AT_name("proceedEMCY")
	.dwattr $C$DW$66, DW_AT_low_pc(_proceedEMCY)
	.dwattr $C$DW$66, DW_AT_high_pc(0x00)
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_proceedEMCY")
	.dwattr $C$DW$66, DW_AT_external
	.dwattr $C$DW$66, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$66, DW_AT_TI_begin_line(0xf1)
	.dwattr $C$DW$66, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$66, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 242,column 1,is_stmt,address _proceedEMCY,isa 0

	.dwfde $C$DW$CIE, _proceedEMCY
$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("d")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg12]

$C$DW$68	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$68, DW_AT_name("m")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 241 | void proceedEMCY(CO_Data* d, Message* m)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _proceedEMCY                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_proceedEMCY:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR0   assigned to _d
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("d")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg4]

;* AR5   assigned to _m
$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("m")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg14]

;* PL    assigned to _nodeID
$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("nodeID")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_nodeID")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg2]

;* AR6   assigned to _errCode
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("errCode")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _errReg
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("errReg")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_errReg")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 243 | UNS8 nodeID; // 非全局                                                 
; 244 | UNS16 errCode;                                                         
; 245 | UNS8 errReg;                                                           
; 247 | //MSG_WAR(0x3055, "EMCY received. Proceed. ", 0);                      
; 248 | //ssprintf("\n 0x3055,EMCY Rec.");                                     
;----------------------------------------------------------------------
        MOVL      XAR0,XAR4             ; [CPU_] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | if ( m->len != 8) {                                                    
; 252 |         MSG_ERR(0x1056, " Err size EMCY. CobId: ", m->cob_id);         
; 253 |         return;                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[2]          ; [CPU_] |251| 
        CMPB      AL,#8                 ; [CPU_] |251| 
        B         $C$L29,NEQ            ; [CPU_] |251| 
        ; branchcc occurs ; [] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 257,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | nodeID = m->cob_id & 0x7F;                                             
;----------------------------------------------------------------------
        AND       AL,*+XAR5[0],#0x007f  ; [CPU_] |257| 
        MOV       PL,AL                 ; [CPU_] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | errCode = m->Data[0] | ((UNS16)m->Data[1] << 8);                       
;----------------------------------------------------------------------
        MOV       ACC,*+XAR5[4] << #8   ; [CPU_] |258| 
        OR        AL,*+XAR5[3]          ; [CPU_] |258| 
        MOVZ      AR6,AL                ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | errReg = m->Data[2];                                                   
;----------------------------------------------------------------------
        MOVZ      AR5,*+XAR5[5]         ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | (*d->post_emcy)(d, nodeID, errCode, errReg); // 显示消息.  发送消息,   
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |260| 
        ADD       ACC,#1493 << 2        ; [CPU_] |260| 
        MOVL      XAR4,ACC              ; [CPU_] |260| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |260| 
        MOV       AL,PL                 ; [CPU_] |260| 
        MOV       AH,AR6                ; [CPU_] |260| 
        MOVL      XAR4,XAR0             ; [CPU_] |260| 
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_call
	.dwattr $C$DW$74, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |260| 
        ; call occurs [XAR7] ; [] |260| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 261,column 1,is_stmt,isa 0
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$66, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$66, DW_AT_TI_end_line(0x105)
	.dwattr $C$DW$66, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$66

	.sect	".text"
	.clink
	.global	__post_emcy

$C$DW$76	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$76, DW_AT_name("_post_emcy")
	.dwattr $C$DW$76, DW_AT_low_pc(__post_emcy)
	.dwattr $C$DW$76, DW_AT_high_pc(0x00)
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("__post_emcy")
	.dwattr $C$DW$76, DW_AT_external
	.dwattr $C$DW$76, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$76, DW_AT_TI_begin_line(0x107)
	.dwattr $C$DW$76, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$76, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 263,column 69,is_stmt,address __post_emcy,isa 0

	.dwfde $C$DW$CIE, __post_emcy
$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_name("d")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg12]

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("nodeID")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_nodeID")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg0]

$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_name("errCode")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg1]

$C$DW$80	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$80, DW_AT_name("errReg")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_errReg")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg14]


;***************************************************************
;* FNAME: __post_emcy                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__post_emcy:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/emcy.c",line 263,column 70,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | void _post_emcy(CO_Data* d, UNS8 nodeID, UNS16 errCode, UNS8 errReg){} 
;----------------------------------------------------------------------
$C$DW$81	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$81, DW_AT_low_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$76, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/emcy.c")
	.dwattr $C$DW$76, DW_AT_TI_end_line(0x107)
	.dwattr $C$DW$76, DW_AT_TI_end_column(0x46)
	.dwendentry
	.dwendtag $C$DW$76

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_canSend
	.global	_RegisterSetODentryCallBack
	.global	_memcpy

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$82	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$82, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$82, DW_AT_const_value(0x00)

$C$DW$83	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$83, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$83, DW_AT_const_value(0x01)

$C$DW$84	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$84, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$84, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$85, DW_AT_name("cob_id")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$86, DW_AT_name("rtr")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$87	.dwtag  DW_TAG_member
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$87, DW_AT_name("len")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$87, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$87, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$88	.dwtag  DW_TAG_member
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$88, DW_AT_name("data")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$88, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$88, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$89, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$90, DW_AT_name("csSDO")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$91, DW_AT_name("csEmergency")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$92, DW_AT_name("csSYNC")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$93, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$94, DW_AT_name("csPDO")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$95, DW_AT_name("csLSS")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$96, DW_AT_name("errCode")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$97, DW_AT_name("errRegMask")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$98, DW_AT_name("active")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$99	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$99, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$100	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$33)

$C$DW$101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$33)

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
$C$DW$103	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$33)

$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$6)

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
$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$33)

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$6)

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$49)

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
$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$33)

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$11)

$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$6)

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
$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$33)

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$6)

$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$11)

$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

$C$DW$115	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$2)

$C$DW$T$105	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$115)

$C$DW$T$106	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$106, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$T$106, DW_AT_address_class(0x20)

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
$C$DW$116	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$116, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$117	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$117)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$118	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$118, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$119	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$119, DW_AT_upper_bound(0x1ff)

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

$C$DW$120	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$120)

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
$C$DW$121	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$6)

$C$DW$122	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$3)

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
$C$DW$123	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$33)

$C$DW$124	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$28)

$C$DW$125	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$6)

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

$C$DW$T$107	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$107, DW_AT_name("size_t")
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)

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
$C$DW$126	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$126, DW_AT_name("Error_free")
	.dwattr $C$DW$126, DW_AT_const_value(0x00)

$C$DW$127	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$127, DW_AT_name("Error_occurred")
	.dwattr $C$DW$127, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$128	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$128, DW_AT_name("Initialisation")
	.dwattr $C$DW$128, DW_AT_const_value(0x00)

$C$DW$129	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$129, DW_AT_name("Disconnected")
	.dwattr $C$DW$129, DW_AT_const_value(0x01)

$C$DW$130	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$130, DW_AT_name("Connecting")
	.dwattr $C$DW$130, DW_AT_const_value(0x02)

$C$DW$131	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$131, DW_AT_name("Preparing")
	.dwattr $C$DW$131, DW_AT_const_value(0x02)

$C$DW$132	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$132, DW_AT_name("Stopped")
	.dwattr $C$DW$132, DW_AT_const_value(0x04)

$C$DW$133	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$133, DW_AT_name("Operational")
	.dwattr $C$DW$133, DW_AT_const_value(0x05)

$C$DW$134	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$134, DW_AT_name("Pre_operational")
	.dwattr $C$DW$134, DW_AT_const_value(0x7f)

$C$DW$135	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$135, DW_AT_name("Unknown_state")
	.dwattr $C$DW$135, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$136	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$136, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$137, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$138, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$139, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$140, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$141, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$142, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$143	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$143)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$144, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$145, DW_AT_name("objdict")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$146, DW_AT_name("PDO_status")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$147, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$148, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$149, DW_AT_name("sendTimer")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$150, DW_AT_name("firstIndex")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$151, DW_AT_name("lastIndex")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$152, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$153, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$154, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$155, DW_AT_name("transfers")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$156, DW_AT_name("nodeState")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$157, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$158, DW_AT_name("initialisation")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$159, DW_AT_name("preOperational")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$160, DW_AT_name("operational")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$161, DW_AT_name("stopped")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$162, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$163, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$164, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$165, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$166, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$167, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$168, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$169, DW_AT_name("heartbeatError")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$170, DW_AT_name("NMTable")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$171, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$172, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$173, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$174, DW_AT_name("nodeguardError")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$175, DW_AT_name("GuardTime")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$176, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$177, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$178, DW_AT_name("syncTimer")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$179, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$180, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$181, DW_AT_name("post_sync")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$182, DW_AT_name("post_TPDO")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$183, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$184, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$185, DW_AT_name("toggle")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$186, DW_AT_name("canHandle")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$187, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$188, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$189, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$190, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$191, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$192, DW_AT_name("dcf_status")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$193, DW_AT_name("dcf_size")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$194, DW_AT_name("dcf_data")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$195, DW_AT_name("error_state")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$196, DW_AT_name("error_history_size")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$197, DW_AT_name("error_number")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$198, DW_AT_name("error_first_element")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$199, DW_AT_name("error_register")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$200, DW_AT_name("error_cobid")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$201, DW_AT_name("error_data")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$202, DW_AT_name("post_emcy")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$203, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$204, DW_AT_name("event_timer")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$205, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$206, DW_AT_name("last_message")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$207, DW_AT_name("CliServNbr")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$208, DW_AT_name("whoami")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$209, DW_AT_name("state")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$210, DW_AT_name("toggle")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$211, DW_AT_name("abortCode")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$212, DW_AT_name("index")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$213, DW_AT_name("subIndex")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$214, DW_AT_name("count")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$215, DW_AT_name("offset")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$216, DW_AT_name("data")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$217, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$218, DW_AT_name("blksize")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$219, DW_AT_name("ackseq")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$220, DW_AT_name("objsize")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$221, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$222, DW_AT_name("seqno")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$223, DW_AT_name("endfield")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$224, DW_AT_name("rxstep")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$225, DW_AT_name("tmpData")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$226, DW_AT_name("dataType")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$227, DW_AT_name("timer")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$228, DW_AT_name("Callback")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$229	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$229, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$230, DW_AT_name("pSubindex")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$231, DW_AT_name("bSubCount")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$232, DW_AT_name("index")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$233	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$233)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$234	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$11)

$C$DW$235	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$57)

$C$DW$236	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$76)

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
$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$237, DW_AT_name("bAccessType")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$238, DW_AT_name("bDataType")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$239, DW_AT_name("size")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$240, DW_AT_name("pObject")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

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

$C$DW$241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$241, DW_AT_name("AL")
	.dwattr $C$DW$241, DW_AT_location[DW_OP_reg0]

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("AH")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg1]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("PL")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg2]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("PH")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_reg3]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("SP")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg20]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("XT")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg21]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("T")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg22]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("ST0")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg23]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("ST1")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_reg24]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("PC")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg25]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("RPC")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg26]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("FP")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg28]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("DP")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg29]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("SXM")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg30]

$C$DW$255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$255, DW_AT_name("PM")
	.dwattr $C$DW$255, DW_AT_location[DW_OP_reg31]

$C$DW$256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$256, DW_AT_name("OVM")
	.dwattr $C$DW$256, DW_AT_location[DW_OP_regx 0x20]

$C$DW$257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$257, DW_AT_name("PAGE0")
	.dwattr $C$DW$257, DW_AT_location[DW_OP_regx 0x21]

$C$DW$258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$258, DW_AT_name("AMODE")
	.dwattr $C$DW$258, DW_AT_location[DW_OP_regx 0x22]

$C$DW$259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$259, DW_AT_name("INTM")
	.dwattr $C$DW$259, DW_AT_location[DW_OP_regx 0x23]

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("IFR")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_regx 0x24]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("IER")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_regx 0x25]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("V")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_regx 0x26]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("VOL")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("AR0")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_reg4]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("XAR0")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_reg5]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("AR1")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_reg6]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("XAR1")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_reg7]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("AR2")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_reg8]

$C$DW$270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$270, DW_AT_name("XAR2")
	.dwattr $C$DW$270, DW_AT_location[DW_OP_reg9]

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("AR3")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_reg10]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("XAR3")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_reg11]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("AR4")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_reg12]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("XAR4")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_reg13]

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("AR5")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_reg14]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("XAR5")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg15]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("AR6")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg16]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("XAR6")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_reg17]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("AR7")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_reg18]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("XAR7")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg19]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("R0HL")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("R0H")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("R1HL")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("R1H")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_regx 0x30]

$C$DW$285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$285, DW_AT_name("R2HL")
	.dwattr $C$DW$285, DW_AT_location[DW_OP_regx 0x33]

$C$DW$286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$286, DW_AT_name("R2H")
	.dwattr $C$DW$286, DW_AT_location[DW_OP_regx 0x34]

$C$DW$287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$287, DW_AT_name("R3HL")
	.dwattr $C$DW$287, DW_AT_location[DW_OP_regx 0x37]

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("R3H")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_regx 0x38]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("R4HL")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("R4H")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("R5HL")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("R5H")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_regx 0x40]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("R6HL")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_regx 0x43]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("R6H")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_regx 0x44]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("R7HL")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_regx 0x47]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("R7H")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_regx 0x48]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("RBL")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_regx 0x49]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("RB")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("STFL")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_regx 0x27]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("STF")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_regx 0x28]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

