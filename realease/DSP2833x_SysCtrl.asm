;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:11 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ADC_cal")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ADC_cal")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$65)

	.dwendtag $C$DW$2

$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("CsmPwl")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_CsmPwl")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external

$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("FlashRegs")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_FlashRegs")
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("CsmRegs")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_CsmRegs")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external

$C$DW$7	.dwtag  DW_TAG_variable
	.dwattr $C$DW$7, DW_AT_name("XintfRegs")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_XintfRegs")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("SysCtrlRegs")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_SysCtrlRegs")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/DSP2833x_SysCtrl.if F:/iECHO_LASER_cut/realease/DSP2833x_SysCtrl.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\088362 
	.sect	"RamFuncs"
	.clink
	.global	_InitFlash

$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("InitFlash")
	.dwattr $C$DW$9, DW_AT_low_pc(_InitFlash)
	.dwattr $C$DW$9, DW_AT_high_pc(0x00)
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_InitFlash")
	.dwattr $C$DW$9, DW_AT_external
	.dwattr $C$DW$9, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$9, DW_AT_TI_begin_line(0x3e)
	.dwattr $C$DW$9, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$9, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 63,column 1,is_stmt,address _InitFlash,isa 0

	.dwfde $C$DW$CIE, _InitFlash
;----------------------------------------------------------------------
;  62 | void InitFlash(void)                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitFlash                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitFlash:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 64,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  64 | EALLOW;                                                                
;  65 | //Enable Flash Pipeline mode to improve performance                    
;  66 | //of code executed from Flash.                                         
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 67,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | FlashRegs.FOPT.bit.ENPIPE = 1;       // Enable the flash pipeline      
;  68 | //                CAUTION                                              
;  69 | //Minimum waitstates required for the flash operating                  
;  70 | //at a given CPU rate must be characterized by TI.                     
;  71 | //Refer to the datasheet for the latest information.                   
;  72 | #if CPU_FRQ_150MHZ                                                     
;  73 | //Set the Paged Waitstate for the Flash                                
;----------------------------------------------------------------------
        MOVW      DP,#_FlashRegs        ; [CPU_U] 
        OR        @_FlashRegs,#0x0001   ; [CPU_] |67| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 74,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | FlashRegs.FBANKWAIT.bit.PAGEWAIT = 5;                                  
;  76 | //Set the Random Waitstate for the Flash                               
;----------------------------------------------------------------------
        AND       AL,@_FlashRegs+6,#0xf0ff ; [CPU_] |74| 
        OR        AL,#0x0500            ; [CPU_] |74| 
        MOV       @_FlashRegs+6,AL      ; [CPU_] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 77,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  77 | FlashRegs.FBANKWAIT.bit.RANDWAIT = 5;                                  
;  79 | //Set the Waitstate for the OTP                                        
;----------------------------------------------------------------------
        AND       AL,@_FlashRegs+6,#0xfff0 ; [CPU_] |77| 
        ORB       AL,#0x05              ; [CPU_] |77| 
        MOV       @_FlashRegs+6,AL      ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 80,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  80 | FlashRegs.FOTPWAIT.bit.OTPWAIT = 8;                                    
;  81 | #endif                                                                 
;  83 | #if CPU_FRQ_100MHZ                                                     
;  84 | //Set the Paged Waitstate for the Flash                                
;  85 | FlashRegs.FBANKWAIT.bit.PAGEWAIT = 3;                                  
;  87 | //Set the Random Waitstate for the Flash                               
;  88 | FlashRegs.FBANKWAIT.bit.RANDWAIT = 3;                                  
;  90 | //Set the Waitstate for the OTP                                        
;  91 | FlashRegs.FOTPWAIT.bit.OTPWAIT = 5;                                    
;  92 | #endif                                                                 
;  93 | //                CAUTION                                              
;  94 | //ONLY THE DEFAULT VALUE FOR THESE 2 REGISTERS SHOULD BE USED          
;----------------------------------------------------------------------
        AND       AL,@_FlashRegs+7,#0xffe0 ; [CPU_] |80| 
        ORB       AL,#0x08              ; [CPU_] |80| 
        MOV       @_FlashRegs+7,AL      ; [CPU_] |80| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 95,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  95 | FlashRegs.FSTDBYWAIT.bit.STDBYWAIT = 0x01FF;                           
;----------------------------------------------------------------------
        OR        @_FlashRegs+4,#0x01ff ; [CPU_] |95| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 96,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  96 | FlashRegs.FACTIVEWAIT.bit.ACTIVEWAIT = 0x01FF;                         
;----------------------------------------------------------------------
        OR        @_FlashRegs+5,#0x01ff ; [CPU_] |96| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 97,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  97 | EDIS;                                                                  
;  99 | //Force a pipeline flush to ensure that the write to                   
; 100 | //the last register configured occurs before returning.                
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 102,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | asm(" RPT #7 || NOP");                                                 
;----------------------------------------------------------------------
 RPT #7 || NOP
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 103,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$10	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$10, DW_AT_low_pc(0x00)
	.dwattr $C$DW$10, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$9, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$9, DW_AT_TI_end_line(0x67)
	.dwattr $C$DW$9, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$9

	.sect	".text"
	.clink
	.global	_ServiceDog

$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("ServiceDog")
	.dwattr $C$DW$11, DW_AT_low_pc(_ServiceDog)
	.dwattr $C$DW$11, DW_AT_high_pc(0x00)
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_ServiceDog")
	.dwattr $C$DW$11, DW_AT_external
	.dwattr $C$DW$11, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$11, DW_AT_TI_begin_line(0x70)
	.dwattr $C$DW$11, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$11, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 113,column 1,is_stmt,address _ServiceDog,isa 0

	.dwfde $C$DW$CIE, _ServiceDog
;----------------------------------------------------------------------
; 112 | void ServiceDog(void)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ServiceDog                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ServiceDog:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 114,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 115,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | SysCtrlRegs.WDKEY = 0x0055;                                            
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+21   ; [CPU_U] 
        MOVB      @_SysCtrlRegs+21,#85,UNC ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 116,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | SysCtrlRegs.WDKEY = 0x00AA;                                            
;----------------------------------------------------------------------
        MOVB      @_SysCtrlRegs+21,#170,UNC ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 117,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 118,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$12	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$12, DW_AT_low_pc(0x00)
	.dwattr $C$DW$12, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$11, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$11, DW_AT_TI_end_line(0x76)
	.dwattr $C$DW$11, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$11

	.sect	".text"
	.clink
	.global	_DisableDog

$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("DisableDog")
	.dwattr $C$DW$13, DW_AT_low_pc(_DisableDog)
	.dwattr $C$DW$13, DW_AT_high_pc(0x00)
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_DisableDog")
	.dwattr $C$DW$13, DW_AT_external
	.dwattr $C$DW$13, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$13, DW_AT_TI_begin_line(0x7d)
	.dwattr $C$DW$13, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$13, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 126,column 1,is_stmt,address _DisableDog,isa 0

	.dwfde $C$DW$CIE, _DisableDog
;----------------------------------------------------------------------
; 125 | void DisableDog(void)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DisableDog                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DisableDog:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 127,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 128,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | SysCtrlRegs.WDCR= 0x0068;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+25   ; [CPU_U] 
        MOVB      @_SysCtrlRegs+25,#104,UNC ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 129,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 130,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$14	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$14, DW_AT_low_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$13, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$13, DW_AT_TI_end_line(0x82)
	.dwattr $C$DW$13, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$13

	.sect	".text"
	.clink
	.global	_ResetDsp

$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("ResetDsp")
	.dwattr $C$DW$15, DW_AT_low_pc(_ResetDsp)
	.dwattr $C$DW$15, DW_AT_high_pc(0x00)
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_ResetDsp")
	.dwattr $C$DW$15, DW_AT_external
	.dwattr $C$DW$15, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$15, DW_AT_TI_begin_line(0x84)
	.dwattr $C$DW$15, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$15, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 133,column 1,is_stmt,address _ResetDsp,isa 0

	.dwfde $C$DW$CIE, _ResetDsp
