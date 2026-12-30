;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 09:14:12 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_ramcheck+0,32
	.bits	0,32			; _ramcheck[0] @ 0
	.bits	0,32			; _ramcheck[1] @ 32
	.bits	0,32			; _ramcheck[2] @ 64
$C$IR_1:	.set	6


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ResetDsp")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ResetDsp")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("ShowError")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_ShowError")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$11)

$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$11)

	.dwendtag $C$DW$2


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("DELAY_US")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$5


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$21)

	.dwendtag $C$DW$7

	.global	_ramcheck
_ramcheck:	.usect	".ebss",6,1,1
$C$DW$9	.dwtag  DW_TAG_variable
	.dwattr $C$DW$9, DW_AT_name("ramcheck")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ramcheck")
	.dwattr $C$DW$9, DW_AT_location[DW_OP_addr _ramcheck]
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$9, DW_AT_external

$C$DW$10	.dwtag  DW_TAG_variable
	.dwattr $C$DW$10, DW_AT_name("XintfRegs")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_XintfRegs")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external

$C$DW$11	.dwtag  DW_TAG_variable
	.dwattr $C$DW$11, DW_AT_name("GpioDataRegs")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_GpioDataRegs")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/XramCheck.if F:/iECHO_LASER_cut/realease/XramCheck.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\283442 
	.sect	".text"
	.clink
	.global	_XintfSetChk

$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("XintfSetChk")
	.dwattr $C$DW$12, DW_AT_low_pc(_XintfSetChk)
	.dwattr $C$DW$12, DW_AT_high_pc(0x00)
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_XintfSetChk")
	.dwattr $C$DW$12, DW_AT_external
	.dwattr $C$DW$12, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$12, DW_AT_TI_begin_line(0x16)
	.dwattr $C$DW$12, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$12, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 23,column 1,is_stmt,address _XintfSetChk,isa 0

	.dwfde $C$DW$CIE, _XintfSetChk
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_name("bFlash")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_bFlash")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$13, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  22 | void XintfSetChk(int bFlash)  // XINTF …Ë ÷√  « ∑Ò ≥… π¶ ºÏ ≤‚ , ≤ª ≥…
;     | π¶ ‘Ú ∏¥ Œª                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _XintfSetChk                  FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 23 Auto,  6 SOE     *
;***************************************************************

_XintfSetChk:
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
$C$DW$14	.dwtag  DW_TAG_variable
	.dwattr $C$DW$14, DW_AT_name("bFlash")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_bFlash")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$14, DW_AT_location[DW_OP_breg20 -21]

;* AR3   assigned to _pst1
$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("pst1")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_pst1")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _pst2
$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("pst2")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_pst2")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg8]

$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("cnt")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$17, DW_AT_location[DW_OP_breg20 -22]

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("i")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_breg20 -23]

;* AR1   assigned to _timex
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("timex")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_timex")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
;  24 | unsigned int  *pst1,*pst2;                                             
;  25 | int cnt;                                                               
;  26 | int i;                                                                 
;----------------------------------------------------------------------
        MOV       *-SP[21],AL           ; [CPU_] |23| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 28,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  28 | pst1 = (unsigned int*)0x200001; // addr1;                              
;----------------------------------------------------------------------
        MOVL      XAR3,#2097153         ; [CPU_U] |28| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 29,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  29 | pst2 = (unsigned int*)0x200000; // addr2;                              
;  30 | //------–¥ ƒ⁄ ¥Ê ------------                                          
;  31 | do                                                                     
;----------------------------------------------------------------------
        MOVL      XAR2,#2097152         ; [CPU_U] |29| 
        MOVL      XAR1,#200000          ; [CPU_U] |40| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 33,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  33 | *pst1 = 1;                                                             
;----------------------------------------------------------------------
        MOVB      *+XAR3[0],#1,UNC      ; [CPU_] |33| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 34,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  34 | *pst2 = 2;                                                             
;----------------------------------------------------------------------
        MOVB      *+XAR2[0],#2,UNC      ; [CPU_] |34| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 35,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  35 | asm(" RPT #21 || NOP");  // 8 nop                                      
;----------------------------------------------------------------------
 RPT #21 || NOP
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 36,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  36 | cnt = XintfRegs.XINTCNF2.bit.WLEVEL;                                   
;  37 | if(cnt )                                                               
;  39 |         long timex;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_XintfRegs+20     ; [CPU_U] 
        AND       AL,@_XintfRegs+20,#0x00c0 ; [CPU_] |36| 
        LSR       AL,6                  ; [CPU_] |36| 
        MOV       *-SP[22],AL           ; [CPU_] |36| 
        B         $C$L4,EQ              ; [CPU_] |36| 
        ; branchcc occurs ; [] |36| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 40,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  40 | timex = 200000l;                                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 41,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  41 | if(bFlash)      //…¡                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[21]           ; [CPU_] 
        B         $C$L3,EQ              ; [CPU_] |41| 
        ; branchcc occurs ; [] |41| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 43,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
;  43 | for(i=0;i<4;i++)  // ≤‚  ‘ ”√ , ”√ ∫Û …æ ≥˝                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |43| 
        CMPB      AL,#4                 ; [CPU_] |43| 
        MOV       *-SP[23],AL           ; [CPU_] |43| 
        B         $C$L3,GEQ             ; [CPU_] |43| 
        ; branchcc occurs ; [] |43| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 45,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  45 | GREENSTATUSLEDCLR;  //◊¥ ªπŒ¥”– os , ø…”√                              
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+12  ; [CPU_U] 
        OR        @_GpioDataRegs+12,#0x0001 ; [CPU_] |45| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 46,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  46 | US_DELAY(timex);        //0.2S                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |46| 
        MOVL      ACC,XAR1              ; [CPU_] |46| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#20              ; [CPU_U] |46| 
        MOVZ      AR6,AR4               ; [CPU_] |46| 
