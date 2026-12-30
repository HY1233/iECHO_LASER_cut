;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:05 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ssprintf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$105)

$C$DW$3	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("OthertoCharCpy")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_OthertoCharCpy")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)

$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$3)

$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$3)

$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$4


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("ChartoOtherCpy")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ChartoOtherCpy")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$3)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$3)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$9

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/objacces.if F:/iECHO_LASER_cut/realease/objacces.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\245042 
	.sect	".text"
	.clink
	.global	_accessDictionaryError

$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("accessDictionaryError")
	.dwattr $C$DW$14, DW_AT_low_pc(_accessDictionaryError)
	.dwattr $C$DW$14, DW_AT_high_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_accessDictionaryError")
	.dwattr $C$DW$14, DW_AT_external
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$14, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$14, DW_AT_TI_begin_line(0x2d)
	.dwattr $C$DW$14, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$14, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 46,column 1,is_stmt,address _accessDictionaryError,isa 0

	.dwfde $C$DW$CIE, _accessDictionaryError
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_name("index")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg12]

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_name("subIndex")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg14]

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_name("sizeDataDict")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_sizeDataDict")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$17, DW_AT_location[DW_OP_reg0]

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_name("sizeDataGiven")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_sizeDataGiven")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_breg20 -10]

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_name("code")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_code")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
;  45 | UNS8 accessDictionaryError(UNS16 index, UNS8 subIndex, UNS32 sizeDataDi
;     | ct, UNS32 sizeDataGiven, UNS32 code)                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _accessDictionaryError        FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_accessDictionaryError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR2   assigned to _code
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("code")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_code")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg8]

;----------------------------------------------------------------------
;  47 | #ifdef DEBUG_ERR_CONSOLE_ON                                            
;----------------------------------------------------------------------
        MOVL      XAR2,*-SP[12]         ; [CPU_] |46| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 48,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  48 | MSG_ERR(0x2B09,"Dictionary index : ", index);                          
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |48| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |48| 
        MOV       *-SP[3],#11017        ; [CPU_] |48| 