;----------------------------------------------------------------------
; 132 | void ResetDsp(void)                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ResetDsp                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ResetDsp:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 134,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 135,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | SysCtrlRegs.WDCR= 0x0060;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+25   ; [CPU_U] 
        MOVB      @_SysCtrlRegs+25,#96,UNC ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 136,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 137,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$16	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$16, DW_AT_low_pc(0x00)
	.dwattr $C$DW$16, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$15, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$15, DW_AT_TI_end_line(0x89)
	.dwattr $C$DW$15, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$15

	.sect	".text"
	.clink
	.global	_InitPll

$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("InitPll")
	.dwattr $C$DW$17, DW_AT_low_pc(_InitPll)
	.dwattr $C$DW$17, DW_AT_high_pc(0x00)
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_InitPll")
	.dwattr $C$DW$17, DW_AT_external
	.dwattr $C$DW$17, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$17, DW_AT_TI_begin_line(0x90)
	.dwattr $C$DW$17, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$17, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 145,column 1,is_stmt,address _InitPll,isa 0

	.dwfde $C$DW$CIE, _InitPll
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_name("val")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_reg0]

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_name("divsel")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_divsel")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 144 | void InitPll(Uint16 val, Uint16 divsel)  //(6,2)                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitPll                      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitPll:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR7   assigned to _val
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("val")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _divsel
$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("divsel")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_divsel")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 147 | // Make sure the PLL is not running in limp mode                       
;----------------------------------------------------------------------
        MOVZ      AR6,AH                ; [CPU_] |145| 
        MOVZ      AR7,AL                ; [CPU_] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 148,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | if(SysCtrlRegs.PLLSTS.bit.MCLKSTS != 0)                                
; 150 |    // Missing external clock has been detected                         
; 151 |    // Replace this line with a call to an appropriate                  
; 152 |    // SystemShutdown(); function.                                      
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+1    ; [CPU_U] 
        TBIT      @_SysCtrlRegs+1,#3    ; [CPU_] |148| 
        B         $C$L1,NTC             ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 153,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | asm("        ESTOP0");  // 无 晶 振 则 死 锁                           
; 156 | // DIVSEL MUST be 0 before PLLCR can be changed from                   
; 157 | // 0x0000. It is set to 0 by an external reset XRSn                    
; 158 | // This puts us in 1/4                                                 
;----------------------------------------------------------------------
        ESTOP0
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 159,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | if (SysCtrlRegs.PLLSTS.bit.DIVSEL != 0)                                
;----------------------------------------------------------------------
        AND       AL,@_SysCtrlRegs+1,#0x0180 ; [CPU_] |159| 
        B         $C$L2,EQ              ; [CPU_] |159| 
        ; branchcc occurs ; [] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 161,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 162,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | SysCtrlRegs.PLLSTS.bit.DIVSEL = 0;                                     
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+1,#0xfe7f ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 163,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | EDIS;                                                                  
; 166 | // Change the PLLCR                                                    
;----------------------------------------------------------------------
 EDIS
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 167,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | if (SysCtrlRegs.PLLCR.bit.DIV != val)                                  
;----------------------------------------------------------------------
        MOVU      ACC,AR7               ; [CPU_] |167| 
        MOVL      P,ACC                 ; [CPU_] |167| 
        MOV       AL,@_SysCtrlRegs+17   ; [CPU_] |167| 
        ANDB      AL,#0x0f              ; [CPU_] |167| 
        MOVZ      AR4,AL                ; [CPU_] |167| 
        MOVL      ACC,P                 ; [CPU_] |167| 
        CMPL      ACC,XAR4              ; [CPU_] |167| 
        B         $C$L4,EQ              ; [CPU_] |167| 
        ; branchcc occurs ; [] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 170,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | EALLOW;                                                                
; 171 | // Before setting PLLCR turn off missing clock detect logic            
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 172,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | SysCtrlRegs.PLLSTS.bit.MCLKOFF = 1;                                    
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+1,#0x0040 ; [CPU_] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 173,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 173 | SysCtrlRegs.PLLCR.bit.DIV = val;                                       
;----------------------------------------------------------------------
        AND       AL,AR7,#0x000f        ; [CPU_] |173| 
        AND       AH,@_SysCtrlRegs+17,#0xfff0 ; [CPU_] |173| 
        OR        AL,AH                 ; [CPU_] |173| 
        MOV       @_SysCtrlRegs+17,AL   ; [CPU_] |173| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 174,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 174 | EDIS;                                                                  