$C$DW$20	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$20, DW_AT_low_pc(0x00)
	.dwattr $C$DW$20, DW_AT_name("L$$TOFD")
	.dwattr $C$DW$20, DW_AT_TI_call

        LCR       #L$$TOFD              ; [CPU_] |46| 
        ; call occurs [#L$$TOFD] ; [] |46| 
        MOVZ      AR4,SP                ; [CPU_] |46| 
        MOVZ      AR6,SP                ; [CPU_] |46| 
        MOVL      XAR5,#$C$FL1          ; [CPU_U] |46| 
        SUBB      XAR4,#20              ; [CPU_U] |46| 
        SUBB      XAR6,#16              ; [CPU_U] |46| 
        MOVZ      AR4,AR4               ; [CPU_] |46| 
        MOVZ      AR6,AR6               ; [CPU_] |46| 
$C$DW$21	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$21, DW_AT_low_pc(0x00)
	.dwattr $C$DW$21, DW_AT_name("FD$$MPY")
	.dwattr $C$DW$21, DW_AT_TI_call

        LCR       #FD$$MPY              ; [CPU_] |46| 
        ; call occurs [#FD$$MPY] ; [] |46| 
        MOVZ      AR4,SP                ; [CPU_] |46| 
        MOVZ      AR6,SP                ; [CPU_] |46| 
        MOVL      XAR5,#$C$FL2          ; [CPU_U] |46| 
        SUBB      XAR4,#16              ; [CPU_U] |46| 
        SUBB      XAR6,#12              ; [CPU_U] |46| 
        MOVZ      AR4,AR4               ; [CPU_] |46| 
        MOVZ      AR6,AR6               ; [CPU_] |46| 
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_name("FD$$DIV")
	.dwattr $C$DW$22, DW_AT_TI_call

        LCR       #FD$$DIV              ; [CPU_] |46| 
        ; call occurs [#FD$$DIV] ; [] |46| 
        MOVZ      AR4,SP                ; [CPU_] |46| 
        MOVZ      AR6,SP                ; [CPU_] |46| 
        MOVL      XAR5,#$C$FL3          ; [CPU_U] |46| 
        SUBB      XAR4,#12              ; [CPU_U] |46| 
        SUBB      XAR6,#8               ; [CPU_U] |46| 
        MOVZ      AR4,AR4               ; [CPU_] |46| 
        MOVZ      AR6,AR6               ; [CPU_] |46| 
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_name("FD$$SUB")
	.dwattr $C$DW$23, DW_AT_TI_call

        LCR       #FD$$SUB              ; [CPU_] |46| 
        ; call occurs [#FD$$SUB] ; [] |46| 
        MOVZ      AR4,SP                ; [CPU_] |46| 
        MOVZ      AR6,SP                ; [CPU_] |46| 
        MOVL      XAR5,#$C$FL4          ; [CPU_U] |46| 
        SUBB      XAR4,#8               ; [CPU_U] |46| 
        SUBB      XAR6,#4               ; [CPU_U] |46| 
        MOVZ      AR4,AR4               ; [CPU_] |46| 
        MOVZ      AR6,AR6               ; [CPU_] |46| 
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_name("FD$$DIV")
	.dwattr $C$DW$24, DW_AT_TI_call

        LCR       #FD$$DIV              ; [CPU_] |46| 
        ; call occurs [#FD$$DIV] ; [] |46| 
        MOVZ      AR4,SP                ; [CPU_] |46| 
        SUBB      XAR4,#4               ; [CPU_U] |46| 
        MOVZ      AR4,AR4               ; [CPU_] |46| 
$C$DW$25	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$25, DW_AT_low_pc(0x00)
	.dwattr $C$DW$25, DW_AT_name("FD$$TOUL")
	.dwattr $C$DW$25, DW_AT_TI_call

        LCR       #FD$$TOUL             ; [CPU_] |46| 
        ; call occurs [#FD$$TOUL] ; [] |46| 
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$26, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |46| 
        ; call occurs [#_DSP28x_usDelay] ; [] |46| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 47,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  47 | GREENSTATUSLEDSET;  //ªπŒ¥”– os , ø…”√                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+10  ; [CPU_U] 
        OR        @_GpioDataRegs+10,#0x0001 ; [CPU_] |47| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 48,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  48 | US_DELAY(timex);        //0.2S                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |48| 
        MOVL      ACC,XAR1              ; [CPU_] |48| 
        SUBB      XAR4,#20              ; [CPU_U] |48| 
        MOVZ      AR6,AR4               ; [CPU_] |48| 
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_name("L$$TOFD")
	.dwattr $C$DW$27, DW_AT_TI_call

        LCR       #L$$TOFD              ; [CPU_] |48| 
        ; call occurs [#L$$TOFD] ; [] |48| 
        MOVZ      AR4,SP                ; [CPU_] |48| 
        MOVZ      AR6,SP                ; [CPU_] |48| 
        MOVL      XAR5,#$C$FL1          ; [CPU_U] |48| 
        SUBB      XAR4,#20              ; [CPU_U] |48| 
        SUBB      XAR6,#16              ; [CPU_U] |48| 
        MOVZ      AR4,AR4               ; [CPU_] |48| 
        MOVZ      AR6,AR6               ; [CPU_] |48| 
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_name("FD$$MPY")
	.dwattr $C$DW$28, DW_AT_TI_call

        LCR       #FD$$MPY              ; [CPU_] |48| 
        ; call occurs [#FD$$MPY] ; [] |48| 
        MOVZ      AR4,SP                ; [CPU_] |48| 
        MOVZ      AR6,SP                ; [CPU_] |48| 
        MOVL      XAR5,#$C$FL2          ; [CPU_U] |48| 
        SUBB      XAR4,#16              ; [CPU_U] |48| 
        SUBB      XAR6,#12              ; [CPU_U] |48| 
        MOVZ      AR4,AR4               ; [CPU_] |48| 
        MOVZ      AR6,AR6               ; [CPU_] |48| 
$C$DW$29	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$29, DW_AT_low_pc(0x00)
	.dwattr $C$DW$29, DW_AT_name("FD$$DIV")
	.dwattr $C$DW$29, DW_AT_TI_call

        LCR       #FD$$DIV              ; [CPU_] |48| 
        ; call occurs [#FD$$DIV] ; [] |48| 
        MOVZ      AR4,SP                ; [CPU_] |48| 
        MOVZ      AR6,SP                ; [CPU_] |48| 
        MOVL      XAR5,#$C$FL3          ; [CPU_U] |48| 
        SUBB      XAR4,#12              ; [CPU_U] |48| 
        SUBB      XAR6,#8               ; [CPU_U] |48| 
        MOVZ      AR4,AR4               ; [CPU_] |48| 
        MOVZ      AR6,AR6               ; [CPU_] |48| 
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_name("FD$$SUB")
	.dwattr $C$DW$30, DW_AT_TI_call

        LCR       #FD$$SUB              ; [CPU_] |48| 
        ; call occurs [#FD$$SUB] ; [] |48| 
        MOVZ      AR4,SP                ; [CPU_] |48| 
        MOVZ      AR6,SP                ; [CPU_] |48| 
        MOVL      XAR5,#$C$FL4          ; [CPU_U] |48| 
        SUBB      XAR4,#8               ; [CPU_U] |48| 
        SUBB      XAR6,#4               ; [CPU_U] |48| 
        MOVZ      AR4,AR4               ; [CPU_] |48| 
        MOVZ      AR6,AR6               ; [CPU_] |48| 
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_name("FD$$DIV")
	.dwattr $C$DW$31, DW_AT_TI_call

        LCR       #FD$$DIV              ; [CPU_] |48| 
        ; call occurs [#FD$$DIV] ; [] |48| 
        MOVZ      AR4,SP                ; [CPU_] |48| 
        SUBB      XAR4,#4               ; [CPU_U] |48| 
        MOVZ      AR4,AR4               ; [CPU_] |48| 
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_name("FD$$TOUL")
	.dwattr $C$DW$32, DW_AT_TI_call

        LCR       #FD$$TOUL             ; [CPU_] |48| 
        ; call occurs [#FD$$TOUL] ; [] |48| 
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$33, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |48| 
        ; call occurs [#_DSP28x_usDelay] ; [] |48| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 43,column 17,is_stmt,isa 0
        INC       *-SP[23]              ; [CPU_] |43| 
        MOV       AL,*-SP[23]           ; [CPU_] 
        CMPB      AL,#4                 ; [CPU_] |43| 
        B         $C$L2,LT              ; [CPU_] |43| 
        ; branchcc occurs ; [] |43| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 51,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  51 | ResetDsp();  // ∏¥ Œª dsp                                              
;  53 | }while(cnt);                                                           
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$34	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$34, DW_AT_low_pc(0x00)
	.dwattr $C$DW$34, DW_AT_name("_ResetDsp")
	.dwattr $C$DW$34, DW_AT_TI_call

        LCR       #_ResetDsp            ; [CPU_] |51| 
        ; call occurs [#_ResetDsp] ; [] |51| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 31,column 2,is_stmt,isa 0
        MOV       AL,*-SP[22]           ; [CPU_] 
        B         $C$L1,NEQ             ; [CPU_] |31| 
        ; branchcc occurs ; [] |31| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 54,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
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
$C$DW$35	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$35, DW_AT_low_pc(0x00)
	.dwattr $C$DW$35, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$12, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$12, DW_AT_TI_end_line(0x36)
	.dwattr $C$DW$12, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$12

	.sect	".text"
	.clink
	.global	_RamCrcCheck

$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("RamCrcCheck")
	.dwattr $C$DW$36, DW_AT_low_pc(_RamCrcCheck)
	.dwattr $C$DW$36, DW_AT_high_pc(0x00)
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_RamCrcCheck")
	.dwattr $C$DW$36, DW_AT_external
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$36, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$36, DW_AT_TI_begin_line(0x39)
	.dwattr $C$DW$36, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$36, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 58,column 1,is_stmt,address _RamCrcCheck,isa 0

	.dwfde $C$DW$CIE, _RamCrcCheck
;----------------------------------------------------------------------
;  57 | unsigned long RamCrcCheck(void)                                        
;  59 | unsigned int  *pRam0; // ÷∏œÚ Sram                                     
;  60 | unsigned long addr,maxcnt;      //addr1,addr2;//addr3;                 
;  61 | unsigned long ret;                                                     
;  62 | unsigned int  rd0,d0;                                                  
;  64 | //--------- ≥ı  º ªØ,  “ª“≥ 512  ----------------                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _RamCrcCheck                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_RamCrcCheck:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _pRam0
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("pRam0")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_pRam0")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _addr
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("addr")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_addr")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg12]

;* XT    assigned to _maxcnt
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("maxcnt")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_maxcnt")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg21]

;* AR0   assigned to _ret
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("ret")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_ret")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg4]

;* AR7   assigned to _rd0
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("rd0")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_rd0")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg18]

;* PL    assigned to _d0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("d0")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_d0")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg2]

	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 65,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  65 | ret = 0;                                                               
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |65| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 66,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | pRam0 = (unsigned int*)0x200000;                                       
;----------------------------------------------------------------------
        MOVL      XAR6,#2097152         ; [CPU_U] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 67,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | GREENSTATUSLEDCLR; // ¬Ãµ∆, No OS, can used                            
;  69 | //-------------------------------                                      
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+12  ; [CPU_U] 
        OR        @_GpioDataRegs+12,#0x0001 ; [CPU_] |67| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 70,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  70 | addr = 0L;                                                             
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 71,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  71 | maxcnt = 0x80000; // 524288                                            
;  72 | while(1)                                                               
;  74 |         //---- ∂¡ ≤¢ –¥ ∑¥ ¬Î ------                                   
;  75 |         d0 = *pRam0; // ∂¡‘≠¬Îadr0-- pd0--d0                           
;  76 |         rd0 = ~d0;      // …œ¥Œ ∑¥¬Î                                   
;  77 |         *pRam0 = rd0;   // –¥∑¥¬Î *prd0                                
;  78 |         addr++;                 // “∆ µÿ ÷∑                            
;  79 |         if(addr % 10000 == 0) GREENSTATUSLEDTOG;        //needed, becau
;     | se no os, ¬Ãµ∆…¡                                                       
;  80 |         //--- ‘Ÿ ∂¡ ≥ˆ ≈– ∂œ -----                                     
;  81 |         d0 = *pRam0;  // ±æ¥Œ ,pRam0 ÷–Œ™∑¥¬Î                          
;  82 |         if(rd0 != d0)                                                  
;  84 |                 ret = addr-1;                                          
;  85 |                 ramcheck[0] = (unsigned long)pRam0;     // µÿ÷∑ 32bit  
;  86 |                 ramcheck[1] = (((unsigned long)(d0) << 16)|rd0); // ∂¡»
;     | ° ˝æ› + ‘≠ º ˝æ›, ¡Ω ˝æ›                 //  ˝æ› 16bit                 
;  87 |                 ramcheck[2] = 51;  // 51 ∂¡ ˝ ”–Œ Ã‚                   
;  88 |                 break;  // ÕÀ≥ˆ                                        
;  90 |         // -- ÷∏ œÚ œ¬ “ª µ• ‘™ -------                                
;----------------------------------------------------------------------
        MOVL      XAR5,#524288          ; [CPU_U] |71| 
        MOVL      XT,XAR5               ; [CPU_] |71| 
        B         $C$L6,UNC             ; [CPU_] 
        ; branch occurs ; [] 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 91,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | if(addr >=maxcnt) break; // ºÏ≤‚ÕÍ±œ                                   
;----------------------------------------------------------------------
        MOVL      ACC,XT                ; [CPU_] 
        CMPL      ACC,XAR4              ; [CPU_] |91| 
        B         $C$L8,LOS             ; [CPU_] |91| 
        ; branchcc occurs ; [] |91| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 92,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  92 | pRam0++;        // œ¬“ªµ•‘™                                            
;----------------------------------------------------------------------
        ADDB      XAR6,#1               ; [CPU_] |92| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 75,column 3,is_stmt,isa 0
        MOV       PL,*+XAR6[0]          ; [CPU_] |75| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 76,column 3,is_stmt,isa 0
        MOV       AL,PL                 ; [CPU_] |76| 
        NOT       AL                    ; [CPU_] |76| 
        MOVZ      AR7,AL                ; [CPU_] |76| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 77,column 3,is_stmt,isa 0
        MOV       *+XAR6[0],AR7         ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 79,column 3,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |79| 
        MOVL      XAR5,#10000           ; [CPU_U] |79| 
        MOVB      ACC,#0                ; [CPU_] |79| 
        MOVL      P,XAR4                ; [CPU_] |79| 
        RPT       #31
||     SUBCUL    ACC,XAR5              ; [CPU_] |79| 
        TEST      ACC                   ; [CPU_] |79| 
        B         $C$L7,NEQ             ; [CPU_] |79| 
        ; branchcc occurs ; [] |79| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 79,column 25,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+14  ; [CPU_U] 
        OR        @_GpioDataRegs+14,#0x0001 ; [CPU_] |79| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 81,column 3,is_stmt,isa 0
        MOV       PL,*+XAR6[0]          ; [CPU_] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 82,column 3,is_stmt,isa 0
        MOVZ      AR5,AR7               ; [CPU_] |82| 
        MOVU      ACC,PL                ; [CPU_] |82| 
        CMPL      ACC,XAR5              ; [CPU_] |82| 
        B         $C$L5,EQ              ; [CPU_] |82| 
        ; branchcc occurs ; [] |82| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 84,column 4,is_stmt,isa 0
        SUBB      XAR4,#1               ; [CPU_] |84| 
        MOVL      XAR0,XAR4             ; [CPU_] |84| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 85,column 4,is_stmt,isa 0
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,XAR6       ; [CPU_] |85| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 86,column 4,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,PL << 16          ; [CPU_] |86| 
        OR        ACC,AR7               ; [CPU_] |86| 
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |86| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 87,column 4,is_stmt,isa 0
        MOVB      ACC,#51               ; [CPU_] |87| 
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |87| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 95,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  95 | return ret;                                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR0              ; [CPU_] |95| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 96,column 1,is_stmt,isa 0
$C$DW$43	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$43, DW_AT_low_pc(0x00)
	.dwattr $C$DW$43, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$36, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$36, DW_AT_TI_end_line(0x60)
	.dwattr $C$DW$36, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$36

	.sect	".text"
	.clink
	.global	_ramchk

$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("ramchk")
	.dwattr $C$DW$44, DW_AT_low_pc(_ramchk)
	.dwattr $C$DW$44, DW_AT_high_pc(0x00)
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_ramchk")
	.dwattr $C$DW$44, DW_AT_external
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$44, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$44, DW_AT_TI_begin_line(0x62)
	.dwattr $C$DW$44, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$44, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 99,column 1,is_stmt,address _ramchk,isa 0

	.dwfde $C$DW$CIE, _ramchk
;----------------------------------------------------------------------
;  98 | unsigned long* ramchk(void)                                            
; 100 | unsigned int  *pst1,*pst2;                                             
; 101 | unsigned long addr;     //addr1,addr2;//addr3;                         
; 102 | int i;                                                                 
; 103 | unsigned int data1,data2;//data3 ;                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ramchk                       FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_ramchk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pst1
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("pst1")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_pst1")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pst2
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("pst2")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_pst2")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg14]

;* AR1   assigned to _addr
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("addr")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_addr")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _i
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("i")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg16]

;* PL    assigned to _data1
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("data1")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_data1")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _data2
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("data2")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_data2")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg18]

	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | ramcheck[0] = 0; //--------address                                     
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |105| 
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,ACC        ; [CPU_] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | ramcheck[1] = 0; //--------data, H16---read data, L16---origin data    
;----------------------------------------------------------------------
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | ramcheck[2] = 0;                                                       
; 108 | //-------------------                                                  
; 109 | data1 = 0x5a5a;  //ºÏ≤‚ ˝æ›œﬂ’≥¡¨,»Ù”–‘Ú“ª∂®≤ªŒ™5a5aªÚa5a5             
; 110 | data2 = 0xa5a5;                                                        
; 112 | //first address                                                        
;----------------------------------------------------------------------
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 113,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | addr = 1L;                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |113| 
        MOVL      XAR1,ACC              ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 115,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | XintfSetChk(1); // ºÏ ≤‚ XRam  « ∑Ò …Ë ÷√ ≥… π¶ , ≤ª ≥… π¶ ‘Ú ∏¥ Œª    
; 117 | pst1 = (unsigned int*)0x200001; // addr1;                              
; 118 | pst2 = (unsigned int*)0x200000; // addr2;                              
; 119 | //------–¥ ƒ⁄ ¥Ê ------------                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |115| 
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_name("_XintfSetChk")
	.dwattr $C$DW$51, DW_AT_TI_call

        LCR       #_XintfSetChk         ; [CPU_] |115| 
        ; call occurs [#_XintfSetChk] ; [] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 120,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | *pst1 = data1;                                                         
;----------------------------------------------------------------------
        MOV       PL,#23130             ; [CPU_] |120| 
        MOVL      XAR4,#2097153         ; [CPU_U] |120| 
        MOV       *+XAR4[0],P           ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | *pst2 = data2;                                                         
; 123 | //GREENSTATUSLEDSET;   // ≤‚  ‘ ”√ , ”√ ∫Û …æ ≥˝                       
;----------------------------------------------------------------------
        MOVL      XAR7,#42405           ; [CPU_] |121| 
        MOVL      XAR5,#2097152         ; [CPU_U] |121| 
        MOV       *+XAR5[0],AR7         ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 124,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | if(*pst1 != data1) //ºÏ≤‚µÿ÷∑œﬂ∂Ã¬∑ªÚø™¬∑,»Ù”–‘Ú÷µ“ª∂®Œ™a5a5           
; 125 | { //there is error                                                     
;----------------------------------------------------------------------
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |124| 
        MOVU      ACC,PL                ; [CPU_] |124| 
        CMPL      ACC,XAR6              ; [CPU_] |124| 
        B         $C$L9,EQ              ; [CPU_] |124| 
        ; branchcc occurs ; [] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 126,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | ramcheck[0]  = (unsigned long)pst1; // addr                            
;----------------------------------------------------------------------
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,XAR4       ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 127,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | ramcheck[1] = (((unsigned long)(*pst1) << 16)|data1);                  
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR4[0] << 16   ; [CPU_] |127| 
        OR        ACC,PL                ; [CPU_] |127| 
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 128,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | ramcheck[2] = 41;  // a5a5  µÿ÷∑œﬂ                                     
;----------------------------------------------------------------------
        MOVB      ACC,#41               ; [CPU_] |128| 
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 129,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | return ramcheck;                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |129| 
        B         $C$L15,UNC            ; [CPU_] |129| 
        ; branch occurs ; [] |129| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 133,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | if(*pst2 != data2)                                                     
; 134 | { //there is error                                                     
;----------------------------------------------------------------------
        MOVZ      AR6,*+XAR5[0]         ; [CPU_] |133| 
        MOVU      ACC,AR7               ; [CPU_] |133| 
        CMPL      ACC,XAR6              ; [CPU_] |133| 
        B         $C$L10,EQ             ; [CPU_] |133| 
        ; branchcc occurs ; [] |133| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 135,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | ramcheck[0]  = (unsigned long)pst2;                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,XAR5       ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 136,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | ramcheck[1] = (((unsigned long)(*pst2) << 16)|data2);                  
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR5[0] << 16   ; [CPU_] |136| 
        OR        ACC,AR7               ; [CPU_] |136| 
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 137,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | ramcheck[2] = 42;  // a5a5   ˝æ› œﬂ                                    
;----------------------------------------------------------------------
        MOVB      ACC,#42               ; [CPU_] |137| 
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 138,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | return ramcheck;                                                       
; 141 | //the next 18 addr pin                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |138| 
        B         $C$L15,UNC            ; [CPU_] |138| 
        ; branch occurs ; [] |138| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 142,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | for(i = 0; i < 18; i++)                                                
; 144 |         addr <<= 1;                                                    
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |142| 
        MOV       AL,AR6                ; [CPU_] |142| 
        CMPB      AL,#18                ; [CPU_] |142| 
        B         $C$L14,GEQ            ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 145,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | pst1 = (unsigned int *)(0x200000 + addr);                              
; 146 | pst2 = (unsigned int *)0x200000;        // + ((~addr)&0x07FFFF);       
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] 
        LSL       ACC,1                 ; [CPU_] |145| 
        MOVL      XAR1,ACC              ; [CPU_] |145| 
        ADD       ACC,#64 << 15         ; [CPU_] |145| 
        MOVL      XAR4,ACC              ; [CPU_] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 147,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | *pst1 = data1;                                                         
;----------------------------------------------------------------------
        MOV       *+XAR4[0],P           ; [CPU_] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 148,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | *pst2 = data2;                                                         
; 149 | //asm(" RPT #7 || NOP");  // 8 nop                                     
; 150 | //pst[addr3 + 0x200000l] = data3;                                      
;----------------------------------------------------------------------
        MOV       *+XAR5[0],AR7         ; [CPU_] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 151,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | if(*pst1 != data1)                                                     
; 152 | { //there is error                                                     
;----------------------------------------------------------------------
        MOVZ      AR0,*+XAR4[0]         ; [CPU_] |151| 
        MOVU      ACC,PL                ; [CPU_] |151| 
        CMPL      ACC,XAR0              ; [CPU_] |151| 
        B         $C$L12,EQ             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 153,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | ramcheck[0]  = (unsigned long)pst1; // addr                            
;----------------------------------------------------------------------
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,XAR4       ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 154,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | ramcheck[1] = (((unsigned long)(*pst1) << 16)|data1);  // ¡Ω ˝æ›       
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR4[0] << 16   ; [CPU_] |154| 
        OR        ACC,PL                ; [CPU_] |154| 
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 155,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | ramcheck[2] = i;  // 0 ~ 17  µÿ÷∑ Ω≈                                   
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |155| 
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 156,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | return ramcheck;                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |156| 
        B         $C$L15,UNC            ; [CPU_] |156| 
        ; branch occurs ; [] |156| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 158,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | if(*pst2 != data2)                                                     
; 159 | { //there is error                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,*+XAR5[0]         ; [CPU_] |158| 
        MOVU      ACC,AR7               ; [CPU_] |158| 
        CMPL      ACC,XAR4              ; [CPU_] |158| 
        B         $C$L13,EQ             ; [CPU_] |158| 
        ; branchcc occurs ; [] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 160,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | ramcheck[0]  = (unsigned long)pst2;                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      @_ramcheck,XAR5       ; [CPU_] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 161,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | ramcheck[1] = (((unsigned long)(*pst2) << 16)|data2); // ¡Ω ˝æ›        
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,*+XAR5[0] << 16   ; [CPU_] |161| 
        OR        ACC,AR7               ; [CPU_] |161| 
        MOVL      @_ramcheck+2,ACC      ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 162,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | ramcheck[2] = i+18;  // 18 ~ 35  µÿ÷∑ Ω≈                               
;----------------------------------------------------------------------
        MOVB      AL,#18                ; [CPU_] |162| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |162| 
        MOV       ACC,AL                ; [CPU_] |162| 
        MOVL      @_ramcheck+4,ACC      ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 163,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | return ramcheck;                                                       
; 166 | //------- ƒ⁄¥Êƒ⁄»›—œ∏ÒºÏ≤‚ , ∑µªÿ ≥ˆ¥Ìµ•‘™µÿ÷∑  --------               
; 167 | //ramcheck[2] =                                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |163| 
        B         $C$L15,UNC            ; [CPU_] |163| 
        ; branch occurs ; [] |163| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 142,column 21,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |142| 
        MOV       AL,AR6                ; [CPU_] |142| 
        CMPB      AL,#18                ; [CPU_] |142| 
        B         $C$L11,LT             ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 168,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | RamCrcCheck();                                                         
;----------------------------------------------------------------------
$C$DW$52	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$52, DW_AT_low_pc(0x00)
	.dwattr $C$DW$52, DW_AT_name("_RamCrcCheck")
	.dwattr $C$DW$52, DW_AT_TI_call

        LCR       #_RamCrcCheck         ; [CPU_] |168| 
        ; call occurs [#_RamCrcCheck] ; [] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | return ramcheck;                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |170| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 172,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$53	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$53, DW_AT_low_pc(0x00)
	.dwattr $C$DW$53, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$44, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$44, DW_AT_TI_end_line(0xac)
	.dwattr $C$DW$44, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$44

	.sect	".text"
	.clink
	.global	_RamCheck

$C$DW$54	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$54, DW_AT_name("RamCheck")
	.dwattr $C$DW$54, DW_AT_low_pc(_RamCheck)
	.dwattr $C$DW$54, DW_AT_high_pc(0x00)
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_RamCheck")
	.dwattr $C$DW$54, DW_AT_external
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$54, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$54, DW_AT_TI_begin_line(0xaf)
	.dwattr $C$DW$54, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$54, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 176,column 1,is_stmt,address _RamCheck,isa 0

	.dwfde $C$DW$CIE, _RamCheck
;----------------------------------------------------------------------
; 175 | int RamCheck(void)                                                     
; 177 | unsigned long* ret;                                                    
; 178 | //int i;                                                               
; 179 | int nRet;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _RamCheck                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_RamCheck:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _ret
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("ret")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_ret")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _nRet
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("nRet")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg16]

	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 182,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | nRet = SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | ret = ramcheck; // ƒ⁄¥Ê“— ºÏ≤‚ , Ω·π˚‘⁄ ramcheck ÷–                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_ramcheck       ; [CPU_U] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | if(ret[0] != 0 || ret[1] != 0 || ret[2] != 0)                          
; 186 |         //i = 0;                                                       
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |184| 
        B         $C$L16,NEQ            ; [CPU_] |184| 
        ; branchcc occurs ; [] |184| 
        MOVL      ACC,*+XAR4[2]         ; [CPU_] |184| 
        B         $C$L16,NEQ            ; [CPU_] |184| 
        ; branchcc occurs ; [] |184| 
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |184| 
        B         $C$L17,EQ             ; [CPU_] |184| 
        ; branchcc occurs ; [] |184| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 187,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | ShowError(RAM_CHK_ERROR,ret[2]);                                       
;----------------------------------------------------------------------
        MOV       AH,*+XAR4[4]          ; [CPU_] |187| 
        MOVB      AL,#7                 ; [CPU_] |187| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_ShowError")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_ShowError           ; [CPU_] |187| 
        ; call occurs [#_ShowError] ; [] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 188,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | DELAY_US(100000);       //100ms                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#100000          ; [CPU_U] |188| 
        MOVL      ACC,XAR4              ; [CPU_] |188| 
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$58, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |188| 
        ; call occurs [#_DELAY_US] ; [] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 189,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | nRet = XRAMERROR;                                                      
;----------------------------------------------------------------------
        MOVB      XAR6,#16              ; [CPU_] |189| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 192,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |192| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramCheck.c",line 194,column 1,is_stmt,isa 0
$C$DW$59	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$59, DW_AT_low_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$54, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramCheck.c")
	.dwattr $C$DW$54, DW_AT_TI_end_line(0xc2)
	.dwattr $C$DW$54, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$54

;***************************************************************
;* FLOATING-POINT CONSTANTS                                    *
;***************************************************************
	.sect	".econst"
	.align	2
$C$FL1:	.xldouble	$strtod("0x1.f4p+9")
	.align	2
$C$FL2:	.xldouble	$strtod("0x1.aab020c49ba5ep+2")
	.align	2
$C$FL3:	.xldouble	$strtod("0x1.2p+3")
	.align	2
$C$FL4:	.xldouble	$strtod("0x1.4p+2")
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ResetDsp
	.global	_ShowError
	.global	_DELAY_US
	.global	_DSP28x_usDelay
	.global	_XintfRegs
	.global	_GpioDataRegs
	.global	FD$$DIV
	.global	FD$$SUB
	.global	FD$$MPY
	.global	L$$TOFD
	.global	FD$$TOUL

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("GPADAT_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x02)
$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$60, DW_AT_name("GPIO0")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$60, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$60, DW_AT_bit_size(0x01)
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$61	.dwtag  DW_TAG_member
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$61, DW_AT_name("GPIO1")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$61, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$61, DW_AT_bit_size(0x01)
	.dwattr $C$DW$61, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$61, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$62, DW_AT_name("GPIO2")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$62, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$62, DW_AT_bit_size(0x01)
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$63	.dwtag  DW_TAG_member
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$63, DW_AT_name("GPIO3")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$63, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$63, DW_AT_bit_size(0x01)
	.dwattr $C$DW$63, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$63, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$64	.dwtag  DW_TAG_member
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_name("GPIO4")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$64, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$64, DW_AT_bit_size(0x01)
	.dwattr $C$DW$64, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$64, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$65	.dwtag  DW_TAG_member
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$65, DW_AT_name("GPIO5")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$65, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$65, DW_AT_bit_size(0x01)
	.dwattr $C$DW$65, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$65, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$66	.dwtag  DW_TAG_member
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$66, DW_AT_name("GPIO6")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$66, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$66, DW_AT_bit_size(0x01)
	.dwattr $C$DW$66, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$66, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$67	.dwtag  DW_TAG_member
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$67, DW_AT_name("GPIO7")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$67, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$67, DW_AT_bit_size(0x01)
	.dwattr $C$DW$67, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$67, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$68	.dwtag  DW_TAG_member
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$68, DW_AT_name("GPIO8")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$68, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$68, DW_AT_bit_size(0x01)
	.dwattr $C$DW$68, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$68, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$69	.dwtag  DW_TAG_member
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$69, DW_AT_name("GPIO9")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$69, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$69, DW_AT_bit_size(0x01)
	.dwattr $C$DW$69, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$69, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$70	.dwtag  DW_TAG_member
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$70, DW_AT_name("GPIO10")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$70, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$70, DW_AT_bit_size(0x01)
	.dwattr $C$DW$70, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$70, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$71	.dwtag  DW_TAG_member
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$71, DW_AT_name("GPIO11")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$71, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$71, DW_AT_bit_size(0x01)
	.dwattr $C$DW$71, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$71, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$72	.dwtag  DW_TAG_member
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$72, DW_AT_name("GPIO12")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$72, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$72, DW_AT_bit_size(0x01)
	.dwattr $C$DW$72, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$72, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$73	.dwtag  DW_TAG_member
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$73, DW_AT_name("GPIO13")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$73, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$73, DW_AT_bit_size(0x01)
	.dwattr $C$DW$73, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$73, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$74	.dwtag  DW_TAG_member
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$74, DW_AT_name("GPIO14")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$74, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$74, DW_AT_bit_size(0x01)
	.dwattr $C$DW$74, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$74, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$75	.dwtag  DW_TAG_member
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$75, DW_AT_name("GPIO15")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$75, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$75, DW_AT_bit_size(0x01)
	.dwattr $C$DW$75, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$75, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$76	.dwtag  DW_TAG_member
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$76, DW_AT_name("GPIO16")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$76, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$76, DW_AT_bit_size(0x01)
	.dwattr $C$DW$76, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$76, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$77	.dwtag  DW_TAG_member
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$77, DW_AT_name("GPIO17")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$77, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$77, DW_AT_bit_size(0x01)
	.dwattr $C$DW$77, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$77, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$78	.dwtag  DW_TAG_member
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$78, DW_AT_name("GPIO18")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$78, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$78, DW_AT_bit_size(0x01)
	.dwattr $C$DW$78, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$78, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$79	.dwtag  DW_TAG_member
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$79, DW_AT_name("GPIO19")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$79, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$79, DW_AT_bit_size(0x01)
	.dwattr $C$DW$79, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$79, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$80	.dwtag  DW_TAG_member
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$80, DW_AT_name("GPIO20")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$80, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$80, DW_AT_bit_size(0x01)
	.dwattr $C$DW$80, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$80, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$81	.dwtag  DW_TAG_member
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$81, DW_AT_name("GPIO21")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$81, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$81, DW_AT_bit_size(0x01)
	.dwattr $C$DW$81, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$81, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$82	.dwtag  DW_TAG_member
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$82, DW_AT_name("GPIO22")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$82, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$82, DW_AT_bit_size(0x01)
	.dwattr $C$DW$82, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$82, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$83	.dwtag  DW_TAG_member
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$83, DW_AT_name("GPIO23")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$83, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$83, DW_AT_bit_size(0x01)
	.dwattr $C$DW$83, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$83, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$84	.dwtag  DW_TAG_member
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$84, DW_AT_name("GPIO24")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$84, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$84, DW_AT_bit_size(0x01)
	.dwattr $C$DW$84, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$84, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_name("GPIO25")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$85, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$85, DW_AT_bit_size(0x01)
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$86, DW_AT_name("GPIO26")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$86, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$86, DW_AT_bit_size(0x01)
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$87	.dwtag  DW_TAG_member
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$87, DW_AT_name("GPIO27")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$87, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$87, DW_AT_bit_size(0x01)
	.dwattr $C$DW$87, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$87, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$88	.dwtag  DW_TAG_member
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$88, DW_AT_name("GPIO28")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$88, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$88, DW_AT_bit_size(0x01)
	.dwattr $C$DW$88, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$88, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$89, DW_AT_name("GPIO29")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$89, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$89, DW_AT_bit_size(0x01)
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$90, DW_AT_name("GPIO30")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$90, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$90, DW_AT_bit_size(0x01)
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$91, DW_AT_name("GPIO31")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$91, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$91, DW_AT_bit_size(0x01)
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$22	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$22, DW_AT_name("GPADAT_REG")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x02)
$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$92, DW_AT_name("all")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$93, DW_AT_name("bit")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("GPBDAT_BITS")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x02)
$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$94, DW_AT_name("GPIO32")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$94, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$94, DW_AT_bit_size(0x01)
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$95, DW_AT_name("GPIO33")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$95, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$95, DW_AT_bit_size(0x01)
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$96, DW_AT_name("GPIO34")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$96, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$96, DW_AT_bit_size(0x01)
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$97, DW_AT_name("GPIO35")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$97, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$97, DW_AT_bit_size(0x01)
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$98, DW_AT_name("GPIO36")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$98, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$98, DW_AT_bit_size(0x01)
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$99, DW_AT_name("GPIO37")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$99, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$99, DW_AT_bit_size(0x01)
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$100, DW_AT_name("GPIO38")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$100, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$100, DW_AT_bit_size(0x01)
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$101, DW_AT_name("GPIO39")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$101, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$101, DW_AT_bit_size(0x01)
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$102, DW_AT_name("GPIO40")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$102, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$102, DW_AT_bit_size(0x01)
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$103, DW_AT_name("GPIO41")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$103, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$103, DW_AT_bit_size(0x01)
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$104, DW_AT_name("GPIO42")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$104, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$104, DW_AT_bit_size(0x01)
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$105, DW_AT_name("GPIO43")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$105, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$105, DW_AT_bit_size(0x01)
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$106, DW_AT_name("GPIO44")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$106, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$106, DW_AT_bit_size(0x01)
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$107, DW_AT_name("GPIO45")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$107, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$107, DW_AT_bit_size(0x01)
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$108, DW_AT_name("GPIO46")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$108, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$108, DW_AT_bit_size(0x01)
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$109, DW_AT_name("GPIO47")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$109, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$109, DW_AT_bit_size(0x01)
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$110, DW_AT_name("GPIO48")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$110, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$110, DW_AT_bit_size(0x01)
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$111, DW_AT_name("GPIO49")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$111, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$111, DW_AT_bit_size(0x01)
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$112, DW_AT_name("GPIO50")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$112, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$112, DW_AT_bit_size(0x01)
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$113, DW_AT_name("GPIO51")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$113, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$113, DW_AT_bit_size(0x01)
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$114, DW_AT_name("GPIO52")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$114, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$114, DW_AT_bit_size(0x01)
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$115, DW_AT_name("GPIO53")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$115, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$115, DW_AT_bit_size(0x01)
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$116, DW_AT_name("GPIO54")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$116, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$116, DW_AT_bit_size(0x01)
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$117, DW_AT_name("GPIO55")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$117, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$117, DW_AT_bit_size(0x01)
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$118, DW_AT_name("GPIO56")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$118, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$118, DW_AT_bit_size(0x01)
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$119, DW_AT_name("GPIO57")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$119, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$119, DW_AT_bit_size(0x01)
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$120, DW_AT_name("GPIO58")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$120, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$120, DW_AT_bit_size(0x01)
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$121, DW_AT_name("GPIO59")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$121, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$121, DW_AT_bit_size(0x01)
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$122, DW_AT_name("GPIO60")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$122, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$122, DW_AT_bit_size(0x01)
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$123, DW_AT_name("GPIO61")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$123, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$123, DW_AT_bit_size(0x01)
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$124, DW_AT_name("GPIO62")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$124, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$124, DW_AT_bit_size(0x01)
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$125, DW_AT_name("GPIO63")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$125, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$125, DW_AT_bit_size(0x01)
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$24, DW_AT_name("GPBDAT_REG")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x02)
$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$126, DW_AT_name("all")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$127, DW_AT_name("bit")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("GPCDAT_BITS")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x02)
$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$128, DW_AT_name("GPIO64")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$128, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$128, DW_AT_bit_size(0x01)
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$129, DW_AT_name("GPIO65")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$129, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$129, DW_AT_bit_size(0x01)
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$130, DW_AT_name("GPIO66")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$130, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$130, DW_AT_bit_size(0x01)
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$131, DW_AT_name("GPIO67")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$131, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$131, DW_AT_bit_size(0x01)
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$132, DW_AT_name("GPIO68")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$132, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$132, DW_AT_bit_size(0x01)
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$133, DW_AT_name("GPIO69")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$133, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$133, DW_AT_bit_size(0x01)
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$134, DW_AT_name("GPIO70")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$134, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$134, DW_AT_bit_size(0x01)
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$135, DW_AT_name("GPIO71")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$135, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$135, DW_AT_bit_size(0x01)
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$136, DW_AT_name("GPIO72")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$136, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$136, DW_AT_bit_size(0x01)
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$137, DW_AT_name("GPIO73")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$137, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$137, DW_AT_bit_size(0x01)
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$138, DW_AT_name("GPIO74")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$138, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$138, DW_AT_bit_size(0x01)
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$139, DW_AT_name("GPIO75")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$139, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$139, DW_AT_bit_size(0x01)
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$140, DW_AT_name("GPIO76")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$140, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$140, DW_AT_bit_size(0x01)
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$141, DW_AT_name("GPIO77")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$141, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$141, DW_AT_bit_size(0x01)
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$142, DW_AT_name("GPIO78")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$142, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$142, DW_AT_bit_size(0x01)
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$143, DW_AT_name("GPIO79")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$143, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$143, DW_AT_bit_size(0x01)
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$144, DW_AT_name("GPIO80")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$144, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$144, DW_AT_bit_size(0x01)
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$145, DW_AT_name("GPIO81")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$145, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$145, DW_AT_bit_size(0x01)
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$146, DW_AT_name("GPIO82")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$146, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$146, DW_AT_bit_size(0x01)
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$147, DW_AT_name("GPIO83")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$147, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$147, DW_AT_bit_size(0x01)
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$148, DW_AT_name("GPIO84")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$148, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$148, DW_AT_bit_size(0x01)
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$149, DW_AT_name("GPIO85")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$149, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$149, DW_AT_bit_size(0x01)
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$150, DW_AT_name("GPIO86")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$150, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$150, DW_AT_bit_size(0x01)
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$151, DW_AT_name("GPIO87")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$151, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$151, DW_AT_bit_size(0x01)
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$152, DW_AT_name("rsvd1")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$152, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$152, DW_AT_bit_size(0x08)
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$26, DW_AT_name("GPCDAT_REG")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x02)
$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$153, DW_AT_name("all")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$154, DW_AT_name("bit")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("GPIO_DATA_REGS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x20)
$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$155, DW_AT_name("GPADAT")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_GPADAT")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$156, DW_AT_name("GPASET")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_GPASET")
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$157, DW_AT_name("GPACLEAR")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_GPACLEAR")
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$158, DW_AT_name("GPATOGGLE")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_GPATOGGLE")
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$159, DW_AT_name("GPBDAT")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_GPBDAT")
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$160, DW_AT_name("GPBSET")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_GPBSET")
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$161, DW_AT_name("GPBCLEAR")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_GPBCLEAR")
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$162, DW_AT_name("GPBTOGGLE")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_GPBTOGGLE")
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$163, DW_AT_name("GPCDAT")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_GPCDAT")
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$164, DW_AT_name("GPCSET")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_GPCSET")
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$165, DW_AT_name("GPCCLEAR")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_GPCCLEAR")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$166, DW_AT_name("GPCTOGGLE")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_GPCTOGGLE")
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$167, DW_AT_name("rsvd1")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$168	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$28)

$C$DW$T$43	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$168)


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("XBANK_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$169, DW_AT_name("BANK")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_BANK")
	.dwattr $C$DW$169, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$169, DW_AT_bit_size(0x03)
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$170, DW_AT_name("BCYC")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_BCYC")
	.dwattr $C$DW$170, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$170, DW_AT_bit_size(0x03)
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$171, DW_AT_name("rsvd")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$171, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$171, DW_AT_bit_size(0x0a)
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("XBANK_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$172, DW_AT_name("all")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$173, DW_AT_name("bit")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("XINTCNF2_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x02)
$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$174, DW_AT_name("WRBUFF")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_WRBUFF")
	.dwattr $C$DW$174, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$174, DW_AT_bit_size(0x02)
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$175, DW_AT_name("CLKMODE")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_CLKMODE")
	.dwattr $C$DW$175, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$175, DW_AT_bit_size(0x01)
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$176, DW_AT_name("CLKOFF")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_CLKOFF")
	.dwattr $C$DW$176, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$176, DW_AT_bit_size(0x01)
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$177, DW_AT_name("rsvd1")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$177, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$177, DW_AT_bit_size(0x02)
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$178, DW_AT_name("WLEVEL")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_WLEVEL")
	.dwattr $C$DW$178, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$178, DW_AT_bit_size(0x02)
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$179, DW_AT_name("rsvd2")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$179, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$179, DW_AT_bit_size(0x01)
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$180, DW_AT_name("HOLD")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_HOLD")
	.dwattr $C$DW$180, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$180, DW_AT_bit_size(0x01)
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$181, DW_AT_name("HOLDS")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_HOLDS")
	.dwattr $C$DW$181, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$181, DW_AT_bit_size(0x01)
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$182, DW_AT_name("HOLDAS")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_HOLDAS")
	.dwattr $C$DW$182, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$182, DW_AT_bit_size(0x01)
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$183, DW_AT_name("rsvd3")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$183, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$183, DW_AT_bit_size(0x04)
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$184, DW_AT_name("XTIMCLK")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_XTIMCLK")
	.dwattr $C$DW$184, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$184, DW_AT_bit_size(0x03)
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$185, DW_AT_name("rsvd4")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$185, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$185, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("XINTCNF2_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x02)
$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$186, DW_AT_name("all")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$187, DW_AT_name("bit")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$36	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$36, DW_AT_name("XINTF_REGS")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x1e)
$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$188, DW_AT_name("XTIMING0")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_XTIMING0")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$189, DW_AT_name("rsvd1")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$190, DW_AT_name("XTIMING6")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_XTIMING6")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$191, DW_AT_name("XTIMING7")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_XTIMING7")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$192, DW_AT_name("rsvd2")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$193, DW_AT_name("XINTCNF2")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_XINTCNF2")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$194, DW_AT_name("rsvd3")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$195, DW_AT_name("XBANK")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_XBANK")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$196, DW_AT_name("rsvd4")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$197, DW_AT_name("XREVISION")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_XREVISION")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$198, DW_AT_name("rsvd5")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_rsvd5")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$199, DW_AT_name("XRESET")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_XRESET")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36

$C$DW$200	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$36)

$C$DW$T$46	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$200)


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("XRESET_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$201, DW_AT_name("XHARDRESET")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_XHARDRESET")
	.dwattr $C$DW$201, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$201, DW_AT_bit_size(0x01)
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$202, DW_AT_name("rsvd1")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$202, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$202, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("XRESET_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$203, DW_AT_name("all")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$204, DW_AT_name("bit")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("XTIMING_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x02)
$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$205, DW_AT_name("XWRTRAIL")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_XWRTRAIL")
	.dwattr $C$DW$205, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$205, DW_AT_bit_size(0x02)
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$206, DW_AT_name("XWRACTIVE")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_XWRACTIVE")
	.dwattr $C$DW$206, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$206, DW_AT_bit_size(0x03)
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$207, DW_AT_name("XWRLEAD")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_XWRLEAD")
	.dwattr $C$DW$207, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$207, DW_AT_bit_size(0x02)
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$208, DW_AT_name("XRDTRAIL")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_XRDTRAIL")
	.dwattr $C$DW$208, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$208, DW_AT_bit_size(0x02)
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$209, DW_AT_name("XRDACTIVE")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_XRDACTIVE")
	.dwattr $C$DW$209, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$209, DW_AT_bit_size(0x03)
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$210, DW_AT_name("XRDLEAD")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_XRDLEAD")
	.dwattr $C$DW$210, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$210, DW_AT_bit_size(0x02)
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$211, DW_AT_name("USEREADY")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_USEREADY")
	.dwattr $C$DW$211, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$211, DW_AT_bit_size(0x01)
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$212, DW_AT_name("READYMODE")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_READYMODE")
	.dwattr $C$DW$212, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$212, DW_AT_bit_size(0x01)
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$213, DW_AT_name("XSIZE")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_XSIZE")
	.dwattr $C$DW$213, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$213, DW_AT_bit_size(0x02)
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$214, DW_AT_name("rsvd1")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$214, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$214, DW_AT_bit_size(0x04)
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_name("X2TIMING")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_X2TIMING")
	.dwattr $C$DW$215, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$215, DW_AT_bit_size(0x01)
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_name("rsvd3")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$216, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$216, DW_AT_bit_size(0x09)
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("XTIMING_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x02)
$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$217, DW_AT_name("all")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$218, DW_AT_name("bit")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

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

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)


$C$DW$T$27	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x08)
$C$DW$219	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$219, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$27


$C$DW$T$35	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x02)
$C$DW$220	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$220, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$35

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

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("Uint32")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)


$C$DW$T$33	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x0a)
$C$DW$221	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$221, DW_AT_upper_bound(0x04)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x04)
$C$DW$222	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$222, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$34

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)