$C$DW$21	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$21, DW_AT_low_pc(0x00)
	.dwattr $C$DW$21, DW_AT_name("_ssprintf")
	.dwattr $C$DW$21, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |48| 
        ; call occurs [#_ssprintf] ; [] |48| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 49,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  49 | MSG_ERR(0X2B10,"           subindex : ", subIndex);                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |49| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |49| 
        MOV       *-SP[3],#11024        ; [CPU_] |49| 
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_name("_ssprintf")
	.dwattr $C$DW$22, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |49| 
        ; call occurs [#_ssprintf] ; [] |49| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 50,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  50 | switch (code) {                                                        
;  51 | case  OD_NO_SUCH_OBJECT:                                               
;  52 |   MSG_ERR(0x2B11,"Index not found ", index);                           
;  53 |   break;                                                               
;  54 | case OD_NO_SUCH_SUBINDEX :                                             
;  55 |   MSG_ERR(0x2B12,"SubIndex not found ", subIndex);                     
;  56 |   break;                                                               
;  57 | case OD_WRITE_NOT_ALLOWED :                                            
;  58 |   MSG_ERR(0x2B13,"Write not allowed, data is read only ", index);      
;  59 |   break;                                                               
;  60 | case OD_LENGTH_DATA_INVALID :                                          
;  61 |   MSG_ERR(0x2B14,"Conflict size data. Should be (bytes)  : ", sizeDataD
;     | ict);                                                                  
;  62 |   MSG_ERR(0x2B15,"But you have given the size  : ", sizeDataGiven);    
;  63 |   break;                                                               
;  64 | case OD_NOT_MAPPABLE :                                                 
;  65 |   MSG_ERR(0x2B16,"Not mappable data in a PDO at index    : ", index);  
;  66 |   break;                                                               
;  67 | case OD_VALUE_TOO_LOW :                                                
;  68 |   MSG_ERR(0x2B17,"Value range error : value too low. SDOabort : ", code
;     | );                                                                     
;  69 |   break;                                                               
;  70 | case OD_VALUE_TOO_HIGH :                                               
;  71 |   MSG_ERR(0x2B18,"Value range error : value too high. SDOabort : ", cod
;     | e);                                                                    
;  72 |   break;                                                               
;  73 | default :                                                              
;----------------------------------------------------------------------
        MOV       AL,#16                ; [CPU_] |50| 
        MOV       AH,#1543              ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L1,LT              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L6,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        MOV       AL,#2                 ; [CPU_] |50| 
        MOV       AH,#1537              ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L9,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        MOV       ACC,#3076 << 15       ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L8,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        MOV       AL,#65                ; [CPU_] |50| 
        MOV       AH,#1540              ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L7,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        B         $C$L2,UNC             ; [CPU_] |50| 
        ; branch occurs ; [] |50| 
$C$L1:    
        MOV       AL,#17                ; [CPU_] |50| 
        MOV       AH,#1545              ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L5,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        MOV       AL,#49                ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L4,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
        MOV       AL,#50                ; [CPU_] |50| 
        CMPL      ACC,XAR2              ; [CPU_] |50| 
        B         $C$L3,EQ              ; [CPU_] |50| 
        ; branchcc occurs ; [] |50| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 74,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | MSG_ERR(0x2B20, "Unknown error code : ", code);                        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |74| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |74| 
        MOV       *-SP[3],#11040        ; [CPU_] |74| 
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_name("_ssprintf")
	.dwattr $C$DW$23, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |74| 
        ; call occurs [#_ssprintf] ; [] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 75,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  76 | #endif                                                                 
;----------------------------------------------------------------------
        B         $C$L10,UNC            ; [CPU_] |75| 
        ; branch occurs ; [] |75| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 71,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |71| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |71| 
        MOV       *-SP[3],#11032        ; [CPU_] |71| 
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_name("_ssprintf")
	.dwattr $C$DW$24, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |71| 
        ; call occurs [#_ssprintf] ; [] |71| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 72,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |72| 
        ; branch occurs ; [] |72| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 68,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |68| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |68| 
        MOV       *-SP[3],#11031        ; [CPU_] |68| 
$C$DW$25	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$25, DW_AT_low_pc(0x00)
	.dwattr $C$DW$25, DW_AT_name("_ssprintf")
	.dwattr $C$DW$25, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |68| 
        ; call occurs [#_ssprintf] ; [] |68| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 69,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |69| 
        ; branch occurs ; [] |69| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 55,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |55| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |55| 
        MOV       *-SP[3],#11026        ; [CPU_] |55| 
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_name("_ssprintf")
	.dwattr $C$DW$26, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |55| 
        ; call occurs [#_ssprintf] ; [] |55| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 56,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |56| 
        ; branch occurs ; [] |56| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 61,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |61| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |61| 
        MOV       *-SP[3],#11028        ; [CPU_] |61| 
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_name("_ssprintf")
	.dwattr $C$DW$27, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |61| 
        ; call occurs [#_ssprintf] ; [] |61| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 62,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |62| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |62| 
        MOV       *-SP[3],#11029        ; [CPU_] |62| 
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_name("_ssprintf")
	.dwattr $C$DW$28, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |62| 
        ; call occurs [#_ssprintf] ; [] |62| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 63,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |63| 
        ; branch occurs ; [] |63| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 65,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |65| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |65| 
        MOV       *-SP[3],#11030        ; [CPU_] |65| 
$C$DW$29	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$29, DW_AT_low_pc(0x00)
	.dwattr $C$DW$29, DW_AT_name("_ssprintf")
	.dwattr $C$DW$29, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |65| 
        ; call occurs [#_ssprintf] ; [] |65| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 66,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |66| 
        ; branch occurs ; [] |66| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 52,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |52| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |52| 
        MOV       *-SP[3],#11025        ; [CPU_] |52| 
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_name("_ssprintf")
	.dwattr $C$DW$30, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |52| 
        ; call occurs [#_ssprintf] ; [] |52| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 53,column 5,is_stmt,isa 0
        B         $C$L10,UNC            ; [CPU_] |53| 
        ; branch occurs ; [] |53| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 58,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |58| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |58| 
        MOV       *-SP[3],#11027        ; [CPU_] |58| 
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_name("_ssprintf")
	.dwattr $C$DW$31, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |58| 
        ; call occurs [#_ssprintf] ; [] |58| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 78,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  78 | return 0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |78| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 79,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$14, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$14, DW_AT_TI_end_line(0x4f)
	.dwattr $C$DW$14, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$14

	.sect	".text"
	.clink
	.global	__getODentry

$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("_getODentry")
	.dwattr $C$DW$33, DW_AT_low_pc(__getODentry)
	.dwattr $C$DW$33, DW_AT_high_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("__getODentry")
	.dwattr $C$DW$33, DW_AT_external
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$33, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$33, DW_AT_TI_begin_line(0x51)
	.dwattr $C$DW$33, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$33, DW_AT_TI_max_frame_size(-22)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 82,column 1,is_stmt,address __getODentry,isa 0

	.dwfde $C$DW$CIE, __getODentry
$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_name("d")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$34, DW_AT_location[DW_OP_reg12]

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_name("wIndex")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg0]

$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_name("bSubindex")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg1]

$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_name("pDestData")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_pDestData")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg14]

$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_name("pExpectedSize")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_pExpectedSize")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_breg20 -24]

$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_name("pDataType")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_pDataType")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_breg20 -26]

$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_name("checkAccess")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_checkAccess")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_breg20 -27]

$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_name("endianize")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_endianize")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_breg20 -28]

;----------------------------------------------------------------------
;  81 | UNS32 _getODentry( CO_Data* d, UNS16 wIndex, UNS8 bSubindex, void * pDe
;     | stData, UNS32 * pExpectedSize, UNS8 * pDataType, UNS8 checkAccess,UNS8 
;     | endianize)                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __getODentry                  FR SIZE:  20           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 10 Auto,  6 SOE     *
;***************************************************************

__getODentry:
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
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -22
;* AR6   assigned to $O$S1
;* AR6   assigned to _wIndex
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("wIndex")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg16]

;* AR2   assigned to _bSubindex
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("bSubindex")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg8]

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("pDestData")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_pDestData")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_breg20 -12]

;* AR1   assigned to _pExpectedSize
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("pExpectedSize")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_pExpectedSize")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _pDataType
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("pDataType")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_pDataType")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg10]

$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("checkAccess")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_checkAccess")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_breg20 -9]

$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("errorCode")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_breg20 -6]

$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("szData")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_szData")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_breg20 -14]

;* AR4   assigned to _ptrTable
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("ptrTable")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_ptrTable")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg12]

$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("Callback")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_breg20 -8]

;* AR7   assigned to _ptr
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("ptr")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_ptr")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_reg18]

;* PL    assigned to _ptr_start
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("ptr_start")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_ptr_start")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg2]

;* AR6   assigned to _ptr_end
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("ptr_end")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_ptr_end")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _ptr_dest
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("ptr_dest")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_ptr_dest")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  84 | UNS32 errorCode;                                                       
;  85 | UNS32 szData;                                                          
;  86 | const indextable *ptrTable;                                            
;  87 | ODCallback_t *Callback;                                                
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |82| 
        MOVZ      AR2,AH                ; [CPU_] |82| 
        MOVZ      AR7,*-SP[27]          ; [CPU_] |82| 
        MOVL      *-SP[12],XAR5         ; [CPU_] |82| 
        MOVL      XAR3,*-SP[26]         ; [CPU_] |82| 
        MOVL      XAR1,*-SP[24]         ; [CPU_] |82| 
        MOV       *-SP[9],AR7           ; [CPU_] |82| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 89,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | ptrTable = (*d->scanIndexOD)(wIndex, &errorCode, &Callback); // È¡ Ë÷Òý
;     | Èë¿Ú µØÖ· ¼°»Øµ÷º¯Êý Callback                                          
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |89| 
        ADD       ACC,#2961 << 1        ; [CPU_] |89| 
        MOVL      XAR4,ACC              ; [CPU_] |89| 
        MOVZ      AR5,SP                ; [CPU_] |89| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |89| 
        MOVZ      AR4,SP                ; [CPU_] |89| 
        SUBB      XAR5,#8               ; [CPU_U] |89| 
        MOVZ      AR5,AR5               ; [CPU_] |89| 
        MOV       AL,AR6                ; [CPU_] |89| 
        SUBB      XAR4,#6               ; [CPU_U] |89| 
        MOVZ      AR4,AR4               ; [CPU_] |89| 
$C$DW$56	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$56, DW_AT_low_pc(0x00)
	.dwattr $C$DW$56, DW_AT_TI_call
	.dwattr $C$DW$56, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |89| 
        ; call occurs [XAR7] ; [] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 90,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  90 | if (errorCode != OD_SUCCESSFUL)                                        
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |90| 
        B         $C$L11,EQ             ; [CPU_] |90| 
        ; branchcc occurs ; [] |90| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 91,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |91| 
        B         $C$L23,UNC            ; [CPU_] |91| 
        ; branch occurs ; [] |91| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 93,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | if( ptrTable->bSubCount <= bSubindex ) { /* ×ÜÊý <= Ë÷Òý Ôò³ö´í  */    
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMP       AL,*+XAR4[2]          ; [CPU_] |93| 
        B         $C$L12,LO             ; [CPU_] |93| 
        ; branchcc occurs ; [] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 95,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  95 | accessDictionaryError(wIndex, bSubindex, 0, 0, OD_NO_SUCH_SUBINDEX); /*
;     |  ³ö´íÂëÏÔÊ¾*/                                                          
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |95| 
        MOV       AL,#17                ; [CPU_] |95| 
        MOV       AH,#1545              ; [CPU_] |95| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |95| 
        MOVL      *-SP[4],ACC           ; [CPU_] |95| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |95| 
        ; call occurs [#_accessDictionaryError] ; [] |95| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 96,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  96 | return OD_NO_SUCH_SUBINDEX;                                            
;  98 |     //  Ö»Ð´ Ôò³ö´í                                                    
;----------------------------------------------------------------------
        MOV       AL,#17                ; [CPU_] |96| 
        MOV       AH,#1545              ; [CPU_] |96| 
        B         $C$L23,UNC            ; [CPU_] |96| 
        ; branch occurs ; [] |96| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 99,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | if (checkAccess/* Ö»¶Á»òÖ»Ð´ */ && (ptrTable->pSubindex[bSubindex].bAcc
;     | essType & WO/*Ö»Ð´*/)) {                                               
; 100 |   MSG_WAR(0x2B30, "Access Type : ", ptrTable->pSubindex[bSubindex].bAcc
;     | essType);                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[9]            ; [CPU_] 
        B         $C$L13,EQ             ; [CPU_] |99| 
        ; branchcc occurs ; [] |99| 
        MOVB      AL,#6                 ; [CPU_] |99| 
        MOV       T,AR2                 ; [CPU_] |99| 
        MPYU      ACC,T,AL              ; [CPU_] |99| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |99| 
        MOVL      XAR5,ACC              ; [CPU_] |99| 
        TBIT      *+XAR5[0],#0          ; [CPU_] |99| 
        B         $C$L13,NTC            ; [CPU_] |99| 
        ; branchcc occurs ; [] |99| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 101,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | accessDictionaryError(wIndex, bSubindex, 0, 0, OD_READ_NOT_ALLOWED);   
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |101| 
        MOV       AL,#1                 ; [CPU_] |101| 
        MOV       AH,#1537              ; [CPU_] |101| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |101| 
        MOVL      *-SP[4],ACC           ; [CPU_] |101| 
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$58, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |101| 
        ; call occurs [#_accessDictionaryError] ; [] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 102,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | return OD_READ_NOT_ALLOWED;                                            
; 104 |     // ÎÞÄ¿±ê ´æÖü µØÖ· Ôò³ö´í                                         
;----------------------------------------------------------------------
        MOV       AL,#1                 ; [CPU_] |102| 
        MOV       AH,#1537              ; [CPU_] |102| 
        B         $C$L23,UNC            ; [CPU_] |102| 
        ; branch occurs ; [] |102| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 105,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | if (pDestData == 0) {                                                  
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[12]          ; [CPU_] 
        B         $C$L14,NEQ            ; [CPU_] |105| 
        ; branchcc occurs ; [] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 106,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | return SDOABT_GENERAL_ERROR;                                           
; 108 |     //  ³¬³ö pExpectedSize »º´æ×Ö½ÚÊý Ôò³ö´í                           
;----------------------------------------------------------------------
        MOV       ACC,#4096 << 15       ; [CPU_] |106| 
        B         $C$L23,UNC            ; [CPU_] |106| 
        ; branch occurs ; [] |106| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 109,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | if (ptrTable->pSubindex[bSubindex].size > *pExpectedSize) { /* ×Öµä¶ÔÓ¦
;     | µÄ×Ö½ÚÊý > ÐèÈ¡ ×Ö½ÚÊý, Ôò³ö´í*/                                       
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |109| 
        MOV       T,AR2                 ; [CPU_] |109| 
        MPYU      ACC,T,AL              ; [CPU_] |109| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |109| 
        MOVL      XAR5,ACC              ; [CPU_] |109| 
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |109| 
        CMPL      ACC,*+XAR5[2]         ; [CPU_] |109| 
        B         $C$L15,HIS            ; [CPU_] |109| 
        ; branchcc occurs ; [] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 112,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | *pExpectedSize = ptrTable->pSubindex[bSubindex].size;                  
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |112| 
        MPYU      ACC,T,AL              ; [CPU_] |112| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |112| 
        MOVL      XAR4,ACC              ; [CPU_] |112| 
        MOVL      ACC,*+XAR4[2]         ; [CPU_] |112| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 113,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | return SDOABT_OUT_OF_MEMORY;                                           
;----------------------------------------------------------------------
        MOV       AL,#5                 ; [CPU_] |113| 
        MOV       AH,#1284              ; [CPU_] |113| 
        B         $C$L23,UNC            ; [CPU_] |113| 
        ; branch occurs ; [] |113| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 116,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | *pDataType = ptrTable->pSubindex[bSubindex].bDataType; // È¡ Êý¾ÝÀàÐÍ  
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |116| 
        MPYU      ACC,T,AL              ; [CPU_] |116| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |116| 
        MOVL      XAR5,ACC              ; [CPU_] |116| 
        MOV       AL,*+XAR5[1]          ; [CPU_] |116| 
        MOV       *+XAR3[0],AL          ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 117,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | szData = ptrTable->pSubindex[bSubindex].size; // È¡×Ö½ÚÊý µ½ szData    
; 119 | //#  ifdef CANOPEN_BIG_ENDIAN  /* int8,16,32,uint8,16,32 */            
; 120 | //  if(endianize && *pDataType > boolean && !(                         
; 121 | //         *pDataType >= visible_string &&                             
; 122 | //         *pDataType <= domain)) {                                    
; 123 | //    /* data must be transmited with low byte first */                
; 124 | //    UNS8 i, j = 0;                                                   
; 125 | //    MSG_WAR(boolean, "data type ", *pDataType);                      
; 126 | //    MSG_WAR(visible_string, "data type ", *pDataType);               
; 127 | //    for ( i = szData ; i > 0 ; i--) { /* ½»»» Ë³Ðòºó±£´æµ½ pDestData
;     | ÖÐ */                                                                  
; 128 | //      MSG_WAR(i," ", j);                                             
; 129 | //      ((UNS8*)pDestData)[j++] = ((UNS8*)ptrTable->pSubindex[bSubindex
;     | ].pObject)[i-1]; // ½»»» Êý¾Ý Ë³Ðò ±£´æµ½  pDestData ÖÐ                
; 130 | //    }                                                                
; 131 | //    *pExpectedSize = szData; /* È¡Êý¾Ý ´óÐ¡ */                       
; 132 | //  }                                                                  
; 133 | //  else /* no endianisation change */                                 
; 134 | //#  endif                                                             
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |117| 
        MPYU      ACC,T,AL              ; [CPU_] |117| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |117| 
        MOVL      XAR5,ACC              ; [CPU_] |117| 
        MOVL      ACC,*+XAR5[2]         ; [CPU_] |117| 
        MOVL      *-SP[14],ACC          ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 136,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | if(*pDataType != visible_string) { /* ·Ç×Ö·û´® */                      
; 137 |         OthertoCharCpy(szData,pDestData,ptrTable->pSubindex[bSubindex].
;     | pObject,*pDataType); //CANOPEN_BIG_ENDIAN                              
; 138 |     //memcpy(pDestData, ptrTable->pSubindex[bSubindex].pObject,szData);
; 139 |     *pExpectedSize = szData;                                           
; 140 | }else{ // ×Ö ·û ´®                                                     
;----------------------------------------------------------------------
        MOV       AL,*+XAR3[0]          ; [CPU_] |136| 
        CMPB      AL,#9                 ; [CPU_] |136| 
        B         $C$L21,NEQ            ; [CPU_] |136| 
        ; branchcc occurs ; [] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 146,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | UNS8 *ptr = (UNS8*)ptrTable->pSubindex[bSubindex].pObject;             
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |146| 
        MPYU      ACC,T,AL              ; [CPU_] |146| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |146| 
        MOVL      XAR4,ACC              ; [CPU_] |146| 
        MOVL      XAR7,*+XAR4[4]        ; [CPU_] |146| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 147,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | UNS8 *ptr_start = ptr;                                                 
;----------------------------------------------------------------------
        MOVL      P,XAR7                ; [CPU_] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 149,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | UNS8 *ptr_end = ptr + (*pExpectedSize ? *pExpectedSize : szData) ;     
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR1[0]         ; [CPU_] |149| 
        B         $C$L16,EQ             ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
        MOVL      XAR6,*+XAR1[0]        ; [CPU_] |149| 
        B         $C$L17,UNC            ; [CPU_] |149| 
        ; branch occurs ; [] |149| 
$C$L16:    
        MOVL      XAR6,*-SP[14]         ; [CPU_] 
$C$L17:    
        MOVL      ACC,XAR7              ; [CPU_] |149| 
        ADDL      XAR6,ACC              ; [CPU_] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 150,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | UNS8 *ptr_dest = (UNS8*)pDestData;                                     
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[12]         ; [CPU_] 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 151,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | while( *ptr && ptr < ptr_end){ /* ×Ö·û´®ÔòÖ±½Ó¿½±´ */                  
; 152 |     *(ptr_dest++) = *(ptr++); /* È¡Êý¾Ý */                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR7[0]          ; [CPU_] |151| 
        B         $C$L19,EQ             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
        MOVL      ACC,XAR6              ; [CPU_] 
        CMPL      ACC,XAR7              ; [CPU_] |151| 
        B         $C$L20,HI             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 155,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | *pExpectedSize = (UNS32) (ptr - ptr_start); /* È¡Êý¾Ý ´óÐ¡ */          
;----------------------------------------------------------------------
        MOVL      ACC,XAR7              ; [CPU_] |155| 
        SUBL      ACC,P                 ; [CPU_] |155| 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 157,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | if (*pExpectedSize < szData)  // ¼ÓÈë½áÊø ·û                           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        CMPL      ACC,*+XAR1[0]         ; [CPU_] |157| 
        B         $C$L22,LOS            ; [CPU_] |157| 
        ; branchcc occurs ; [] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 158,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | *(ptr) = 0;                                                            
;----------------------------------------------------------------------
        MOV       *+XAR7[0],#0          ; [CPU_] |158| 
        B         $C$L22,UNC            ; [CPU_] |158| 
        ; branch occurs ; [] |158| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 152,column 11,is_stmt,isa 0
        MOV       AL,*XAR7              ; [CPU_] |152| 
        MOV       *XAR4++,AL            ; [CPU_] |152| 
        ADDB      XAR7,#1               ; [CPU_] |152| 
        B         $C$L18,UNC            ; [CPU_] |152| 
        ; branch occurs ; [] |152| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 137,column 4,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |137| 
        MPYU      ACC,T,AL              ; [CPU_] |137| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |137| 
        MOVL      XAR4,ACC              ; [CPU_] |137| 
        MOV       AL,*-SP[14]           ; [CPU_] |137| 
        MOV       AH,*+XAR3[0]          ; [CPU_] |137| 
        MOVL      XAR5,*+XAR4[4]        ; [CPU_] |137| 
        MOVL      XAR4,*-SP[12]         ; [CPU_] |137| 
$C$DW$59	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$59, DW_AT_low_pc(0x00)
	.dwattr $C$DW$59, DW_AT_name("_OthertoCharCpy")
	.dwattr $C$DW$59, DW_AT_TI_call

        LCR       #_OthertoCharCpy      ; [CPU_] |137| 
        ; call occurs [#_OthertoCharCpy] ; [] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 139,column 7,is_stmt,isa 0
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        MOVL      *+XAR1[0],ACC         ; [CPU_] |139| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 161,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | return OD_SUCCESSFUL;                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |161| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 162,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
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
$C$DW$60	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$60, DW_AT_low_pc(0x00)
	.dwattr $C$DW$60, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$33, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$33, DW_AT_TI_end_line(0xa2)
	.dwattr $C$DW$33, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$33

	.sect	".text"
	.clink
	.global	__setODentry

$C$DW$61	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$61, DW_AT_name("_setODentry")
	.dwattr $C$DW$61, DW_AT_low_pc(__setODentry)
	.dwattr $C$DW$61, DW_AT_high_pc(0x00)
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("__setODentry")
	.dwattr $C$DW$61, DW_AT_external
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$61, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$61, DW_AT_TI_begin_line(0xa4)
	.dwattr $C$DW$61, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$61, DW_AT_TI_max_frame_size(-24)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 165,column 1,is_stmt,address __setODentry,isa 0

	.dwfde $C$DW$CIE, __setODentry
$C$DW$62	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$62, DW_AT_name("d")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg12]

$C$DW$63	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$63, DW_AT_name("wIndex")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg0]

$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_name("bSubindex")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg1]

$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_name("pSourceData")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_pSourceData")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg14]

$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_name("pExpectedSize")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_pExpectedSize")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_breg20 -26]

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("checkAccess")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_checkAccess")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_breg20 -27]

$C$DW$68	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$68, DW_AT_name("endianize")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_endianize")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_breg20 -28]

;----------------------------------------------------------------------
; 164 | UNS32 _setODentry( CO_Data* d, UNS16 wIndex,  UNS8 bSubindex, void * pS
;     | ourceData, UNS32 * pExpectedSize, UNS8 checkAccess, UNS8 endianize)/* »
;     | áµ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º¯Êý,  setODentry ÉèÖÃ ¶ÔÏó Öµ, µ÷ÓÃ»Øµ÷º¯Ê
;     | ý, ²¢ ·µ»Ø³ö´íÂë */                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __setODentry                  FR SIZE:  22           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 10 Auto,  8 SOE     *
;***************************************************************

__setODentry:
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
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -24
;* AR3   assigned to _d
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("d")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg10]

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("wIndex")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_breg20 -9]

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("bSubindex")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_breg20 -10]

;* AR2   assigned to _pExpectedSize
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("pExpectedSize")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_pExpectedSize")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg8]

$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("checkAccess")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_checkAccess")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_breg20 -11]

$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("szData")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_szData")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_breg20 -14]

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("dataType")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_breg20 -11]

$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("errorCode")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_breg20 -6]

;* AR1   assigned to _ptrTable
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("ptrTable")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_ptrTable")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg6]

$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("Callback")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 166 | UNS32 szData;                                                          
; 167 | UNS8 dataType;                                                         
; 168 | UNS32 errorCode;                                                       
; 169 | const indextable *ptrTable;                                            
; 170 | ODCallback_t *Callback;                                                
;----------------------------------------------------------------------
        MOVL      XAR3,XAR4             ; [CPU_] |165| 
        MOV32     R4H,XAR5              ; [CPU_] |165| 
        MOVZ      AR6,*-SP[27]          ; [CPU_] |165| 
        MOV       *-SP[10],AH           ; [CPU_] |165| 
        MOV       *-SP[9],AL            ; [CPU_] |165| 
        MOVL      XAR2,*-SP[26]         ; [CPU_] |165| 
        MOV       *-SP[11],AR6          ; [CPU_] |165| 
        MOVZ      AR6,AL                ; [CPU_] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 172,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | ptrTable =(*d->scanIndexOD)(wIndex, &errorCode, &Callback); // È¡ Ë÷ÒýÈ
;     | ë¿Ú µØÖ· ¼°»Øµ÷º¯Êý Callback                                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |172| 
        ADD       ACC,#2961 << 1        ; [CPU_] |172| 
        MOVL      XAR4,ACC              ; [CPU_] |172| 
        MOVZ      AR5,SP                ; [CPU_] |172| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |172| 
        MOVZ      AR4,SP                ; [CPU_] |172| 
        SUBB      XAR5,#8               ; [CPU_U] |172| 
        MOVZ      AR5,AR5               ; [CPU_] |172| 
        MOV       AL,AR6                ; [CPU_] |172| 
        SUBB      XAR4,#6               ; [CPU_U] |172| 
        MOVZ      AR4,AR4               ; [CPU_] |172| 
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_TI_call
	.dwattr $C$DW$79, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |172| 
        ; call occurs [XAR7] ; [] |172| 
        MOVL      XAR1,XAR4             ; [CPU_] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 173,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 173 | if (errorCode != OD_SUCCESSFUL)                                        
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |173| 
        B         $C$L24,EQ             ; [CPU_] |173| 
        ; branchcc occurs ; [] |173| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 174,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 174 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |174| 
        B         $C$L35,UNC            ; [CPU_] |174| 
        ; branch occurs ; [] |174| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 176,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | if( ptrTable->bSubCount <= bSubindex ) { /* ×ÓË÷ÒýÖµ ³¬³öË÷Òý×ÜÖµ Ôò³ö´
;     | í */                                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[10]           ; [CPU_] 
        CMP       AL,*+XAR1[2]          ; [CPU_] |176| 
        B         $C$L25,LO             ; [CPU_] |176| 
        ; branchcc occurs ; [] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 178,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | accessDictionaryError(wIndex, bSubindex, 0, *pExpectedSize, OD_NO_SUCH_
;     | SUBINDEX);                                                             
;----------------------------------------------------------------------
        MOVL      XAR6,*+XAR2[0]        ; [CPU_] |178| 
        MOV       AL,#17                ; [CPU_] |178| 
        MOV       AH,#1545              ; [CPU_] |178| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |178| 
        MOVL      *-SP[4],ACC           ; [CPU_] |178| 
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$80, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |178| 
        ; call occurs [#_accessDictionaryError] ; [] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 179,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | return OD_NO_SUCH_SUBINDEX;                                            
; 181 | // Ö»¶Á Ôò³ö´í                                                         
;----------------------------------------------------------------------
        MOV       AL,#17                ; [CPU_] |179| 
        MOV       AH,#1545              ; [CPU_] |179| 
        B         $C$L35,UNC            ; [CPU_] |179| 
        ; branch occurs ; [] |179| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 182,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | if (checkAccess/* RO,WO*/ && (ptrTable->pSubindex[bSubindex].bAccessTyp
;     | e == RO)) {                                                            
; 183 |   MSG_WAR(0x2B25, "Access Type : ", ptrTable->pSubindex[bSubindex].bAcc
;     | essType);                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] 
        B         $C$L26,EQ             ; [CPU_] |182| 
        ; branchcc occurs ; [] |182| 
        MOVB      AL,#6                 ; [CPU_] |182| 
        MOV       T,*-SP[10]            ; [CPU_] |182| 
        MPYU      ACC,T,AL              ; [CPU_] |182| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |182| 
        MOVL      XAR4,ACC              ; [CPU_] |182| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |182| 
        CMPB      AL,#2                 ; [CPU_] |182| 
        B         $C$L26,NEQ            ; [CPU_] |182| 
        ; branchcc occurs ; [] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 184,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | accessDictionaryError(wIndex, bSubindex, 0, *pExpectedSize, OD_WRITE_NO
;     | T_ALLOWED);                                                            
;----------------------------------------------------------------------
        MOVL      XAR6,*+XAR2[0]        ; [CPU_] |184| 
        MOV       AL,#2                 ; [CPU_] |184| 
        MOV       AH,#1537              ; [CPU_] |184| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |184| 
        MOVL      *-SP[4],ACC           ; [CPU_] |184| 
$C$DW$81	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$81, DW_AT_low_pc(0x00)
	.dwattr $C$DW$81, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$81, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |184| 
        ; call occurs [#_accessDictionaryError] ; [] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 185,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | return OD_WRITE_NOT_ALLOWED;                                           
; 188 |     // È¡Êý¾ÝÀàÐÍ dataType, ´óÐ¡ szData                                
;----------------------------------------------------------------------
        MOV       AL,#2                 ; [CPU_] |185| 
        MOV       AH,#1537              ; [CPU_] |185| 
        B         $C$L35,UNC            ; [CPU_] |185| 
        ; branch occurs ; [] |185| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 189,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | dataType = ptrTable->pSubindex[bSubindex].bDataType;                   
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |189| 
        MOV       T,*-SP[10]            ; [CPU_] |189| 
        MPYU      ACC,T,AL              ; [CPU_] |189| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |189| 
        MOVL      XAR4,ACC              ; [CPU_] |189| 
        MOV       AL,*+XAR4[1]          ; [CPU_] |189| 
        MOV       *-SP[11],AL           ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 190,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | szData = ptrTable->pSubindex[bSubindex].size;                          
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |190| 
        MPYU      ACC,T,AL              ; [CPU_] |190| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |190| 
        MOVL      XAR4,ACC              ; [CPU_] |190| 
        MOVL      ACC,*+XAR4[2]         ; [CPU_] |190| 
        MOVL      *-SP[14],ACC          ; [CPU_] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | switch(dataType)        // 16bits Îª char ÒýÆðµÄÎÊÌâ                   
; 193 |         case    int16 :                                                
; 194 |         case    uint16:                                                
; 195 |         case    int32 :                                                
; 196 |         case    uint32:                                                
; 197 |         case    real32:                                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] 
        MOV       AH,AL                 ; [CPU_] |191| 
        ADDB      AH,#-3                ; [CPU_] |191| 
        CMPB      AH,#1                 ; [CPU_] |191| 
        B         $C$L27,LOS            ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
        ADDB      AL,#-6                ; [CPU_] |191| 
        CMPB      AL,#2                 ; [CPU_] |191| 
        B         $C$L28,HI             ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 199,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | szData *= 2;    // ÒÔ 16bits Îª char                                   
; 200 | break;                                                                 
; 202 | case    boolean:                                                       
; 203 | case    int8  :                                                        
; 204 | case    uint8 :                                                        
; 205 | default:                                                               
; 206 | break;                                                                 
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        LSL       ACC,1                 ; [CPU_] |199| 
        MOVL      *-SP[14],ACC          ; [CPU_] |199| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 210,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | if( *pExpectedSize == 0 || *pExpectedSize == szData || (dataType == vis
;     | ible_string && *pExpectedSize < szData))                               
; 212 |               //#ifdef CANOPEN_BIG_ENDIAN                              
; 213 |               //#endif                                                 
; 214 |             errorCode = (*d->valueRangeTest)(dataType, pSourceData);  /
;     | / ²â pSourceData ÊÇ·ñÎª0. Òò 0x1003 Ê±, dataType==EMCÊ± pSourceData Ö»Ô
;     | ÊÐí Éè 0                                                               
; 215 |             if (errorCode) {                                           
; 216 |               accessDictionaryError(wIndex, bSubindex, szData, *pExpect
;     | edSize, errorCode);                                                    
; 217 |               return errorCode;                                        
; 219 |               //------ ¸´ÖÆÊý¾Ý -----------                            
; 220 |                 //if(wIndex == 0x3004) // ÎÄ¼þ¿½±´ Ðè²ÉÓÃ¶ÓÁÐ , ²¢ÐèÒª
;     | ²ÉÓÃ»Øµ÷º¯Êý ½øÐÐÓ¦´ð (¿ìËÙ SDO)                                       
; 221 |                 //{                                                    
; 222 |                 //            ssprintf(" File_Save "); // ÎÄ¼þ±£´æ     
; 223 |                 //}                                                    
; 224 |                 //else                                                 
; 225 |                       ChartoOtherCpy( *pExpectedSize,ptrTable->pSubinde
;     | x[bSubindex].pObject,pSourceData,dataType);//CANOPEN_BIG_ENDIAN        
; 227 |             //memcpy(ptrTable->pSubindex[bSubindex].pObject,pSourceData
;     | , *pExpectedSize); // ¿½±´ pSourceData Öµµ½ pObject Ïî                 
; 232 |             if(dataType == visible_string && *pExpectedSize < szData)  
; 233 |               ((UNS8*)ptrTable->pSubindex[bSubindex].pObject)[*pExpecte
;     | dSize] = 0; /* ×Ö·û ´® Ðè¼ÓÈë '\0' */                                  
; 234 |             *pExpectedSize = szData;                                   
; 237 |             if(Callback && Callback[bSubindex])/* setODentry ×Öµä ¸Ä±ä
;     | »Øµ÷º¯Êý */                                                            
; 239 |               errorCode = (Callback[bSubindex])(d, ptrTable, bSubindex)
;     | ; // É¾³ý eventtime,inhibit ¾¯±¨,·¢ËÍ PDO, µ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º
;     | ¯Êý,                                                                   
; 240 |               if(errorCode != OD_SUCCESSFUL)                           
; 241 |                    return errorCode; // ²»³É¹¦ Ôò·µ»Ø ³ö´íÂë           
; 245 |             if (ptrTable->pSubindex[bSubindex].bAccessType & TO_BE_SAVE
;     | )                                                                      
; 247 |               (*d->storeODSubIndex)(d, wIndex, bSubindex); // ¿Õº¯Êý ,
;     | ±£´æ ×Öµä Ë÷ÒýÓë ×ÓË÷Òý,                                               
; 249 |             return OD_SUCCESSFUL;                                      
; 250 |   }else{ // ³¤¶È ²»ºÏÒªÇó Ôò·µ»Ø ³ö´í                                  
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR2[0]         ; [CPU_] |210| 
        B         $C$L30,EQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        CMPL      ACC,*+XAR2[0]         ; [CPU_] |210| 
        B         $C$L30,EQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
        MOV       AL,*-SP[11]           ; [CPU_] 
        CMPB      AL,#9                 ; [CPU_] |210| 
        B         $C$L29,NEQ            ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        CMPL      ACC,*+XAR2[0]         ; [CPU_] |210| 
        B         $C$L30,HI             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 252,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | *pExpectedSize = szData;                                               
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        MOVL      *+XAR2[0],ACC         ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 253,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | accessDictionaryError(wIndex, bSubindex, szData, *pExpectedSize, OD_LEN
;     | GTH_DATA_INVALID);                                                     
;----------------------------------------------------------------------
        MOVL      XAR6,*+XAR2[0]        ; [CPU_] |253| 
        MOV       AL,#16                ; [CPU_] |253| 
        MOV       AH,#1543              ; [CPU_] |253| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |253| 
        MOVL      *-SP[4],ACC           ; [CPU_] |253| 
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$82, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |253| 
        ; call occurs [#_accessDictionaryError] ; [] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 254,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | return OD_LENGTH_DATA_INVALID;                                         
;----------------------------------------------------------------------
        MOV       AL,#16                ; [CPU_] |254| 
        MOV       AH,#1543              ; [CPU_] |254| 
        B         $C$L35,UNC            ; [CPU_] |254| 
        ; branch occurs ; [] |254| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 214,column 8,is_stmt,isa 0
        MOVB      XAR0,#20              ; [CPU_] |214| 
        MOVL      XAR7,*+XAR3[AR0]      ; [CPU_] |214| 
        MOV       AL,*-SP[11]           ; [CPU_] |214| 
        MOV32     XAR4,R4H              ; [CPU_] |214| 
$C$DW$83	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$83, DW_AT_low_pc(0x00)
	.dwattr $C$DW$83, DW_AT_TI_call
	.dwattr $C$DW$83, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |214| 
        ; call occurs [XAR7] ; [] |214| 
        TEST      ACC                   ; [CPU_] |214| 
        MOVL      *-SP[6],ACC           ; [CPU_] |214| 
        B         $C$L31,EQ             ; [CPU_] |214| 
        ; branchcc occurs ; [] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 216,column 10,is_stmt,isa 0
        MOVL      ACC,*+XAR2[0]         ; [CPU_] |216| 
        MOVL      *-SP[2],ACC           ; [CPU_] |216| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |216| 
        MOVL      *-SP[4],ACC           ; [CPU_] |216| 
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_name("_accessDictionaryError")
	.dwattr $C$DW$84, DW_AT_TI_call

        LCR       #_accessDictionaryError ; [CPU_] |216| 
        ; call occurs [#_accessDictionaryError] ; [] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 217,column 10,is_stmt,isa 0
        MOVL      ACC,*-SP[6]           ; [CPU_] |217| 
        B         $C$L35,UNC            ; [CPU_] |217| 
        ; branch occurs ; [] |217| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 225,column 6,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |225| 
        MOV       T,*-SP[10]            ; [CPU_] |225| 
        MPYU      ACC,T,AL              ; [CPU_] |225| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |225| 
        MOVL      XAR4,ACC              ; [CPU_] |225| 
        MOV32     XAR5,R4H              ; [CPU_] |225| 
        MOV       AL,*+XAR2[0]          ; [CPU_] |225| 
        MOV       AH,*-SP[11]           ; [CPU_] |225| 
        MOVL      XAR4,*+XAR4[4]        ; [CPU_] |225| 
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_name("_ChartoOtherCpy")
	.dwattr $C$DW$85, DW_AT_TI_call

        LCR       #_ChartoOtherCpy      ; [CPU_] |225| 
        ; call occurs [#_ChartoOtherCpy] ; [] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 232,column 8,is_stmt,isa 0
        MOV       AL,*-SP[11]           ; [CPU_] 
        CMPB      AL,#9                 ; [CPU_] |232| 
        B         $C$L32,NEQ            ; [CPU_] |232| 
        ; branchcc occurs ; [] |232| 
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        CMPL      ACC,*+XAR2[0]         ; [CPU_] |232| 
        B         $C$L32,LOS            ; [CPU_] |232| 
        ; branchcc occurs ; [] |232| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 233,column 10,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |233| 
        MOV       T,*-SP[10]            ; [CPU_] |233| 
        MPYU      ACC,T,AL              ; [CPU_] |233| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |233| 
        MOVL      XAR4,ACC              ; [CPU_] |233| 
        MOVL      ACC,*+XAR2[0]         ; [CPU_] |233| 
        ADDL      ACC,*+XAR4[4]         ; [CPU_] |233| 
        MOVL      XAR4,ACC              ; [CPU_] |233| 
        MOV       *+XAR4[0],#0          ; [CPU_] |233| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 234,column 8,is_stmt,isa 0
        MOVL      ACC,*-SP[14]          ; [CPU_] 
        MOVL      *+XAR2[0],ACC         ; [CPU_] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 237,column 8,is_stmt,isa 0
        MOVL      ACC,*-SP[8]           ; [CPU_] |237| 
        B         $C$L33,EQ             ; [CPU_] |237| 
        ; branchcc occurs ; [] |237| 
        MOV       AL,*-SP[10]           ; [CPU_] 
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AL << 1           ; [CPU_] |237| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |237| 
        MOVL      XAR4,ACC              ; [CPU_] |237| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |237| 
        B         $C$L33,EQ             ; [CPU_] |237| 
        ; branchcc occurs ; [] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 239,column 10,is_stmt,isa 0
        MOV       AL,*-SP[10]           ; [CPU_] 
        MOV       ACC,AL << 1           ; [CPU_] |239| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |239| 
        MOVL      XAR4,ACC              ; [CPU_] |239| 
        MOVL      XAR5,XAR1             ; [CPU_] |239| 
        MOV       AL,*-SP[10]           ; [CPU_] |239| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |239| 
        MOVL      XAR4,XAR3             ; [CPU_] |239| 
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_TI_call
	.dwattr $C$DW$86, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |239| 
        ; call occurs [XAR7] ; [] |239| 
        MOVL      *-SP[6],ACC           ; [CPU_] |239| 
        TEST      ACC                   ; [CPU_] |239| 
        B         $C$L35,NEQ            ; [CPU_] |239| 
        ; branchcc occurs ; [] |239| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 241,column 15,is_stmt,isa 0
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 245,column 8,is_stmt,isa 0
        MOVB      AL,#6                 ; [CPU_] |245| 
        MOV       T,*-SP[10]            ; [CPU_] |245| 
        MPYU      ACC,T,AL              ; [CPU_] |245| 
        ADDL      ACC,*+XAR1[0]         ; [CPU_] |245| 
        MOVL      XAR4,ACC              ; [CPU_] |245| 
        TBIT      *+XAR4[0],#2          ; [CPU_] |245| 
        B         $C$L34,NTC            ; [CPU_] |245| 
        ; branchcc occurs ; [] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 247,column 10,is_stmt,isa 0
        MOVL      ACC,XAR3              ; [CPU_] |247| 
        ADD       ACC,#1481 << 2        ; [CPU_] |247| 
        MOVL      XAR4,ACC              ; [CPU_] |247| 
        MOV       AL,*-SP[9]            ; [CPU_] |247| 
        MOV       AH,*-SP[10]           ; [CPU_] |247| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |247| 
        MOVL      XAR4,XAR3             ; [CPU_] |247| 
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_TI_call
	.dwattr $C$DW$87, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |247| 
        ; call occurs [XAR7] ; [] |247| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 249,column 8,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |249| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 256,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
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
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$61, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$61, DW_AT_TI_end_line(0x100)
	.dwattr $C$DW$61, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$61

	.sect	".text"
	.clink
	.global	_scanIndexOD

$C$DW$89	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$89, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$89, DW_AT_low_pc(_scanIndexOD)
	.dwattr $C$DW$89, DW_AT_high_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$89, DW_AT_external
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$89, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$89, DW_AT_TI_begin_line(0x102)
	.dwattr $C$DW$89, DW_AT_TI_begin_column(0x14)
	.dwattr $C$DW$89, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 259,column 1,is_stmt,address _scanIndexOD,isa 0

	.dwfde $C$DW$CIE, _scanIndexOD
$C$DW$90	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$90, DW_AT_name("d")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg12]

$C$DW$91	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$91, DW_AT_name("wIndex")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg0]

$C$DW$92	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$92, DW_AT_name("errorCode")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg14]

$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("Callback")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 258 | const indextable * scanIndexOD (CO_Data* d, UNS16 wIndex, UNS32 *errorC
;     | ode, ODCallback_t **Callback) // È¡ Ë÷ÒýÈë¿Ú µØÖ·,  »Øµ÷º¯Êý, ³ö´íÂë   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scanIndexOD                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_scanIndexOD:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _d
$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("d")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg0]

;* PL    assigned to _wIndex
$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("wIndex")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg2]

;* AR5   assigned to _Callback
$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("Callback")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg14]

        MOV       PL,AL                 ; [CPU_] |259| 
        MOVL      ACC,XAR4              ; [CPU_] |259| 
        MOVL      XAR4,XAR5             ; [CPU_] |259| 
        MOVL      XAR5,*-SP[4]          ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 260,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | return (*d->scanIndexOD)(wIndex, errorCode, Callback); // È¡ Ë÷ÒýÈë¿Ú µ
;     | ØÖ·,  »Øµ÷º¯Êý, ³ö´íÂë                                                 
;----------------------------------------------------------------------
        ADD       ACC,#2961 << 1        ; [CPU_] |260| 
        MOVL      XAR6,ACC              ; [CPU_] |260| 
        MOV       AL,PL                 ; [CPU_] |260| 
        MOVL      XAR7,*+XAR6[0]        ; [CPU_] |260| 
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_TI_call
	.dwattr $C$DW$97, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |260| 
        ; call occurs [XAR7] ; [] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 261,column 1,is_stmt,isa 0
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$89, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$89, DW_AT_TI_end_line(0x105)
	.dwattr $C$DW$89, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$89

	.sect	".text"
	.clink
	.global	_RegisterSetODentryCallBack

$C$DW$99	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$99, DW_AT_name("RegisterSetODentryCallBack")
	.dwattr $C$DW$99, DW_AT_low_pc(_RegisterSetODentryCallBack)
	.dwattr $C$DW$99, DW_AT_high_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_RegisterSetODentryCallBack")
	.dwattr $C$DW$99, DW_AT_external
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$99, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$99, DW_AT_TI_begin_line(0x107)
	.dwattr $C$DW$99, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$99, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 264,column 1,is_stmt,address _RegisterSetODentryCallBack,isa 0

	.dwfde $C$DW$CIE, _RegisterSetODentryCallBack
$C$DW$100	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$100, DW_AT_name("d")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg12]

$C$DW$101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$101, DW_AT_name("wIndex")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg0]

$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_name("bSubindex")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg1]

