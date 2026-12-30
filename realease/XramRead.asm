;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_endcc+0,32
	.bits	0,16			; _endcc @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("printf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$27)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("SendDatasToSCIA_2")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$10)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)

$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)

$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$27)

	.dwendtag $C$DW$3

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("PlotFileBuf")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_PlotFileBuf")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$20)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("TransJianShuSet")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_TransJianShuSet")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$11


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("DELAY_US")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$13

	.global	_endcc
_endcc:	.usect	".ebss",1,1,0
$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("endcc")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_endcc")
	.dwattr $C$DW$15, DW_AT_location[DW_OP_addr _endcc]
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$15, DW_AT_external

$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("bFilehigh_read")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_bFilehigh_read")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external

$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("GetCharTimer")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_GetCharTimer")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("KorymodemStart")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_KorymodemStart")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
	.dwendtag $C$DW$19

$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("GalvoBoth")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_GalvoBoth")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external

$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("DataEnd")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_DataEnd")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external

$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("Maxcharaddr")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_Maxcharaddr")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external

$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("DataHead")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_DataHead")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/XramRead.if F:/iECHO_LASER_cut/realease/XramRead.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\165042 
	.sect	".text"
	.clink
	.global	_ReadRamChar

$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("ReadRamChar")
	.dwattr $C$DW$24, DW_AT_low_pc(_ReadRamChar)
	.dwattr $C$DW$24, DW_AT_high_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_ReadRamChar")
	.dwattr $C$DW$24, DW_AT_external
	.dwattr $C$DW$24, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$24, DW_AT_TI_begin_line(0x57)
	.dwattr $C$DW$24, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$24, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 88,column 1,is_stmt,address _ReadRamChar,isa 0

	.dwfde $C$DW$CIE, _ReadRamChar
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_name("p")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  87 | void ReadRamChar(unsigned char *p)                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadRamChar                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadRamChar:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _p
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("p")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 89,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | if(bFilehigh_read) {                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh_read   ; [CPU_U] 
        MOV       AL,@_bFilehigh_read   ; [CPU_] |89| 
        B         $C$L2,EQ              ; [CPU_] |89| 
        ; branchcc occurs ; [] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 90,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  90 | *p = (*DataHead >> 8);  // È¡¸ß 8 Î»                                   
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      XAR5,@_DataHead       ; [CPU_] |90| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |90| 
        LSR       AL,8                  ; [CPU_] |90| 
        MOV       *+XAR4[0],AL          ; [CPU_] |90| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 91,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | if((long)DataHead != Maxcharaddr )      DataHead++;                    
;----------------------------------------------------------------------
        MOVW      DP,#_Maxcharaddr      ; [CPU_U] 
        MOVL      ACC,@_Maxcharaddr     ; [CPU_] |91| 
        MOVW      DP,#_DataHead         ; [CPU_U] 
        CMPL      ACC,@_DataHead        ; [CPU_] |91| 
        B         $C$L1,NEQ             ; [CPU_] |91| 
        ; branchcc occurs ; [] |91| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 92,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  92 | else                                                            DataHea
;     | d = PlotFileBuf;                                                       
;  93 | //IncDataPoint_Page(&DataHead); // Ö¸Õë¼Ó 1 , DataHead ¼Ó 1            
;  94 | }else{  // È¡µÍ 8 Î»                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_PlotFileBuf    ; [CPU_U] |92| 
        MOVL      @_DataHead,XAR4       ; [CPU_] |92| 
        B         $C$L3,UNC             ; [CPU_] |92| 
        ; branch occurs ; [] |92| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 91,column 38,is_stmt,isa 0
        MOVB      ACC,#1                ; [CPU_] |91| 
        ADDL      @_DataHead,ACC        ; [CPU_] |91| 
        B         $C$L3,UNC             ; [CPU_] |91| 
        ; branch occurs ; [] |91| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 95,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  95 | *p = (*DataHead & 0x0FF);       // È¡µÍ  8 Î»                          
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      XAR5,@_DataHead       ; [CPU_] |95| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |95| 
        ANDB      AL,#0xff              ; [CPU_] |95| 
        MOV       *+XAR4[0],AL          ; [CPU_] |95| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 97,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  97 | bFilehigh_read = !bFilehigh_read;       // Î»±êÖ¾È¡·´                  
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh_read   ; [CPU_U] 
        MOVB      AH,#0                 ; [CPU_] |97| 
        MOV       AL,@_bFilehigh_read   ; [CPU_] |97| 
        CMPB      AL,#0                 ; [CPU_] |97| 
        B         $C$L4,NEQ             ; [CPU_] |97| 
        ; branchcc occurs ; [] |97| 
        MOVB      AH,#1                 ; [CPU_] |97| 
$C$L4:    
        MOV       @_bFilehigh_read,AH   ; [CPU_] |97| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 98,column 1,is_stmt,isa 0
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$24, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$24, DW_AT_TI_end_line(0x62)
	.dwattr $C$DW$24, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$24

	.sect	"RamFuncs"
	.clink
	.global	_GetCharFromBuff_Q

$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("GetCharFromBuff_Q")
	.dwattr $C$DW$28, DW_AT_low_pc(_GetCharFromBuff_Q)
	.dwattr $C$DW$28, DW_AT_high_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_GetCharFromBuff_Q")
	.dwattr $C$DW$28, DW_AT_external
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$28, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$28, DW_AT_TI_begin_line(0x63)
	.dwattr $C$DW$28, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$28, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 100,column 1,is_stmt,address _GetCharFromBuff_Q,isa 0

	.dwfde $C$DW$CIE, _GetCharFromBuff_Q
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_name("p")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  99 | int GetCharFromBuff_Q(unsigned char *p) // ÓÐÊýÊ±µÄÈ¡·¨                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCharFromBuff_Q            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetCharFromBuff_Q:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 101,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | if(DataEnd != DataHead) // ÓÐÊý¾Ý   (DataReadBufLen == 0)              
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,@_DataHead        ; [CPU_] |101| 
        MOVW      DP,#_DataEnd          ; [CPU_U] 
        CMPL      ACC,@_DataEnd         ; [CPU_] |101| 
        B         $C$L5,EQ              ; [CPU_] |101| 
        ; branchcc occurs ; [] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 103,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 103 | ReadRamChar(p);                                                        
;----------------------------------------------------------------------
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_name("_ReadRamChar")
	.dwattr $C$DW$30, DW_AT_TI_call

        LCR       #_ReadRamChar         ; [CPU_] |103| 
        ; call occurs [#_ReadRamChar] ; [] |103| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 104,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | return  FILECHAR;       //there is a char ÓÐ×Ö·û                       
; 106 | else                                                                   
;----------------------------------------------------------------------
        MOVB      AL,#48                ; [CPU_] |104| 
        B         $C$L6,UNC             ; [CPU_] |104| 
        ; branch occurs ; [] |104| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 107,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | return FILEEMPTY;       // ÎÞ Êý ¾Ý                                    
;----------------------------------------------------------------------
        MOVB      AL,#31                ; [CPU_] |107| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 108,column 1,is_stmt,isa 0
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$28, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$28, DW_AT_TI_end_line(0x6c)
	.dwattr $C$DW$28, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$28

	.sect	".text"
	.clink
	.global	_OnlyGetCharFromBuff

$C$DW$32	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$32, DW_AT_name("OnlyGetCharFromBuff")
	.dwattr $C$DW$32, DW_AT_low_pc(_OnlyGetCharFromBuff)
	.dwattr $C$DW$32, DW_AT_high_pc(0x00)
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_OnlyGetCharFromBuff")
	.dwattr $C$DW$32, DW_AT_external
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$32, DW_AT_TI_begin_line(0x6e)
	.dwattr $C$DW$32, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$32, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 111,column 1,is_stmt,address _OnlyGetCharFromBuff,isa 0

	.dwfde $C$DW$CIE, _OnlyGetCharFromBuff
$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_name("p")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$33, DW_AT_location[DW_OP_reg12]

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_name("index")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$34, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 110 | int OnlyGetCharFromBuff(unsigned char *p,int index) // Ö» ¶Á Ö¸¶¨ Î»ÖÃ
;     | µÄ×Ö·û ´®                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OnlyGetCharFromBuff          FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  6 SOE     *
;***************************************************************

_OnlyGetCharFromBuff:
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
;* AR3   assigned to _p
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("p")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg10]

$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("index")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_breg20 -1]