; 176 | // Optional: Wait for PLL to lock.                                     
; 177 | // During this time the CPU will switch to OSCCLK/2 until              
; 178 | // the PLL is stable.  Once the PLL is stable the CPU will             
; 179 | // switch to the new PLL value.                                        
; 180 | //                                                                     
; 181 | // This time-to-lock is monitored by a PLL lock counter.               
; 182 | //                                                                     
; 183 | // Code is not required to sit and wait for the PLL to lock.           
; 184 | // However, if the code does anything that is timing critical,         
; 185 | // and requires the correct clock be locked, then it is best to        
; 186 | // wait until this switching has completed.                            
; 188 | // Wait for the PLL lock bit to be set.                                
; 190 | // The watchdog should be disabled before this loop, or fed within     
; 191 | // the loop via ServiceDog().                                          
; 193 |     // Uncomment to disable the watchdog                               
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 194,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 194 | DisableDog();                                                          
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_name("_DisableDog")
	.dwattr $C$DW$22, DW_AT_TI_call

        LCR       #_DisableDog          ; [CPU_] |194| 
        ; call occurs [#_DisableDog] ; [] |194| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 196,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | while(SysCtrlRegs.PLLSTS.bit.PLLLOCKS != 1)                            
; 198 |         // Uncomment to service the watchdog                           
; 199 |     // ServiceDog();                                                   
;----------------------------------------------------------------------
        TBIT      @_SysCtrlRegs+1,#0    ; [CPU_] |196| 
        B         $C$L3,NTC             ; [CPU_] |196| 
        ; branchcc occurs ; [] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 202,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 203,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | SysCtrlRegs.PLLSTS.bit.MCLKOFF = 0;                                    
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+1,#0xffbf ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 204,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | EDIS;                                                                  
; 207 | // If switching to 1/2                                                 
;----------------------------------------------------------------------
 EDIS
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 208,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | if((divsel == 1)||(divsel == 2))                                       
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |208| 
        B         $C$L5,EQ              ; [CPU_] |208| 
        ; branchcc occurs ; [] |208| 
        CMPB      AL,#2                 ; [CPU_] |208| 
        B         $C$L6,NEQ             ; [CPU_] |208| 
        ; branchcc occurs ; [] |208| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 210,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 211,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 211 | SysCtrlRegs.PLLSTS.bit.DIVSEL = divsel;                                
;----------------------------------------------------------------------
        ANDB      AL,#3                 ; [CPU_] |211| 
        AND       AH,@_SysCtrlRegs+1,#0xfe7f ; [CPU_] |211| 
        LSL       AL,7                  ; [CPU_] |211| 
        OR        AL,AH                 ; [CPU_] |211| 
        MOV       @_SysCtrlRegs+1,AL    ; [CPU_] |211| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 212,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | EDIS;                                                                  
; 216 | // NOTE: ONLY USE THIS SETTING IF PLL IS BYPASSED (I.E. PLLCR = 0) OR O
;     | FF                                                                     
; 217 | // If switching to 1/1                                                 
; 218 | // * First go to 1/2 and let the power settle                          
; 219 | //   The time required will depend on the system, this is only an examp
;     | le                                                                     
; 220 | // * Then switch to 1/1                                                
;----------------------------------------------------------------------
 EDIS
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 221,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | if(divsel == 3)                                                        
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |221| 
        B         $C$L7,NEQ             ; [CPU_] |221| 
        ; branchcc occurs ; [] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 223,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 224,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | SysCtrlRegs.PLLSTS.bit.DIVSEL = 2;                                     
;----------------------------------------------------------------------
        AND       AL,@_SysCtrlRegs+1,#0xfe7f ; [CPU_] |224| 
        OR        AL,#0x0100            ; [CPU_] |224| 
        MOV       @_SysCtrlRegs+1,AL    ; [CPU_] |224| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 225,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | US_DELAY(50L);                                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#1498            ; [CPU_U] |225| 
        SPM       #0                    ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |225| 
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$23, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |225| 
        ; call occurs [#_DSP28x_usDelay] ; [] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 226,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | SysCtrlRegs.PLLSTS.bit.DIVSEL = 3;                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+1    ; [CPU_U] 
        OR        @_SysCtrlRegs+1,#0x0180 ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 227,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 229,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$17, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$17, DW_AT_TI_end_line(0xe5)
	.dwattr $C$DW$17, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$17

	.sect	".text"
	.clink
	.global	_InitPeripheralClocks

$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("InitPeripheralClocks")
	.dwattr $C$DW$25, DW_AT_low_pc(_InitPeripheralClocks)
	.dwattr $C$DW$25, DW_AT_high_pc(0x00)
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_InitPeripheralClocks")
	.dwattr $C$DW$25, DW_AT_external
	.dwattr $C$DW$25, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$25, DW_AT_TI_begin_line(0xf2)
	.dwattr $C$DW$25, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$25, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 243,column 1,is_stmt,address _InitPeripheralClocks,isa 0

	.dwfde $C$DW$CIE, _InitPeripheralClocks
;----------------------------------------------------------------------
; 242 | void InitPeripheralClocks(void)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitPeripheralClocks         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitPeripheralClocks:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 244,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | EALLOW;                                                                
; 246 | // HISPCP/LOSPCP prescale register settings, normally it will be set to
;     |  default values                                                        
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 247,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | SysCtrlRegs.HISPCP.all = 0x0001;     //ADC时钟=HSPCLK=150M/2=75Mhz     
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+10   ; [CPU_U] 
        MOVB      @_SysCtrlRegs+10,#1,UNC ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 248,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | SysCtrlRegs.LOSPCP.all = 0x0002;  //spi时钟=LSPCLK=150M/4= 37.5Mhz     
; 250 | // XCLKOUT to SYSCLKOUT ratio.  By default XCLKOUT = 1/4 SYSCLKOUT     
; 251 | // XTIMCLK = SYSCLKOUT/2                                               
;----------------------------------------------------------------------
        MOVB      @_SysCtrlRegs+11,#2,UNC ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 252,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | XintfRegs.XINTCNF2.bit.XTIMCLK = 1;  //XTIMCLK = 150Mhz/2= 75Mhz       
; 253 | // XCLKOUT = XTIMCLK/2                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_XintfRegs+21     ; [CPU_U] 
        AND       AL,@_XintfRegs+21,#0xfff8 ; [CPU_] |252| 
        ORB       AL,#0x01              ; [CPU_] |252| 
        MOV       @_XintfRegs+21,AL     ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 254,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | XintfRegs.XINTCNF2.bit.CLKMODE = 1;  //XCLKOUT = XTIMCLK/2 = 75/2= 37.5
;     | Mhz                                                                    
; 255 | // Enable XCLKOUT                                                      
;----------------------------------------------------------------------
        OR        @_XintfRegs+20,#0x0004 ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 256,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | XintfRegs.XINTCNF2.bit.CLKOFF = 0;  //允许时钟输出                     
; 258 | // This function is not written to be an example of efficient code.    
;----------------------------------------------------------------------
        AND       @_XintfRegs+20,#0xfff7 ; [CPU_] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 260,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | SysCtrlRegs.PCLKCR0.bit.ADCENCLK = 1;    // ADC                        
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+12   ; [CPU_U] 
        OR        @_SysCtrlRegs+12,#0x0008 ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 261,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | EDIS;                                                                  
; 263 | // *IMPORTANT*                                                         
; 264 | // The ADC_cal function, which  copies the ADC calibration values from
;     | TI reserved                                                            
; 265 | // OTP into the ADCREFSEL and ADCOFFTRIM registers, occurs automaticall
;     | y in the                                                               
; 266 | // Boot ROM. If the boot ROM code is bypassed during the debug process,
;     |  the                                                                   
; 267 | // following function MUST be called for the ADC to function according 
; 268 | // to specification. The clocks to the ADC MUST be enabled before calli
;     | ng this                                                                
; 269 | // function.                                                           
; 270 | // See the device data manual and/or the ADC Reference                 
; 271 | // Manual for more information.                                        
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 273,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | ADC_cal();                                                             
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_name("_ADC_cal")
	.dwattr $C$DW$26, DW_AT_TI_call

        LCR       #_ADC_cal             ; [CPU_] |273| 
        ; call occurs [#_ADC_cal] ; [] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 275,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | asm(" RPT #80 || NOP");  // 8 nop                                      
;----------------------------------------------------------------------
 RPT #80 || NOP
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 277,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | EALLOW;                                                                
; 278 | //SysCtrlRegs.PCLKCR0.bit.ADCENCLK = 1;      // 已 经 设置 好 enable AD
;     | C , 0;    //Disable ADC                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 280,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | SysCtrlRegs.PCLKCR0.bit.I2CAENCLK = 0;       //1;   // I2C             
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+12   ; [CPU_U] 
        AND       @_SysCtrlRegs+12,#0xffef ; [CPU_] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 281,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | SysCtrlRegs.PCLKCR0.bit.SCIAENCLK = 1;   // SCI-A                      
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x0400 ; [CPU_] |281| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 282,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 282 | SysCtrlRegs.PCLKCR0.bit.SCIBENCLK = 1;   // SCI-B                      
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x0800 ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 283,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | SysCtrlRegs.PCLKCR0.bit.SCICENCLK = 1;   // SCI-C                      
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x0020 ; [CPU_] |283| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 284,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | SysCtrlRegs.PCLKCR0.bit.SPIAENCLK = 1;   // SPI-A  EEPROM              
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x0100 ; [CPU_] |284| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 285,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | SysCtrlRegs.PCLKCR0.bit.MCBSPAENCLK = 0;     //1; // McBSP-A           
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+12,#0xefff ; [CPU_] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 286,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | SysCtrlRegs.PCLKCR0.bit.MCBSPBENCLK = 1; // McBSP-B  FPGA              
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x2000 ; [CPU_] |286| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 287,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | SysCtrlRegs.PCLKCR0.bit.ECANAENCLK=1;        //1;    // eCAN-A         
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x4000 ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 288,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | SysCtrlRegs.PCLKCR0.bit.ECANBENCLK=1;        //1;    // eCAN-B         
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x8000 ; [CPU_] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 290,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 290 | SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 0;   // Disable TBCLK within the eP
;     | WM                                                                     
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+12,#0xfffb ; [CPU_] |290| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 291,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | SysCtrlRegs.PCLKCR1.bit.EPWM1ENCLK =0;       // 1;  // ePWM1           
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfffe ; [CPU_] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 292,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | SysCtrlRegs.PCLKCR1.bit.EPWM2ENCLK =0;       // 1;  // ePWM2           
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfffd ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 293,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | SysCtrlRegs.PCLKCR1.bit.EPWM3ENCLK =0;       // 1;  // ePWM3           
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfffb ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 294,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | SysCtrlRegs.PCLKCR1.bit.EPWM4ENCLK =0;       // 1;  // ePWM4           
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfff7 ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 295,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | SysCtrlRegs.PCLKCR1.bit.EPWM5ENCLK =1;       // 1;  // ePWM5           
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+13,#0x0010 ; [CPU_] |295| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 296,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | SysCtrlRegs.PCLKCR1.bit.EPWM6ENCLK =1;       // 1;  // ePWM6           
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+13,#0x0020 ; [CPU_] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 297,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 1;   // Enable TBCLK within the ePW
;     | M                                                                      
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+12,#0x0004 ; [CPU_] |297| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 299,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | SysCtrlRegs.PCLKCR1.bit.ECAP3ENCLK = 0;      //1;  // eCAP3            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfbff ; [CPU_] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 300,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | SysCtrlRegs.PCLKCR1.bit.ECAP4ENCLK = 0;      //1;  // eCAP4            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xf7ff ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 301,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | SysCtrlRegs.PCLKCR1.bit.ECAP5ENCLK = 0;      //1;  // eCAP5            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xefff ; [CPU_] |301| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 302,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | SysCtrlRegs.PCLKCR1.bit.ECAP6ENCLK = 0;      //1;  // eCAP6            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xdfff ; [CPU_] |302| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 303,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | SysCtrlRegs.PCLKCR1.bit.ECAP1ENCLK = 0;      //1;  // eCAP1            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfeff ; [CPU_] |303| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 304,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | SysCtrlRegs.PCLKCR1.bit.ECAP2ENCLK = 0;      //1;  // eCAP2            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xfdff ; [CPU_] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 305,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | SysCtrlRegs.PCLKCR1.bit.EQEP1ENCLK = 0;      //1;  // eQEP1            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0xbfff ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 306,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | SysCtrlRegs.PCLKCR1.bit.EQEP2ENCLK = 0;      //1;  // eQEP2            
;----------------------------------------------------------------------
        AND       @_SysCtrlRegs+13,#0x7fff ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 308,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | SysCtrlRegs.PCLKCR3.bit.CPUTIMER0ENCLK = 1; // CPU Timer 0             
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x0100 ; [CPU_] |308| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 309,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | SysCtrlRegs.PCLKCR3.bit.CPUTIMER1ENCLK = 1; // CPU Timer 1             
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x0200 ; [CPU_] |309| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 310,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | SysCtrlRegs.PCLKCR3.bit.CPUTIMER2ENCLK = 1; // CPU Timer 2             
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x0400 ; [CPU_] |310| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 312,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 312 | SysCtrlRegs.PCLKCR3.bit.DMAENCLK = 1;        //1;       // DMA Clock   
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x0800 ; [CPU_] |312| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 313,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 313 | SysCtrlRegs.PCLKCR3.bit.XINTFENCLK = 1;     // XTIMCLK                 
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x1000 ; [CPU_] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 314,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | SysCtrlRegs.PCLKCR3.bit.GPIOINENCLK = 1;    // GPIO input clock        
;----------------------------------------------------------------------
        OR        @_SysCtrlRegs+16,#0x2000 ; [CPU_] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 316,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 317,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$25, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$25, DW_AT_TI_end_line(0x13d)
	.dwattr $C$DW$25, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$25

	.sect	".text"
	.clink
	.global	_CsmUnlock

$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("CsmUnlock")
	.dwattr $C$DW$28, DW_AT_low_pc(_CsmUnlock)
	.dwattr $C$DW$28, DW_AT_high_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_CsmUnlock")
	.dwattr $C$DW$28, DW_AT_external
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$28, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$28, DW_AT_TI_begin_line(0x148)
	.dwattr $C$DW$28, DW_AT_TI_begin_column(0x08)
	.dwattr $C$DW$28, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 329,column 1,is_stmt,address _CsmUnlock,isa 0

	.dwfde $C$DW$CIE, _CsmUnlock
;----------------------------------------------------------------------
; 328 | Uint16 CsmUnlock()                                                     
; 330 | volatile Uint16 temp;                                                  
; 332 | // Load the key registers with the current password. The 0xFFFF's are d
;     | ummy                                                                   
; 333 |     // passwords.  User should replace them with the correct password f
;     | or the DSP.                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CsmUnlock                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CsmUnlock:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("temp")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 335,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 336,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | CsmRegs.KEY0 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_CsmRegs          ; [CPU_U] 
        MOV       @_CsmRegs,#65535      ; [CPU_] |336| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 337,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | CsmRegs.KEY1 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+1,#65535    ; [CPU_] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 338,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 338 | CsmRegs.KEY2 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+2,#65535    ; [CPU_] |338| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 339,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | CsmRegs.KEY3 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+3,#65535    ; [CPU_] |339| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 340,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | CsmRegs.KEY4 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+4,#65535    ; [CPU_] |340| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 341,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | CsmRegs.KEY5 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+5,#65535    ; [CPU_] |341| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 342,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | CsmRegs.KEY6 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+6,#65535    ; [CPU_] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 343,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | CsmRegs.KEY7 = 0xFFFF;                                                 
;----------------------------------------------------------------------
        MOV       @_CsmRegs+7,#65535    ; [CPU_] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 344,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | EDIS;                                                                  
; 346 | // Perform a dummy read of the password locations                      
; 347 | // if they match the key values, the CSM will unlock                   
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 349,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | temp = CsmPwl.PSWD0;                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_CsmPwl           ; [CPU_U] 
        MOV       AL,@_CsmPwl           ; [CPU_] |349| 
        MOV       *-SP[1],AL            ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 350,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | temp = CsmPwl.PSWD1;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+1         ; [CPU_] |350| 
        MOV       *-SP[1],AL            ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 351,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | temp = CsmPwl.PSWD2;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+2         ; [CPU_] |351| 
        MOV       *-SP[1],AL            ; [CPU_] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 352,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | temp = CsmPwl.PSWD3;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+3         ; [CPU_] |352| 
        MOV       *-SP[1],AL            ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 353,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | temp = CsmPwl.PSWD4;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+4         ; [CPU_] |353| 
        MOV       *-SP[1],AL            ; [CPU_] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 354,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 354 | temp = CsmPwl.PSWD5;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+5         ; [CPU_] |354| 
        MOV       *-SP[1],AL            ; [CPU_] |354| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 355,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | temp = CsmPwl.PSWD6;                                                   
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+6         ; [CPU_] |355| 
        MOV       *-SP[1],AL            ; [CPU_] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 356,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | temp = CsmPwl.PSWD7;                                                   
; 358 | // If the CSM unlocked, return succes, otherwise return                
; 359 | // failure.                                                            
; 360 | if (CsmRegs.CSMSCR.bit.SECURE == 0) return STATUS_SUCCESS;             
;----------------------------------------------------------------------
        MOV       AL,@_CsmPwl+7         ; [CPU_] |356| 
        MOV       *-SP[1],AL            ; [CPU_] |356| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 361,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | else return STATUS_FAIL;                                               
;----------------------------------------------------------------------
        MOVW      DP,#_CsmRegs+15       ; [CPU_U] 
        MOV       AL,@_CsmRegs+15       ; [CPU_] |361| 
        ANDB      AL,#0x01              ; [CPU_] |361| 
        XORB      AL,#0x01              ; [CPU_] |361| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c",line 363,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$28, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c")
	.dwattr $C$DW$28, DW_AT_TI_end_line(0x16b)
	.dwattr $C$DW$28, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$28

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ADC_cal
	.global	_DSP28x_usDelay
	.global	_CsmPwl
	.global	_FlashRegs
	.global	_CsmRegs
	.global	_XintfRegs
	.global	_SysCtrlRegs

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("CSMSCR_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$31	.dwtag  DW_TAG_member
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$31, DW_AT_name("SECURE")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_SECURE")
	.dwattr $C$DW$31, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$31, DW_AT_bit_size(0x01)
	.dwattr $C$DW$31, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$31, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$32	.dwtag  DW_TAG_member
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$32, DW_AT_name("rsvd1")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$32, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$32, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$32, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$32, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$33	.dwtag  DW_TAG_member
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$33, DW_AT_name("FORCESEC")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_FORCESEC")
	.dwattr $C$DW$33, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$33, DW_AT_bit_size(0x01)
	.dwattr $C$DW$33, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$33, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$21	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$21, DW_AT_name("CSMSCR_REG")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$34	.dwtag  DW_TAG_member
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$34, DW_AT_name("all")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$34, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$34, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$35	.dwtag  DW_TAG_member
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$35, DW_AT_name("bit")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$35, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$35, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("CSM_PWL")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x08)
$C$DW$36	.dwtag  DW_TAG_member
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$36, DW_AT_name("PSWD0")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_PSWD0")
	.dwattr $C$DW$36, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$36, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$37	.dwtag  DW_TAG_member
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$37, DW_AT_name("PSWD1")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_PSWD1")
	.dwattr $C$DW$37, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$37, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$38	.dwtag  DW_TAG_member
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$38, DW_AT_name("PSWD2")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_PSWD2")
	.dwattr $C$DW$38, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$38, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$39	.dwtag  DW_TAG_member
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$39, DW_AT_name("PSWD3")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_PSWD3")
	.dwattr $C$DW$39, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$39, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$40	.dwtag  DW_TAG_member
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$40, DW_AT_name("PSWD4")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_PSWD4")
	.dwattr $C$DW$40, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$40, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$41	.dwtag  DW_TAG_member
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$41, DW_AT_name("PSWD5")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_PSWD5")
	.dwattr $C$DW$41, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$41, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$42	.dwtag  DW_TAG_member
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$42, DW_AT_name("PSWD6")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_PSWD6")
	.dwattr $C$DW$42, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$42, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$43	.dwtag  DW_TAG_member
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$43, DW_AT_name("PSWD7")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_PSWD7")
	.dwattr $C$DW$43, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$43, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$44	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$22)

$C$DW$T$77	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$44)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("CSM_REGS")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x10)
$C$DW$45	.dwtag  DW_TAG_member
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$45, DW_AT_name("KEY0")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_KEY0")
	.dwattr $C$DW$45, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$45, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$46	.dwtag  DW_TAG_member
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$46, DW_AT_name("KEY1")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_KEY1")
	.dwattr $C$DW$46, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$46, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$47	.dwtag  DW_TAG_member
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$47, DW_AT_name("KEY2")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_KEY2")
	.dwattr $C$DW$47, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$47, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$48	.dwtag  DW_TAG_member
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$48, DW_AT_name("KEY3")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_KEY3")
	.dwattr $C$DW$48, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$48, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$49	.dwtag  DW_TAG_member
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$49, DW_AT_name("KEY4")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_KEY4")
	.dwattr $C$DW$49, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$49, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$50	.dwtag  DW_TAG_member
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$50, DW_AT_name("KEY5")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_KEY5")
	.dwattr $C$DW$50, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$50, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$51	.dwtag  DW_TAG_member
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$51, DW_AT_name("KEY6")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_KEY6")
	.dwattr $C$DW$51, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$51, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$52, DW_AT_name("KEY7")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_KEY7")
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$53	.dwtag  DW_TAG_member
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$53, DW_AT_name("rsvd1")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$53, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$53, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$54	.dwtag  DW_TAG_member
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$54, DW_AT_name("rsvd2")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$54, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$54, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$55	.dwtag  DW_TAG_member
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$55, DW_AT_name("rsvd3")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$55, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$55, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$56	.dwtag  DW_TAG_member
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$56, DW_AT_name("rsvd4")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$56, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$56, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$57	.dwtag  DW_TAG_member
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$57, DW_AT_name("rsvd5")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_rsvd5")
	.dwattr $C$DW$57, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$57, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$58	.dwtag  DW_TAG_member
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$58, DW_AT_name("rsvd6")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_rsvd6")
	.dwattr $C$DW$58, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$58, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$59	.dwtag  DW_TAG_member
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$59, DW_AT_name("rsvd7")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_rsvd7")
	.dwattr $C$DW$59, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$59, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$60, DW_AT_name("CSMSCR")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_CSMSCR")
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$61	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$23)