$C$DW$103	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$103, DW_AT_name("Callback")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 263 | UNS32 RegisterSetODentryCallBack(CO_Data* d, UNS16 wIndex, UNS8 bSubind
;     | ex, ODCallback_t Callback) // ÉèÖÃ( ×¢²á) »Øµ÷º¯Êý                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _RegisterSetODentryCallBack   FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  4 Auto,  4 SOE     *
;***************************************************************

_RegisterSetODentryCallBack:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR1   assigned to _bSubindex
$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("bSubindex")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _Callback
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("Callback")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg8]

$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("errorCode")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_breg20 -4]

$C$DW$107	.dwtag  DW_TAG_variable
	.dwattr $C$DW$107, DW_AT_name("CallbackList")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_CallbackList")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_breg20 -6]

;* AR4   assigned to _odentry
$C$DW$108	.dwtag  DW_TAG_variable
	.dwattr $C$DW$108, DW_AT_name("odentry")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_odentry")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 265 | UNS32 errorCode;                                                       
; 266 | ODCallback_t *CallbackList;                                            
; 267 | const indextable *odentry;                                             
;----------------------------------------------------------------------
        MOVZ      AR1,AH                ; [CPU_] |264| 
        MOVL      XAR2,XAR5             ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 269,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | odentry = scanIndexOD (d, wIndex, &errorCode, &CallbackList); // È¡ Ë÷Ò