;* AR4   assigned to _i
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("i")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg12]

;* AR2   assigned to _px
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("px")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _bReadflag
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("bReadflag")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_bReadflag")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 112 | int i;                                                                 
;----------------------------------------------------------------------
        MOVL      XAR3,XAR4             ; [CPU_] |111| 
        MOV       *-SP[1],AL            ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 113,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | unsigned char *px = DataHead;                                          
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      XAR2,@_DataHead       ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 114,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | int bReadflag = bFilehigh_read;                                        
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh_read   ; [CPU_U] 
        MOVZ      AR1,@_bFilehigh_read  ; [CPU_] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 116,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | if(DataEnd == px && ( KorymodemStart == 1) )    { DELAY_US(1000000);}
;     |  // ÎÞ Êý ¾Ý ÇÒ»¹ ÔÚ ½Ó ÊÕ,µÈ1s                                        
;----------------------------------------------------------------------
        MOVW      DP,#_DataEnd          ; [CPU_U] 
        MOVL      ACC,XAR2              ; [CPU_] 
        CMPL      ACC,@_DataEnd         ; [CPU_] |116| 
        B         $C$L7,NEQ             ; [CPU_] |116| 
        ; branchcc occurs ; [] |116| 
        MOVW      DP,#_KorymodemStart   ; [CPU_U] 
        MOV       AL,@_KorymodemStart   ; [CPU_] |116| 
        CMPB      AL,#1                 ; [CPU_] |116| 
        B         $C$L7,NEQ             ; [CPU_] |116| 
        ; branchcc occurs ; [] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 116,column 49,is_stmt,isa 0
        MOVL      XAR4,#1000000         ; [CPU_U] |116| 
        MOVL      ACC,XAR4              ; [CPU_] |116| 