$C$DW$T$78	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$61)


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("FACTIVEWAIT_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$62, DW_AT_name("ACTIVEWAIT")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_ACTIVEWAIT")
	.dwattr $C$DW$62, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$62, DW_AT_bit_size(0x09)
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$63	.dwtag  DW_TAG_member
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$63, DW_AT_name("rsvd")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$63, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$63, DW_AT_bit_size(0x07)
	.dwattr $C$DW$63, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$63, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("FACTIVEWAIT_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$64	.dwtag  DW_TAG_member
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_name("all")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$64, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$64, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$65	.dwtag  DW_TAG_member
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$65, DW_AT_name("bit")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$65, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$65, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("FBANKWAIT_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$66	.dwtag  DW_TAG_member
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$66, DW_AT_name("RANDWAIT")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_RANDWAIT")
	.dwattr $C$DW$66, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$66, DW_AT_bit_size(0x04)
	.dwattr $C$DW$66, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$66, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$67	.dwtag  DW_TAG_member
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$67, DW_AT_name("rsvd1")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$67, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$67, DW_AT_bit_size(0x04)
	.dwattr $C$DW$67, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$67, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$68	.dwtag  DW_TAG_member
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$68, DW_AT_name("PAGEWAIT")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_PAGEWAIT")
	.dwattr $C$DW$68, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$68, DW_AT_bit_size(0x04)
	.dwattr $C$DW$68, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$68, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$69	.dwtag  DW_TAG_member
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$69, DW_AT_name("rsvd2")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$69, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$69, DW_AT_bit_size(0x04)
	.dwattr $C$DW$69, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$69, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("FBANKWAIT_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$70	.dwtag  DW_TAG_member
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$70, DW_AT_name("all")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$70, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$70, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$71	.dwtag  DW_TAG_member
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$71, DW_AT_name("bit")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$71, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$71, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("FLASH_REGS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x08)
$C$DW$72	.dwtag  DW_TAG_member
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$72, DW_AT_name("FOPT")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_FOPT")
	.dwattr $C$DW$72, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$72, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$73	.dwtag  DW_TAG_member
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$73, DW_AT_name("rsvd1")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$73, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$73, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$74	.dwtag  DW_TAG_member
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$74, DW_AT_name("FPWR")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_FPWR")
	.dwattr $C$DW$74, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$74, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$75	.dwtag  DW_TAG_member
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$75, DW_AT_name("FSTATUS")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_FSTATUS")
	.dwattr $C$DW$75, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$75, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$76	.dwtag  DW_TAG_member
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$76, DW_AT_name("FSTDBYWAIT")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_FSTDBYWAIT")
	.dwattr $C$DW$76, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$76, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$77	.dwtag  DW_TAG_member
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$77, DW_AT_name("FACTIVEWAIT")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_FACTIVEWAIT")
	.dwattr $C$DW$77, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$77, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$78	.dwtag  DW_TAG_member
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$78, DW_AT_name("FBANKWAIT")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_FBANKWAIT")
	.dwattr $C$DW$78, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$78, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$79	.dwtag  DW_TAG_member
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$79, DW_AT_name("FOTPWAIT")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_FOTPWAIT")
	.dwattr $C$DW$79, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$79, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$80	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$28)

$C$DW$T$83	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$83, DW_AT_type(*$C$DW$80)


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("FOPT_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$81	.dwtag  DW_TAG_member
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$81, DW_AT_name("ENPIPE")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_ENPIPE")
	.dwattr $C$DW$81, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$81, DW_AT_bit_size(0x01)
	.dwattr $C$DW$81, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$81, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$82	.dwtag  DW_TAG_member
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$82, DW_AT_name("rsvd")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$82, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$82, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$82, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$82, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("FOPT_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$83	.dwtag  DW_TAG_member
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$83, DW_AT_name("all")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$83, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$83, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$84	.dwtag  DW_TAG_member
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$84, DW_AT_name("bit")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$84, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$84, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("FOTPWAIT_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_name("OTPWAIT")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_OTPWAIT")
	.dwattr $C$DW$85, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$85, DW_AT_bit_size(0x05)
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$86, DW_AT_name("rsvd")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$86, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$86, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("FOTPWAIT_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$87	.dwtag  DW_TAG_member
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$87, DW_AT_name("all")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$87, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$87, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$88	.dwtag  DW_TAG_member
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$88, DW_AT_name("bit")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$88, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$88, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("FPWR_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$89, DW_AT_name("PWR")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_PWR")
	.dwattr $C$DW$89, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$89, DW_AT_bit_size(0x02)
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$90, DW_AT_name("rsvd")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$90, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$90, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("FPWR_REG")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$91, DW_AT_name("all")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$92, DW_AT_name("bit")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("FSTATUS_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$93, DW_AT_name("PWRS")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_PWRS")
	.dwattr $C$DW$93, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$93, DW_AT_bit_size(0x02)
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$94, DW_AT_name("STDBYWAITS")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_STDBYWAITS")
	.dwattr $C$DW$94, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$94, DW_AT_bit_size(0x01)
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$95, DW_AT_name("ACTIVEWAITS")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_ACTIVEWAITS")
	.dwattr $C$DW$95, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$95, DW_AT_bit_size(0x01)
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$96, DW_AT_name("rsvd1")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$96, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$96, DW_AT_bit_size(0x04)
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$97, DW_AT_name("V3STAT")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_V3STAT")
	.dwattr $C$DW$97, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$97, DW_AT_bit_size(0x01)
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$98, DW_AT_name("rsvd2")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$98, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$98, DW_AT_bit_size(0x07)
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("FSTATUS_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$99, DW_AT_name("all")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$100, DW_AT_name("bit")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("FSTDBYWAIT_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$101, DW_AT_name("STDBYWAIT")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_STDBYWAIT")
	.dwattr $C$DW$101, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$101, DW_AT_bit_size(0x09)
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$102, DW_AT_name("rsvd")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$102, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$102, DW_AT_bit_size(0x07)
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("FSTDBYWAIT_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$103, DW_AT_name("all")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$104, DW_AT_name("bit")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("HISPCP_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$105, DW_AT_name("HSPCLK")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_HSPCLK")
	.dwattr $C$DW$105, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$105, DW_AT_bit_size(0x03)
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$106, DW_AT_name("rsvd1")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$106, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$106, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("HISPCP_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$107, DW_AT_name("all")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$108, DW_AT_name("bit")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("LOSPCP_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$109, DW_AT_name("LSPCLK")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_LSPCLK")
	.dwattr $C$DW$109, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$109, DW_AT_bit_size(0x03)
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$110, DW_AT_name("rsvd1")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$110, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$110, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("LOSPCP_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$111, DW_AT_name("all")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$112, DW_AT_name("bit")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("LPMCR0_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$113, DW_AT_name("LPM")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_LPM")
	.dwattr $C$DW$113, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$113, DW_AT_bit_size(0x02)
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$114, DW_AT_name("QUALSTDBY")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_QUALSTDBY")
	.dwattr $C$DW$114, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$114, DW_AT_bit_size(0x06)
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$115, DW_AT_name("rsvd1")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$115, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$115, DW_AT_bit_size(0x07)
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$116, DW_AT_name("WDINTE")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_WDINTE")
	.dwattr $C$DW$116, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$116, DW_AT_bit_size(0x01)
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("LPMCR0_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$117, DW_AT_name("all")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$118, DW_AT_name("bit")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("MAPCNF_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x01)
$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$119, DW_AT_name("MAPEPWM")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_MAPEPWM")
	.dwattr $C$DW$119, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$119, DW_AT_bit_size(0x01)
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$120, DW_AT_name("rsvd1")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$120, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$120, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("MAPCNF_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x01)
$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$121, DW_AT_name("all")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$122, DW_AT_name("bit")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("PCLKCR0_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x01)
$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$123, DW_AT_name("rsvd1")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$123, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$123, DW_AT_bit_size(0x02)
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$124, DW_AT_name("TBCLKSYNC")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_TBCLKSYNC")
	.dwattr $C$DW$124, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$124, DW_AT_bit_size(0x01)
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$125, DW_AT_name("ADCENCLK")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_ADCENCLK")
	.dwattr $C$DW$125, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$125, DW_AT_bit_size(0x01)
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$126, DW_AT_name("I2CAENCLK")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_I2CAENCLK")
	.dwattr $C$DW$126, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$126, DW_AT_bit_size(0x01)
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$127, DW_AT_name("SCICENCLK")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_SCICENCLK")
	.dwattr $C$DW$127, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$127, DW_AT_bit_size(0x01)
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$128, DW_AT_name("rsvd2")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$128, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$128, DW_AT_bit_size(0x02)
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$129, DW_AT_name("SPIAENCLK")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_SPIAENCLK")
	.dwattr $C$DW$129, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$129, DW_AT_bit_size(0x01)
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$130, DW_AT_name("rsvd3")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$130, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$130, DW_AT_bit_size(0x01)
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$131, DW_AT_name("SCIAENCLK")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_SCIAENCLK")
	.dwattr $C$DW$131, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$131, DW_AT_bit_size(0x01)
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$132, DW_AT_name("SCIBENCLK")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_SCIBENCLK")
	.dwattr $C$DW$132, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$132, DW_AT_bit_size(0x01)
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$133, DW_AT_name("MCBSPAENCLK")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_MCBSPAENCLK")
	.dwattr $C$DW$133, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$133, DW_AT_bit_size(0x01)
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$134, DW_AT_name("MCBSPBENCLK")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_MCBSPBENCLK")
	.dwattr $C$DW$134, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$134, DW_AT_bit_size(0x01)
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$135, DW_AT_name("ECANAENCLK")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_ECANAENCLK")
	.dwattr $C$DW$135, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$135, DW_AT_bit_size(0x01)
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$136, DW_AT_name("ECANBENCLK")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_ECANBENCLK")
	.dwattr $C$DW$136, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$136, DW_AT_bit_size(0x01)
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("PCLKCR0_REG")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$137, DW_AT_name("all")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$138, DW_AT_name("bit")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("PCLKCR1_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x01)
$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$139, DW_AT_name("EPWM1ENCLK")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_EPWM1ENCLK")
	.dwattr $C$DW$139, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$139, DW_AT_bit_size(0x01)
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$140, DW_AT_name("EPWM2ENCLK")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_EPWM2ENCLK")
	.dwattr $C$DW$140, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$140, DW_AT_bit_size(0x01)
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$141, DW_AT_name("EPWM3ENCLK")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_EPWM3ENCLK")
	.dwattr $C$DW$141, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$141, DW_AT_bit_size(0x01)
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$142, DW_AT_name("EPWM4ENCLK")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_EPWM4ENCLK")
	.dwattr $C$DW$142, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$142, DW_AT_bit_size(0x01)
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$143, DW_AT_name("EPWM5ENCLK")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_EPWM5ENCLK")
	.dwattr $C$DW$143, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$143, DW_AT_bit_size(0x01)
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$144, DW_AT_name("EPWM6ENCLK")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_EPWM6ENCLK")
	.dwattr $C$DW$144, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$144, DW_AT_bit_size(0x01)
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$145, DW_AT_name("rsvd1")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$145, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$145, DW_AT_bit_size(0x02)
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$146, DW_AT_name("ECAP1ENCLK")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_ECAP1ENCLK")
	.dwattr $C$DW$146, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$146, DW_AT_bit_size(0x01)
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$147, DW_AT_name("ECAP2ENCLK")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_ECAP2ENCLK")
	.dwattr $C$DW$147, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$147, DW_AT_bit_size(0x01)
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$148, DW_AT_name("ECAP3ENCLK")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_ECAP3ENCLK")
	.dwattr $C$DW$148, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$148, DW_AT_bit_size(0x01)
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$149, DW_AT_name("ECAP4ENCLK")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_ECAP4ENCLK")
	.dwattr $C$DW$149, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$149, DW_AT_bit_size(0x01)
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$150, DW_AT_name("ECAP5ENCLK")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_ECAP5ENCLK")
	.dwattr $C$DW$150, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$150, DW_AT_bit_size(0x01)
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$151, DW_AT_name("ECAP6ENCLK")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_ECAP6ENCLK")
	.dwattr $C$DW$151, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$151, DW_AT_bit_size(0x01)
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$152, DW_AT_name("EQEP1ENCLK")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_EQEP1ENCLK")
	.dwattr $C$DW$152, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$152, DW_AT_bit_size(0x01)
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$153, DW_AT_name("EQEP2ENCLK")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_EQEP2ENCLK")
	.dwattr $C$DW$153, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$153, DW_AT_bit_size(0x01)
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("PCLKCR1_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x01)
$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$154, DW_AT_name("all")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$155, DW_AT_name("bit")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("PCLKCR3_BITS")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x01)
$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$156, DW_AT_name("rsvd1")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$156, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$156, DW_AT_bit_size(0x08)
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$157, DW_AT_name("CPUTIMER0ENCLK")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_CPUTIMER0ENCLK")
	.dwattr $C$DW$157, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$157, DW_AT_bit_size(0x01)
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$158, DW_AT_name("CPUTIMER1ENCLK")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_CPUTIMER1ENCLK")
	.dwattr $C$DW$158, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$158, DW_AT_bit_size(0x01)
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$159, DW_AT_name("CPUTIMER2ENCLK")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_CPUTIMER2ENCLK")
	.dwattr $C$DW$159, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$159, DW_AT_bit_size(0x01)
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$160, DW_AT_name("DMAENCLK")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_DMAENCLK")
	.dwattr $C$DW$160, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$160, DW_AT_bit_size(0x01)
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$161, DW_AT_name("XINTFENCLK")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_XINTFENCLK")
	.dwattr $C$DW$161, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$161, DW_AT_bit_size(0x01)
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$162, DW_AT_name("GPIOINENCLK")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_GPIOINENCLK")
	.dwattr $C$DW$162, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$162, DW_AT_bit_size(0x01)
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$163, DW_AT_name("rsvd2")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$163, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$163, DW_AT_bit_size(0x02)
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$52, DW_AT_name("PCLKCR3_REG")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x01)
$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$164, DW_AT_name("all")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$165, DW_AT_name("bit")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$53, DW_AT_name("PLLCR_BITS")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x01)
$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$166, DW_AT_name("DIV")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_DIV")
	.dwattr $C$DW$166, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$166, DW_AT_bit_size(0x04)
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$167, DW_AT_name("rsvd1")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$167, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$167, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$54, DW_AT_name("PLLCR_REG")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x01)
$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$168, DW_AT_name("all")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$169, DW_AT_name("bit")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$55	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$55, DW_AT_name("PLLSTS_BITS")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x01)
$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$170, DW_AT_name("PLLLOCKS")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_PLLLOCKS")
	.dwattr $C$DW$170, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$170, DW_AT_bit_size(0x01)
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$171, DW_AT_name("rsvd1")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$171, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$171, DW_AT_bit_size(0x01)
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$172, DW_AT_name("PLLOFF")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_PLLOFF")
	.dwattr $C$DW$172, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$172, DW_AT_bit_size(0x01)
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$173, DW_AT_name("MCLKSTS")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_MCLKSTS")
	.dwattr $C$DW$173, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$173, DW_AT_bit_size(0x01)
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$174, DW_AT_name("MCLKCLR")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_MCLKCLR")
	.dwattr $C$DW$174, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$174, DW_AT_bit_size(0x01)
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$175, DW_AT_name("OSCOFF")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_OSCOFF")
	.dwattr $C$DW$175, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$175, DW_AT_bit_size(0x01)
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$176, DW_AT_name("MCLKOFF")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_MCLKOFF")
	.dwattr $C$DW$176, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$176, DW_AT_bit_size(0x01)
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$177, DW_AT_name("DIVSEL")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_DIVSEL")
	.dwattr $C$DW$177, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$177, DW_AT_bit_size(0x02)
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$178, DW_AT_name("rsvd2")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$178, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$178, DW_AT_bit_size(0x07)
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55


$C$DW$T$56	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$56, DW_AT_name("PLLSTS_REG")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x01)
$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$179, DW_AT_name("all")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$180, DW_AT_name("bit")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$61	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$61, DW_AT_name("SYS_CTRL_REGS")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x20)
$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$181, DW_AT_name("rsvd1")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$182, DW_AT_name("PLLSTS")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_PLLSTS")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$183, DW_AT_name("rsvd2")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$184, DW_AT_name("HISPCP")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_HISPCP")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$185, DW_AT_name("LOSPCP")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_LOSPCP")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$186, DW_AT_name("PCLKCR0")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_PCLKCR0")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$187, DW_AT_name("PCLKCR1")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_PCLKCR1")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$188, DW_AT_name("LPMCR0")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_LPMCR0")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$189, DW_AT_name("rsvd3")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$190, DW_AT_name("PCLKCR3")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_PCLKCR3")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$191, DW_AT_name("PLLCR")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_PLLCR")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$192, DW_AT_name("SCSR")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_SCSR")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$193, DW_AT_name("WDCNTR")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_WDCNTR")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$194, DW_AT_name("rsvd4")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$195, DW_AT_name("WDKEY")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_WDKEY")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$196, DW_AT_name("rsvd5")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_rsvd5")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$197, DW_AT_name("WDCR")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_WDCR")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$198, DW_AT_name("rsvd6")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_rsvd6")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$199, DW_AT_name("MAPCNF")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_MAPCNF")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$200, DW_AT_name("rsvd7")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_rsvd7")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61