;     | ýÈë¿Ú µØÖ·                                                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |269| 
        SUBB      XAR5,#6               ; [CPU_U] |269| 
        MOVZ      AR6,AR5               ; [CPU_] |269| 
        MOVZ      AR5,SP                ; [CPU_] |269| 
        SUBB      XAR5,#4               ; [CPU_U] |269| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |269| 
        MOVZ      AR5,AR5               ; [CPU_] |269| 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_scanIndexOD")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_scanIndexOD         ; [CPU_] |269| 
        ; call occurs [#_scanIndexOD] ; [] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 270,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | if(errorCode == OD_SUCCESSFUL  &&  CallbackList  &&  bSubindex < odentr
;     | y->bSubCount) // ³É¹¦ ÇÒ ÓÐ»Øµ÷ º¯Êý                                   
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |270| 
        B         $C$L36,NEQ            ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |270| 
        B         $C$L36,EQ             ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 
        MOV       AL,AR1                ; [CPU_] 
        CMP       AL,*+XAR4[2]          ; [CPU_] |270| 
        B         $C$L36,HIS            ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 271,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | CallbackList[bSubindex] = Callback; // ¼ÓÈë »Øµ÷ µØÖ·                  
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       ACC,AR1 << 1          ; [CPU_] |271| 
        ADDL      ACC,*-SP[6]           ; [CPU_] |271| 
        MOVL      XAR4,ACC              ; [CPU_] |271| 
        MOVL      *+XAR4[0],XAR2        ; [CPU_] |271| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 272,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 273,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$99, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$99, DW_AT_TI_end_line(0x111)
	.dwattr $C$DW$99, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$99

	.sect	".text"
	.clink
	.global	__storeODSubIndex