$C$DW$T$64	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x06)
$C$DW$223	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$223, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$64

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

$C$DW$224	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$224, DW_AT_name("AL")
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg0]

$C$DW$225	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$225, DW_AT_name("AH")
	.dwattr $C$DW$225, DW_AT_location[DW_OP_reg1]

$C$DW$226	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$226, DW_AT_name("PL")
	.dwattr $C$DW$226, DW_AT_location[DW_OP_reg2]

$C$DW$227	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$227, DW_AT_name("PH")
	.dwattr $C$DW$227, DW_AT_location[DW_OP_reg3]

$C$DW$228	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$228, DW_AT_name("SP")
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg20]

$C$DW$229	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$229, DW_AT_name("XT")
	.dwattr $C$DW$229, DW_AT_location[DW_OP_reg21]

$C$DW$230	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$230, DW_AT_name("T")
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg22]

$C$DW$231	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$231, DW_AT_name("ST0")
	.dwattr $C$DW$231, DW_AT_location[DW_OP_reg23]

$C$DW$232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$232, DW_AT_name("ST1")
	.dwattr $C$DW$232, DW_AT_location[DW_OP_reg24]

$C$DW$233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$233, DW_AT_name("PC")
	.dwattr $C$DW$233, DW_AT_location[DW_OP_reg25]

