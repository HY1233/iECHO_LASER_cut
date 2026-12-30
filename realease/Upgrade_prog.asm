;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:51:54 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/Upgrade_prog.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("SoftwareReset")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_SoftwareReset")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("Flashstart")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_Flashstart")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
	.dwendtag $C$DW$2


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("Update_main")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_Update_main")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
	.dwendtag $C$DW$3

	.global	_BootKey
_BootKey:	.usect	".ebss",2,1,1
$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("BootKey")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_BootKey")
	.dwattr $C$DW$4, DW_AT_location[DW_OP_addr _BootKey]
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$4, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/Upgrade_prog.if F:/iECHO_LASER_cut/realease/Upgrade_prog.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\238562 
	.sect	".text"
	.clink
	.global	_GetOTPBootEntryAddr

$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("GetOTPBootEntryAddr")
	.dwattr $C$DW$5, DW_AT_low_pc(_GetOTPBootEntryAddr)
	.dwattr $C$DW$5, DW_AT_high_pc(0x00)
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_GetOTPBootEntryAddr")
	.dwattr $C$DW$5, DW_AT_external
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$5, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Upgrade_prog.c")
	.dwattr $C$DW$5, DW_AT_TI_begin_line(0x25)
	.dwattr $C$DW$5, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$5, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 38,column 1,is_stmt,address _GetOTPBootEntryAddr,isa 0

	.dwfde $C$DW$CIE, _GetOTPBootEntryAddr
;----------------------------------------------------------------------
;  37 | unsigned long GetOTPBootEntryAddr()             // È¡ OTP Èë¿ÚµØÖ· , ÉÏ
;     | µç, ¸´Î», »ò Òýµ¼ÃüÁî( Ö÷³ÌÐò) Ê±»áµ÷ÓÃ                                
;  40 | //unsigned long ver = OTPBootVer();  // È¡OTP °æ±¾ºÅ                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetOTPBootEntryAddr          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetOTPBootEntryAddr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 41,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  41 | if(BootKey != BOOTLOADERKEY)    return (unsigned long)Flashstart;
;     |  // ×ª Ó¦ÓÃ, ²»ÐèÒª BootLoader                                         
;----------------------------------------------------------------------
        MOV       AL,#43605             ; [CPU_] |41| 
        MOV       AH,#21930             ; [CPU_] |41| 
        MOVW      DP,#_BootKey          ; [CPU_U] 
        CMPL      ACC,@_BootKey         ; [CPU_] |41| 
        B         $C$L1,EQ              ; [CPU_] |41| 
        ; branchcc occurs ; [] |41| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 41,column 31,is_stmt,isa 0
        MOVL      XAR4,#_Flashstart     ; [CPU_U] |41| 
        B         $C$L2,UNC             ; [CPU_] |41| 
        ; branch occurs ; [] |41| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 42,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  42 | BootKey = 0L;           // Çå³ý Òýµ¼ Ä£Ê½                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |42| 
        MOVL      @_BootKey,ACC         ; [CPU_] |42| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 44,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  44 | return (unsigned long)Update_main;                                     
;  45 | //if(ver == 0x1101)             return 0x380400;        // Boot_rom jum
;     | p to BootFlash                                                         
;  46 | //else if(ver == 0x1102)        return 0x380402;        // OTPBoot     
;  47 | //else                                  return (unsigned long)Flashstar
;     | t; // ÖØÆô DSP Ó¦ÓÃ³ÌÐò, ±íÊ¾ 0x300000, Ó¦ÓÃ³ÌÐò ÆðÊ¼µØÖ·.  ÔÝÊ±²»Ìøµ½Ò
;     | ýµ¼³ÌÐò  , Ö±½Ó½øÈë Ó¦ÓÃ³ÌÐò                                           
;----------------------------------------------------------------------
        MOVL      XAR4,#_Update_main    ; [CPU_U] |44| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 48,column 1,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |44| 
$C$DW$6	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$6, DW_AT_low_pc(0x00)
	.dwattr $C$DW$6, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$5, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Upgrade_prog.c")
	.dwattr $C$DW$5, DW_AT_TI_end_line(0x30)
	.dwattr $C$DW$5, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$5

	.sect	".text"
	.clink
	.global	_ResetToBootLoad

$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("ResetToBootLoad")
	.dwattr $C$DW$7, DW_AT_low_pc(_ResetToBootLoad)
	.dwattr $C$DW$7, DW_AT_high_pc(0x00)
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_ResetToBootLoad")
	.dwattr $C$DW$7, DW_AT_external
	.dwattr $C$DW$7, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Upgrade_prog.c")
	.dwattr $C$DW$7, DW_AT_TI_begin_line(0x32)
	.dwattr $C$DW$7, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$7, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 51,column 1,is_stmt,address _ResetToBootLoad,isa 0

	.dwfde $C$DW$CIE, _ResetToBootLoad