$C$DW$111	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$111, DW_AT_name("_storeODSubIndex")
	.dwattr $C$DW$111, DW_AT_low_pc(__storeODSubIndex)
	.dwattr $C$DW$111, DW_AT_high_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("__storeODSubIndex")
	.dwattr $C$DW$111, DW_AT_external
	.dwattr $C$DW$111, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$111, DW_AT_TI_begin_line(0x113)
	.dwattr $C$DW$111, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$111, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 275,column 65,is_stmt,address __storeODSubIndex,isa 0

	.dwfde $C$DW$CIE, __storeODSubIndex
$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_name("d")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg12]

$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("wIndex")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_wIndex")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg0]

$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_name("bSubindex")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_bSubindex")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg1]


;***************************************************************
;* FNAME: __storeODSubIndex             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__storeODSubIndex:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/objacces.c",line 275,column 66,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | void _storeODSubIndex (CO_Data* d, UNS16 wIndex, UNS8 bSubindex){} //st
;     | oreODSubIndex                                                          
;----------------------------------------------------------------------
$C$DW$115	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$115, DW_AT_low_pc(0x00)
	.dwattr $C$DW$115, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$111, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/objacces.c")
	.dwattr $C$DW$111, DW_AT_TI_end_line(0x113)
	.dwattr $C$DW$111, DW_AT_TI_end_column(0x42)
	.dwendentry
	.dwendtag $C$DW$111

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
	.global	_OthertoCharCpy
	.global	_ChartoOtherCpy

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$94	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$116	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$116, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$116, DW_AT_const_value(0x00)