$C$DW$40	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$40, DW_AT_low_pc(0x00)
	.dwattr $C$DW$40, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$40, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |116| 
        ; call occurs [#_DELAY_US] ; [] |116| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 117,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | for(i=0;i<index;i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |117| 
        MOV       AL,*-SP[1]            ; [CPU_] |117| 
        CMP       AL,AR4                ; [CPU_] |117| 
        B         $C$L13,LEQ            ; [CPU_] |117| 
        ; branchcc occurs ; [] |117| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 119,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | if(DataEnd == px)       return FILEEMPTY;       // ÎÞ Êý ¾Ý            
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] 
        MOVW      DP,#_DataEnd          ; [CPU_U] 
        CMPL      ACC,@_DataEnd         ; [CPU_] |119| 
        B         $C$L9,NEQ             ; [CPU_] |119| 
        ; branchcc occurs ; [] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 119,column 21,is_stmt,isa 0
        MOVB      AL,#31                ; [CPU_] |119| 
        B         $C$L16,UNC            ; [CPU_] |119| 
        ; branch occurs ; [] |119| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 120,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | if(bReadflag) // ¸ßÎ»                                                  
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L11,EQ             ; [CPU_] |120| 
        ; branchcc occurs ; [] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 122,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | if((long)px != Maxcharaddr )    px++;                                  
; 123 | else                                                    px = PlotFileBu
;     | f;                                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] 
        MOVW      DP,#_Maxcharaddr      ; [CPU_U] 
        CMPL      ACC,@_Maxcharaddr     ; [CPU_] |122| 
        B         $C$L10,EQ             ; [CPU_] |122| 
        ; branchcc occurs ; [] |122| 
        ADDB      XAR2,#1               ; [CPU_] |122| 
        B         $C$L11,UNC            ; [CPU_] |122| 
        ; branch occurs ; [] |122| 
$C$L10:    
        MOVL      XAR2,#_PlotFileBuf    ; [CPU_U] |122| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 125,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | bReadflag = !bReadflag;                                                
; 127 | // È¡Êý¾Ý                                                              
;----------------------------------------------------------------------
        MOVB      AH,#0                 ; [CPU_] |125| 
        MOV       AL,AR1                ; [CPU_] |125| 
        B         $C$L12,NEQ            ; [CPU_] |125| 
        ; branchcc occurs ; [] |125| 
        MOVB      AH,#1                 ; [CPU_] |125| 
$C$L12:    
        MOVZ      AR1,AH                ; [CPU_] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 117,column 10,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |117| 
        MOV       AL,*-SP[1]            ; [CPU_] |117| 
        CMP       AL,AR4                ; [CPU_] |117| 
        B         $C$L8,GT              ; [CPU_] |117| 
        ; branchcc occurs ; [] |117| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 128,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | if(bReadflag)   *p = (*px >> 8);        // È¡¸ß 8 Î»                   
; 129 | else                    *p = (*px & 0x0FF);     // È¡µÍ  8 Î»          
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L14,EQ             ; [CPU_] |128| 
        ; branchcc occurs ; [] |128| 
        MOV       AL,*+XAR2[0]          ; [CPU_] |128| 
        LSR       AL,8                  ; [CPU_] |128| 
        B         $C$L15,UNC            ; [CPU_] |128| 
        ; branch occurs ; [] |128| 
$C$L14:    
        AND       AL,*+XAR2[0],#0x00ff  ; [CPU_] |128| 
$C$L15:    
        MOV       *+XAR3[0],AL          ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 130,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | return  FILECHAR;       //there is a char ÓÐ×Ö·û                       
;----------------------------------------------------------------------
        MOVB      AL,#48                ; [CPU_] |130| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 131,column 1,is_stmt,isa 0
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
$C$DW$41	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$41, DW_AT_low_pc(0x00)
	.dwattr $C$DW$41, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$32, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$32, DW_AT_TI_end_line(0x83)
	.dwattr $C$DW$32, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$32

	.sect	".text"
	.clink
	.global	_IsNextF_Px

$C$DW$42	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$42, DW_AT_name("IsNextF_Px")
	.dwattr $C$DW$42, DW_AT_low_pc(_IsNextF_Px)
	.dwattr $C$DW$42, DW_AT_high_pc(0x00)
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_IsNextF_Px")
	.dwattr $C$DW$42, DW_AT_external
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$42, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$42, DW_AT_TI_begin_line(0x86)
	.dwattr $C$DW$42, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$42, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 135,column 1,is_stmt,address _IsNextF_Px,isa 0

	.dwfde $C$DW$CIE, _IsNextF_Px