$C$DW$201	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$61)

$C$DW$T$102	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$201)


$C$DW$T$62	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$62, DW_AT_name("XBANK_BITS")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x01)
$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$202, DW_AT_name("BANK")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_BANK")
	.dwattr $C$DW$202, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$202, DW_AT_bit_size(0x03)
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$203, DW_AT_name("BCYC")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_BCYC")
	.dwattr $C$DW$203, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$203, DW_AT_bit_size(0x03)
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$204, DW_AT_name("rsvd")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$204, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$204, DW_AT_bit_size(0x0a)
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62


$C$DW$T$63	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$63, DW_AT_name("XBANK_REG")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x01)
$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$205, DW_AT_name("all")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$206, DW_AT_name("bit")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$64, DW_AT_name("XINTCNF2_BITS")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x02)
$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$207, DW_AT_name("WRBUFF")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_WRBUFF")
	.dwattr $C$DW$207, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$207, DW_AT_bit_size(0x02)
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$208, DW_AT_name("CLKMODE")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_CLKMODE")
	.dwattr $C$DW$208, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$208, DW_AT_bit_size(0x01)
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$209, DW_AT_name("CLKOFF")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_CLKOFF")
	.dwattr $C$DW$209, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$209, DW_AT_bit_size(0x01)
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$210, DW_AT_name("rsvd1")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$210, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$210, DW_AT_bit_size(0x02)
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$211, DW_AT_name("WLEVEL")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_WLEVEL")
	.dwattr $C$DW$211, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$211, DW_AT_bit_size(0x02)
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$212, DW_AT_name("rsvd2")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$212, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$212, DW_AT_bit_size(0x01)
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$213, DW_AT_name("HOLD")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_HOLD")
	.dwattr $C$DW$213, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$213, DW_AT_bit_size(0x01)
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$214, DW_AT_name("HOLDS")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_HOLDS")
	.dwattr $C$DW$214, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$214, DW_AT_bit_size(0x01)
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_name("HOLDAS")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_HOLDAS")
	.dwattr $C$DW$215, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$215, DW_AT_bit_size(0x01)
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_name("rsvd3")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$216, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$216, DW_AT_bit_size(0x04)
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$217, DW_AT_name("XTIMCLK")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_XTIMCLK")
	.dwattr $C$DW$217, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$217, DW_AT_bit_size(0x03)
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$218, DW_AT_name("rsvd4")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$218, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$218, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$66	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$66, DW_AT_name("XINTCNF2_REG")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x02)
$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$219, DW_AT_name("all")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$220, DW_AT_name("bit")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$70	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$70, DW_AT_name("XINTF_REGS")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x1e)
$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$221, DW_AT_name("XTIMING0")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_XTIMING0")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$222, DW_AT_name("rsvd1")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$223, DW_AT_name("XTIMING6")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_XTIMING6")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$224, DW_AT_name("XTIMING7")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_XTIMING7")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$225, DW_AT_name("rsvd2")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$226, DW_AT_name("XINTCNF2")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_XINTCNF2")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$227, DW_AT_name("rsvd3")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$228, DW_AT_name("XBANK")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_XBANK")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$229, DW_AT_name("rsvd4")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$230, DW_AT_name("XREVISION")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_XREVISION")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$231, DW_AT_name("rsvd5")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_rsvd5")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$232, DW_AT_name("XRESET")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_XRESET")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70