$C$DW$117	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$117, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$117, DW_AT_const_value(0x01)

$C$DW$118	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$118, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$118, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$94

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$119, DW_AT_name("cob_id")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$120, DW_AT_name("rtr")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$121, DW_AT_name("len")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$122, DW_AT_name("data")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("Message")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$123, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$124, DW_AT_name("csSDO")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$125, DW_AT_name("csEmergency")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$126, DW_AT_name("csSYNC")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$127, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$128, DW_AT_name("csPDO")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$129, DW_AT_name("csLSS")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$130, DW_AT_name("errCode")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$131, DW_AT_name("errRegMask")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$132, DW_AT_name("active")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$133	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$133, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$33)

$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$33)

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
$C$DW$137	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$33)

$C$DW$138	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$6)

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
$C$DW$139	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$33)

$C$DW$140	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$6)

$C$DW$141	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$49)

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
$C$DW$142	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$33)

$C$DW$143	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$11)

$C$DW$144	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$6)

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
$C$DW$145	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$33)

$C$DW$146	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$6)

$C$DW$147	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$11)

$C$DW$148	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$6)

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
$C$DW$149	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$149, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$150	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$150)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$151	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$151, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x200)
$C$DW$152	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$152, DW_AT_upper_bound(0x1ff)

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

$C$DW$153	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$153)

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
$C$DW$154	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$6)