$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_name("x")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 134 | int IsNextF_Px(unsigned char x) // ÏÂÒ»Ìõ »¹ÊÇ PD Âð                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsNextF_Px                   FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  4 SOE     *
;***************************************************************

_IsNextF_Px:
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
;* AR2   assigned to _x
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("x")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg8]

$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("cc1")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_cc1")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_breg20 -1]

$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("cc2")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_cc2")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_breg20 -2]

;* AR1   assigned to _ret1
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("ret1")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_ret1")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _ret2
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("ret2")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_ret2")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _index
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("index")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 136 | unsigned char cc1,cc2;                                                 
; 137 | int ret1,ret2;                                                         
;----------------------------------------------------------------------
        MOVZ      AR2,AL                ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 138,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | int index = 0;                                                         
; 139 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 140,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | ret1 = OnlyGetCharFromBuff((unsigned char *)&cc1,index++);             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |140| 
        MOVB      AH,#1                 ; [CPU_] |140| 
        MOV       AL,AR6                ; [CPU_] |140| 
        ADD       AH,AL                 ; [CPU_] |140| 
        SUBB      XAR4,#1               ; [CPU_U] |140| 
        MOVZ      AR1,AH                ; [CPU_] |140| 
        MOVZ      AR4,AR4               ; [CPU_] |140| 