$C$DW$233	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$70)

$C$DW$T$105	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$233)


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("XRESET_BITS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x01)
$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_name("XHARDRESET")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_XHARDRESET")
	.dwattr $C$DW$234, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$234, DW_AT_bit_size(0x01)
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$235, DW_AT_name("rsvd1")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$235, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$235, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$72, DW_AT_name("XRESET_REG")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x01)
$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$236, DW_AT_name("all")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$237, DW_AT_name("bit")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$73, DW_AT_name("XTIMING_BITS")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x02)
$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$238, DW_AT_name("XWRTRAIL")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_XWRTRAIL")
	.dwattr $C$DW$238, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$238, DW_AT_bit_size(0x02)
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$239, DW_AT_name("XWRACTIVE")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_XWRACTIVE")
	.dwattr $C$DW$239, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$239, DW_AT_bit_size(0x03)
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$240, DW_AT_name("XWRLEAD")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_XWRLEAD")
	.dwattr $C$DW$240, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$240, DW_AT_bit_size(0x02)
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$241, DW_AT_name("XRDTRAIL")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_XRDTRAIL")
	.dwattr $C$DW$241, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$241, DW_AT_bit_size(0x02)
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$242, DW_AT_name("XRDACTIVE")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_XRDACTIVE")
	.dwattr $C$DW$242, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$242, DW_AT_bit_size(0x03)
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$243, DW_AT_name("XRDLEAD")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_XRDLEAD")
	.dwattr $C$DW$243, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$243, DW_AT_bit_size(0x02)
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$244, DW_AT_name("USEREADY")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_USEREADY")
	.dwattr $C$DW$244, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$244, DW_AT_bit_size(0x01)
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$245, DW_AT_name("READYMODE")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_READYMODE")
	.dwattr $C$DW$245, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$245, DW_AT_bit_size(0x01)
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$246, DW_AT_name("XSIZE")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_XSIZE")
	.dwattr $C$DW$246, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$246, DW_AT_bit_size(0x02)
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$247, DW_AT_name("rsvd1")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$247, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$247, DW_AT_bit_size(0x04)
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$248, DW_AT_name("X2TIMING")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_X2TIMING")
	.dwattr $C$DW$248, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$248, DW_AT_bit_size(0x01)
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$249, DW_AT_name("rsvd3")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$249, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$249, DW_AT_bit_size(0x09)
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$74, DW_AT_name("XTIMING_REG")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x02)
$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$250, DW_AT_name("all")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$251, DW_AT_name("bit")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74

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