$C$DW$234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$234, DW_AT_name("RPC")
	.dwattr $C$DW$234, DW_AT_location[DW_OP_reg26]

$C$DW$235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$235, DW_AT_name("FP")
	.dwattr $C$DW$235, DW_AT_location[DW_OP_reg28]

$C$DW$236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$236, DW_AT_name("DP")
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg29]

$C$DW$237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$237, DW_AT_name("SXM")
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg30]

$C$DW$238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$238, DW_AT_name("PM")
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg31]

$C$DW$239	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$239, DW_AT_name("OVM")
	.dwattr $C$DW$239, DW_AT_location[DW_OP_regx 0x20]

$C$DW$240	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$240, DW_AT_name("PAGE0")
	.dwattr $C$DW$240, DW_AT_location[DW_OP_regx 0x21]

$C$DW$241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$241, DW_AT_name("AMODE")
	.dwattr $C$DW$241, DW_AT_location[DW_OP_regx 0x22]

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("INTM")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_regx 0x23]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("IFR")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_regx 0x24]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("IER")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_regx 0x25]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("V")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_regx 0x26]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("VOL")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("AR0")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg4]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("XAR0")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_reg5]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("AR1")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg6]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("XAR1")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg7]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("AR2")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg8]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("XAR2")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg9]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("AR3")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg10]