$C$DW$50	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$50, DW_AT_low_pc(0x00)
	.dwattr $C$DW$50, DW_AT_name("_OnlyGetCharFromBuff")
	.dwattr $C$DW$50, DW_AT_TI_call

        LCR       #_OnlyGetCharFromBuff ; [CPU_] |140| 
        ; call occurs [#_OnlyGetCharFromBuff] ; [] |140| 
        MOVZ      AR6,AR1               ; [CPU_] |140| 
        MOVZ      AR1,AL                ; [CPU_] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 141,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | ret2 = OnlyGetCharFromBuff((unsigned char *)&cc2,index++);             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |141| 
        SUBB      XAR4,#2               ; [CPU_U] |141| 
        MOV       AL,AR6                ; [CPU_] |141| 
        MOVZ      AR4,AR4               ; [CPU_] |141| 
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_name("_OnlyGetCharFromBuff")
	.dwattr $C$DW$51, DW_AT_TI_call

        LCR       #_OnlyGetCharFromBuff ; [CPU_] |141| 
        ; call occurs [#_OnlyGetCharFromBuff] ; [] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 142,column 43,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | if(ret1 != FILECHAR || ret2 != FILECHAR) return FALSE; // È¡×Ö·û ²»³É¹¦
;     |                                                                        
; 143 | if(cc1 == 'P' && cc2 == x)  return TRUE; // ÊÇ PD Ôò·µ»Ø ³É¹¦          
; 144 | return FALSE;                                                          
;----------------------------------------------------------------------
        MOV       AH,AR1                ; [CPU_] 
        CMPB      AH,#48                ; [CPU_] |142| 
        B         $C$L17,NEQ            ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
        CMPB      AL,#48                ; [CPU_] |142| 
        B         $C$L18,EQ             ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
$C$L17:    
        MOVB      AL,#0                 ; [CPU_] |142| 
        B         $C$L20,UNC            ; [CPU_] |142| 
        ; branch occurs ; [] |142| 
$C$L18:    
        MOV       AL,*-SP[1]            ; [CPU_] |142| 
        MOVB      XAR6,#0               ; [CPU_] |142| 
        CMPB      AL,#80                ; [CPU_] |142| 
        B         $C$L19,NEQ            ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
        MOVZ      AR7,*-SP[2]           ; [CPU_] |142| 
        MOVU      ACC,AR2               ; [CPU_] |142| 
        CMPL      ACC,XAR7              ; [CPU_] |142| 
        B         $C$L19,NEQ            ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
        MOVB      XAR6,#1               ; [CPU_] |142| 
$C$L19:    
        MOV       AL,AR6                ; [CPU_] |142| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 145,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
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
	.dwattr $C$DW$42, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$42, DW_AT_TI_end_line(0x91)
	.dwattr $C$DW$42, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$42

	.sect	".text"
	.clink
	.global	_IsNextF_PD

$C$DW$53	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$53, DW_AT_name("IsNextF_PD")
	.dwattr $C$DW$53, DW_AT_low_pc(_IsNextF_PD)
	.dwattr $C$DW$53, DW_AT_high_pc(0x00)
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_IsNextF_PD")
	.dwattr $C$DW$53, DW_AT_external
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$53, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$53, DW_AT_TI_begin_line(0x92)
	.dwattr $C$DW$53, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$53, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 147,column 1,is_stmt,address _IsNextF_PD,isa 0

	.dwfde $C$DW$CIE, _IsNextF_PD
;----------------------------------------------------------------------
; 146 | int IsNextF_PD() // ÏÂÒ»Ìõ »¹ÊÇ PD Âð                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsNextF_PD                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsNextF_PD:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | return IsNextF_Px('D');                                                
;----------------------------------------------------------------------
        MOVB      AL,#68                ; [CPU_] |148| 
$C$DW$54	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$54, DW_AT_low_pc(0x00)
	.dwattr $C$DW$54, DW_AT_name("_IsNextF_Px")
	.dwattr $C$DW$54, DW_AT_TI_call

        LCR       #_IsNextF_Px          ; [CPU_] |148| 
        ; call occurs [#_IsNextF_Px] ; [] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 149,column 1,is_stmt,isa 0
$C$DW$55	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$55, DW_AT_low_pc(0x00)
	.dwattr $C$DW$55, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$53, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$53, DW_AT_TI_end_line(0x95)
	.dwattr $C$DW$53, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$53

	.sect	".text"
	.clink
	.global	_IsNextF_PH

$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("IsNextF_PH")
	.dwattr $C$DW$56, DW_AT_low_pc(_IsNextF_PH)
	.dwattr $C$DW$56, DW_AT_high_pc(0x00)
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_IsNextF_PH")
	.dwattr $C$DW$56, DW_AT_external
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$56, DW_AT_TI_begin_line(0x96)
	.dwattr $C$DW$56, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$56, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 151,column 1,is_stmt,address _IsNextF_PH,isa 0

	.dwfde $C$DW$CIE, _IsNextF_PH
;----------------------------------------------------------------------
; 150 | int IsNextF_PH() // ÏÂÒ»Ìõ »¹ÊÇ PH Âð                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsNextF_PH                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsNextF_PH:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | return IsNextF_Px('H');                                                
;----------------------------------------------------------------------
        MOVB      AL,#72                ; [CPU_] |152| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_IsNextF_Px")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_IsNextF_Px          ; [CPU_] |152| 
        ; call occurs [#_IsNextF_Px] ; [] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 153,column 1,is_stmt,isa 0
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$56, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$56, DW_AT_TI_end_line(0x99)
	.dwattr $C$DW$56, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$56

	.sect	".text"
	.clink
	.global	_IsNextF_PN

$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("IsNextF_PN")
	.dwattr $C$DW$59, DW_AT_low_pc(_IsNextF_PN)
	.dwattr $C$DW$59, DW_AT_high_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_IsNextF_PN")
	.dwattr $C$DW$59, DW_AT_external
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$59, DW_AT_TI_begin_line(0x9b)
	.dwattr $C$DW$59, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$59, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 156,column 1,is_stmt,address _IsNextF_PN,isa 0

	.dwfde $C$DW$CIE, _IsNextF_PN
;----------------------------------------------------------------------
; 155 | int IsNextF_PN() // ÏÂÒ»Ìõ »¹ÊÇ PN Âð                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsNextF_PN                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsNextF_PN:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | return IsNextF_Px('N');                                                
;----------------------------------------------------------------------
        MOVB      AL,#78                ; [CPU_] |157| 
$C$DW$60	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$60, DW_AT_low_pc(0x00)
	.dwattr $C$DW$60, DW_AT_name("_IsNextF_Px")
	.dwattr $C$DW$60, DW_AT_TI_call

        LCR       #_IsNextF_Px          ; [CPU_] |157| 
        ; call occurs [#_IsNextF_Px] ; [] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 158,column 1,is_stmt,isa 0
$C$DW$61	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$61, DW_AT_low_pc(0x00)
	.dwattr $C$DW$61, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$59, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$59, DW_AT_TI_end_line(0x9e)
	.dwattr $C$DW$59, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$59

	.sect	".text"
	.clink
	.global	_GetCharFromBuff

$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("GetCharFromBuff")
	.dwattr $C$DW$62, DW_AT_low_pc(_GetCharFromBuff)
	.dwattr $C$DW$62, DW_AT_high_pc(0x00)
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_GetCharFromBuff")
	.dwattr $C$DW$62, DW_AT_external
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$62, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$62, DW_AT_TI_begin_line(0xa1)
	.dwattr $C$DW$62, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$62, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 162,column 1,is_stmt,address _GetCharFromBuff,isa 0

	.dwfde $C$DW$CIE, _GetCharFromBuff
$C$DW$63	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$63, DW_AT_name("p")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 161 | int GetCharFromBuff(unsigned char *p)  //ÎÞÊý¾ÝÊ± µÄÈ¡Êý·¨,  ½« File Êý
;     |  ¾Ý ´Ó sram µ÷ Èë µ½ »º ´æ ÖÐ                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCharFromBuff              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_GetCharFromBuff:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
;* AR2   assigned to _p
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("p")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg8]

;----------------------------------------------------------------------
; 163 | I32 fpgax;                                                             
; 164 | CPU_SR_ALLOC();                                                        
; 165 | // buf have no data then fetch data from sram                          
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 166,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | if(DataEnd != DataHead) // ÓÐÊý¾Ý   (DataReadBufLen == 0)              
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,@_DataHead        ; [CPU_] |166| 
        MOVW      DP,#_DataEnd          ; [CPU_U] 
        CMPL      ACC,@_DataEnd         ; [CPU_] |166| 
        B         $C$L21,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 168,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | ReadRamChar(p);                                                        
;----------------------------------------------------------------------
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("_ReadRamChar")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #_ReadRamChar         ; [CPU_] |168| 
        ; call occurs [#_ReadRamChar] ; [] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 169,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 169 | return  FILECHAR;       //there is a char ÓÐ×Ö·û                       
;----------------------------------------------------------------------
        MOVB      AL,#48                ; [CPU_] |169| 
        B         $C$L26,UNC            ; [CPU_] |169| 
        ; branch occurs ; [] |169| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 171,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | else if( KorymodemStart == 1) // »¹ ÔÚ ½Ó ÊÕ                           
; 173 |         //------ ½µ ËÍÁÏ ËÙ¶È -----                                    
; 174 |         fpgax = GalvoBoth; //GetCurrentFpgaAbsx(); // È¡µ±Ç° FPGA ×ù±ê 
; 175 |         if(fpgax > 49152) { printf("\n F_Vel4 "); TransJianShuSet(0); }
;     |  //0 ±íÊ¾  ËÍÁÏËÙ¶È 1/4                                                
; 176 |         DisableInterrupt;                                              
; 177 |         GetCharTimer = GETCHARTIMEOUT;  //3s                           
; 178 |         EnableInterrupt;                                               
; 179 |         do                                                             
; 181 |                 SendDatasToSCIA_2(RECEIVER_CONTINUE,0,0,0);     //ÇëÇó¼
;     | ÌÐø·¢ËÍÎÄ¼þ                                                            
; 182 |                 DELAY_US(100000);       //delay 100ms                  
; 183 |                 if(GetCharTimer == 0)                                  
; 185 |                         printf("\n Receiver Abnorm,Cutting break. "); /
;     | / ½ÓÊÕÒì³£, ÇÐ¸î ÖÐÖ¹                                                  
; 186 |                         endcc = FILEEMPTY; // 0x1F, USÎÄ¼þ¿Õ±êÖ¾       
; 188 |                         return FILEEMPTY;       //return file empty    
; 190 |         }while(DataEnd == DataHead);   //ÎÞÊý¾ÝÔò Ö±µ½³¬Ê± ÍË³ö        
; 191 |         //TransJianShuSet(2); //2 ±íÊ¾ »Ö¸´Õý³£ ËÍÁÏËÙ¶È               
; 193 |         //----- µÈ µ½ Êý ¾Ý -------                                    
; 194 |         endcc = 0; // ÎÄ¼þ¿Õ±êÖ¾ Çå 0                                  
; 195 |         ReadRamChar(p);                                                
; 196 |         return  FILECHAR;       //there is a char ÓÐ×Ö·û               
; 199 | else    // ÎÞ Êý ¾Ý                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_KorymodemStart   ; [CPU_U] 
        MOV       AL,@_KorymodemStart   ; [CPU_] |171| 
        CMPB      AL,#1                 ; [CPU_] |171| 
        B         $C$L22,EQ             ; [CPU_] |171| 
        ; branchcc occurs ; [] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 201,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 201 | endcc = FILEEMPTY; //0x1F, US ÎÄ¼þ¿Õ±êÖ¾                               
;----------------------------------------------------------------------
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOVB      @_endcc,#31,UNC       ; [CPU_] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 203,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | return FILEEMPTY;       // ÎÞ Êý ¾Ý                                    
;----------------------------------------------------------------------
        MOVB      AL,#31                ; [CPU_] |203| 
        B         $C$L26,UNC            ; [CPU_] |203| 
        ; branch occurs ; [] |203| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 174,column 3,is_stmt,isa 0
        MOVL      XAR4,#49152           ; [CPU_U] |174| 
        MOVW      DP,#_GalvoBoth        ; [CPU_U] 
        MOVL      ACC,XAR4              ; [CPU_] |174| 
        CMPL      ACC,@_GalvoBoth       ; [CPU_] |174| 
        B         $C$L23,GEQ            ; [CPU_] |174| 
        ; branchcc occurs ; [] |174| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 175,column 23,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |175| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_printf")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |175| 
        ; call occurs [#_printf] ; [] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 175,column 45,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |175| 
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_TransJianShuSet")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_TransJianShuSet     ; [CPU_] |175| 
        ; call occurs [#_TransJianShuSet] ; [] |175| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 176,column 3,is_stmt,isa 0
$C$DW$68	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$68, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |176| 
        ; call occurs [#_CPU_SR_Save] ; [] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 177,column 3,is_stmt,isa 0
        MOVW      DP,#_GetCharTimer     ; [CPU_U] 
        MOV       @_GetCharTimer,#300   ; [CPU_] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 178,column 3,is_stmt,isa 0
$C$DW$69	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$69, DW_AT_low_pc(0x00)
	.dwattr $C$DW$69, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$69, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |178| 
        ; call occurs [#_CPU_SR_Restore] ; [] |178| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 181,column 4,is_stmt,isa 0
        MOVB      AL,#8                 ; [CPU_] |181| 
        MOVB      XAR5,#0               ; [CPU_] |181| 
        MOVB      XAR4,#0               ; [CPU_] |181| 
        MOVB      AH,#0                 ; [CPU_] |181| 
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$70, DW_AT_TI_call

        LCR       #_SendDatasToSCIA_2   ; [CPU_] |181| 
        ; call occurs [#_SendDatasToSCIA_2] ; [] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 182,column 4,is_stmt,isa 0
        MOVL      XAR4,#100000          ; [CPU_U] |182| 
        MOVL      ACC,XAR4              ; [CPU_] |182| 
$C$DW$71	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$71, DW_AT_low_pc(0x00)
	.dwattr $C$DW$71, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$71, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |182| 
        ; call occurs [#_DELAY_US] ; [] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 183,column 4,is_stmt,isa 0
        MOVW      DP,#_GetCharTimer     ; [CPU_U] 
        MOV       AL,@_GetCharTimer     ; [CPU_] |183| 
        B         $C$L25,NEQ            ; [CPU_] |183| 
        ; branchcc occurs ; [] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 185,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |185| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_printf")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |185| 
        ; call occurs [#_printf] ; [] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 186,column 5,is_stmt,isa 0
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOVB      @_endcc,#31,UNC       ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 188,column 5,is_stmt,isa 0
        MOVB      AL,#31                ; [CPU_] |188| 
        B         $C$L26,UNC            ; [CPU_] |188| 
        ; branch occurs ; [] |188| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 190,column 10,is_stmt,isa 0
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,@_DataHead        ; [CPU_] |190| 
        MOVW      DP,#_DataEnd          ; [CPU_U] 
        CMPL      ACC,@_DataEnd         ; [CPU_] |190| 
        B         $C$L24,EQ             ; [CPU_] |190| 
        ; branchcc occurs ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 194,column 3,is_stmt,isa 0
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOV       @_endcc,#0            ; [CPU_] |194| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 195,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |195| 
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_ReadRamChar")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_ReadRamChar         ; [CPU_] |195| 
        ; call occurs [#_ReadRamChar] ; [] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 196,column 3,is_stmt,isa 0
        MOVB      AL,#48                ; [CPU_] |196| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/XramRead.c",line 206,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$62, DW_AT_TI_end_file("F:/iECHO_LASER_cut/XramRead.c")
	.dwattr $C$DW$62, DW_AT_TI_end_line(0xce)
	.dwattr $C$DW$62, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$62

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," F_Vel4 ",0
	.align	2
$C$FSL2:	.string	10," Receiver Abnorm,Cutting break. ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_printf
	.global	_SendDatasToSCIA_2
	.global	_PlotFileBuf
	.global	_CPU_SR_Restore
	.global	_TransJianShuSet
	.global	_DELAY_US
	.global	_bFilehigh_read
	.global	_GetCharTimer
	.global	_KorymodemStart
	.global	_CPU_SR_Save
	.global	_GalvoBoth
	.global	_DataEnd
	.global	_Maxcharaddr
	.global	_DataHead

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

$C$DW$T$32	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$32, DW_AT_address_class(0x20)


$C$DW$T$37	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$37, DW_AT_language(DW_LANG_C)
$C$DW$75	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$37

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

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)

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

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("I32")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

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

$C$DW$76	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$5)

$C$DW$T$26	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$76)

$C$DW$T$27	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$27, DW_AT_address_class(0x20)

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

$C$DW$77	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$77, DW_AT_name("AL")
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg0]

$C$DW$78	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$78, DW_AT_name("AH")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg1]

$C$DW$79	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$79, DW_AT_name("PL")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg2]

$C$DW$80	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$80, DW_AT_name("PH")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg3]

$C$DW$81	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$81, DW_AT_name("SP")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg20]

$C$DW$82	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$82, DW_AT_name("XT")
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg21]

$C$DW$83	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$83, DW_AT_name("T")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg22]

$C$DW$84	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$84, DW_AT_name("ST0")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg23]

$C$DW$85	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$85, DW_AT_name("ST1")
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg24]