$C$DW$252	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$19)

$C$DW$T$111	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$252)


$C$DW$T$57	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$57, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x08)
$C$DW$253	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$253, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x03)
$C$DW$254	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$254, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x04)
$C$DW$255	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$255, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x01)
$C$DW$256	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$256, DW_AT_upper_bound(0x00)

	.dwendtag $C$DW$T$60


$C$DW$T$69	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$69, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x02)
$C$DW$257	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$257, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$69

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$65	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$65, DW_AT_name("Uint32")
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$65, DW_AT_language(DW_LANG_C)


$C$DW$T$67	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x0a)
$C$DW$258	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$258, DW_AT_upper_bound(0x04)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x04)
$C$DW$259	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$259, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$68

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

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("AL")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_reg0]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("AH")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg1]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("PL")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_reg2]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("PH")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_reg3]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("SP")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_reg20]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("XT")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_reg21]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("T")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_reg22]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("ST0")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_reg23]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("ST1")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_reg24]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("PC")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_reg25]

$C$DW$270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$270, DW_AT_name("RPC")
	.dwattr $C$DW$270, DW_AT_location[DW_OP_reg26]

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("FP")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_reg28]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("DP")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_reg29]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("SXM")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_reg30]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("PM")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_reg31]

$C$DW$275	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$275, DW_AT_name("OVM")
	.dwattr $C$DW$275, DW_AT_location[DW_OP_regx 0x20]