$C$DW$255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$255, DW_AT_name("XAR3")
	.dwattr $C$DW$255, DW_AT_location[DW_OP_reg11]

$C$DW$256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$256, DW_AT_name("AR4")
	.dwattr $C$DW$256, DW_AT_location[DW_OP_reg12]

$C$DW$257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$257, DW_AT_name("XAR4")
	.dwattr $C$DW$257, DW_AT_location[DW_OP_reg13]

$C$DW$258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$258, DW_AT_name("AR5")
	.dwattr $C$DW$258, DW_AT_location[DW_OP_reg14]

$C$DW$259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$259, DW_AT_name("XAR5")
	.dwattr $C$DW$259, DW_AT_location[DW_OP_reg15]

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("AR6")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_reg16]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("XAR6")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg17]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("AR7")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_reg18]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("XAR7")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_reg19]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("R0HL")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("R0H")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("R1HL")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("R1H")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_regx 0x30]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("R2HL")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_regx 0x33]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("R2H")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_regx 0x34]

$C$DW$270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$270, DW_AT_name("R3HL")
	.dwattr $C$DW$270, DW_AT_location[DW_OP_regx 0x37]

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("R3H")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_regx 0x38]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("R4HL")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("R4H")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("R5HL")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("R5H")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_regx 0x40]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("R6HL")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_regx 0x43]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("R6H")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_regx 0x44]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("R7HL")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_regx 0x47]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("R7H")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_regx 0x48]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("RBL")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_regx 0x49]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("RB")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("STFL")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_regx 0x27]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("STF")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_regx 0x28]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