;----------------------------------------------------------------------
;  50 | void ResetToBootLoad()  // ÓÉÖ÷³ÌÐò main µ÷ÓÃ   ¸´Î»µ½ Òýµ¼³ÌÐò , Èô·µ»
;     | Ø Ôò±íÊ¾ ¸´Î»²»³É¹¦                                                    
;  52 | int j = 0;                                                             
;  53 | int i = 0;                                                             
;  54 | unsigned long EntryAddr;                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ResetToBootLoad              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ResetToBootLoad:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _i
$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("i")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$8, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _EntryAddr
$C$DW$9	.dwtag  DW_TAG_variable
	.dwattr $C$DW$9, DW_AT_name("EntryAddr")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_EntryAddr")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$9, DW_AT_location[DW_OP_reg16]

	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 55,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  55 | BootKey = BOOTLOADERKEY;                // Éè¸´Î» ±êÖ¾,  ÒòÎª GetOTPBoo
;     | tEntryAddr ÐèÓÃµ½ BootKey                                              
;----------------------------------------------------------------------
        MOV       AL,#43605             ; [CPU_] |55| 
        MOV       AH,#21930             ; [CPU_] |55| 
        MOVW      DP,#_BootKey          ; [CPU_U] 
        MOVL      @_BootKey,ACC         ; [CPU_] |55| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 56,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  56 | EntryAddr = GetOTPBootEntryAddr();  // ÒòÎª GetOTPBootEntryAddr ÐèÓÃµ½
;     | BootKey                                                                
;----------------------------------------------------------------------
$C$DW$10	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$10, DW_AT_low_pc(0x00)
	.dwattr $C$DW$10, DW_AT_name("_GetOTPBootEntryAddr")
	.dwattr $C$DW$10, DW_AT_TI_call

        LCR       #_GetOTPBootEntryAddr ; [CPU_] |56| 
        ; call occurs [#_GetOTPBootEntryAddr] ; [] |56| 
        MOVL      XAR6,ACC              ; [CPU_] |56| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 57,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  57 | if(EntryAddr == (unsigned long)Flashstart)      return; // ²»¸´Î»      
;----------------------------------------------------------------------
        MOVL      XAR4,#_Flashstart     ; [CPU_U] |57| 
        MOVL      ACC,XAR4              ; [CPU_] |57| 
        CMPL      ACC,XAR6              ; [CPU_] |57| 
        B         $C$L4,EQ              ; [CPU_] |57| 
        ; branchcc occurs ; [] |57| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 58,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  58 | BootKey = BOOTLOADERKEY;                // Éè¸´Î»±êÖ¾                  
;----------------------------------------------------------------------
        MOV       AL,#43605             ; [CPU_] |58| 
        MOV       AH,#21930             ; [CPU_] |58| 
        MOVL      @_BootKey,ACC         ; [CPU_] |58| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 59,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | SoftwareReset();        // Èí¼þ¸´Î»                                    
;----------------------------------------------------------------------
$C$DW$11	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$11, DW_AT_low_pc(0x00)
	.dwattr $C$DW$11, DW_AT_name("_SoftwareReset")
	.dwattr $C$DW$11, DW_AT_TI_call

        LCR       #_SoftwareReset       ; [CPU_] |59| 
        ; call occurs [#_SoftwareReset] ; [] |59| 
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 60,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | for(i=0;i<500;i++) j++;  // ÑÓ³Ù 500                                   
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |60| 
        CMP       AL,#500               ; [CPU_] |60| 
        B         $C$L4,GEQ             ; [CPU_] |60| 
        ; branchcc occurs ; [] |60| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 60,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
;  61 | // 512 CLK Ö®ºó ¸´Î»                                                   
;  62 | // printf("×ªÒýµ¼³ÌÐòÊ§°Ü");                                           
;----------------------------------------------------------------------
        ADDB      AL,#1                 ; [CPU_] |60| 
        CMP       AL,#500               ; [CPU_] |60| 
        B         $C$L3,LT              ; [CPU_] |60| 
        ; branchcc occurs ; [] |60| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/Upgrade_prog.c",line 63,column 1,is_stmt,isa 0
$C$DW$12	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$12, DW_AT_low_pc(0x00)
	.dwattr $C$DW$12, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$7, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Upgrade_prog.c")
	.dwattr $C$DW$7, DW_AT_TI_end_line(0x3f)
	.dwattr $C$DW$7, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$7

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_SoftwareReset
	.global	_Flashstart
	.global	_Update_main

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************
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

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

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

$C$DW$13	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$13, DW_AT_name("AL")
	.dwattr $C$DW$13, DW_AT_location[DW_OP_reg0]

$C$DW$14	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$14, DW_AT_name("AH")
	.dwattr $C$DW$14, DW_AT_location[DW_OP_reg1]

$C$DW$15	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$15, DW_AT_name("PL")
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg2]

$C$DW$16	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$16, DW_AT_name("PH")
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg3]

$C$DW$17	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$17, DW_AT_name("SP")
	.dwattr $C$DW$17, DW_AT_location[DW_OP_reg20]

$C$DW$18	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$18, DW_AT_name("XT")
	.dwattr $C$DW$18, DW_AT_location[DW_OP_reg21]