$C$DW$276	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$276, DW_AT_name("PAGE0")
	.dwattr $C$DW$276, DW_AT_location[DW_OP_regx 0x21]

$C$DW$277	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$277, DW_AT_name("AMODE")
	.dwattr $C$DW$277, DW_AT_location[DW_OP_regx 0x22]

$C$DW$278	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$278, DW_AT_name("INTM")
	.dwattr $C$DW$278, DW_AT_location[DW_OP_regx 0x23]

$C$DW$279	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$279, DW_AT_name("IFR")
	.dwattr $C$DW$279, DW_AT_location[DW_OP_regx 0x24]

$C$DW$280	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$280, DW_AT_name("IER")
	.dwattr $C$DW$280, DW_AT_location[DW_OP_regx 0x25]

$C$DW$281	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$281, DW_AT_name("V")
	.dwattr $C$DW$281, DW_AT_location[DW_OP_regx 0x26]

$C$DW$282	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$282, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$282, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$283	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$283, DW_AT_name("VOL")
	.dwattr $C$DW$283, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$284	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$284, DW_AT_name("AR0")
	.dwattr $C$DW$284, DW_AT_location[DW_OP_reg4]

$C$DW$285	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$285, DW_AT_name("XAR0")
	.dwattr $C$DW$285, DW_AT_location[DW_OP_reg5]

$C$DW$286	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$286, DW_AT_name("AR1")
	.dwattr $C$DW$286, DW_AT_location[DW_OP_reg6]

$C$DW$287	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$287, DW_AT_name("XAR1")
	.dwattr $C$DW$287, DW_AT_location[DW_OP_reg7]

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("AR2")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_reg8]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("XAR2")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_reg9]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("AR3")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_reg10]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("XAR3")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_reg11]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("AR4")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_reg12]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("XAR4")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_reg13]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("AR5")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_reg14]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("XAR5")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_reg15]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("AR6")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_reg16]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("XAR6")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_reg17]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("AR7")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_reg18]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("XAR7")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg19]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("R0HL")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("R0H")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$302	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$302, DW_AT_name("R1HL")
	.dwattr $C$DW$302, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$303	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$303, DW_AT_name("R1H")
	.dwattr $C$DW$303, DW_AT_location[DW_OP_regx 0x30]

$C$DW$304	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$304, DW_AT_name("R2HL")
	.dwattr $C$DW$304, DW_AT_location[DW_OP_regx 0x33]

$C$DW$305	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$305, DW_AT_name("R2H")
	.dwattr $C$DW$305, DW_AT_location[DW_OP_regx 0x34]

$C$DW$306	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$306, DW_AT_name("R3HL")
	.dwattr $C$DW$306, DW_AT_location[DW_OP_regx 0x37]

$C$DW$307	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$307, DW_AT_name("R3H")
	.dwattr $C$DW$307, DW_AT_location[DW_OP_regx 0x38]

$C$DW$308	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$308, DW_AT_name("R4HL")
	.dwattr $C$DW$308, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$309	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$309, DW_AT_name("R4H")
	.dwattr $C$DW$309, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$310	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$310, DW_AT_name("R5HL")
	.dwattr $C$DW$310, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$311	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$311, DW_AT_name("R5H")
	.dwattr $C$DW$311, DW_AT_location[DW_OP_regx 0x40]

$C$DW$312	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$312, DW_AT_name("R6HL")
	.dwattr $C$DW$312, DW_AT_location[DW_OP_regx 0x43]

$C$DW$313	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$313, DW_AT_name("R6H")
	.dwattr $C$DW$313, DW_AT_location[DW_OP_regx 0x44]

$C$DW$314	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$314, DW_AT_name("R7HL")
	.dwattr $C$DW$314, DW_AT_location[DW_OP_regx 0x47]

$C$DW$315	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$315, DW_AT_name("R7H")
	.dwattr $C$DW$315, DW_AT_location[DW_OP_regx 0x48]

$C$DW$316	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$316, DW_AT_name("RBL")
	.dwattr $C$DW$316, DW_AT_location[DW_OP_regx 0x49]

$C$DW$317	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$317, DW_AT_name("RB")
	.dwattr $C$DW$317, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$318	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$318, DW_AT_name("STFL")
	.dwattr $C$DW$318, DW_AT_location[DW_OP_regx 0x27]

$C$DW$319	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$319, DW_AT_name("STF")
	.dwattr $C$DW$319, DW_AT_location[DW_OP_regx 0x28]

$C$DW$320	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$320, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$320, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