$C$DW$86	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$86, DW_AT_name("PC")
	.dwattr $C$DW$86, DW_AT_location[DW_OP_reg25]

$C$DW$87	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$87, DW_AT_name("RPC")
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg26]

$C$DW$88	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$88, DW_AT_name("FP")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg28]

$C$DW$89	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$89, DW_AT_name("DP")
	.dwattr $C$DW$89, DW_AT_location[DW_OP_reg29]

$C$DW$90	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$90, DW_AT_name("SXM")
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg30]

$C$DW$91	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$91, DW_AT_name("PM")
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg31]

$C$DW$92	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$92, DW_AT_name("OVM")
	.dwattr $C$DW$92, DW_AT_location[DW_OP_regx 0x20]

$C$DW$93	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$93, DW_AT_name("PAGE0")
	.dwattr $C$DW$93, DW_AT_location[DW_OP_regx 0x21]

$C$DW$94	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$94, DW_AT_name("AMODE")
	.dwattr $C$DW$94, DW_AT_location[DW_OP_regx 0x22]

$C$DW$95	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$95, DW_AT_name("INTM")
	.dwattr $C$DW$95, DW_AT_location[DW_OP_regx 0x23]

$C$DW$96	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$96, DW_AT_name("IFR")
	.dwattr $C$DW$96, DW_AT_location[DW_OP_regx 0x24]