$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$3)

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
$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$33)

$C$DW$157	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$28)

$C$DW$158	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$6)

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

$C$DW$159	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$5)

$C$DW$T$104	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$159)

$C$DW$T$105	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$T$105, DW_AT_address_class(0x20)


$C$DW$T$83	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$83, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$160	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$160, DW_AT_name("Error_free")
	.dwattr $C$DW$160, DW_AT_const_value(0x00)

$C$DW$161	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$161, DW_AT_name("Error_occurred")
	.dwattr $C$DW$161, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$162	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$162, DW_AT_name("Initialisation")
	.dwattr $C$DW$162, DW_AT_const_value(0x00)

$C$DW$163	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$163, DW_AT_name("Disconnected")
	.dwattr $C$DW$163, DW_AT_const_value(0x01)

$C$DW$164	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$164, DW_AT_name("Connecting")
	.dwattr $C$DW$164, DW_AT_const_value(0x02)

$C$DW$165	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$165, DW_AT_name("Preparing")
	.dwattr $C$DW$165, DW_AT_const_value(0x02)

$C$DW$166	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$166, DW_AT_name("Stopped")
	.dwattr $C$DW$166, DW_AT_const_value(0x04)

$C$DW$167	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$167, DW_AT_name("Operational")
	.dwattr $C$DW$167, DW_AT_const_value(0x05)