$C$DW$19	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$19, DW_AT_name("T")
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg22]

$C$DW$20	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$20, DW_AT_name("ST0")
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg23]

$C$DW$21	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$21, DW_AT_name("ST1")
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg24]

$C$DW$22	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$22, DW_AT_name("PC")
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg25]

$C$DW$23	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$23, DW_AT_name("RPC")
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg26]

$C$DW$24	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$24, DW_AT_name("FP")
	.dwattr $C$DW$24, DW_AT_location[DW_OP_reg28]

$C$DW$25	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$25, DW_AT_name("DP")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg29]

$C$DW$26	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$26, DW_AT_name("SXM")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg30]

$C$DW$27	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$27, DW_AT_name("PM")
	.dwattr $C$DW$27, DW_AT_location[DW_OP_reg31]

$C$DW$28	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$28, DW_AT_name("OVM")
	.dwattr $C$DW$28, DW_AT_location[DW_OP_regx 0x20]

$C$DW$29	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$29, DW_AT_name("PAGE0")
	.dwattr $C$DW$29, DW_AT_location[DW_OP_regx 0x21]

$C$DW$30	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$30, DW_AT_name("AMODE")
	.dwattr $C$DW$30, DW_AT_location[DW_OP_regx 0x22]

$C$DW$31	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$31, DW_AT_name("INTM")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_regx 0x23]

$C$DW$32	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$32, DW_AT_name("IFR")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_regx 0x24]

$C$DW$33	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$33, DW_AT_name("IER")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_regx 0x25]

$C$DW$34	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$34, DW_AT_name("V")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_regx 0x26]

$C$DW$35	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$35, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$36	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$36, DW_AT_name("VOL")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$37	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$37, DW_AT_name("AR0")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg4]

$C$DW$38	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$38, DW_AT_name("XAR0")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg5]

$C$DW$39	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$39, DW_AT_name("AR1")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg6]

$C$DW$40	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$40, DW_AT_name("XAR1")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg7]

$C$DW$41	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$41, DW_AT_name("AR2")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg8]

$C$DW$42	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$42, DW_AT_name("XAR2")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg9]

$C$DW$43	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$43, DW_AT_name("AR3")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg10]

$C$DW$44	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$44, DW_AT_name("XAR3")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg11]

$C$DW$45	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$45, DW_AT_name("AR4")
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg12]

$C$DW$46	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$46, DW_AT_name("XAR4")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg13]

$C$DW$47	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$47, DW_AT_name("AR5")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg14]

$C$DW$48	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$48, DW_AT_name("XAR5")
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg15]

$C$DW$49	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$49, DW_AT_name("AR6")
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg16]

$C$DW$50	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$50, DW_AT_name("XAR6")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg17]

$C$DW$51	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$51, DW_AT_name("AR7")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg18]

$C$DW$52	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$52, DW_AT_name("XAR7")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_reg19]

$C$DW$53	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$53, DW_AT_name("R0HL")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$54	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$54, DW_AT_name("R0H")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$55	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$55, DW_AT_name("R1HL")
	.dwattr $C$DW$55, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$56	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$56, DW_AT_name("R1H")
	.dwattr $C$DW$56, DW_AT_location[DW_OP_regx 0x30]

$C$DW$57	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$57, DW_AT_name("R2HL")
	.dwattr $C$DW$57, DW_AT_location[DW_OP_regx 0x33]

$C$DW$58	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$58, DW_AT_name("R2H")
	.dwattr $C$DW$58, DW_AT_location[DW_OP_regx 0x34]

$C$DW$59	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$59, DW_AT_name("R3HL")
	.dwattr $C$DW$59, DW_AT_location[DW_OP_regx 0x37]

$C$DW$60	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$60, DW_AT_name("R3H")
	.dwattr $C$DW$60, DW_AT_location[DW_OP_regx 0x38]

$C$DW$61	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$61, DW_AT_name("R4HL")
	.dwattr $C$DW$61, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$62	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$62, DW_AT_name("R4H")
	.dwattr $C$DW$62, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$63	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$63, DW_AT_name("R5HL")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$64	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$64, DW_AT_name("R5H")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_regx 0x40]

$C$DW$65	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$65, DW_AT_name("R6HL")
	.dwattr $C$DW$65, DW_AT_location[DW_OP_regx 0x43]

$C$DW$66	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$66, DW_AT_name("R6H")
	.dwattr $C$DW$66, DW_AT_location[DW_OP_regx 0x44]

$C$DW$67	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$67, DW_AT_name("R7HL")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_regx 0x47]

$C$DW$68	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$68, DW_AT_name("R7H")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_regx 0x48]

$C$DW$69	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$69, DW_AT_name("RBL")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_regx 0x49]

$C$DW$70	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$70, DW_AT_name("RB")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$71	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$71, DW_AT_name("STFL")
	.dwattr $C$DW$71, DW_AT_location[DW_OP_regx 0x27]

$C$DW$72	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$72, DW_AT_name("STF")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_regx 0x28]

$C$DW$73	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$73, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