$C$DW$97	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$97, DW_AT_name("IER")
	.dwattr $C$DW$97, DW_AT_location[DW_OP_regx 0x25]

$C$DW$98	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$98, DW_AT_name("V")
	.dwattr $C$DW$98, DW_AT_location[DW_OP_regx 0x26]

$C$DW$99	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$99, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$99, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$100	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$100, DW_AT_name("VOL")
	.dwattr $C$DW$100, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$101	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$101, DW_AT_name("AR0")
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg4]

$C$DW$102	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$102, DW_AT_name("XAR0")
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg5]

$C$DW$103	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$103, DW_AT_name("AR1")
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg6]

$C$DW$104	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$104, DW_AT_name("XAR1")
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg7]

$C$DW$105	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$105, DW_AT_name("AR2")
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg8]

$C$DW$106	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$106, DW_AT_name("XAR2")
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg9]

$C$DW$107	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$107, DW_AT_name("AR3")
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg10]

$C$DW$108	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$108, DW_AT_name("XAR3")
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg11]

$C$DW$109	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$109, DW_AT_name("AR4")
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg12]

$C$DW$110	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$110, DW_AT_name("XAR4")
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg13]

$C$DW$111	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$111, DW_AT_name("AR5")
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg14]

$C$DW$112	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$112, DW_AT_name("XAR5")
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg15]