$C$DW$168	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$168, DW_AT_name("Pre_operational")
	.dwattr $C$DW$168, DW_AT_const_value(0x7f)

$C$DW$169	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$169, DW_AT_name("Unknown_state")
	.dwattr $C$DW$169, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$170	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$170, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$171, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$172, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$173, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$174, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$175, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$176, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$177	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$177)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$178, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$179, DW_AT_name("objdict")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$180, DW_AT_name("PDO_status")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$181, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$182, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$183, DW_AT_name("sendTimer")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$184, DW_AT_name("firstIndex")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$185, DW_AT_name("lastIndex")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$186, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$187, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$188, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$189, DW_AT_name("transfers")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$190, DW_AT_name("nodeState")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$191, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$192, DW_AT_name("initialisation")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$193, DW_AT_name("preOperational")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$194, DW_AT_name("operational")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$195, DW_AT_name("stopped")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$196, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$197, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$198, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$199, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$200, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$201, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$202, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$203, DW_AT_name("heartbeatError")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$204, DW_AT_name("NMTable")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$205, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$206, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$207, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$208, DW_AT_name("nodeguardError")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$209, DW_AT_name("GuardTime")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$210, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$211, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$212, DW_AT_name("syncTimer")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$213, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$214, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$215, DW_AT_name("post_sync")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$216, DW_AT_name("post_TPDO")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$217, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$218, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$219, DW_AT_name("toggle")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$220, DW_AT_name("canHandle")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$221, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$222, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$223, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$224, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$225, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$226, DW_AT_name("dcf_status")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$227, DW_AT_name("dcf_size")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$228, DW_AT_name("dcf_data")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$229, DW_AT_name("error_state")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$230, DW_AT_name("error_history_size")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$231, DW_AT_name("error_number")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$232, DW_AT_name("error_first_element")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$233, DW_AT_name("error_register")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$234, DW_AT_name("error_cobid")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$235, DW_AT_name("error_data")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$236, DW_AT_name("post_emcy")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$237, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$238, DW_AT_name("event_timer")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$239, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$240, DW_AT_name("last_message")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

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
$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$241, DW_AT_name("CliServNbr")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$242, DW_AT_name("whoami")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$243, DW_AT_name("state")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$244, DW_AT_name("toggle")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$245, DW_AT_name("abortCode")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$246, DW_AT_name("index")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$247, DW_AT_name("subIndex")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$248, DW_AT_name("count")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$249, DW_AT_name("offset")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$250, DW_AT_name("data")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$251, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$252, DW_AT_name("blksize")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$253, DW_AT_name("ackseq")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$254, DW_AT_name("objsize")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$255, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$256, DW_AT_name("seqno")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$257, DW_AT_name("endfield")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$258, DW_AT_name("rxstep")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$259, DW_AT_name("tmpData")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$260, DW_AT_name("dataType")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$261, DW_AT_name("timer")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$262, DW_AT_name("Callback")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$263	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$263, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x04)
$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$264, DW_AT_name("pSubindex")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$265, DW_AT_name("bSubCount")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$266, DW_AT_name("index")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$267	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$267)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$268	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$11)

$C$DW$269	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$57)

$C$DW$270	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$76)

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
$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$271, DW_AT_name("bAccessType")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$272, DW_AT_name("bDataType")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$273, DW_AT_name("size")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$274, DW_AT_name("pObject")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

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