$C$DW$113	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$113, DW_AT_name("AR6")
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg16]

$C$DW$114	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$114, DW_AT_name("XAR6")
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg17]

$C$DW$115	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$115, DW_AT_name("AR7")
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg18]

$C$DW$116	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$116, DW_AT_name("XAR7")
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg19]

$C$DW$117	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$117, DW_AT_name("R0HL")
	.dwattr $C$DW$117, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$118	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$118, DW_AT_name("R0H")
	.dwattr $C$DW$118, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$119	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$119, DW_AT_name("R1HL")
	.dwattr $C$DW$119, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$120	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$120, DW_AT_name("R1H")
	.dwattr $C$DW$120, DW_AT_location[DW_OP_regx 0x30]

$C$DW$121	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$121, DW_AT_name("R2HL")
	.dwattr $C$DW$121, DW_AT_location[DW_OP_regx 0x33]

$C$DW$122	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$122, DW_AT_name("R2H")
	.dwattr $C$DW$122, DW_AT_location[DW_OP_regx 0x34]

$C$DW$123	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$123, DW_AT_name("R3HL")
	.dwattr $C$DW$123, DW_AT_location[DW_OP_regx 0x37]

$C$DW$124	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$124, DW_AT_name("R3H")
	.dwattr $C$DW$124, DW_AT_location[DW_OP_regx 0x38]

$C$DW$125	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$125, DW_AT_name("R4HL")
	.dwattr $C$DW$125, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$126	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$126, DW_AT_name("R4H")
	.dwattr $C$DW$126, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$127	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$127, DW_AT_name("R5HL")
	.dwattr $C$DW$127, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$128	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$128, DW_AT_name("R5H")
	.dwattr $C$DW$128, DW_AT_location[DW_OP_regx 0x40]

$C$DW$129	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$129, DW_AT_name("R6HL")
	.dwattr $C$DW$129, DW_AT_location[DW_OP_regx 0x43]

$C$DW$130	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$130, DW_AT_name("R6H")
	.dwattr $C$DW$130, DW_AT_location[DW_OP_regx 0x44]

$C$DW$131	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$131, DW_AT_name("R7HL")
	.dwattr $C$DW$131, DW_AT_location[DW_OP_regx 0x47]

$C$DW$132	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$132, DW_AT_name("R7H")
	.dwattr $C$DW$132, DW_AT_location[DW_OP_regx 0x48]

$C$DW$133	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$133, DW_AT_name("RBL")
	.dwattr $C$DW$133, DW_AT_location[DW_OP_regx 0x49]

$C$DW$134	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$134, DW_AT_name("RB")
	.dwattr $C$DW$134, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$135	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$135, DW_AT_name("STFL")
	.dwattr $C$DW$135, DW_AT_location[DW_OP_regx 0x27]

$C$DW$136	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$136, DW_AT_name("STF")
	.dwattr $C$DW$136, DW_AT_location[DW_OP_regx 0x28]

$C$DW$137	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$137, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

