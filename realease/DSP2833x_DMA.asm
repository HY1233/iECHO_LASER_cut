;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:45 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_DMA3Finish+0,32
	.bits	0,16			; _DMA3Finish @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_DMA2Finish+0,32
	.bits	0,16			; _DMA2Finish @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$72)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$69)

	.dwendtag $C$DW$3

	.global	_DMA3Finish
_DMA3Finish:	.usect	".ebss",1,1,0
$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("DMA3Finish")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_DMA3Finish")
	.dwattr $C$DW$5, DW_AT_location[DW_OP_addr _DMA3Finish]
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$5, DW_AT_external

	.global	_DMA2Finish
_DMA2Finish:	.usect	".ebss",1,1,0
$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("DMA2Finish")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_DMA2Finish")
	.dwattr $C$DW$6, DW_AT_location[DW_OP_addr _DMA2Finish]
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$6, DW_AT_external


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
	.dwendtag $C$DW$7

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("SciaRx_main")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_SciaRx_main")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external

$C$DW$9	.dwtag  DW_TAG_variable
	.dwattr $C$DW$9, DW_AT_name("SciaRx_interrupt")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_SciaRx_interrupt")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external

$C$DW$10	.dwtag  DW_TAG_variable
	.dwattr $C$DW$10, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external

$C$DW$11	.dwtag  DW_TAG_variable
	.dwattr $C$DW$11, DW_AT_name("DmaRegs")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_DmaRegs")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external

$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("PlotFileBuf")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_PlotFileBuf")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/DSP2833x_DMA.if F:/iECHO_LASER_cut/realease/DSP2833x_DMA.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\285802 
	.sect	".text"
	.clink
	.global	_DMAInitialize

$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("DMAInitialize")
	.dwattr $C$DW$13, DW_AT_low_pc(_DMAInitialize)
	.dwattr $C$DW$13, DW_AT_high_pc(0x00)
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_DMAInitialize")
	.dwattr $C$DW$13, DW_AT_external
	.dwattr $C$DW$13, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$13, DW_AT_TI_begin_line(0x17)
	.dwattr $C$DW$13, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$13, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 24,column 1,is_stmt,address _DMAInitialize,isa 0

	.dwfde $C$DW$CIE, _DMAInitialize
;----------------------------------------------------------------------
;  23 | void DMAInitialize(void)                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMAInitialize                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMAInitialize:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 25,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  25 | EALLOW;                                                                
;  27 | // Perform a hard reset on DMA                                         
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 28,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  28 | DmaRegs.DMACTRL.bit.HARDRESET = 1;                                     
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs          ; [CPU_U] 
        OR        @_DmaRegs,#0x0001     ; [CPU_] |28| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 29,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  29 | asm (" nop"); // one NOP required after HARDRESET                      
;  31 |     // Allow DMA to run free on emulation suspend                      
;----------------------------------------------------------------------
 nop
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 32,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  32 | DmaRegs.DEBUGCTRL.bit.FREE = 1;                                        
;----------------------------------------------------------------------
        OR        @_DmaRegs+1,#0x8000   ; [CPU_] |32| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 34,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  34 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 35,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$14	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$14, DW_AT_low_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$13, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$13, DW_AT_TI_end_line(0x23)
	.dwattr $C$DW$13, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$13

	.sect	".text"
	.clink
	.global	_DMACH1AddrConfig

$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("DMACH1AddrConfig")
	.dwattr $C$DW$15, DW_AT_low_pc(_DMACH1AddrConfig)
	.dwattr $C$DW$15, DW_AT_high_pc(0x00)
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_DMACH1AddrConfig")
	.dwattr $C$DW$15, DW_AT_external
	.dwattr $C$DW$15, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$15, DW_AT_TI_begin_line(0x26)
	.dwattr $C$DW$15, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$15, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 39,column 1,is_stmt,address _DMACH1AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH1AddrConfig
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg12]

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_name("DMA_Source")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$17, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
;  38 | void DMACH1AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce)                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH1AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("DMA_Source")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 40,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  40 | EALLOW;                                                                
;  41 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 42,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  42 | DmaRegs.CH1.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+48       ; [CPU_U] 
        MOVL      @_DmaRegs+48,XAR5     ; [CPU_] |42| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 43,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  43 | DmaRegs.CH1.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
;  45 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+50,XAR5     ; [CPU_] |43| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 46,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  46 | DmaRegs.CH1.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+56,XAR4     ; [CPU_] |46| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 47,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  47 | DmaRegs.CH1.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+58,XAR4     ; [CPU_] |47| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 50,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  50 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 51,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$20	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$20, DW_AT_low_pc(0x00)
	.dwattr $C$DW$20, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$15, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$15, DW_AT_TI_end_line(0x33)
	.dwattr $C$DW$15, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$15

	.sect	".text"
	.clink
	.global	_DMACH1BurstConfig

$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("DMACH1BurstConfig")
	.dwattr $C$DW$21, DW_AT_low_pc(_DMACH1BurstConfig)
	.dwattr $C$DW$21, DW_AT_high_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_DMACH1BurstConfig")
	.dwattr $C$DW$21, DW_AT_external
	.dwattr $C$DW$21, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$21, DW_AT_TI_begin_line(0x35)
	.dwattr $C$DW$21, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$21, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 54,column 1,is_stmt,address _DMACH1BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH1BurstConfig
$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_name("bsize")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg0]

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_name("srcbstep")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg1]

$C$DW$24	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$24, DW_AT_name("desbstep")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$24, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  53 | void DMACH1BurstConfig(Uint16 bsize, int16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH1BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("bsize")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("srcbstep")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("desbstep")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$27, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 55,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  55 | EALLOW;                                                                
;  57 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 58,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  58 | DmaRegs.CH1.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+34       ; [CPU_U] 
        MOV       @_DmaRegs+34,AL       ; [CPU_] |58| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 59,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | DmaRegs.CH1.SRC_BURST_STEP = srcbstep;                      // Incremen
;     | t source addr between each word x-ferred                               
;----------------------------------------------------------------------
        MOV       @_DmaRegs+36,AH       ; [CPU_] |59| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 60,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | DmaRegs.CH1.DST_BURST_STEP = desbstep;              // Increment dest a
;     | ddr between each word x-ferred                                         
;----------------------------------------------------------------------
        MOV       @_DmaRegs+37,AR4      ; [CPU_] |60| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 63,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 64,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$21, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$21, DW_AT_TI_end_line(0x40)
	.dwattr $C$DW$21, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$21

	.sect	".text"
	.clink
	.global	_DMACH1TransferConfig

$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("DMACH1TransferConfig")
	.dwattr $C$DW$29, DW_AT_low_pc(_DMACH1TransferConfig)
	.dwattr $C$DW$29, DW_AT_high_pc(0x00)
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_DMACH1TransferConfig")
	.dwattr $C$DW$29, DW_AT_external
	.dwattr $C$DW$29, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$29, DW_AT_TI_begin_line(0x42)
	.dwattr $C$DW$29, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$29, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 67,column 1,is_stmt,address _DMACH1TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH1TransferConfig
$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_name("tsize")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg0]

$C$DW$31	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$31, DW_AT_name("srctstep")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg1]

$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_name("deststep")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  66 | void DMACH1TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH1TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("tsize")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$33, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("srctstep")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$34, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("deststep")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 68,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  68 | EALLOW;                                                                
;  70 | // Set up TRANSFER registers:                                          
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 71,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  71 | DmaRegs.CH1.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+38       ; [CPU_U] 
        MOV       @_DmaRegs+38,AL       ; [CPU_] |71| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 72,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  72 | DmaRegs.CH1.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+40,AH       ; [CPU_] |72| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 73,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  73 | DmaRegs.CH1.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+41,AR4      ; [CPU_] |73| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 75,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  75 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 76,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$36	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$36, DW_AT_low_pc(0x00)
	.dwattr $C$DW$36, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$29, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$29, DW_AT_TI_end_line(0x4c)
	.dwattr $C$DW$29, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$29

	.sect	".text"
	.clink
	.global	_DMACH1WrapConfig

$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("DMACH1WrapConfig")
	.dwattr $C$DW$37, DW_AT_low_pc(_DMACH1WrapConfig)
	.dwattr $C$DW$37, DW_AT_high_pc(0x00)
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_DMACH1WrapConfig")
	.dwattr $C$DW$37, DW_AT_external
	.dwattr $C$DW$37, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$37, DW_AT_TI_begin_line(0x4e)
	.dwattr $C$DW$37, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$37, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 79,column 1,is_stmt,address _DMACH1WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH1WrapConfig
$C$DW$38	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$38, DW_AT_name("srcwsize")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg0]

$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_name("srcwstep")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg1]

$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_name("deswsize")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg12]

$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_name("deswstep")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
;  78 | void DMACH1WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH1WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("srcwsize")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("srcwstep")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("deswsize")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("deswstep")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 80,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  80 | EALLOW;                                                                
;  82 |         // Set up WRAP registers:                                      
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 83,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  83 | DmaRegs.CH1.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+42       ; [CPU_U] 
        MOV       @_DmaRegs+42,AL       ; [CPU_] |83| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 84,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  84 | DmaRegs.CH1.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+44,AH       ; [CPU_] |84| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 86,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  86 | DmaRegs.CH1.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+45,AR4      ; [CPU_] |86| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 87,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  87 | DmaRegs.CH1.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+47,AR5      ; [CPU_] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 89,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 90,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$37, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$37, DW_AT_TI_end_line(0x5a)
	.dwattr $C$DW$37, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$37

	.sect	".text"
	.clink
	.global	_DMACH1ModeConfig

$C$DW$47	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$47, DW_AT_name("DMACH1ModeConfig")
	.dwattr $C$DW$47, DW_AT_low_pc(_DMACH1ModeConfig)
	.dwattr $C$DW$47, DW_AT_high_pc(0x00)
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_DMACH1ModeConfig")
	.dwattr $C$DW$47, DW_AT_external
	.dwattr $C$DW$47, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$47, DW_AT_TI_begin_line(0x5d)
	.dwattr $C$DW$47, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$47, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 94,column 1,is_stmt,address _DMACH1ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH1ModeConfig
$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_name("persel")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg0]

$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_name("perinte")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg1]

$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_name("oneshot")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg12]

$C$DW$51	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$51, DW_AT_name("cont")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg14]

$C$DW$52	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$52, DW_AT_name("synce")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_breg20 -7]

$C$DW$53	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$53, DW_AT_name("syncsel")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_breg20 -8]

$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_name("ovrinte")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_breg20 -9]

$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_name("datasize")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_breg20 -10]

$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_name("chintmode")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_breg20 -11]

$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_name("chinte")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
;  93 | void DMACH1ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH1ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("perinte")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("oneshot")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("cont")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("synce")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("syncsel")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("ovrinte")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("datasize")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("chintmode")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$66	.dwtag  DW_TAG_variable
	.dwattr $C$DW$66, DW_AT_name("chinte")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |94| 
        MOV       T,*-SP[12]            ; [CPU_] |94| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |94| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |94| 
        MOV       PL,*-SP[9]            ; [CPU_] |94| 
        MOV       PH,*-SP[8]            ; [CPU_] |94| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |94| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 95,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  95 | EALLOW;                                                                
;  96 | //      // ²ÉÓÃ timer0 ´¥·¢, ÔÊÐíÖÐ¶Ï, µ¥Âö³å, ·ÇÁ¬Ðø, ½ûÖ¹Í¬²½,Ô´Í¬²½,
;     | ½ûÖ¹Òç³öÖÐ¶Ï, 32 Î»Êý,Î²ÖÐ¶Ï,ÖÐ¶ÏÔÊÐí .                                
;  97 | // Set up MODE Register:                                               
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 98,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | DmaRegs.CH1.MODE.bit.PERINTSEL = persel;            //  ´¥·¢ Ô´, Passed
;     |  DMA channel as peripheral interrupt source                            
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+32       ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |98| 
        AND       AH,@_DmaRegs+32,#0xffe0 ; [CPU_] |98| 
        OR        AL,AH                 ; [CPU_] |98| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 99,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | DmaRegs.CH1.MODE.bit.PERINTE = perinte;         //  ÖÐ¶Ï, Peripheral in
;     | terrupt enable                                                         
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |99| 
        AND       AH,@_DmaRegs+32,#0xfeff ; [CPU_] |99| 
        LSL       AL,8                  ; [CPU_] |99| 
        OR        AL,AH                 ; [CPU_] |99| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |99| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 100,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 100 | DmaRegs.CH1.MODE.bit.ONESHOT = oneshot;         // ÊÇ·ñµ¥´Î, Oneshot en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |100| 
        LSL       AL,10                 ; [CPU_] |100| 
        AND       AH,@_DmaRegs+32,#0xfbff ; [CPU_] |100| 
        OR        AL,AH                 ; [CPU_] |100| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |100| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 101,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | DmaRegs.CH1.MODE.bit.CONTINUOUS = cont;                 // ÊÇ·ñÁ¬Ðø, Co
;     | ntinous enable                                                         
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |101| 
        LSL       AL,11                 ; [CPU_] |101| 
        AND       AH,@_DmaRegs+32,#0xf7ff ; [CPU_] |101| 
        OR        AL,AH                 ; [CPU_] |101| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 102,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | DmaRegs.CH1.MODE.bit.SYNCE = synce;             // ÊÇ·ñÍ¬²½, Peripheral
;     |  sync enable/disable                                                   
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |102| 
        LSL       AL,12                 ; [CPU_] |102| 
        AND       AH,@_DmaRegs+32,#0xefff ; [CPU_] |102| 
        OR        AL,AH                 ; [CPU_] |102| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |102| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 103,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 103 | DmaRegs.CH1.MODE.bit.SYNCSEL = syncsel;         // ÖØÐÂ wrap µØÖ·,  Ñ¡Ô
;     | ñÍ¬²½Ô´, Ô´»òÄ¿±ê, Sync effects source or destination                  
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |103| 
        LSL       AL,13                 ; [CPU_] |103| 
        AND       AH,@_DmaRegs+32,#0xdfff ; [CPU_] |103| 
        OR        AL,AH                 ; [CPU_] |103| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |103| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 104,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | DmaRegs.CH1.MODE.bit.OVRINTE = ovrinte;         // Òç³öÖÐ¶ÏÊÇ·ñÔÊÐí, En
;     | able/disable the overflow interrupt                                    
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |104| 
        LSL       AL,7                  ; [CPU_] |104| 
        AND       AH,@_DmaRegs+32,#0xff7f ; [CPU_] |104| 
        OR        AL,AH                 ; [CPU_] |104| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |104| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | DmaRegs.CH1.MODE.bit.DATASIZE = datasize;       // Êý¾ÝÎ»,16/32 16-bit/
;     | 32-bit data size transfers                                             
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |105| 
        LSL       AH,14                 ; [CPU_] |105| 
        AND       AL,@_DmaRegs+32,#0xbfff ; [CPU_] |105| 
        OR        AH,AL                 ; [CPU_] |105| 
        MOV       @_DmaRegs+32,AH       ; [CPU_] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | DmaRegs.CH1.MODE.bit.CHINTMODE = chintmode;             // Ñ¡Ôñ ²úÉúCPU
;     | ÖÐ¶Ï---Î² »ò Ê× Generate interrupt to CPU at beginning/end of transfer 
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |106| 
        LSL       AL,9                  ; [CPU_] |106| 
        AND       AH,@_DmaRegs+32,#0xfdff ; [CPU_] |106| 
        OR        AL,AH                 ; [CPU_] |106| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | DmaRegs.CH1.MODE.bit.CHINTE = chinte;           // CPUÖÐ¶ÏÊÇ·ñÔÊÐí Chan
;     | nel Interrupt to CPU enable                                            
; 109 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+32,#0x7fff ; [CPU_] |107| 
        MOVZ      AR6,AL                ; [CPU_] |107| 
        MOV       ACC,T << #15          ; [CPU_] |107| 
        OR        AL,AR6                ; [CPU_] |107| 
        MOV       @_DmaRegs+32,AL       ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | DmaRegs.CH1.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+33,#0x0010  ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 111,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | DmaRegs.CH1.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+33,#0x0040  ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | DmaRegs.CH1.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 114 | //--- ²»ÐèÒª ÖÐ¶Ï ------------                                         
; 115 | // Initialize PIE vector for CPU interrupt:                            
; 116 | //PieCtrlRegs.PIEIER7.bit.INTx1 = 1;              // Enable DMA CH1 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+33,#0x0080  ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 119,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$47, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$47, DW_AT_TI_end_line(0x77)
	.dwattr $C$DW$47, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$47

	.sect	".text"
	.clink
	.global	_StartDMACH1

$C$DW$68	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$68, DW_AT_name("StartDMACH1")
	.dwattr $C$DW$68, DW_AT_low_pc(_StartDMACH1)
	.dwattr $C$DW$68, DW_AT_high_pc(0x00)
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_StartDMACH1")
	.dwattr $C$DW$68, DW_AT_external
	.dwattr $C$DW$68, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$68, DW_AT_TI_begin_line(0x7a)
	.dwattr $C$DW$68, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$68, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 123,column 1,is_stmt,address _StartDMACH1,isa 0

	.dwfde $C$DW$CIE, _StartDMACH1
;----------------------------------------------------------------------
; 122 | void StartDMACH1(void) // ADC                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH1                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH1:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 124,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 125,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | DmaRegs.CH1.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+33       ; [CPU_U] 
        OR        @_DmaRegs+33,#0x0001  ; [CPU_] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 126,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 127,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$69	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$69, DW_AT_low_pc(0x00)
	.dwattr $C$DW$69, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$68, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$68, DW_AT_TI_end_line(0x7f)
	.dwattr $C$DW$68, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$68

	.sect	".text"
	.clink
	.global	_DMACH2AddrConfig

$C$DW$70	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$70, DW_AT_name("DMACH2AddrConfig")
	.dwattr $C$DW$70, DW_AT_low_pc(_DMACH2AddrConfig)
	.dwattr $C$DW$70, DW_AT_high_pc(0x00)
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_DMACH2AddrConfig")
	.dwattr $C$DW$70, DW_AT_external
	.dwattr $C$DW$70, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$70, DW_AT_TI_begin_line(0x81)
	.dwattr $C$DW$70, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$70, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 130,column 1,is_stmt,address _DMACH2AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH2AddrConfig
$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg12]

$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_name("DMA_Source")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 129 | void DMACH2AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce) // display                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH2AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("DMA_Source")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 131,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | EALLOW;                                                                
; 133 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | DmaRegs.CH2.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+80       ; [CPU_U] 
        MOVL      @_DmaRegs+80,XAR5     ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | DmaRegs.CH2.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
; 137 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+82,XAR5     ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | DmaRegs.CH2.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+88,XAR4     ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | DmaRegs.CH2.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+90,XAR4     ; [CPU_] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 143,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$70, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$70, DW_AT_TI_end_line(0x8f)
	.dwattr $C$DW$70, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$70

	.sect	".text"
	.clink
	.global	_DMACH2BurstConfig

$C$DW$76	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$76, DW_AT_name("DMACH2BurstConfig")
	.dwattr $C$DW$76, DW_AT_low_pc(_DMACH2BurstConfig)
	.dwattr $C$DW$76, DW_AT_high_pc(0x00)
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_DMACH2BurstConfig")
	.dwattr $C$DW$76, DW_AT_external
	.dwattr $C$DW$76, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$76, DW_AT_TI_begin_line(0x91)
	.dwattr $C$DW$76, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$76, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 146,column 1,is_stmt,address _DMACH2BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH2BurstConfig
$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_name("bsize")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg0]

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("srcbstep")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg1]

$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_name("desbstep")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 145 | void DMACH2BurstConfig(Uint16 bsize, int16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH2BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("bsize")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("srcbstep")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("desbstep")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | EALLOW;                                                                
; 149 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 150,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | DmaRegs.CH2.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+66       ; [CPU_U] 
        MOV       @_DmaRegs+66,AL       ; [CPU_] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | DmaRegs.CH2.SRC_BURST_STEP = srcbstep;                      // Incremen
;     | t source addr between each word x-ferred                               
;----------------------------------------------------------------------
        MOV       @_DmaRegs+68,AH       ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | DmaRegs.CH2.DST_BURST_STEP = desbstep;              // Increment dest a
;     | ddr between each word x-ferred                                         
;----------------------------------------------------------------------
        MOV       @_DmaRegs+69,AR4      ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 155,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 156,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$83	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$83, DW_AT_low_pc(0x00)
	.dwattr $C$DW$83, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$76, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$76, DW_AT_TI_end_line(0x9c)
	.dwattr $C$DW$76, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$76

	.sect	".text"
	.clink
	.global	_DMACH2TransferConfig

$C$DW$84	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$84, DW_AT_name("DMACH2TransferConfig")
	.dwattr $C$DW$84, DW_AT_low_pc(_DMACH2TransferConfig)
	.dwattr $C$DW$84, DW_AT_high_pc(0x00)
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_DMACH2TransferConfig")
	.dwattr $C$DW$84, DW_AT_external
	.dwattr $C$DW$84, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$84, DW_AT_TI_begin_line(0x9e)
	.dwattr $C$DW$84, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$84, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 159,column 1,is_stmt,address _DMACH2TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH2TransferConfig
$C$DW$85	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$85, DW_AT_name("tsize")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg0]

$C$DW$86	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$86, DW_AT_name("srctstep")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_reg1]

$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_name("deststep")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 158 | void DMACH2TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH2TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("tsize")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("srctstep")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$89, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("deststep")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 160,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | EALLOW;                                                                
; 162 |         // Set up TRANSFER registers:                                  
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 163,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | DmaRegs.CH2.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+70       ; [CPU_U] 
        MOV       @_DmaRegs+70,AL       ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 164,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | DmaRegs.CH2.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+72,AH       ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 165,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | DmaRegs.CH2.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+73,AR4      ; [CPU_] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 167,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 168,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$84, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$84, DW_AT_TI_end_line(0xa8)
	.dwattr $C$DW$84, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$84

	.sect	".text"
	.clink
	.global	_DMACH2WrapConfig

$C$DW$92	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$92, DW_AT_name("DMACH2WrapConfig")
	.dwattr $C$DW$92, DW_AT_low_pc(_DMACH2WrapConfig)
	.dwattr $C$DW$92, DW_AT_high_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_DMACH2WrapConfig")
	.dwattr $C$DW$92, DW_AT_external
	.dwattr $C$DW$92, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$92, DW_AT_TI_begin_line(0xaa)
	.dwattr $C$DW$92, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$92, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 171,column 1,is_stmt,address _DMACH2WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH2WrapConfig
$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_name("srcwsize")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg0]

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("srcwstep")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg1]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("deswsize")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg12]

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("deswstep")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 170 | void DMACH2WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH2WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("srcwsize")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("srcwstep")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("deswsize")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("deswstep")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 172,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | EALLOW;                                                                
; 174 |         // Set up WRAP registers:                                      
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | DmaRegs.CH2.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+74       ; [CPU_U] 
        MOV       @_DmaRegs+74,AL       ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 176,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | DmaRegs.CH2.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+76,AH       ; [CPU_] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | DmaRegs.CH2.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+77,AR4      ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 179,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | DmaRegs.CH2.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+79,AR5      ; [CPU_] |179| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 181,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 182,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$92, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$92, DW_AT_TI_end_line(0xb6)
	.dwattr $C$DW$92, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$92

	.sect	".text"
	.clink
	.global	_DMACH2ModeConfig

$C$DW$102	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$102, DW_AT_name("DMACH2ModeConfig")
	.dwattr $C$DW$102, DW_AT_low_pc(_DMACH2ModeConfig)
	.dwattr $C$DW$102, DW_AT_high_pc(0x00)
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_DMACH2ModeConfig")
	.dwattr $C$DW$102, DW_AT_external
	.dwattr $C$DW$102, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$102, DW_AT_TI_begin_line(0xb9)
	.dwattr $C$DW$102, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$102, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 186,column 1,is_stmt,address _DMACH2ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH2ModeConfig
$C$DW$103	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$103, DW_AT_name("persel")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg0]

$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_name("perinte")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg1]

$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("oneshot")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg12]

$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_name("cont")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg14]

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("synce")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_breg20 -7]

$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("syncsel")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_breg20 -8]

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("ovrinte")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_breg20 -9]

$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("datasize")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_breg20 -10]

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_name("chintmode")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_breg20 -11]

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_name("chinte")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 185 | void DMACH2ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH2ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("perinte")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("oneshot")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("cont")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("synce")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("syncsel")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("ovrinte")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("datasize")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("chintmode")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("chinte")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |186| 
        MOV       T,*-SP[12]            ; [CPU_] |186| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |186| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |186| 
        MOV       PL,*-SP[9]            ; [CPU_] |186| 
        MOV       PH,*-SP[8]            ; [CPU_] |186| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 187,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | EALLOW;                                                                
; 189 |         // Set up MODE Register:                                       
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | DmaRegs.CH2.MODE.bit.PERINTSEL = persel;            // Passed DMA chann
;     | el as peripheral interrupt source                                      
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+64       ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |190| 
        AND       AH,@_DmaRegs+64,#0xffe0 ; [CPU_] |190| 
        OR        AL,AH                 ; [CPU_] |190| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | DmaRegs.CH2.MODE.bit.PERINTE = perinte;         // Peripheral interrupt
;     |  enable                                                                
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |191| 
        AND       AH,@_DmaRegs+64,#0xfeff ; [CPU_] |191| 
        LSL       AL,8                  ; [CPU_] |191| 
        OR        AL,AH                 ; [CPU_] |191| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |191| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 192,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | DmaRegs.CH2.MODE.bit.ONESHOT = oneshot;         // Oneshot enable      
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |192| 
        LSL       AL,10                 ; [CPU_] |192| 
        AND       AH,@_DmaRegs+64,#0xfbff ; [CPU_] |192| 
        OR        AL,AH                 ; [CPU_] |192| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |192| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 193,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | DmaRegs.CH2.MODE.bit.CONTINUOUS = cont;                 // Continous en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |193| 
        LSL       AL,11                 ; [CPU_] |193| 
        AND       AH,@_DmaRegs+64,#0xf7ff ; [CPU_] |193| 
        OR        AL,AH                 ; [CPU_] |193| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 194,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 194 | DmaRegs.CH2.MODE.bit.SYNCE = synce;             // Peripheral sync enab
;     | le/disable                                                             
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |194| 
        LSL       AL,12                 ; [CPU_] |194| 
        AND       AH,@_DmaRegs+64,#0xefff ; [CPU_] |194| 
        OR        AL,AH                 ; [CPU_] |194| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |194| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 195,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 195 | DmaRegs.CH2.MODE.bit.SYNCSEL = syncsel;         // Sync effects source
;     | or destination                                                         
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |195| 
        LSL       AL,13                 ; [CPU_] |195| 
        AND       AH,@_DmaRegs+64,#0xdfff ; [CPU_] |195| 
        OR        AL,AH                 ; [CPU_] |195| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 196,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | DmaRegs.CH2.MODE.bit.OVRINTE = ovrinte;         // Enable/disable the o
;     | verflow interrupt                                                      
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |196| 
        LSL       AL,7                  ; [CPU_] |196| 
        AND       AH,@_DmaRegs+64,#0xff7f ; [CPU_] |196| 
        OR        AL,AH                 ; [CPU_] |196| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 197,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | DmaRegs.CH2.MODE.bit.DATASIZE = datasize;       // 16-bit/32-bit data s
;     | ize transfers                                                          
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |197| 
        LSL       AH,14                 ; [CPU_] |197| 
        AND       AL,@_DmaRegs+64,#0xbfff ; [CPU_] |197| 
        OR        AH,AL                 ; [CPU_] |197| 
        MOV       @_DmaRegs+64,AH       ; [CPU_] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 198,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 198 | DmaRegs.CH2.MODE.bit.CHINTMODE = chintmode;             // Generate int
;     | errupt to CPU at beginning/end of transfer                             
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |198| 
        LSL       AL,9                  ; [CPU_] |198| 
        AND       AH,@_DmaRegs+64,#0xfdff ; [CPU_] |198| 
        OR        AL,AH                 ; [CPU_] |198| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |198| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 199,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | DmaRegs.CH2.MODE.bit.CHINTE = chinte;           // Channel Interrupt to
;     |  CPU enable                                                            
; 201 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+64,#0x7fff ; [CPU_] |199| 
        MOVZ      AR6,AL                ; [CPU_] |199| 
        MOV       ACC,T << #15          ; [CPU_] |199| 
        OR        AL,AR6                ; [CPU_] |199| 
        MOV       @_DmaRegs+64,AL       ; [CPU_] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 202,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | DmaRegs.CH2.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+65,#0x0010  ; [CPU_] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 203,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | DmaRegs.CH2.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+65,#0x0040  ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 204,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | DmaRegs.CH2.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 206 | //²»ÐèÒªÖÐ¶Ï                                                           
; 207 | // Initialize PIE vector for CPU interrupt:                            
; 208 | //PieCtrlRegs.PIEIER7.bit.INTx2 = 1;              // Enable DMA CH2 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+65,#0x0080  ; [CPU_] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 211,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$102, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$102, DW_AT_TI_end_line(0xd3)
	.dwattr $C$DW$102, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$102

	.sect	".text"
	.clink
	.global	_StartDMACH2

$C$DW$123	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$123, DW_AT_name("StartDMACH2")
	.dwattr $C$DW$123, DW_AT_low_pc(_StartDMACH2)
	.dwattr $C$DW$123, DW_AT_high_pc(0x00)
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_StartDMACH2")
	.dwattr $C$DW$123, DW_AT_external
	.dwattr $C$DW$123, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$123, DW_AT_TI_begin_line(0xd8)
	.dwattr $C$DW$123, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$123, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 217,column 1,is_stmt,address _StartDMACH2,isa 0

	.dwfde $C$DW$CIE, _StartDMACH2
;----------------------------------------------------------------------
; 216 | void StartDMACH2(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH2                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH2:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 218,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 219,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | DmaRegs.CH2.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+65       ; [CPU_U] 
        OR        @_DmaRegs+65,#0x0001  ; [CPU_] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 220,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 221,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$123, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$123, DW_AT_TI_end_line(0xdd)
	.dwattr $C$DW$123, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$123

	.sect	".text"
	.clink
	.global	_DMACH3AddrConfig

$C$DW$125	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$125, DW_AT_name("DMACH3AddrConfig")
	.dwattr $C$DW$125, DW_AT_low_pc(_DMACH3AddrConfig)
	.dwattr $C$DW$125, DW_AT_high_pc(0x00)
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_DMACH3AddrConfig")
	.dwattr $C$DW$125, DW_AT_external
	.dwattr $C$DW$125, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$125, DW_AT_TI_begin_line(0xe1)
	.dwattr $C$DW$125, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$125, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 226,column 1,is_stmt,address _DMACH3AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH3AddrConfig
$C$DW$126	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$126, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg12]

$C$DW$127	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$127, DW_AT_name("DMA_Source")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 225 | void DMACH3AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce)                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH3AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("DMA_Source")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 227,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | EALLOW;                                                                
; 229 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 230,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 230 | DmaRegs.CH3.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+112      ; [CPU_U] 
        MOVL      @_DmaRegs+112,XAR5    ; [CPU_] |230| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 231,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | DmaRegs.CH3.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
; 233 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+114,XAR5    ; [CPU_] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 234 | DmaRegs.CH3.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+120,XAR4    ; [CPU_] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | DmaRegs.CH3.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+122,XAR4    ; [CPU_] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 238,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 239,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$125, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$125, DW_AT_TI_end_line(0xef)
	.dwattr $C$DW$125, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$125

	.sect	".text"
	.clink
	.global	_DMACH3BurstConfig

$C$DW$131	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$131, DW_AT_name("DMACH3BurstConfig")
	.dwattr $C$DW$131, DW_AT_low_pc(_DMACH3BurstConfig)
	.dwattr $C$DW$131, DW_AT_high_pc(0x00)
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_DMACH3BurstConfig")
	.dwattr $C$DW$131, DW_AT_external
	.dwattr $C$DW$131, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$131, DW_AT_TI_begin_line(0xf1)
	.dwattr $C$DW$131, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$131, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 242,column 1,is_stmt,address _DMACH3BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH3BurstConfig
$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_name("bsize")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg0]

$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_name("srcbstep")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg1]

$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_name("desbstep")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 241 | void DMACH3BurstConfig(Uint16 bsize, int16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH3BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$135	.dwtag  DW_TAG_variable
	.dwattr $C$DW$135, DW_AT_name("bsize")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("srcbstep")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("desbstep")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 243,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | EALLOW;                                                                
; 245 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | DmaRegs.CH3.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+98       ; [CPU_U] 
        MOV       @_DmaRegs+98,AL       ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | DmaRegs.CH3.SRC_BURST_STEP = srcbstep;                      // Incremen
;     | t source addr between each word x-ferred                               
;----------------------------------------------------------------------
        MOV       @_DmaRegs+100,AH      ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | DmaRegs.CH3.DST_BURST_STEP = desbstep;              // Increment dest a
;     | ddr between each word x-ferred                                         
;----------------------------------------------------------------------
        MOV       @_DmaRegs+101,AR4     ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 252,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$131, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$131, DW_AT_TI_end_line(0xfc)
	.dwattr $C$DW$131, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$131

	.sect	".text"
	.clink
	.global	_DMACH3TransferConfig

$C$DW$139	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$139, DW_AT_name("DMACH3TransferConfig")
	.dwattr $C$DW$139, DW_AT_low_pc(_DMACH3TransferConfig)
	.dwattr $C$DW$139, DW_AT_high_pc(0x00)
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_DMACH3TransferConfig")
	.dwattr $C$DW$139, DW_AT_external
	.dwattr $C$DW$139, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$139, DW_AT_TI_begin_line(0xfe)
	.dwattr $C$DW$139, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$139, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 255,column 1,is_stmt,address _DMACH3TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH3TransferConfig
$C$DW$140	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$140, DW_AT_name("tsize")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg0]

$C$DW$141	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$141, DW_AT_name("srctstep")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg1]

$C$DW$142	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$142, DW_AT_name("deststep")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 254 | void DMACH3TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH3TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("tsize")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$144	.dwtag  DW_TAG_variable
	.dwattr $C$DW$144, DW_AT_name("srctstep")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$145	.dwtag  DW_TAG_variable
	.dwattr $C$DW$145, DW_AT_name("deststep")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 256,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | EALLOW;                                                                
; 258 |         // Set up TRANSFER registers:                                  
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | DmaRegs.CH3.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+102      ; [CPU_U] 
        MOV       @_DmaRegs+102,AL      ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | DmaRegs.CH3.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+104,AH      ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | DmaRegs.CH3.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+105,AR4     ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 264,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$139, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$139, DW_AT_TI_end_line(0x108)
	.dwattr $C$DW$139, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$139

	.sect	".text"
	.clink
	.global	_DMACH3WrapConfig

$C$DW$147	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$147, DW_AT_name("DMACH3WrapConfig")
	.dwattr $C$DW$147, DW_AT_low_pc(_DMACH3WrapConfig)
	.dwattr $C$DW$147, DW_AT_high_pc(0x00)
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_DMACH3WrapConfig")
	.dwattr $C$DW$147, DW_AT_external
	.dwattr $C$DW$147, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$147, DW_AT_TI_begin_line(0x10a)
	.dwattr $C$DW$147, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$147, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 267,column 1,is_stmt,address _DMACH3WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH3WrapConfig
$C$DW$148	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$148, DW_AT_name("srcwsize")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg0]

$C$DW$149	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$149, DW_AT_name("srcwstep")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg1]

$C$DW$150	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$150, DW_AT_name("deswsize")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_reg12]

$C$DW$151	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$151, DW_AT_name("deswstep")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 266 | void DMACH3WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH3WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$152	.dwtag  DW_TAG_variable
	.dwattr $C$DW$152, DW_AT_name("srcwsize")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("srcwstep")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$154	.dwtag  DW_TAG_variable
	.dwattr $C$DW$154, DW_AT_name("deswsize")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$155	.dwtag  DW_TAG_variable
	.dwattr $C$DW$155, DW_AT_name("deswstep")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 268,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | EALLOW;                                                                
; 270 |                 // Set up WRAP registers:                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | DmaRegs.CH3.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+106      ; [CPU_U] 
        MOV       @_DmaRegs+106,AL      ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 272,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | DmaRegs.CH3.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+108,AH      ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | DmaRegs.CH3.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+109,AR4     ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | DmaRegs.CH3.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+111,AR5     ; [CPU_] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 278,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$147, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$147, DW_AT_TI_end_line(0x116)
	.dwattr $C$DW$147, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$147

	.sect	".text"
	.clink
	.global	_DMACH3ModeConfig

$C$DW$157	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$157, DW_AT_name("DMACH3ModeConfig")
	.dwattr $C$DW$157, DW_AT_low_pc(_DMACH3ModeConfig)
	.dwattr $C$DW$157, DW_AT_high_pc(0x00)
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_DMACH3ModeConfig")
	.dwattr $C$DW$157, DW_AT_external
	.dwattr $C$DW$157, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$157, DW_AT_TI_begin_line(0x119)
	.dwattr $C$DW$157, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$157, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 282,column 1,is_stmt,address _DMACH3ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH3ModeConfig
$C$DW$158	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$158, DW_AT_name("persel")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg0]

$C$DW$159	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$159, DW_AT_name("perinte")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg1]

$C$DW$160	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$160, DW_AT_name("oneshot")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg12]

$C$DW$161	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$161, DW_AT_name("cont")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg14]

$C$DW$162	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$162, DW_AT_name("synce")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_breg20 -7]

$C$DW$163	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$163, DW_AT_name("syncsel")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_breg20 -8]

$C$DW$164	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$164, DW_AT_name("ovrinte")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_breg20 -9]

$C$DW$165	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$165, DW_AT_name("datasize")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_breg20 -10]

$C$DW$166	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$166, DW_AT_name("chintmode")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_breg20 -11]

$C$DW$167	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$167, DW_AT_name("chinte")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 281 | void DMACH3ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH3ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("perinte")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("oneshot")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("cont")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$171	.dwtag  DW_TAG_variable
	.dwattr $C$DW$171, DW_AT_name("synce")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$172	.dwtag  DW_TAG_variable
	.dwattr $C$DW$172, DW_AT_name("syncsel")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$172, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("ovrinte")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$174	.dwtag  DW_TAG_variable
	.dwattr $C$DW$174, DW_AT_name("datasize")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("chintmode")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("chinte")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |282| 
        MOV       T,*-SP[12]            ; [CPU_] |282| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |282| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |282| 
        MOV       PL,*-SP[9]            ; [CPU_] |282| 
        MOV       PH,*-SP[8]            ; [CPU_] |282| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | EALLOW;                                                                
; 285 | // Set up MODE Register:                                               
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 286,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | DmaRegs.CH3.MODE.bit.PERINTSEL = persel;            // Passed DMA chann
;     | el as peripheral interrupt source                                      
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+96       ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |286| 
        AND       AH,@_DmaRegs+96,#0xffe0 ; [CPU_] |286| 
        OR        AL,AH                 ; [CPU_] |286| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |286| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 287,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | DmaRegs.CH3.MODE.bit.PERINTE = perinte;         // Peripheral interrupt
;     |  enable                                                                
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |287| 
        AND       AH,@_DmaRegs+96,#0xfeff ; [CPU_] |287| 
        LSL       AL,8                  ; [CPU_] |287| 
        OR        AL,AH                 ; [CPU_] |287| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 288,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | DmaRegs.CH3.MODE.bit.ONESHOT = oneshot;         // Oneshot enable      
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |288| 
        LSL       AL,10                 ; [CPU_] |288| 
        AND       AH,@_DmaRegs+96,#0xfbff ; [CPU_] |288| 
        OR        AL,AH                 ; [CPU_] |288| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 289,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | DmaRegs.CH3.MODE.bit.CONTINUOUS = cont;                 // Continous en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |289| 
        LSL       AL,11                 ; [CPU_] |289| 
        AND       AH,@_DmaRegs+96,#0xf7ff ; [CPU_] |289| 
        OR        AL,AH                 ; [CPU_] |289| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 290,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 290 | DmaRegs.CH3.MODE.bit.SYNCE = synce;             // Peripheral sync enab
;     | le/disable                                                             
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |290| 
        LSL       AL,12                 ; [CPU_] |290| 
        AND       AH,@_DmaRegs+96,#0xefff ; [CPU_] |290| 
        OR        AL,AH                 ; [CPU_] |290| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |290| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | DmaRegs.CH3.MODE.bit.SYNCSEL = syncsel;         // Sync effects source
;     | or destination                                                         
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |291| 
        LSL       AL,13                 ; [CPU_] |291| 
        AND       AH,@_DmaRegs+96,#0xdfff ; [CPU_] |291| 
        OR        AL,AH                 ; [CPU_] |291| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 292,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | DmaRegs.CH3.MODE.bit.OVRINTE = ovrinte;         // Enable/disable the o
;     | verflow interrupt                                                      
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |292| 
        LSL       AL,7                  ; [CPU_] |292| 
        AND       AH,@_DmaRegs+96,#0xff7f ; [CPU_] |292| 
        OR        AL,AH                 ; [CPU_] |292| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 293,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | DmaRegs.CH3.MODE.bit.DATASIZE = datasize;       // 16-bit/32-bit data s
;     | ize transfers                                                          
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |293| 
        LSL       AH,14                 ; [CPU_] |293| 
        AND       AL,@_DmaRegs+96,#0xbfff ; [CPU_] |293| 
        OR        AH,AL                 ; [CPU_] |293| 
        MOV       @_DmaRegs+96,AH       ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 294,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | DmaRegs.CH3.MODE.bit.CHINTMODE = chintmode;             // Generate int
;     | errupt to CPU at beginning/end of transfer                             
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |294| 
        LSL       AL,9                  ; [CPU_] |294| 
        AND       AH,@_DmaRegs+96,#0xfdff ; [CPU_] |294| 
        OR        AL,AH                 ; [CPU_] |294| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 295,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | DmaRegs.CH3.MODE.bit.CHINTE = chinte;           // Channel Interrupt to
;     |  CPU enable                                                            
; 297 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+96,#0x7fff ; [CPU_] |295| 
        MOVZ      AR6,AL                ; [CPU_] |295| 
        MOV       ACC,T << #15          ; [CPU_] |295| 
        OR        AL,AR6                ; [CPU_] |295| 
        MOV       @_DmaRegs+96,AL       ; [CPU_] |295| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 298,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | DmaRegs.CH3.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+97,#0x0010  ; [CPU_] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 299,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | DmaRegs.CH3.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+97,#0x0040  ; [CPU_] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | DmaRegs.CH3.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 302 | // ²»ÐèÒªÖÐ¶Ï                                                          
; 303 | // Initialize PIE vector for CPU interrupt:                            
; 304 | //PieCtrlRegs.PIEIER7.bit.INTx3 = 1;              // Enable DMA CH3 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+97,#0x0080  ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 306,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 307,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$157, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$157, DW_AT_TI_end_line(0x133)
	.dwattr $C$DW$157, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$157

	.sect	".text"
	.clink
	.global	_StartDMACH3

$C$DW$178	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$178, DW_AT_name("StartDMACH3")
	.dwattr $C$DW$178, DW_AT_low_pc(_StartDMACH3)
	.dwattr $C$DW$178, DW_AT_high_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_StartDMACH3")
	.dwattr $C$DW$178, DW_AT_external
	.dwattr $C$DW$178, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$178, DW_AT_TI_begin_line(0x136)
	.dwattr $C$DW$178, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$178, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 311,column 1,is_stmt,address _StartDMACH3,isa 0

	.dwfde $C$DW$CIE, _StartDMACH3
;----------------------------------------------------------------------
; 310 | void StartDMACH3(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH3                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH3:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 312,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 312 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 313,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 313 | DmaRegs.CH3.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+97       ; [CPU_U] 
        OR        @_DmaRegs+97,#0x0001  ; [CPU_] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 314,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 315,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$178, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$178, DW_AT_TI_end_line(0x13b)
	.dwattr $C$DW$178, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$178

	.sect	".text"
	.clink
	.global	_DMACH4AddrConfig

$C$DW$180	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$180, DW_AT_name("DMACH4AddrConfig")
	.dwattr $C$DW$180, DW_AT_low_pc(_DMACH4AddrConfig)
	.dwattr $C$DW$180, DW_AT_high_pc(0x00)
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_DMACH4AddrConfig")
	.dwattr $C$DW$180, DW_AT_external
	.dwattr $C$DW$180, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$180, DW_AT_TI_begin_line(0x13e)
	.dwattr $C$DW$180, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$180, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 319,column 1,is_stmt,address _DMACH4AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH4AddrConfig
$C$DW$181	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$181, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg12]

$C$DW$182	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$182, DW_AT_name("DMA_Source")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 318 | void DMACH4AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce)                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH4AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH4AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("DMA_Source")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 320,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | EALLOW;                                                                
; 322 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 323,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | DmaRegs.CH4.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+144      ; [CPU_U] 
        MOVL      @_DmaRegs+144,XAR5    ; [CPU_] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 324,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 324 | DmaRegs.CH4.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
; 326 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+146,XAR5    ; [CPU_] |324| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 327,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | DmaRegs.CH4.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+152,XAR4    ; [CPU_] |327| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 328,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | DmaRegs.CH4.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+154,XAR4    ; [CPU_] |328| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 331,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 331 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 332,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$180, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$180, DW_AT_TI_end_line(0x14c)
	.dwattr $C$DW$180, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$180

	.sect	".text"
	.clink
	.global	_DMACH4BurstConfig

$C$DW$186	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$186, DW_AT_name("DMACH4BurstConfig")
	.dwattr $C$DW$186, DW_AT_low_pc(_DMACH4BurstConfig)
	.dwattr $C$DW$186, DW_AT_high_pc(0x00)
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_DMACH4BurstConfig")
	.dwattr $C$DW$186, DW_AT_external
	.dwattr $C$DW$186, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$186, DW_AT_TI_begin_line(0x14e)
	.dwattr $C$DW$186, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$186, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 335,column 1,is_stmt,address _DMACH4BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH4BurstConfig
$C$DW$187	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$187, DW_AT_name("bsize")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$187, DW_AT_location[DW_OP_reg0]

$C$DW$188	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$188, DW_AT_name("srcbstep")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$188, DW_AT_location[DW_OP_reg1]

$C$DW$189	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$189, DW_AT_name("desbstep")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$189, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 334 | void DMACH4BurstConfig(Uint16 bsize, int16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH4BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH4BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$190	.dwtag  DW_TAG_variable
	.dwattr $C$DW$190, DW_AT_name("bsize")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$190, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$191	.dwtag  DW_TAG_variable
	.dwattr $C$DW$191, DW_AT_name("srcbstep")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$192	.dwtag  DW_TAG_variable
	.dwattr $C$DW$192, DW_AT_name("desbstep")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | EALLOW;                                                                
; 338 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 339,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | DmaRegs.CH4.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+130      ; [CPU_U] 
        MOV       @_DmaRegs+130,AL      ; [CPU_] |339| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | DmaRegs.CH4.SRC_BURST_STEP = srcbstep;                      // Incremen
;     | t source addr between each word x-ferred                               
;----------------------------------------------------------------------
        MOV       @_DmaRegs+132,AH      ; [CPU_] |340| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | DmaRegs.CH4.DST_BURST_STEP = desbstep;              // Increment dest a
;     | ddr between each word x-ferred                                         
;----------------------------------------------------------------------
        MOV       @_DmaRegs+133,AR4     ; [CPU_] |341| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 344,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 345,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$186, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$186, DW_AT_TI_end_line(0x159)
	.dwattr $C$DW$186, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$186

	.sect	".text"
	.clink
	.global	_DMACH4TransferConfig

$C$DW$194	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$194, DW_AT_name("DMACH4TransferConfig")
	.dwattr $C$DW$194, DW_AT_low_pc(_DMACH4TransferConfig)
	.dwattr $C$DW$194, DW_AT_high_pc(0x00)
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_DMACH4TransferConfig")
	.dwattr $C$DW$194, DW_AT_external
	.dwattr $C$DW$194, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$194, DW_AT_TI_begin_line(0x15b)
	.dwattr $C$DW$194, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$194, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 348,column 1,is_stmt,address _DMACH4TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH4TransferConfig
$C$DW$195	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$195, DW_AT_name("tsize")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg0]

$C$DW$196	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$196, DW_AT_name("srctstep")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg1]

$C$DW$197	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$197, DW_AT_name("deststep")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 347 | void DMACH4TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH4TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH4TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$198	.dwtag  DW_TAG_variable
	.dwattr $C$DW$198, DW_AT_name("tsize")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$199	.dwtag  DW_TAG_variable
	.dwattr $C$DW$199, DW_AT_name("srctstep")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$200	.dwtag  DW_TAG_variable
	.dwattr $C$DW$200, DW_AT_name("deststep")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$200, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 349,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | EALLOW;                                                                
; 351 | // Set up TRANSFER registers:                                          
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | DmaRegs.CH4.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+134      ; [CPU_U] 
        MOV       @_DmaRegs+134,AL      ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 353,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | DmaRegs.CH4.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+136,AH      ; [CPU_] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 354,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 354 | DmaRegs.CH4.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+137,AR4     ; [CPU_] |354| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 356,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 357,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$194, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$194, DW_AT_TI_end_line(0x165)
	.dwattr $C$DW$194, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$194

	.sect	".text"
	.clink
	.global	_DMACH4WrapConfig

$C$DW$202	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$202, DW_AT_name("DMACH4WrapConfig")
	.dwattr $C$DW$202, DW_AT_low_pc(_DMACH4WrapConfig)
	.dwattr $C$DW$202, DW_AT_high_pc(0x00)
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_DMACH4WrapConfig")
	.dwattr $C$DW$202, DW_AT_external
	.dwattr $C$DW$202, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$202, DW_AT_TI_begin_line(0x167)
	.dwattr $C$DW$202, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$202, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 360,column 1,is_stmt,address _DMACH4WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH4WrapConfig
$C$DW$203	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$203, DW_AT_name("srcwsize")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg0]

$C$DW$204	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$204, DW_AT_name("srcwstep")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg1]

$C$DW$205	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$205, DW_AT_name("deswsize")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg12]

$C$DW$206	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$206, DW_AT_name("deswstep")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 359 | void DMACH4WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH4WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH4WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("srcwsize")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$208	.dwtag  DW_TAG_variable
	.dwattr $C$DW$208, DW_AT_name("srcwstep")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$209	.dwtag  DW_TAG_variable
	.dwattr $C$DW$209, DW_AT_name("deswsize")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$209, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$210	.dwtag  DW_TAG_variable
	.dwattr $C$DW$210, DW_AT_name("deswstep")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$210, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 361,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | EALLOW;                                                                
; 363 |         // Set up WRAP registers:                                      
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 364,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 364 | DmaRegs.CH4.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+138      ; [CPU_U] 
        MOV       @_DmaRegs+138,AL      ; [CPU_] |364| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 365,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | DmaRegs.CH4.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+140,AH      ; [CPU_] |365| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 367,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 367 | DmaRegs.CH4.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+141,AR4     ; [CPU_] |367| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | DmaRegs.CH4.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+143,AR5     ; [CPU_] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 370,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 371,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$202, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$202, DW_AT_TI_end_line(0x173)
	.dwattr $C$DW$202, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$202

	.sect	".text"
	.clink
	.global	_DMACH4ModeConfig

$C$DW$212	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$212, DW_AT_name("DMACH4ModeConfig")
	.dwattr $C$DW$212, DW_AT_low_pc(_DMACH4ModeConfig)
	.dwattr $C$DW$212, DW_AT_high_pc(0x00)
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_DMACH4ModeConfig")
	.dwattr $C$DW$212, DW_AT_external
	.dwattr $C$DW$212, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$212, DW_AT_TI_begin_line(0x176)
	.dwattr $C$DW$212, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$212, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 375,column 1,is_stmt,address _DMACH4ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH4ModeConfig
$C$DW$213	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$213, DW_AT_name("persel")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg0]

$C$DW$214	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$214, DW_AT_name("perinte")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg1]

$C$DW$215	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$215, DW_AT_name("oneshot")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg12]

$C$DW$216	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$216, DW_AT_name("cont")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg14]

$C$DW$217	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$217, DW_AT_name("synce")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_breg20 -7]

$C$DW$218	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$218, DW_AT_name("syncsel")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$218, DW_AT_location[DW_OP_breg20 -8]

$C$DW$219	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$219, DW_AT_name("ovrinte")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$219, DW_AT_location[DW_OP_breg20 -9]

$C$DW$220	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$220, DW_AT_name("datasize")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$220, DW_AT_location[DW_OP_breg20 -10]

$C$DW$221	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$221, DW_AT_name("chintmode")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$221, DW_AT_location[DW_OP_breg20 -11]

$C$DW$222	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$222, DW_AT_name("chinte")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$222, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 374 | void DMACH4ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH4ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH4ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("perinte")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$224	.dwtag  DW_TAG_variable
	.dwattr $C$DW$224, DW_AT_name("oneshot")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$225	.dwtag  DW_TAG_variable
	.dwattr $C$DW$225, DW_AT_name("cont")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$225, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$226	.dwtag  DW_TAG_variable
	.dwattr $C$DW$226, DW_AT_name("synce")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$226, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$227	.dwtag  DW_TAG_variable
	.dwattr $C$DW$227, DW_AT_name("syncsel")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$227, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$228	.dwtag  DW_TAG_variable
	.dwattr $C$DW$228, DW_AT_name("ovrinte")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$229	.dwtag  DW_TAG_variable
	.dwattr $C$DW$229, DW_AT_name("datasize")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$229, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$230	.dwtag  DW_TAG_variable
	.dwattr $C$DW$230, DW_AT_name("chintmode")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$231	.dwtag  DW_TAG_variable
	.dwattr $C$DW$231, DW_AT_name("chinte")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$231, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |375| 
        MOV       T,*-SP[12]            ; [CPU_] |375| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |375| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |375| 
        MOV       PL,*-SP[9]            ; [CPU_] |375| 
        MOV       PH,*-SP[8]            ; [CPU_] |375| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |375| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 376,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | EALLOW;                                                                
; 378 |         // Set up MODE Register:                                       
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 379,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | DmaRegs.CH4.MODE.bit.PERINTSEL = persel;            // Passed DMA chann
;     | el as peripheral interrupt source                                      
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+128      ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |379| 
        AND       AH,@_DmaRegs+128,#0xffe0 ; [CPU_] |379| 
        OR        AL,AH                 ; [CPU_] |379| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 380,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 380 | DmaRegs.CH4.MODE.bit.PERINTE = perinte;         // Peripheral interrupt
;     |  enable                                                                
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |380| 
        AND       AH,@_DmaRegs+128,#0xfeff ; [CPU_] |380| 
        LSL       AL,8                  ; [CPU_] |380| 
        OR        AL,AH                 ; [CPU_] |380| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |380| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 381,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | DmaRegs.CH4.MODE.bit.ONESHOT = oneshot;         // Oneshot enable      
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |381| 
        LSL       AL,10                 ; [CPU_] |381| 
        AND       AH,@_DmaRegs+128,#0xfbff ; [CPU_] |381| 
        OR        AL,AH                 ; [CPU_] |381| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |381| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 382,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | DmaRegs.CH4.MODE.bit.CONTINUOUS = cont;                 // Continous en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |382| 
        LSL       AL,11                 ; [CPU_] |382| 
        AND       AH,@_DmaRegs+128,#0xf7ff ; [CPU_] |382| 
        OR        AL,AH                 ; [CPU_] |382| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |382| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | DmaRegs.CH4.MODE.bit.SYNCE = synce;             // Peripheral sync enab
;     | le/disable                                                             
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |383| 
        LSL       AL,12                 ; [CPU_] |383| 
        AND       AH,@_DmaRegs+128,#0xefff ; [CPU_] |383| 
        OR        AL,AH                 ; [CPU_] |383| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | DmaRegs.CH4.MODE.bit.SYNCSEL = syncsel;         // Sync effects source
;     | or destination                                                         
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |384| 
        LSL       AL,13                 ; [CPU_] |384| 
        AND       AH,@_DmaRegs+128,#0xdfff ; [CPU_] |384| 
        OR        AL,AH                 ; [CPU_] |384| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | DmaRegs.CH4.MODE.bit.OVRINTE = ovrinte;         // Enable/disable the o
;     | verflow interrupt                                                      
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |385| 
        LSL       AL,7                  ; [CPU_] |385| 
        AND       AH,@_DmaRegs+128,#0xff7f ; [CPU_] |385| 
        OR        AL,AH                 ; [CPU_] |385| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | DmaRegs.CH4.MODE.bit.DATASIZE = datasize;       // 16-bit/32-bit data s
;     | ize transfers                                                          
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |386| 
        LSL       AH,14                 ; [CPU_] |386| 
        AND       AL,@_DmaRegs+128,#0xbfff ; [CPU_] |386| 
        OR        AH,AL                 ; [CPU_] |386| 
        MOV       @_DmaRegs+128,AH      ; [CPU_] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | DmaRegs.CH4.MODE.bit.CHINTMODE = chintmode;             // Generate int
;     | errupt to CPU at beginning/end of transfer                             
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |387| 
        LSL       AL,9                  ; [CPU_] |387| 
        AND       AH,@_DmaRegs+128,#0xfdff ; [CPU_] |387| 
        OR        AL,AH                 ; [CPU_] |387| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 388,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | DmaRegs.CH4.MODE.bit.CHINTE = chinte;           // Channel Interrupt to
;     |  CPU enable                                                            
; 390 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+128,#0x7fff ; [CPU_] |388| 
        MOVZ      AR6,AL                ; [CPU_] |388| 
        MOV       ACC,T << #15          ; [CPU_] |388| 
        OR        AL,AR6                ; [CPU_] |388| 
        MOV       @_DmaRegs+128,AL      ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 391,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | DmaRegs.CH4.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+129,#0x0010 ; [CPU_] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 392,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | DmaRegs.CH4.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+129,#0x0040 ; [CPU_] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 393,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | DmaRegs.CH4.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 395 | // ²»ÐèÒªÖÐ¶Ï                                                          
; 396 | // Initialize PIE vector for CPU interrupt:                            
; 397 | //PieCtrlRegs.PIEIER7.bit.INTx4 = 1;              // Enable DMA CH4 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+129,#0x0080 ; [CPU_] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 399,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 399 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 400,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$212, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$212, DW_AT_TI_end_line(0x190)
	.dwattr $C$DW$212, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$212

	.sect	".text"
	.clink
	.global	_StartDMACH4

$C$DW$233	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$233, DW_AT_name("StartDMACH4")
	.dwattr $C$DW$233, DW_AT_low_pc(_StartDMACH4)
	.dwattr $C$DW$233, DW_AT_high_pc(0x00)
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_StartDMACH4")
	.dwattr $C$DW$233, DW_AT_external
	.dwattr $C$DW$233, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$233, DW_AT_TI_begin_line(0x194)
	.dwattr $C$DW$233, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$233, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 405,column 1,is_stmt,address _StartDMACH4,isa 0

	.dwfde $C$DW$CIE, _StartDMACH4
;----------------------------------------------------------------------
; 404 | void StartDMACH4(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH4                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH4:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | DmaRegs.CH4.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+129      ; [CPU_U] 
        OR        @_DmaRegs+129,#0x0001 ; [CPU_] |407| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 408 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 409,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$233, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$233, DW_AT_TI_end_line(0x199)
	.dwattr $C$DW$233, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$233

	.sect	".text"
	.clink
	.global	_DMACH5AddrConfig

$C$DW$235	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$235, DW_AT_name("DMACH5AddrConfig")
	.dwattr $C$DW$235, DW_AT_low_pc(_DMACH5AddrConfig)
	.dwattr $C$DW$235, DW_AT_high_pc(0x00)
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_DMACH5AddrConfig")
	.dwattr $C$DW$235, DW_AT_external
	.dwattr $C$DW$235, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$235, DW_AT_TI_begin_line(0x19c)
	.dwattr $C$DW$235, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$235, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 413,column 1,is_stmt,address _DMACH5AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH5AddrConfig
$C$DW$236	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$236, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg12]

$C$DW$237	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$237, DW_AT_name("DMA_Source")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 412 | void DMACH5AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce)                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH5AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH5AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$238	.dwtag  DW_TAG_variable
	.dwattr $C$DW$238, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$239	.dwtag  DW_TAG_variable
	.dwattr $C$DW$239, DW_AT_name("DMA_Source")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 414,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | EALLOW;                                                                
; 416 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 417,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | DmaRegs.CH5.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+176      ; [CPU_U] 
        MOVL      @_DmaRegs+176,XAR5    ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 418,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | DmaRegs.CH5.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
; 420 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+178,XAR5    ; [CPU_] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 421,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | DmaRegs.CH5.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+184,XAR4    ; [CPU_] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 422,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | DmaRegs.CH5.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+186,XAR4    ; [CPU_] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 425,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 425 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 426,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$235, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$235, DW_AT_TI_end_line(0x1aa)
	.dwattr $C$DW$235, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$235

	.sect	".text"
	.clink
	.global	_DMACH5BurstConfig

$C$DW$241	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$241, DW_AT_name("DMACH5BurstConfig")
	.dwattr $C$DW$241, DW_AT_low_pc(_DMACH5BurstConfig)
	.dwattr $C$DW$241, DW_AT_high_pc(0x00)
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_DMACH5BurstConfig")
	.dwattr $C$DW$241, DW_AT_external
	.dwattr $C$DW$241, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$241, DW_AT_TI_begin_line(0x1ac)
	.dwattr $C$DW$241, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$241, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 429,column 1,is_stmt,address _DMACH5BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH5BurstConfig
$C$DW$242	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$242, DW_AT_name("bsize")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg0]

$C$DW$243	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$243, DW_AT_name("srcbstep")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg1]

$C$DW$244	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$244, DW_AT_name("desbstep")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$244, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 428 | void DMACH5BurstConfig(Uint16 bsize, int16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH5BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH5BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$245	.dwtag  DW_TAG_variable
	.dwattr $C$DW$245, DW_AT_name("bsize")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$246	.dwtag  DW_TAG_variable
	.dwattr $C$DW$246, DW_AT_name("srcbstep")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$247	.dwtag  DW_TAG_variable
	.dwattr $C$DW$247, DW_AT_name("desbstep")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 430,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 430 | EALLOW;                                                                
; 433 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 434,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | DmaRegs.CH5.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+162      ; [CPU_U] 
        MOV       @_DmaRegs+162,AL      ; [CPU_] |434| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 435,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 435 | DmaRegs.CH5.SRC_BURST_STEP = srcbstep;                      // Incremen
;     | t source addr between each word x-ferred                               
;----------------------------------------------------------------------
        MOV       @_DmaRegs+164,AH      ; [CPU_] |435| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 436,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 436 | DmaRegs.CH5.DST_BURST_STEP = desbstep;              // Increment dest a
;     | ddr between each word x-ferred                                         
;----------------------------------------------------------------------
        MOV       @_DmaRegs+165,AR4     ; [CPU_] |436| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 438,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 438 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 439,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$241, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$241, DW_AT_TI_end_line(0x1b7)
	.dwattr $C$DW$241, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$241

	.sect	".text"
	.clink
	.global	_DMACH5TransferConfig

$C$DW$249	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$249, DW_AT_name("DMACH5TransferConfig")
	.dwattr $C$DW$249, DW_AT_low_pc(_DMACH5TransferConfig)
	.dwattr $C$DW$249, DW_AT_high_pc(0x00)
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_DMACH5TransferConfig")
	.dwattr $C$DW$249, DW_AT_external
	.dwattr $C$DW$249, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$249, DW_AT_TI_begin_line(0x1b9)
	.dwattr $C$DW$249, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$249, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 442,column 1,is_stmt,address _DMACH5TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH5TransferConfig
$C$DW$250	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$250, DW_AT_name("tsize")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg0]

$C$DW$251	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$251, DW_AT_name("srctstep")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg1]

$C$DW$252	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$252, DW_AT_name("deststep")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 441 | void DMACH5TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH5TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH5TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$253	.dwtag  DW_TAG_variable
	.dwattr $C$DW$253, DW_AT_name("tsize")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$254	.dwtag  DW_TAG_variable
	.dwattr $C$DW$254, DW_AT_name("srctstep")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$254, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$255	.dwtag  DW_TAG_variable
	.dwattr $C$DW$255, DW_AT_name("deststep")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$255, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 443,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 443 | EALLOW;                                                                
; 446 |         // Set up TRANSFER registers:                                  
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 447,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | DmaRegs.CH5.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+166      ; [CPU_U] 
        MOV       @_DmaRegs+166,AL      ; [CPU_] |447| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 448,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | DmaRegs.CH5.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+168,AH      ; [CPU_] |448| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 449,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | DmaRegs.CH5.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+169,AR4     ; [CPU_] |449| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 451,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 451 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 452,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$256	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$256, DW_AT_low_pc(0x00)
	.dwattr $C$DW$256, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$249, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$249, DW_AT_TI_end_line(0x1c4)
	.dwattr $C$DW$249, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$249

	.sect	".text"
	.clink
	.global	_DMACH5WrapConfig

$C$DW$257	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$257, DW_AT_name("DMACH5WrapConfig")
	.dwattr $C$DW$257, DW_AT_low_pc(_DMACH5WrapConfig)
	.dwattr $C$DW$257, DW_AT_high_pc(0x00)
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_DMACH5WrapConfig")
	.dwattr $C$DW$257, DW_AT_external
	.dwattr $C$DW$257, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$257, DW_AT_TI_begin_line(0x1c6)
	.dwattr $C$DW$257, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$257, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 455,column 1,is_stmt,address _DMACH5WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH5WrapConfig
$C$DW$258	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$258, DW_AT_name("srcwsize")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_reg0]

$C$DW$259	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$259, DW_AT_name("srcwstep")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_reg1]

$C$DW$260	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$260, DW_AT_name("deswsize")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$260, DW_AT_location[DW_OP_reg12]

$C$DW$261	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$261, DW_AT_name("deswstep")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 454 | void DMACH5WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH5WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH5WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$262	.dwtag  DW_TAG_variable
	.dwattr $C$DW$262, DW_AT_name("srcwsize")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$262, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$263	.dwtag  DW_TAG_variable
	.dwattr $C$DW$263, DW_AT_name("srcwstep")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$263, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$264	.dwtag  DW_TAG_variable
	.dwattr $C$DW$264, DW_AT_name("deswsize")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$264, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$265	.dwtag  DW_TAG_variable
	.dwattr $C$DW$265, DW_AT_name("deswstep")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$265, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 456,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 456 | EALLOW;                                                                
; 459 |         // Set up WRAP registers:                                      
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 460,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 460 | DmaRegs.CH5.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+170      ; [CPU_U] 
        MOV       @_DmaRegs+170,AL      ; [CPU_] |460| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 461,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | DmaRegs.CH5.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+172,AH      ; [CPU_] |461| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | DmaRegs.CH5.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+173,AR4     ; [CPU_] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 464,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | DmaRegs.CH5.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+175,AR5     ; [CPU_] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 466,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 467,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$257, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$257, DW_AT_TI_end_line(0x1d3)
	.dwattr $C$DW$257, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$257

	.sect	".text"
	.clink
	.global	_DMACH5ModeConfig

$C$DW$267	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$267, DW_AT_name("DMACH5ModeConfig")
	.dwattr $C$DW$267, DW_AT_low_pc(_DMACH5ModeConfig)
	.dwattr $C$DW$267, DW_AT_high_pc(0x00)
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_DMACH5ModeConfig")
	.dwattr $C$DW$267, DW_AT_external
	.dwattr $C$DW$267, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$267, DW_AT_TI_begin_line(0x1d6)
	.dwattr $C$DW$267, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$267, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 471,column 1,is_stmt,address _DMACH5ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH5ModeConfig
$C$DW$268	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$268, DW_AT_name("persel")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$268, DW_AT_location[DW_OP_reg0]

$C$DW$269	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$269, DW_AT_name("perinte")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$269, DW_AT_location[DW_OP_reg1]

$C$DW$270	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$270, DW_AT_name("oneshot")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$270, DW_AT_location[DW_OP_reg12]

$C$DW$271	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$271, DW_AT_name("cont")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$271, DW_AT_location[DW_OP_reg14]

$C$DW$272	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$272, DW_AT_name("synce")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$272, DW_AT_location[DW_OP_breg20 -7]

$C$DW$273	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$273, DW_AT_name("syncsel")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$273, DW_AT_location[DW_OP_breg20 -8]

$C$DW$274	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$274, DW_AT_name("ovrinte")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$274, DW_AT_location[DW_OP_breg20 -9]

$C$DW$275	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$275, DW_AT_name("datasize")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$275, DW_AT_location[DW_OP_breg20 -10]

$C$DW$276	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$276, DW_AT_name("chintmode")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$276, DW_AT_location[DW_OP_breg20 -11]

$C$DW$277	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$277, DW_AT_name("chinte")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$277, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 470 | void DMACH5ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH5ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH5ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$278	.dwtag  DW_TAG_variable
	.dwattr $C$DW$278, DW_AT_name("perinte")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$278, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$279	.dwtag  DW_TAG_variable
	.dwattr $C$DW$279, DW_AT_name("oneshot")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$279, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$280	.dwtag  DW_TAG_variable
	.dwattr $C$DW$280, DW_AT_name("cont")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$280, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$281	.dwtag  DW_TAG_variable
	.dwattr $C$DW$281, DW_AT_name("synce")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$281, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$282	.dwtag  DW_TAG_variable
	.dwattr $C$DW$282, DW_AT_name("syncsel")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$282, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$283	.dwtag  DW_TAG_variable
	.dwattr $C$DW$283, DW_AT_name("ovrinte")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$283, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$284	.dwtag  DW_TAG_variable
	.dwattr $C$DW$284, DW_AT_name("datasize")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$284, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$285	.dwtag  DW_TAG_variable
	.dwattr $C$DW$285, DW_AT_name("chintmode")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$285, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$286	.dwtag  DW_TAG_variable
	.dwattr $C$DW$286, DW_AT_name("chinte")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$286, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |471| 
        MOV       T,*-SP[12]            ; [CPU_] |471| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |471| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |471| 
        MOV       PL,*-SP[9]            ; [CPU_] |471| 
        MOV       PH,*-SP[8]            ; [CPU_] |471| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |471| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 472,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | EALLOW;                                                                
; 474 |         // Set up MODE Register:                                       
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 475,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | DmaRegs.CH5.MODE.bit.PERINTSEL = persel;            // Passed DMA chann
;     | el as peripheral interrupt source                                      
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+160      ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |475| 
        AND       AH,@_DmaRegs+160,#0xffe0 ; [CPU_] |475| 
        OR        AL,AH                 ; [CPU_] |475| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |475| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 476,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 476 | DmaRegs.CH5.MODE.bit.PERINTE = perinte;         // Peripheral interrupt
;     |  enable                                                                
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |476| 
        AND       AH,@_DmaRegs+160,#0xfeff ; [CPU_] |476| 
        LSL       AL,8                  ; [CPU_] |476| 
        OR        AL,AH                 ; [CPU_] |476| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |476| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 477,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 477 | DmaRegs.CH5.MODE.bit.ONESHOT = oneshot;         // Oneshot enable      
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |477| 
        LSL       AL,10                 ; [CPU_] |477| 
        AND       AH,@_DmaRegs+160,#0xfbff ; [CPU_] |477| 
        OR        AL,AH                 ; [CPU_] |477| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |477| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 478,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 478 | DmaRegs.CH5.MODE.bit.CONTINUOUS = cont;                 // Continous en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |478| 
        LSL       AL,11                 ; [CPU_] |478| 
        AND       AH,@_DmaRegs+160,#0xf7ff ; [CPU_] |478| 
        OR        AL,AH                 ; [CPU_] |478| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |478| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 479,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 479 | DmaRegs.CH5.MODE.bit.SYNCE = synce;             // Peripheral sync enab
;     | le/disable                                                             
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |479| 
        LSL       AL,12                 ; [CPU_] |479| 
        AND       AH,@_DmaRegs+160,#0xefff ; [CPU_] |479| 
        OR        AL,AH                 ; [CPU_] |479| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |479| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 480,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 480 | DmaRegs.CH5.MODE.bit.SYNCSEL = syncsel;         // Sync effects source
;     | or destination                                                         
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |480| 
        LSL       AL,13                 ; [CPU_] |480| 
        AND       AH,@_DmaRegs+160,#0xdfff ; [CPU_] |480| 
        OR        AL,AH                 ; [CPU_] |480| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |480| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 481,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 481 | DmaRegs.CH5.MODE.bit.OVRINTE = ovrinte;         // Enable/disable the o
;     | verflow interrupt                                                      
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |481| 
        LSL       AL,7                  ; [CPU_] |481| 
        AND       AH,@_DmaRegs+160,#0xff7f ; [CPU_] |481| 
        OR        AL,AH                 ; [CPU_] |481| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |481| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 482,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 482 | DmaRegs.CH5.MODE.bit.DATASIZE = datasize;       // 16-bit/32-bit data s
;     | ize transfers                                                          
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |482| 
        LSL       AH,14                 ; [CPU_] |482| 
        AND       AL,@_DmaRegs+160,#0xbfff ; [CPU_] |482| 
        OR        AH,AL                 ; [CPU_] |482| 
        MOV       @_DmaRegs+160,AH      ; [CPU_] |482| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 483,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 483 | DmaRegs.CH5.MODE.bit.CHINTMODE = chintmode;             // Generate int
;     | errupt to CPU at beginning/end of transfer                             
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |483| 
        LSL       AL,9                  ; [CPU_] |483| 
        AND       AH,@_DmaRegs+160,#0xfdff ; [CPU_] |483| 
        OR        AL,AH                 ; [CPU_] |483| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |483| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 484,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 484 | DmaRegs.CH5.MODE.bit.CHINTE = chinte;           // Channel Interrupt to
;     |  CPU enable                                                            
; 486 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+160,#0x7fff ; [CPU_] |484| 
        MOVZ      AR6,AL                ; [CPU_] |484| 
        MOV       ACC,T << #15          ; [CPU_] |484| 
        OR        AL,AR6                ; [CPU_] |484| 
        MOV       @_DmaRegs+160,AL      ; [CPU_] |484| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 487,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 487 | DmaRegs.CH5.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+161,#0x0010 ; [CPU_] |487| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 488,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 488 | DmaRegs.CH5.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+161,#0x0040 ; [CPU_] |488| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 489,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 489 | DmaRegs.CH5.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 491 | // ²»ÐèÒªÖÐ¶Ï                                                          
; 492 | // Initialize PIE vector for CPU interrupt:                            
; 493 | //PieCtrlRegs.PIEIER7.bit.INTx5 = 1;              // Enable DMA CH5 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+161,#0x0080 ; [CPU_] |489| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 495,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 495 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 496,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$267, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$267, DW_AT_TI_end_line(0x1f0)
	.dwattr $C$DW$267, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$267

	.sect	".text"
	.clink
	.global	_StartDMACH5

$C$DW$288	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$288, DW_AT_name("StartDMACH5")
	.dwattr $C$DW$288, DW_AT_low_pc(_StartDMACH5)
	.dwattr $C$DW$288, DW_AT_high_pc(0x00)
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_StartDMACH5")
	.dwattr $C$DW$288, DW_AT_external
	.dwattr $C$DW$288, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$288, DW_AT_TI_begin_line(0x1f3)
	.dwattr $C$DW$288, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$288, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 500,column 1,is_stmt,address _StartDMACH5,isa 0

	.dwfde $C$DW$CIE, _StartDMACH5
;----------------------------------------------------------------------
; 499 | void StartDMACH5(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH5                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH5:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 501,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 501 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 502,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | DmaRegs.CH5.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+161      ; [CPU_U] 
        OR        @_DmaRegs+161,#0x0001 ; [CPU_] |502| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 503,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 504,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$289	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$289, DW_AT_low_pc(0x00)
	.dwattr $C$DW$289, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$288, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$288, DW_AT_TI_end_line(0x1f8)
	.dwattr $C$DW$288, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$288

	.sect	".text"
	.clink
	.global	_DMACH6AddrConfig

$C$DW$290	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$290, DW_AT_name("DMACH6AddrConfig")
	.dwattr $C$DW$290, DW_AT_low_pc(_DMACH6AddrConfig)
	.dwattr $C$DW$290, DW_AT_high_pc(0x00)
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_DMACH6AddrConfig")
	.dwattr $C$DW$290, DW_AT_external
	.dwattr $C$DW$290, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$290, DW_AT_TI_begin_line(0x1fc)
	.dwattr $C$DW$290, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$290, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 509,column 1,is_stmt,address _DMACH6AddrConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH6AddrConfig
$C$DW$291	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$291, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$291, DW_AT_location[DW_OP_reg12]

$C$DW$292	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$292, DW_AT_name("DMA_Source")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$292, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 508 | void DMACH6AddrConfig(volatile Uint16 *DMA_Dest,volatile Uint16 *DMA_So
;     | urce)                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH6AddrConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH6AddrConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _DMA_Dest
$C$DW$293	.dwtag  DW_TAG_variable
	.dwattr $C$DW$293, DW_AT_name("DMA_Dest")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_DMA_Dest")
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$293, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMA_Source
$C$DW$294	.dwtag  DW_TAG_variable
	.dwattr $C$DW$294, DW_AT_name("DMA_Source")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_DMA_Source")
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$294, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 510,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 510 | EALLOW;                                                                
; 512 | // Set up SOURCE address:                                              
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 513,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | DmaRegs.CH6.SRC_BEG_ADDR_SHADOW = (Uint32)DMA_Source;   // Point to beg
;     | inning of source buffer                                                
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+208      ; [CPU_U] 
        MOVL      @_DmaRegs+208,XAR5    ; [CPU_] |513| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 514,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | DmaRegs.CH6.SRC_ADDR_SHADOW =     (Uint32)DMA_Source;                  
; 516 | // Set up DESTINATION address:                                         
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+210,XAR5    ; [CPU_] |514| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 517,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 517 | DmaRegs.CH6.DST_BEG_ADDR_SHADOW = (Uint32)DMA_Dest;         // Point to
;     |  beginning of destination buffer                                       
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+216,XAR4    ; [CPU_] |517| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 518,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | DmaRegs.CH6.DST_ADDR_SHADOW =     (Uint32)DMA_Dest;                    
;----------------------------------------------------------------------
        MOVL      @_DmaRegs+218,XAR4    ; [CPU_] |518| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 521,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 521 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 522,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$290, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$290, DW_AT_TI_end_line(0x20a)
	.dwattr $C$DW$290, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$290

	.sect	".text"
	.clink
	.global	_DMACH6BurstConfig

$C$DW$296	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$296, DW_AT_name("DMACH6BurstConfig")
	.dwattr $C$DW$296, DW_AT_low_pc(_DMACH6BurstConfig)
	.dwattr $C$DW$296, DW_AT_high_pc(0x00)
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_DMACH6BurstConfig")
	.dwattr $C$DW$296, DW_AT_external
	.dwattr $C$DW$296, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$296, DW_AT_TI_begin_line(0x20c)
	.dwattr $C$DW$296, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$296, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 525,column 1,is_stmt,address _DMACH6BurstConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH6BurstConfig
$C$DW$297	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$297, DW_AT_name("bsize")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$297, DW_AT_location[DW_OP_reg0]

$C$DW$298	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$298, DW_AT_name("srcbstep")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$298, DW_AT_location[DW_OP_reg1]

$C$DW$299	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$299, DW_AT_name("desbstep")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 524 | void DMACH6BurstConfig(Uint16 bsize,Uint16 srcbstep, int16 desbstep)   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH6BurstConfig            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH6BurstConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bsize
$C$DW$300	.dwtag  DW_TAG_variable
	.dwattr $C$DW$300, DW_AT_name("bsize")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_bsize")
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$300, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcbstep
$C$DW$301	.dwtag  DW_TAG_variable
	.dwattr $C$DW$301, DW_AT_name("srcbstep")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_srcbstep")
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _desbstep
$C$DW$302	.dwtag  DW_TAG_variable
	.dwattr $C$DW$302, DW_AT_name("desbstep")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_desbstep")
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 526,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 526 | EALLOW;                                                                
; 528 | // Set up BURST registers:                                             
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 529,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | DmaRegs.CH6.BURST_SIZE.all = bsize;                     // Number of wo
;     | rds(X-1) x-ferred in a burst                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+194      ; [CPU_U] 
        MOV       @_DmaRegs+194,AL      ; [CPU_] |529| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 530,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | DmaRegs.CH6.SRC_BURST_STEP = srcbstep;                              //
;     | Increment source addr between each word x-ferred                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+196,AH      ; [CPU_] |530| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 531,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 531 | DmaRegs.CH6.DST_BURST_STEP = desbstep;                // Increment dest
;     |  addr between each word x-ferred                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+197,AR4     ; [CPU_] |531| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 534,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 534 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 535,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$296, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$296, DW_AT_TI_end_line(0x217)
	.dwattr $C$DW$296, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$296

	.sect	".text"
	.clink
	.global	_DMACH6TransferConfig

$C$DW$304	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$304, DW_AT_name("DMACH6TransferConfig")
	.dwattr $C$DW$304, DW_AT_low_pc(_DMACH6TransferConfig)
	.dwattr $C$DW$304, DW_AT_high_pc(0x00)
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_DMACH6TransferConfig")
	.dwattr $C$DW$304, DW_AT_external
	.dwattr $C$DW$304, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$304, DW_AT_TI_begin_line(0x219)
	.dwattr $C$DW$304, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$304, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 538,column 1,is_stmt,address _DMACH6TransferConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH6TransferConfig
$C$DW$305	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$305, DW_AT_name("tsize")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$305, DW_AT_location[DW_OP_reg0]

$C$DW$306	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$306, DW_AT_name("srctstep")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$306, DW_AT_location[DW_OP_reg1]

$C$DW$307	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$307, DW_AT_name("deststep")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$307, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 537 | void DMACH6TransferConfig(Uint16 tsize, int16 srctstep, int16 deststep)
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH6TransferConfig         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH6TransferConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tsize
$C$DW$308	.dwtag  DW_TAG_variable
	.dwattr $C$DW$308, DW_AT_name("tsize")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_tsize")
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$308, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srctstep
$C$DW$309	.dwtag  DW_TAG_variable
	.dwattr $C$DW$309, DW_AT_name("srctstep")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_srctstep")
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deststep
$C$DW$310	.dwtag  DW_TAG_variable
	.dwattr $C$DW$310, DW_AT_name("deststep")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_deststep")
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$310, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 539,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | EALLOW;                                                                
; 541 | // Set up TRANSFER registers:                                          
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 542,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | DmaRegs.CH6.TRANSFER_SIZE = tsize;                  // Number of bursts
;     |  per transfer, DMA interrupt will occur after completed transfer       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+198      ; [CPU_U] 
        MOV       @_DmaRegs+198,AL      ; [CPU_] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 543,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | DmaRegs.CH6.SRC_TRANSFER_STEP = srctstep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+200,AH      ; [CPU_] |543| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 544,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | DmaRegs.CH6.DST_TRANSFER_STEP = deststep;                       // TRAN
;     | SFER_STEP is ignored when WRAP occurs                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+201,AR4     ; [CPU_] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 546,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 547,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$311	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$311, DW_AT_low_pc(0x00)
	.dwattr $C$DW$311, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$304, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$304, DW_AT_TI_end_line(0x223)
	.dwattr $C$DW$304, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$304

	.sect	".text"
	.clink
	.global	_DMACH6WrapConfig

$C$DW$312	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$312, DW_AT_name("DMACH6WrapConfig")
	.dwattr $C$DW$312, DW_AT_low_pc(_DMACH6WrapConfig)
	.dwattr $C$DW$312, DW_AT_high_pc(0x00)
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_DMACH6WrapConfig")
	.dwattr $C$DW$312, DW_AT_external
	.dwattr $C$DW$312, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$312, DW_AT_TI_begin_line(0x225)
	.dwattr $C$DW$312, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$312, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 550,column 1,is_stmt,address _DMACH6WrapConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH6WrapConfig
$C$DW$313	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$313, DW_AT_name("srcwsize")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$313, DW_AT_location[DW_OP_reg0]

$C$DW$314	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$314, DW_AT_name("srcwstep")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$314, DW_AT_location[DW_OP_reg1]

$C$DW$315	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$315, DW_AT_name("deswsize")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_reg12]

$C$DW$316	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$316, DW_AT_name("deswstep")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 549 | void DMACH6WrapConfig(Uint16 srcwsize, int16 srcwstep, Uint16 deswsize,
;     |  int16 deswstep)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH6WrapConfig             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH6WrapConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _srcwsize
$C$DW$317	.dwtag  DW_TAG_variable
	.dwattr $C$DW$317, DW_AT_name("srcwsize")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_srcwsize")
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$317, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _srcwstep
$C$DW$318	.dwtag  DW_TAG_variable
	.dwattr $C$DW$318, DW_AT_name("srcwstep")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_srcwstep")
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$318, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _deswsize
$C$DW$319	.dwtag  DW_TAG_variable
	.dwattr $C$DW$319, DW_AT_name("deswsize")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_deswsize")
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$319, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _deswstep
$C$DW$320	.dwtag  DW_TAG_variable
	.dwattr $C$DW$320, DW_AT_name("deswstep")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_deswstep")
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$320, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 551,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 551 | EALLOW;                                                                
; 553 |         // Set up WRAP registers:                                      
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 554,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 554 | DmaRegs.CH6.SRC_WRAP_SIZE = srcwsize;                           // Wrap
;     |  source address after N bursts                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+202      ; [CPU_U] 
        MOV       @_DmaRegs+202,AL      ; [CPU_] |554| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 555,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 555 | DmaRegs.CH6.SRC_WRAP_STEP = srcwstep;                           // Step
;     |  for source wrap                                                       
;----------------------------------------------------------------------
        MOV       @_DmaRegs+204,AH      ; [CPU_] |555| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 557,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 557 | DmaRegs.CH6.DST_WRAP_SIZE = deswsize;                           // Wrap
;     |  destination address after N bursts                                    
;----------------------------------------------------------------------
        MOV       @_DmaRegs+205,AR4     ; [CPU_] |557| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 558,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 558 | DmaRegs.CH6.DST_WRAP_STEP = deswstep;                           // Step
;     |  for destination wrap                                                  
;----------------------------------------------------------------------
        MOV       @_DmaRegs+207,AR5     ; [CPU_] |558| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 560,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 560 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 561,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$312, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$312, DW_AT_TI_end_line(0x231)
	.dwattr $C$DW$312, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$312

	.sect	".text"
	.clink
	.global	_DMACH6ModeConfig

$C$DW$322	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$322, DW_AT_name("DMACH6ModeConfig")
	.dwattr $C$DW$322, DW_AT_low_pc(_DMACH6ModeConfig)
	.dwattr $C$DW$322, DW_AT_high_pc(0x00)
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_DMACH6ModeConfig")
	.dwattr $C$DW$322, DW_AT_external
	.dwattr $C$DW$322, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$322, DW_AT_TI_begin_line(0x234)
	.dwattr $C$DW$322, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$322, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 565,column 1,is_stmt,address _DMACH6ModeConfig,isa 0

	.dwfde $C$DW$CIE, _DMACH6ModeConfig
$C$DW$323	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$323, DW_AT_name("persel")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_persel")
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$323, DW_AT_location[DW_OP_reg0]

$C$DW$324	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$324, DW_AT_name("perinte")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$324, DW_AT_location[DW_OP_reg1]

$C$DW$325	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$325, DW_AT_name("oneshot")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$325, DW_AT_location[DW_OP_reg12]

$C$DW$326	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$326, DW_AT_name("cont")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$326, DW_AT_location[DW_OP_reg14]

$C$DW$327	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$327, DW_AT_name("synce")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$327, DW_AT_location[DW_OP_breg20 -7]

$C$DW$328	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$328, DW_AT_name("syncsel")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$328, DW_AT_location[DW_OP_breg20 -8]

$C$DW$329	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$329, DW_AT_name("ovrinte")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$329, DW_AT_location[DW_OP_breg20 -9]

$C$DW$330	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$330, DW_AT_name("datasize")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$330, DW_AT_location[DW_OP_breg20 -10]

$C$DW$331	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$331, DW_AT_name("chintmode")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$331, DW_AT_location[DW_OP_breg20 -11]

$C$DW$332	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$332, DW_AT_name("chinte")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$332, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 564 | void DMACH6ModeConfig(Uint16 persel, Uint16 perinte, Uint16 oneshot, Ui
;     | nt16 cont, Uint16 synce, Uint16 syncsel, Uint16 ovrinte, Uint16 datasiz
;     | e, Uint16 chintmode, Uint16 chinte)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH6ModeConfig             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DMACH6ModeConfig:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _perinte
$C$DW$333	.dwtag  DW_TAG_variable
	.dwattr $C$DW$333, DW_AT_name("perinte")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_perinte")
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$333, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _oneshot
$C$DW$334	.dwtag  DW_TAG_variable
	.dwattr $C$DW$334, DW_AT_name("oneshot")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_oneshot")
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$334, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _cont
$C$DW$335	.dwtag  DW_TAG_variable
	.dwattr $C$DW$335, DW_AT_name("cont")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_cont")
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$335, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _synce
$C$DW$336	.dwtag  DW_TAG_variable
	.dwattr $C$DW$336, DW_AT_name("synce")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_synce")
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$336, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _syncsel
$C$DW$337	.dwtag  DW_TAG_variable
	.dwattr $C$DW$337, DW_AT_name("syncsel")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_syncsel")
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$337, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _ovrinte
$C$DW$338	.dwtag  DW_TAG_variable
	.dwattr $C$DW$338, DW_AT_name("ovrinte")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_ovrinte")
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$338, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _datasize
$C$DW$339	.dwtag  DW_TAG_variable
	.dwattr $C$DW$339, DW_AT_name("datasize")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_datasize")
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$339, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _chintmode
$C$DW$340	.dwtag  DW_TAG_variable
	.dwattr $C$DW$340, DW_AT_name("chintmode")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_chintmode")
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$340, DW_AT_location[DW_OP_reg16]

;* T     assigned to _chinte
$C$DW$341	.dwtag  DW_TAG_variable
	.dwattr $C$DW$341, DW_AT_name("chinte")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_chinte")
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$341, DW_AT_location[DW_OP_reg22]

        MOVZ      AR2,AH                ; [CPU_] |565| 
        MOV       T,*-SP[12]            ; [CPU_] |565| 
        MOVZ      AR6,*-SP[11]          ; [CPU_] |565| 
        MOVZ      AR7,*-SP[10]          ; [CPU_] |565| 
        MOV       PL,*-SP[9]            ; [CPU_] |565| 
        MOV       PH,*-SP[8]            ; [CPU_] |565| 
        MOVZ      AR0,*-SP[7]           ; [CPU_] |565| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 566,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | EALLOW;                                                                
; 568 |         // Set up MODE Register:                                       
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 569,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | DmaRegs.CH6.MODE.bit.PERINTSEL = persel;            // Passed DMA chann
;     | el as peripheral interrupt source                                      
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+192      ; [CPU_U] 
        ANDB      AL,#31                ; [CPU_] |569| 
        AND       AH,@_DmaRegs+192,#0xffe0 ; [CPU_] |569| 
        OR        AL,AH                 ; [CPU_] |569| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |569| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 570,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | DmaRegs.CH6.MODE.bit.PERINTE = perinte;         // Peripheral interrupt
;     |  enable                                                                
;----------------------------------------------------------------------
        AND       AL,AR2,#0x0001        ; [CPU_] |570| 
        AND       AH,@_DmaRegs+192,#0xfeff ; [CPU_] |570| 
        LSL       AL,8                  ; [CPU_] |570| 
        OR        AL,AH                 ; [CPU_] |570| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | DmaRegs.CH6.MODE.bit.ONESHOT = oneshot;         // Oneshot enable      
;----------------------------------------------------------------------
        AND       AL,AR4,#0x0001        ; [CPU_] |571| 
        LSL       AL,10                 ; [CPU_] |571| 
        AND       AH,@_DmaRegs+192,#0xfbff ; [CPU_] |571| 
        OR        AL,AH                 ; [CPU_] |571| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 572,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | DmaRegs.CH6.MODE.bit.CONTINUOUS = cont;                 // Continous en
;     | able                                                                   
;----------------------------------------------------------------------
        AND       AL,AR5,#0x0001        ; [CPU_] |572| 
        LSL       AL,11                 ; [CPU_] |572| 
        AND       AH,@_DmaRegs+192,#0xf7ff ; [CPU_] |572| 
        OR        AL,AH                 ; [CPU_] |572| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 573,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | DmaRegs.CH6.MODE.bit.SYNCE = synce;             // Peripheral sync enab
;     | le/disable                                                             
;----------------------------------------------------------------------
        AND       AL,AR0,#0x0001        ; [CPU_] |573| 
        LSL       AL,12                 ; [CPU_] |573| 
        AND       AH,@_DmaRegs+192,#0xefff ; [CPU_] |573| 
        OR        AL,AH                 ; [CPU_] |573| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |573| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | DmaRegs.CH6.MODE.bit.SYNCSEL = syncsel;         // Sync effects source
;     | or destination                                                         
;----------------------------------------------------------------------
        AND       AL,PH,#0x0001         ; [CPU_] |574| 
        LSL       AL,13                 ; [CPU_] |574| 
        AND       AH,@_DmaRegs+192,#0xdfff ; [CPU_] |574| 
        OR        AL,AH                 ; [CPU_] |574| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 575,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | DmaRegs.CH6.MODE.bit.OVRINTE = ovrinte;         // Enable/disable the o
;     | verflow interrupt                                                      
;----------------------------------------------------------------------
        AND       AL,PL,#0x0001         ; [CPU_] |575| 
        LSL       AL,7                  ; [CPU_] |575| 
        AND       AH,@_DmaRegs+192,#0xff7f ; [CPU_] |575| 
        OR        AL,AH                 ; [CPU_] |575| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |575| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 576,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | DmaRegs.CH6.MODE.bit.DATASIZE = datasize;       // 16-bit/32-bit data s
;     | ize transfers                                                          
;----------------------------------------------------------------------
        AND       AH,AR7,#0x0001        ; [CPU_] |576| 
        LSL       AH,14                 ; [CPU_] |576| 
        AND       AL,@_DmaRegs+192,#0xbfff ; [CPU_] |576| 
        OR        AH,AL                 ; [CPU_] |576| 
        MOV       @_DmaRegs+192,AH      ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 577,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | DmaRegs.CH6.MODE.bit.CHINTMODE = chintmode;             // Generate int
;     | errupt to CPU at beginning/end of transfer                             
;----------------------------------------------------------------------
        AND       AL,AR6,#0x0001        ; [CPU_] |577| 
        LSL       AL,9                  ; [CPU_] |577| 
        AND       AH,@_DmaRegs+192,#0xfdff ; [CPU_] |577| 
        OR        AL,AH                 ; [CPU_] |577| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |577| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 578,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | DmaRegs.CH6.MODE.bit.CHINTE = chinte;           // Channel Interrupt to
;     |  CPU enable                                                            
; 580 | // Clear any spurious flags:                                           
;----------------------------------------------------------------------
        AND       AL,@_DmaRegs+192,#0x7fff ; [CPU_] |578| 
        MOVZ      AR6,AL                ; [CPU_] |578| 
        MOV       ACC,T << #15          ; [CPU_] |578| 
        OR        AL,AR6                ; [CPU_] |578| 
        MOV       @_DmaRegs+192,AL      ; [CPU_] |578| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 581,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 581 | DmaRegs.CH6.CONTROL.bit.PERINTCLR = 1;                  // Clear any sp
;     | urious interrupt flags                                                 
;----------------------------------------------------------------------
        OR        @_DmaRegs+193,#0x0010 ; [CPU_] |581| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 582,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 582 | DmaRegs.CH6.CONTROL.bit.SYNCCLR = 1;                    // Clear any sp
;     | urious sync flags                                                      
;----------------------------------------------------------------------
        OR        @_DmaRegs+193,#0x0040 ; [CPU_] |582| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 583,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 583 | DmaRegs.CH6.CONTROL.bit.ERRCLR = 1;             // Clear any spurious s
;     | ync error flags                                                        
; 585 | // ²»ÐèÒªÖÐ¶Ï                                                          
; 586 | // Initialize PIE vector for CPU interrupt:                            
; 587 | //PieCtrlRegs.PIEIER7.bit.INTx6 = 1;              // Enable DMA CH6 int
;     | errupt in PIE                                                          
;----------------------------------------------------------------------
        OR        @_DmaRegs+193,#0x0080 ; [CPU_] |583| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 590,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$342	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$342, DW_AT_low_pc(0x00)
	.dwattr $C$DW$342, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$322, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$322, DW_AT_TI_end_line(0x24e)
	.dwattr $C$DW$322, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$322

	.sect	".text"
	.clink
	.global	_StartDMACH6

$C$DW$343	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$343, DW_AT_name("StartDMACH6")
	.dwattr $C$DW$343, DW_AT_low_pc(_StartDMACH6)
	.dwattr $C$DW$343, DW_AT_high_pc(0x00)
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_StartDMACH6")
	.dwattr $C$DW$343, DW_AT_external
	.dwattr $C$DW$343, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$343, DW_AT_TI_begin_line(0x251)
	.dwattr $C$DW$343, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$343, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 594,column 1,is_stmt,address _StartDMACH6,isa 0

	.dwfde $C$DW$CIE, _StartDMACH6
;----------------------------------------------------------------------
; 593 | void StartDMACH6(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartDMACH6                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartDMACH6:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 595,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 595 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 596,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 596 | DmaRegs.CH6.CONTROL.bit.RUN = 1;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+193      ; [CPU_U] 
        OR        @_DmaRegs+193,#0x0001 ; [CPU_] |596| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 597,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 597 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 598,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$344	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$344, DW_AT_low_pc(0x00)
	.dwattr $C$DW$344, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$343, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$343, DW_AT_TI_end_line(0x256)
	.dwattr $C$DW$343, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$343

	.sect	".text"
	.clink
	.global	_DMACH2_DataCpy_ini

$C$DW$345	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$345, DW_AT_name("DMACH2_DataCpy_ini")
	.dwattr $C$DW$345, DW_AT_low_pc(_DMACH2_DataCpy_ini)
	.dwattr $C$DW$345, DW_AT_high_pc(0x00)
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_DMACH2_DataCpy_ini")
	.dwattr $C$DW$345, DW_AT_external
	.dwattr $C$DW$345, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$345, DW_AT_TI_begin_line(0x261)
	.dwattr $C$DW$345, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$345, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 610,column 1,is_stmt,address _DMACH2_DataCpy_ini,isa 0

	.dwfde $C$DW$CIE, _DMACH2_DataCpy_ini
;----------------------------------------------------------------------
; 609 | void DMACH2_DataCpy_ini(void)  // Î´ÓÃ£¬ º¯ÊýÎ´Æô¶¯ ÏÔÊ¾ ÓÃ.  ÅäÖÃ DMA2
;     |  Îª SCIA Í¨ÐÅ ´«ËÍ , Ã¿´Î ´«ËÍ 8 ¸ö 16bit                              
; 611 | volatile Uint16 *DMADest;                                              
; 612 | volatile Uint16 *DMASource;                                            
; 613 | //int i;                                                               
; 616 | int bufsize = 20;       //sizeof(bufferqueue); // 314 Àà ÐÍ , ÐèºË¶Ô ³ß
;     | ´ç Îª 16bit µÄÕûÊý±¶                                                   
; 618 | // Configure DMA Channel                                               
; 619 | DMADest   = (volatile Uint16 *)&SciaRx_main;              //  Point DMA
;     |  destination to the beginning of the array                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH2_DataCpy_ini           FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH2_DataCpy_ini:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _DMADest
$C$DW$346	.dwtag  DW_TAG_variable
	.dwattr $C$DW$346, DW_AT_name("DMADest")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_DMADest")
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$346, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 620,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 620 | DMASource = (volatile Uint16 *)&SciaRx_interrupt.receiveBuf[SciaRx_inte
;     | rrupt.pHead];    //Point DMA source to ADC result register base        
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRx_interrupt ; [CPU_U] 
        MOV       T,@_SciaRx_interrupt  ; [CPU_] |620| 
        MOVL      XAR5,#_SciaRx_interrupt+2 ; [CPU_U] |620| 
        MPYB      ACC,T,#10             ; [CPU_] |620| 
        ADDL      XAR5,ACC              ; [CPU_] |620| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 621,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 621 | DMACH2AddrConfig(DMADest,DMASource);                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_SciaRx_main    ; [CPU_U] |621| 
$C$DW$347	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$347, DW_AT_low_pc(0x00)
	.dwattr $C$DW$347, DW_AT_name("_DMACH2AddrConfig")
	.dwattr $C$DW$347, DW_AT_TI_call

        LCR       #_DMACH2AddrConfig    ; [CPU_] |621| 
        ; call occurs [#_DMACH2AddrConfig] ; [] |621| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 622,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 622 | DMACH2BurstConfig(1,1,1); //×î´ó32¸ö16bit»ò 16¸ö 32bit, burst ÊÇ 1 ¸ö 3
;     | 2bit,Ã¿¸ö burst  srcaddr+=1, desaddr+=1, Ò»¸ö burst Ò»¸ö ´¥·¢          
; 623 | //DMACH2BurstConfig(0,2,2); //×î´ó32¸ö16bit»ò 16¸ö 32bit, burst ÊÇ 1 ¸ö
;     |  32bit,Ã¿¸ö burst  srcaddr+=1, desaddr+=1, Ò»¸ö burst Ò»¸ö ´¥·¢        
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |622| 
        MOVB      AH,#1                 ; [CPU_] |622| 
        MOVB      XAR4,#1               ; [CPU_] |622| 
$C$DW$348	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$348, DW_AT_low_pc(0x00)
	.dwattr $C$DW$348, DW_AT_name("_DMACH2BurstConfig")
	.dwattr $C$DW$348, DW_AT_TI_call

        LCR       #_DMACH2BurstConfig   ; [CPU_] |622| 
        ; call occurs [#_DMACH2BurstConfig] ; [] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 624,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | DMACH2TransferConfig(bufsize/2,1,1); //  Ã¿´Î srcaddr+=1  desaddr+=1   
; 625 | //DMACH2TransferConfig(bufsize/2-1,2,2); // bufsize/2 ¸ö burst ²úÉúÖÐ¶Ï
;     |  , Ã¿´Î srcaddr+=1  desaddr+=1                                         
;----------------------------------------------------------------------
        MOVB      AH,#20                ; [CPU_] |624| 
        MOV       AL,AH                 ; [CPU_] |624| 
        MOVB      XAR4,#1               ; [CPU_] |624| 
        LSR       AL,15                 ; [CPU_] |624| 
        ADD       AL,AH                 ; [CPU_] |624| 
        ASR       AL,1                  ; [CPU_] |624| 
        MOVB      AH,#1                 ; [CPU_] |624| 
$C$DW$349	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$349, DW_AT_low_pc(0x00)
	.dwattr $C$DW$349, DW_AT_name("_DMACH2TransferConfig")
	.dwattr $C$DW$349, DW_AT_TI_call

        LCR       #_DMACH2TransferConfig ; [CPU_] |624| 
        ; call occurs [#_DMACH2TransferConfig] ; [] |624| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 626,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | DMACH2WrapConfig(0xFFFF,0,0xFFFF,0);  //  Ã¿ 1 burst ,srcaddr_beg Ô´  µ
;     | ØÖ·»ØÆôÊ¼µã.                                                           
; 627 |                                                         //  Ã¿ 1 burst
;     | ,desaddr_beg Ä¿±êµØÖ·»ØÆôÊ¼µã.                                         
; 628 | // ²ÉÓÃ PERINTFRC ´¥·¢, ÔÊÐíÖÐ¶Ï, µ¥Âö³å, ·ÇÁ¬Ðø, ½ûÖ¹Í¬²½,Ô´Í¬²½,½ûÖ¹Ò
;     | ç³öÖÐ¶Ï, 32 Î»Êý,Î² CPU ÖÐ¶Ï, CPU ÖÐ¶ÏÔÊÐí .                           
; 629 | // µ¥Âö³å: Ò»¸öÂö³å   ´«ËÍ burst * Transfer µÄ×Ö½ÚÊý                   
; 630 | // ÎÞÍâ²¿´¥·¢, ²ÉÓÃ CH2.CONTROL.PERINTFRC ÆÈÊ¹ DMA ·¢Éú                
; 631 | // µ¥´Î, ·ÇÁ¬Ðø, 16bits ·½Ê½, »á²úÉú ÖÐ¶Ï±êÖ¾                          
;----------------------------------------------------------------------
        MOV       AL,#65535             ; [CPU_] |626| 
        MOVB      AH,#0                 ; [CPU_] |626| 
        MOVL      XAR4,#65535           ; [CPU_] |626| 
        MOVB      XAR5,#0               ; [CPU_] |626| 
$C$DW$350	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$350, DW_AT_low_pc(0x00)
	.dwattr $C$DW$350, DW_AT_name("_DMACH2WrapConfig")
	.dwattr $C$DW$350, DW_AT_TI_call

        LCR       #_DMACH2WrapConfig    ; [CPU_] |626| 
        ; call occurs [#_DMACH2WrapConfig] ; [] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 632,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | DMACH2ModeConfig(0,PERINT_ENABLE,ONESHOT_ENABLE,CONT_DISABLE,SYNC_DISAB
;     | LE,SYNC_SRC,OVRFLOW_DISABLE,SIXTEEN_BIT,CHINT_END,CHINT_ENABLE);       
; 633 | //---- ²»ÓÃÖÐ¶Ï ------ÒÔÏÂ ÓÃÓÚ ÑéÖ¤  ÕýÈ·ÐÔ , DMACH1Transfer tsize ´Îº
;     | óÖÐ¶Ï                                                                  
; 634 | //PieCtrlRegs.PIEIER7.bit.INTx2 = 1;       // To generate CH2DMA succee
;     | d flag        //  Enable DMA CH2 interrupt in PIE                      
; 636 | //---- start DMA -----------                                           
; 637 | //StartDMACH2();                // Æô¶¯ DMA                            
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |632| 
        MOV       *-SP[2],#0            ; [CPU_] |632| 
        MOVB      AL,#0                 ; [CPU_] |632| 
        MOVB      XAR4,#1               ; [CPU_] |632| 
        MOVB      XAR5,#0               ; [CPU_] |632| 
        MOVB      AH,#1                 ; [CPU_] |632| 
        MOV       *-SP[3],#0            ; [CPU_] |632| 
        MOV       *-SP[4],#0            ; [CPU_] |632| 
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |632| 
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |632| 
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_name("_DMACH2ModeConfig")
	.dwattr $C$DW$351, DW_AT_TI_call

        LCR       #_DMACH2ModeConfig    ; [CPU_] |632| 
        ; call occurs [#_DMACH2ModeConfig] ; [] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 640,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$352	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$352, DW_AT_low_pc(0x00)
	.dwattr $C$DW$352, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$345, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$345, DW_AT_TI_end_line(0x280)
	.dwattr $C$DW$345, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$345

	.sect	".text"
	.clink
	.global	_DMACH3_DataCpy_ini

$C$DW$353	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$353, DW_AT_name("DMACH3_DataCpy_ini")
	.dwattr $C$DW$353, DW_AT_low_pc(_DMACH3_DataCpy_ini)
	.dwattr $C$DW$353, DW_AT_high_pc(0x00)
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_DMACH3_DataCpy_ini")
	.dwattr $C$DW$353, DW_AT_external
	.dwattr $C$DW$353, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$353, DW_AT_TI_begin_line(0x2a9)
	.dwattr $C$DW$353, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$353, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 682,column 1,is_stmt,address _DMACH3_DataCpy_ini,isa 0

	.dwfde $C$DW$CIE, _DMACH3_DataCpy_ini
;----------------------------------------------------------------------
; 681 | void DMACH3_DataCpy_ini(void)  // Î´Ê¹ÓÃ£¬ ÎÄ¼þ½ÓÊÕ. ÅäÖÃ DMA2 Îª SCIA
;     | Í¨ÐÅ ´«ËÍ , Ã¿´Î ´«ËÍ 8 ¸ö 16bit                                       
; 683 | volatile Uint16 *DMADest;                                              
; 684 | volatile Uint16 *DMASource;                                            
; 686 | // Configure DMA Channel                                               
; 687 | // µØÖ·Óë ´óÐ¡ ËæÒâ, ÒòÎª Ã¿´Îµ÷ÓÃ ¶¼ÐèÒª³õÊ¼»¯                        
; 688 | DMADest   = (volatile Uint16 *)&PlotFileBuf;              //Point DMA d
;     | estination to the beginning of the array                               
; 689 | DMASource = (volatile Uint16 *)&SciaRx_interrupt.receiveBuf[0];    //Po
;     | int DMA source to ADC result register base                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH3_DataCpy_ini           FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH3_DataCpy_ini:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _DMADest
$C$DW$354	.dwtag  DW_TAG_variable
	.dwattr $C$DW$354, DW_AT_name("DMADest")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_DMADest")
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$354, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMASource
$C$DW$355	.dwtag  DW_TAG_variable
	.dwattr $C$DW$355, DW_AT_name("DMASource")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_DMASource")
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$355, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 690,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | DMACH3AddrConfig(DMADest,DMASource);                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_PlotFileBuf    ; [CPU_U] |690| 
        MOVL      XAR5,#_SciaRx_interrupt+2 ; [CPU_U] |690| 
$C$DW$356	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$356, DW_AT_low_pc(0x00)
	.dwattr $C$DW$356, DW_AT_name("_DMACH3AddrConfig")
	.dwattr $C$DW$356, DW_AT_TI_call

        LCR       #_DMACH3AddrConfig    ; [CPU_] |690| 
        ; call occurs [#_DMACH3AddrConfig] ; [] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 691,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 691 | DMACH3BurstConfig(1,1,1); //×î´ó32¸ö16bit»ò 16¸ö 32bit, burst ÊÇ 1 ¸ö 3
;     | 2bit,Ã¿¸ö burst  srcaddr+=1, desaddr+=1, Ò»¸ö burst Ò»¸ö ´¥·¢          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |691| 
        MOVB      AH,#1                 ; [CPU_] |691| 
        MOVB      XAR4,#1               ; [CPU_] |691| 
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_name("_DMACH3BurstConfig")
	.dwattr $C$DW$357, DW_AT_TI_call

        LCR       #_DMACH3BurstConfig   ; [CPU_] |691| 
        ; call occurs [#_DMACH3BurstConfig] ; [] |691| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 692,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | DMACH3TransferConfig(100,1,1); // bufsize/2 ¸ö burst ²úÉúÖÐ¶Ï , Ã¿´Î sr
;     | caddr+=1  desaddr+=1                                                   
; 693 | //-------------------------                                            
;----------------------------------------------------------------------
        MOVB      AL,#100               ; [CPU_] |692| 
        MOVB      XAR4,#1               ; [CPU_] |692| 
        MOVB      AH,#1                 ; [CPU_] |692| 
$C$DW$358	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$358, DW_AT_low_pc(0x00)
	.dwattr $C$DW$358, DW_AT_name("_DMACH3TransferConfig")
	.dwattr $C$DW$358, DW_AT_TI_call

        LCR       #_DMACH3TransferConfig ; [CPU_] |692| 
        ; call occurs [#_DMACH3TransferConfig] ; [] |692| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 694,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 694 | DMACH3WrapConfig(0xFFFF,0,0xFFFF,0);  //  Ã¿ 1 burst ,srcaddr_beg Ô´  µ
;     | ØÖ·»ØÆôÊ¼µã.                                                           
; 695 |                                                         //  Ã¿ 1 burst
;     | ,desaddr_beg Ä¿±êµØÖ·»ØÆôÊ¼µã.                                         
; 696 | // ²ÉÓÃ PERINTFRC ´¥·¢, ÔÊÐíÖÐ¶Ï, µ¥Âö³å, ·ÇÁ¬Ðø, ½ûÖ¹Í¬²½,Ô´Í¬²½,½ûÖ¹Ò
;     | ç³öÖÐ¶Ï, 32 Î»Êý,Î² CPU ÖÐ¶Ï, CPU ÖÐ¶ÏÔÊÐí .                           
; 697 | // µ¥Âö³å: Ò»¸öÂö³å   ´«ËÍ burst * Transfer µÄ×Ö½ÚÊý                   
; 698 | // ÎÞÍâ²¿´¥·¢, ²ÉÓÃ CH2.CONTROL.PERINTFRC ÆÈÊ¹ DMA ·¢Éú                
; 699 | // µ¥´Î, ·ÇÁ¬Ðø, 16bits ·½Ê½, »á²úÉú ÖÐ¶Ï±êÖ¾                          
;----------------------------------------------------------------------
        MOV       AL,#65535             ; [CPU_] |694| 
        MOVB      XAR5,#0               ; [CPU_] |694| 
        MOVB      AH,#0                 ; [CPU_] |694| 
        MOVL      XAR4,#65535           ; [CPU_] |694| 
$C$DW$359	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$359, DW_AT_low_pc(0x00)
	.dwattr $C$DW$359, DW_AT_name("_DMACH3WrapConfig")
	.dwattr $C$DW$359, DW_AT_TI_call

        LCR       #_DMACH3WrapConfig    ; [CPU_] |694| 
        ; call occurs [#_DMACH3WrapConfig] ; [] |694| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 700,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 700 | DMACH3ModeConfig(0,PERINT_ENABLE,ONESHOT_ENABLE,CONT_DISABLE,SYNC_DISAB
;     | LE,SYNC_SRC,OVRFLOW_DISABLE,SIXTEEN_BIT,CHINT_END,CHINT_ENABLE);       
; 701 | //--- ²»ÐèÒªÖÐ¶Ï ----- ÒÔÏÂ ÓÃÓÚ ÑéÖ¤ AD ²ÉÑù ÆµÂÊ , DMACH1Transfer tsi
;     | ze ´ÎºóÖÐ¶Ï                                                            
; 702 | //PieCtrlRegs.PIEIER7.bit.INTx3 = 1;       // To generate CH2DMA succee
;     | d flag        //  Enable DMA CH2 interrupt in PIE                      
; 704 | //---- start DMA -----------                                           
; 705 | //StartDMACH3();                // Æô¶¯ DMA                            
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |700| 
        MOV       *-SP[2],#0            ; [CPU_] |700| 
        MOVB      AL,#0                 ; [CPU_] |700| 
        MOVB      XAR4,#1               ; [CPU_] |700| 
        MOVB      XAR5,#0               ; [CPU_] |700| 
        MOVB      AH,#1                 ; [CPU_] |700| 
        MOV       *-SP[3],#0            ; [CPU_] |700| 
        MOV       *-SP[4],#0            ; [CPU_] |700| 
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |700| 
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |700| 
$C$DW$360	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$360, DW_AT_low_pc(0x00)
	.dwattr $C$DW$360, DW_AT_name("_DMACH3ModeConfig")
	.dwattr $C$DW$360, DW_AT_TI_call

        LCR       #_DMACH3ModeConfig    ; [CPU_] |700| 
        ; call occurs [#_DMACH3ModeConfig] ; [] |700| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 708,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$361	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$361, DW_AT_low_pc(0x00)
	.dwattr $C$DW$361, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$353, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$353, DW_AT_TI_end_line(0x2c4)
	.dwattr $C$DW$353, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$353

	.sect	".text"
	.clink
	.global	_WriteFiledataToSaram

$C$DW$362	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$362, DW_AT_name("WriteFiledataToSaram")
	.dwattr $C$DW$362, DW_AT_low_pc(_WriteFiledataToSaram)
	.dwattr $C$DW$362, DW_AT_high_pc(0x00)
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_WriteFiledataToSaram")
	.dwattr $C$DW$362, DW_AT_external
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$362, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$362, DW_AT_TI_begin_line(0x2c6)
	.dwattr $C$DW$362, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$362, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 711,column 1,is_stmt,address _WriteFiledataToSaram,isa 0

	.dwfde $C$DW$CIE, _WriteFiledataToSaram
$C$DW$363	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$363, DW_AT_name("src")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_src")
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$363, DW_AT_location[DW_OP_reg12]

$C$DW$364	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$364, DW_AT_name("tar")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_tar")
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$364, DW_AT_location[DW_OP_reg14]

$C$DW$365	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$365, DW_AT_name("len")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$365, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 710 | int WriteFiledataToSaram(char *src,char *tar,Uint16 len) // DMA3 Ð´Èë Ê
;     | ý¾Ý µ½ Íâ´æ, SARAM                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteFiledataToSaram         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_WriteFiledataToSaram:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _src
$C$DW$366	.dwtag  DW_TAG_variable
	.dwattr $C$DW$366, DW_AT_name("src")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_src")
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _tar
$C$DW$367	.dwtag  DW_TAG_variable
	.dwattr $C$DW$367, DW_AT_name("tar")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_tar")
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$367, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _DMADest
$C$DW$368	.dwtag  DW_TAG_variable
	.dwattr $C$DW$368, DW_AT_name("DMADest")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_DMADest")
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$368, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _DMASource
$C$DW$369	.dwtag  DW_TAG_variable
	.dwattr $C$DW$369, DW_AT_name("DMASource")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_DMASource")
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$369, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 712 | CPU_SR_ALLOC();                                                        
; 714 | volatile Uint16 *DMADest;                                              
; 715 | volatile Uint16 *DMASource;                                            
; 716 | //int i;                                                               
; 718 | //for(i=0;i<350;i++)  // ²âÊÔ ÑéÖ¤ ÓÃ                                  
; 719 | //{                                                                    
; 720 | //      tar[i] = 's';                                                  
; 721 | //}                                                                    
; 723 | // Configure DMA Channel                                               
; 724 | // µØÖ·Óë ´óÐ¡ ËæÒâ, ÒòÎª Ã¿´Îµ÷ÓÃ ¶¼ÐèÒª³õÊ¼»¯                        
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 725,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 725 | DMADest   = (volatile Uint16 *)tar;              //Point DMA destinatio
;     | n to the beginning of the array                                        
;----------------------------------------------------------------------
        MOVL      XAR6,XAR5             ; [CPU_] |725| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 726,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 726 | DMASource = (volatile Uint16 *)src;    //Point DMA source to ADC result
;     |  register base                                                         
;----------------------------------------------------------------------
        MOVL      XAR5,XAR4             ; [CPU_] |726| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 727,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 727 | DMACH3AddrConfig(DMADest,DMASource);                                   
;----------------------------------------------------------------------
        MOVL      XAR4,XAR6             ; [CPU_] |727| 
$C$DW$370	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$370, DW_AT_low_pc(0x00)
	.dwattr $C$DW$370, DW_AT_name("_DMACH3AddrConfig")
	.dwattr $C$DW$370, DW_AT_TI_call

        LCR       #_DMACH3AddrConfig    ; [CPU_] |727| 
        ; call occurs [#_DMACH3AddrConfig] ; [] |727| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 728,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 728 | DMACH3TransferConfig(len/2,1,1); // ×î¶à¶à´« 1 ¸ö×Ö½Ú, len+1¸ö burst ²ú
;     | ÉúÖÐ¶Ï , Ã¿´Î srcaddr+=1  desaddr+=1                                   
; 730 | //---- start DMA -----------                                           
;----------------------------------------------------------------------
        LSR       AL,1                  ; [CPU_] |728| 
        MOVB      AH,#1                 ; [CPU_] |728| 
        MOVB      XAR4,#1               ; [CPU_] |728| 
$C$DW$371	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$371, DW_AT_low_pc(0x00)
	.dwattr $C$DW$371, DW_AT_name("_DMACH3TransferConfig")
	.dwattr $C$DW$371, DW_AT_TI_call

        LCR       #_DMACH3TransferConfig ; [CPU_] |728| 
        ; call occurs [#_DMACH3TransferConfig] ; [] |728| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 731,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 731 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$372	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$372, DW_AT_low_pc(0x00)
	.dwattr $C$DW$372, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$372, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |731| 
        ; call occurs [#_CPU_SR_Save] ; [] |731| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 732,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 732 | DMA3Finish = 0;  // Çå                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_DMA3Finish       ; [CPU_U] 
        MOV       @_DMA3Finish,#0       ; [CPU_] |732| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 733,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 733 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$373	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$373, DW_AT_low_pc(0x00)
	.dwattr $C$DW$373, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$373, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |733| 
        ; call occurs [#_CPU_SR_Restore] ; [] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 734,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 734 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 735,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 735 | DmaRegs.CH3.CONTROL.bit.RUN = 1;                // ×¼±¸ CH2 DMA Í¨µÀ //
;     |  ×¼±¸ DMA                                                              
;----------------------------------------------------------------------
        MOVW      DP,#_DmaRegs+97       ; [CPU_U] 
        OR        @_DmaRegs+97,#0x0001  ; [CPU_] |735| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 736,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | DmaRegs.CH3.CONTROL.bit.PERINTFRC = 1; // Èí¼þÆô¶¯                     
;----------------------------------------------------------------------
        OR        @_DmaRegs+97,#0x0008  ; [CPU_] |736| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 737,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | EDIS;                                                                  
; 738 | //i = 0;                                                               
; 739 | //while(!DMA3Finish)                                                   
; 740 | //{                                                                    
; 741 | //      if(i++ > 400)   // DMA ³ö´í                                    
; 742 | //      {                                                              
; 743 | //              printf("\n DMA_ERROR. ");                              
; 744 | //              DMACH3_DataCpy_ini();  // ¸´Î»                         
; 745 | //              return 0;                                              
; 746 | //      }                                                              
; 747 | //}                                                                    
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 748,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 748 | return 1;  // ³É¹¦                                                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |748| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 750,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$374	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$374, DW_AT_low_pc(0x00)
	.dwattr $C$DW$374, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$362, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$362, DW_AT_TI_end_line(0x2ee)
	.dwattr $C$DW$362, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$362

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_local_DINTCH2_ISR

$C$DW$375	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$375, DW_AT_name("local_DINTCH2_ISR")
	.dwattr $C$DW$375, DW_AT_low_pc(_local_DINTCH2_ISR)
	.dwattr $C$DW$375, DW_AT_high_pc(0x00)
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_local_DINTCH2_ISR")
	.dwattr $C$DW$375, DW_AT_external
	.dwattr $C$DW$375, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$375, DW_AT_TI_begin_line(0x2f1)
	.dwattr $C$DW$375, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$375, DW_AT_TI_interrupt
	.dwattr $C$DW$375, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 754,column 1,is_stmt,address _local_DINTCH2_ISR,isa 0

	.dwfde $C$DW$CIE, _local_DINTCH2_ISR
;----------------------------------------------------------------------
; 753 | interrupt void local_DINTCH2_ISR(void)     //transfer value, DMA Channe
;     | l 2 , µ½ Ö÷»º´æ                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _local_DINTCH2_ISR            FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_local_DINTCH2_ISR:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ASP       ; [CPU_] 
        PUSH      RB                    ; [CPU_] 
	.dwcfi	save_reg_to_mem, 73, 2
	.dwcfi	save_reg_to_mem, 74, 3
	.dwcfi	cfa_offset, -4
        PUSH      AR1H:AR0H             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 5, 4
	.dwcfi	save_reg_to_mem, 7, 5
	.dwcfi	cfa_offset, -6
        MOVL      *SP++,XT              ; [CPU_] 
	.dwcfi	save_reg_to_mem, 21, 6
	.dwcfi	save_reg_to_mem, 22, 7
	.dwcfi	cfa_offset, -8
        MOVL      *SP++,XAR4            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 12, 8
	.dwcfi	save_reg_to_mem, 13, 9
	.dwcfi	cfa_offset, -10
        MOVL      *SP++,XAR5            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 14, 10
	.dwcfi	save_reg_to_mem, 15, 11
	.dwcfi	cfa_offset, -12
        MOVL      *SP++,XAR6            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 16, 12
	.dwcfi	save_reg_to_mem, 17, 13
	.dwcfi	cfa_offset, -14
        MOVL      *SP++,XAR7            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 18, 14
	.dwcfi	save_reg_to_mem, 19, 15
	.dwcfi	cfa_offset, -16
        MOV32     *SP++,STF             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 39, 16
	.dwcfi	save_reg_to_mem, 40, 17
	.dwcfi	cfa_offset, -18
        MOV32     *SP++,R0H             ; [CPU_] 
        MOV32     *SP++,R1H             ; [CPU_] 
        MOV32     *SP++,R2H             ; [CPU_] 
        MOV32     *SP++,R3H             ; [CPU_] 
        SETFLG    RNDF32=1, RNDF64=1    ; [CPU_] 
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 756,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 756 | BSP_IntEn(BSP_INT_ID_INT7);                                            
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |756| 
$C$DW$376	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$376, DW_AT_low_pc(0x00)
	.dwattr $C$DW$376, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$376, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |756| 
        ; call occurs [#_BSP_IntEn] ; [] |756| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 757,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 757 | DMA2Finish = 1;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_DMA2Finish       ; [CPU_U] 
        MOVB      @_DMA2Finish,#1,UNC   ; [CPU_] |757| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 759,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 759 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP7;                                
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#64,UNC ; [CPU_] |759| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 760,column 1,is_stmt,isa 0
        MOV32     R3H,*--SP             ; [CPU_] 
        MOV32     R2H,*--SP             ; [CPU_] 
        MOV32     R1H,*--SP             ; [CPU_] 
        MOV32     R0H,*--SP             ; [CPU_] 
        MOV32     STF,*--SP             ; [CPU_] 
	.dwcfi	cfa_offset, -16
	.dwcfi	restore_reg, 39
	.dwcfi	restore_reg, 40
        MOVL      XAR7,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -14
	.dwcfi	restore_reg, 18
        MOVL      XAR6,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -12
	.dwcfi	restore_reg, 16
        MOVL      XAR5,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -10
	.dwcfi	restore_reg, 14
        MOVL      XAR4,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -8
	.dwcfi	restore_reg, 12
        MOVL      XT,*--SP              ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 22
	.dwcfi	restore_reg, 21
        POP       AR1H:AR0H             ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 5
	.dwcfi	restore_reg, 7
        POP       RB                    ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 73
	.dwcfi	restore_reg, 74
        NASP      ; [CPU_] 
$C$DW$377	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$377, DW_AT_low_pc(0x00)
	.dwattr $C$DW$377, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$375, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$375, DW_AT_TI_end_line(0x2f8)
	.dwattr $C$DW$375, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$375

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_local_DINTCH3_ISR

$C$DW$378	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$378, DW_AT_name("local_DINTCH3_ISR")
	.dwattr $C$DW$378, DW_AT_low_pc(_local_DINTCH3_ISR)
	.dwattr $C$DW$378, DW_AT_high_pc(0x00)
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_local_DINTCH3_ISR")
	.dwattr $C$DW$378, DW_AT_external
	.dwattr $C$DW$378, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$378, DW_AT_TI_begin_line(0x2fb)
	.dwattr $C$DW$378, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$378, DW_AT_TI_interrupt
	.dwattr $C$DW$378, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 764,column 1,is_stmt,address _local_DINTCH3_ISR,isa 0

	.dwfde $C$DW$CIE, _local_DINTCH3_ISR
;----------------------------------------------------------------------
; 763 | interrupt void local_DINTCH3_ISR(void)     //transfervalue, DMA Channel
;     |  3 , µ½ Ö÷ ´æ, Íâ ´æ                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _local_DINTCH3_ISR            FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_local_DINTCH3_ISR:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ASP       ; [CPU_] 
        PUSH      RB                    ; [CPU_] 
	.dwcfi	save_reg_to_mem, 73, 2
	.dwcfi	save_reg_to_mem, 74, 3
	.dwcfi	cfa_offset, -4
        PUSH      AR1H:AR0H             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 5, 4
	.dwcfi	save_reg_to_mem, 7, 5
	.dwcfi	cfa_offset, -6
        MOVL      *SP++,XT              ; [CPU_] 
	.dwcfi	save_reg_to_mem, 21, 6
	.dwcfi	save_reg_to_mem, 22, 7
	.dwcfi	cfa_offset, -8
        MOVL      *SP++,XAR4            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 12, 8
	.dwcfi	save_reg_to_mem, 13, 9
	.dwcfi	cfa_offset, -10
        MOVL      *SP++,XAR5            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 14, 10
	.dwcfi	save_reg_to_mem, 15, 11
	.dwcfi	cfa_offset, -12
        MOVL      *SP++,XAR6            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 16, 12
	.dwcfi	save_reg_to_mem, 17, 13
	.dwcfi	cfa_offset, -14
        MOVL      *SP++,XAR7            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 18, 14
	.dwcfi	save_reg_to_mem, 19, 15
	.dwcfi	cfa_offset, -16
        MOV32     *SP++,STF             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 39, 16
	.dwcfi	save_reg_to_mem, 40, 17
	.dwcfi	cfa_offset, -18
        MOV32     *SP++,R0H             ; [CPU_] 
        MOV32     *SP++,R1H             ; [CPU_] 
        MOV32     *SP++,R2H             ; [CPU_] 
        MOV32     *SP++,R3H             ; [CPU_] 
        SETFLG    RNDF32=1, RNDF64=1    ; [CPU_] 
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 765,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 765 | BSP_IntEn(BSP_INT_ID_INT7);                                            
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |765| 
$C$DW$379	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$379, DW_AT_low_pc(0x00)
	.dwattr $C$DW$379, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$379, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |765| 
        ; call occurs [#_BSP_IntEn] ; [] |765| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 767,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 767 | DMA3Finish = 1;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_DMA3Finish       ; [CPU_U] 
        MOVB      @_DMA3Finish,#1,UNC   ; [CPU_] |767| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 769,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 769 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP7;                                
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#64,UNC ; [CPU_] |769| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c",line 770,column 1,is_stmt,isa 0
        MOV32     R3H,*--SP             ; [CPU_] 
        MOV32     R2H,*--SP             ; [CPU_] 
        MOV32     R1H,*--SP             ; [CPU_] 
        MOV32     R0H,*--SP             ; [CPU_] 
        MOV32     STF,*--SP             ; [CPU_] 
	.dwcfi	cfa_offset, -16
	.dwcfi	restore_reg, 39
	.dwcfi	restore_reg, 40
        MOVL      XAR7,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -14
	.dwcfi	restore_reg, 18
        MOVL      XAR6,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -12
	.dwcfi	restore_reg, 16
        MOVL      XAR5,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -10
	.dwcfi	restore_reg, 14
        MOVL      XAR4,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -8
	.dwcfi	restore_reg, 12
        MOVL      XT,*--SP              ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 22
	.dwcfi	restore_reg, 21
        POP       AR1H:AR0H             ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 5
	.dwcfi	restore_reg, 7
        POP       RB                    ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 73
	.dwcfi	restore_reg, 74
        NASP      ; [CPU_] 
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$378, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c")
	.dwattr $C$DW$378, DW_AT_TI_end_line(0x302)
	.dwattr $C$DW$378, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$378

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_BSP_IntEn
	.global	_CPU_SR_Restore
	.global	_CPU_SR_Save
	.global	_SciaRx_main
	.global	_SciaRx_interrupt
	.global	_PieCtrlRegs
	.global	_DmaRegs
	.global	_PlotFileBuf

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("BURST_COUNT_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$381, DW_AT_name("BURSTCOUNT")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_BURSTCOUNT")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$381, DW_AT_bit_size(0x05)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$382, DW_AT_name("rsvd1")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$382, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$382, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$21	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$21, DW_AT_name("BURST_COUNT_REG")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$383, DW_AT_name("all")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$384, DW_AT_name("bit")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("BURST_SIZE_BITS")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$385, DW_AT_name("BURSTSIZE")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_BURSTSIZE")
	.dwattr $C$DW$385, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$385, DW_AT_bit_size(0x05)
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$386, DW_AT_name("rsvd1")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$386, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$386, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("BURST_SIZE_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$387, DW_AT_name("all")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$388, DW_AT_name("bit")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("CH_REGS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x20)
$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$389, DW_AT_name("MODE")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_MODE")
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$390, DW_AT_name("CONTROL")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_CONTROL")
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$391, DW_AT_name("BURST_SIZE")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_BURST_SIZE")
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$392, DW_AT_name("BURST_COUNT")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_BURST_COUNT")
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$393, DW_AT_name("SRC_BURST_STEP")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_SRC_BURST_STEP")
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$394, DW_AT_name("DST_BURST_STEP")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_DST_BURST_STEP")
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$395, DW_AT_name("TRANSFER_SIZE")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_TRANSFER_SIZE")
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$396, DW_AT_name("TRANSFER_COUNT")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_TRANSFER_COUNT")
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$397, DW_AT_name("SRC_TRANSFER_STEP")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_SRC_TRANSFER_STEP")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$398, DW_AT_name("DST_TRANSFER_STEP")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_DST_TRANSFER_STEP")
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$399, DW_AT_name("SRC_WRAP_SIZE")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_SRC_WRAP_SIZE")
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$400, DW_AT_name("SRC_WRAP_COUNT")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_SRC_WRAP_COUNT")
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$401, DW_AT_name("SRC_WRAP_STEP")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_SRC_WRAP_STEP")
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$402, DW_AT_name("DST_WRAP_SIZE")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_DST_WRAP_SIZE")
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$403, DW_AT_name("DST_WRAP_COUNT")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_DST_WRAP_COUNT")
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$404, DW_AT_name("DST_WRAP_STEP")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_DST_WRAP_STEP")
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$405, DW_AT_name("SRC_BEG_ADDR_SHADOW")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_SRC_BEG_ADDR_SHADOW")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$406, DW_AT_name("SRC_ADDR_SHADOW")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_SRC_ADDR_SHADOW")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$407, DW_AT_name("SRC_BEG_ADDR_ACTIVE")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_SRC_BEG_ADDR_ACTIVE")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$408, DW_AT_name("SRC_ADDR_ACTIVE")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_SRC_ADDR_ACTIVE")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$409, DW_AT_name("DST_BEG_ADDR_SHADOW")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_DST_BEG_ADDR_SHADOW")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$410, DW_AT_name("DST_ADDR_SHADOW")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_DST_ADDR_SHADOW")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$411, DW_AT_name("DST_BEG_ADDR_ACTIVE")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_DST_BEG_ADDR_ACTIVE")
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$412, DW_AT_name("DST_ADDR_ACTIVE")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_DST_ADDR_ACTIVE")
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("CONTROL_BITS")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$413, DW_AT_name("RUN")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_RUN")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$414, DW_AT_name("HALT")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_HALT")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$414, DW_AT_bit_size(0x01)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$415, DW_AT_name("SOFTRESET")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_SOFTRESET")
	.dwattr $C$DW$415, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$415, DW_AT_bit_size(0x01)
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$416, DW_AT_name("PERINTFRC")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_PERINTFRC")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$416, DW_AT_bit_size(0x01)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$417, DW_AT_name("PERINTCLR")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_PERINTCLR")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$418, DW_AT_name("SYNCFRC")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_SYNCFRC")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$419, DW_AT_name("SYNCCLR")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_SYNCCLR")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$420, DW_AT_name("ERRCLR")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_ERRCLR")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$420, DW_AT_bit_size(0x01)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$421, DW_AT_name("PERINTFLG")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_PERINTFLG")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$421, DW_AT_bit_size(0x01)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$422, DW_AT_name("SYNCFLG")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_SYNCFLG")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$422, DW_AT_bit_size(0x01)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$423, DW_AT_name("SYNCERR")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_SYNCERR")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$424, DW_AT_name("TRANSFERSTS")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_TRANSFERSTS")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$425, DW_AT_name("BURSTSTS")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_BURSTSTS")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$426, DW_AT_name("RUNSTS")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_RUNSTS")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$426, DW_AT_bit_size(0x01)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$427, DW_AT_name("OVRFLG")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_OVRFLG")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$427, DW_AT_bit_size(0x01)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$428, DW_AT_name("rsvd1")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$428, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$428, DW_AT_bit_size(0x01)
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$28, DW_AT_name("CONTROL_REG")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$429, DW_AT_name("all")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$430, DW_AT_name("bit")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("DEBUGCTRL_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$431, DW_AT_name("rsvd1")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$431, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$431, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$432, DW_AT_name("FREE")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$432, DW_AT_bit_size(0x01)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("DEBUGCTRL_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$433, DW_AT_name("all")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$434, DW_AT_name("bit")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("DMACTRL_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$435, DW_AT_name("HARDRESET")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_HARDRESET")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$435, DW_AT_bit_size(0x01)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$436, DW_AT_name("PRIORITYRESET")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_PRIORITYRESET")
	.dwattr $C$DW$436, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$436, DW_AT_bit_size(0x01)
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$437, DW_AT_name("rsvd1")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$437, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("DMACTRL_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$438, DW_AT_name("all")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$439, DW_AT_name("bit")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("DMA_REGS")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0xe0)
$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$440, DW_AT_name("DMACTRL")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_DMACTRL")
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$441, DW_AT_name("DEBUGCTRL")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_DEBUGCTRL")
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$442, DW_AT_name("rsvd0")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_rsvd0")
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$443, DW_AT_name("rsvd1")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$444, DW_AT_name("PRIORITYCTRL1")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_PRIORITYCTRL1")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$445, DW_AT_name("rsvd2")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$446, DW_AT_name("PRIORITYSTAT")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_PRIORITYSTAT")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$447, DW_AT_name("rsvd3")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$448, DW_AT_name("CH1")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_CH1")
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$449, DW_AT_name("CH2")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_CH2")
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x40]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$450, DW_AT_name("CH3")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_CH3")
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$451, DW_AT_name("CH4")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_CH4")
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x80]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$452, DW_AT_name("CH5")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_CH5")
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0xa0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$453, DW_AT_name("CH6")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_CH6")
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0xc0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34

$C$DW$454	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$34)

$C$DW$T$63	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$454)


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("MODE_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$455, DW_AT_name("PERINTSEL")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_PERINTSEL")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$455, DW_AT_bit_size(0x05)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$456, DW_AT_name("rsvd1")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$456, DW_AT_bit_size(0x02)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$457, DW_AT_name("OVRINTE")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_OVRINTE")
	.dwattr $C$DW$457, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$457, DW_AT_bit_size(0x01)
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$458, DW_AT_name("PERINTE")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_PERINTE")
	.dwattr $C$DW$458, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$458, DW_AT_bit_size(0x01)
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$459, DW_AT_name("CHINTMODE")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_CHINTMODE")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$459, DW_AT_bit_size(0x01)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$460, DW_AT_name("ONESHOT")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_ONESHOT")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$461, DW_AT_name("CONTINUOUS")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_CONTINUOUS")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$462, DW_AT_name("SYNCE")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_SYNCE")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$462, DW_AT_bit_size(0x01)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$463, DW_AT_name("SYNCSEL")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_SYNCSEL")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$463, DW_AT_bit_size(0x01)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$464, DW_AT_name("DATASIZE")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_DATASIZE")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$464, DW_AT_bit_size(0x01)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$465, DW_AT_name("CHINTE")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_CHINTE")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$465, DW_AT_bit_size(0x01)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("MODE_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$466, DW_AT_name("all")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$467, DW_AT_name("bit")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$468, DW_AT_name("ACK1")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$468, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$468, DW_AT_bit_size(0x01)
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$469, DW_AT_name("ACK2")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$469, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$469, DW_AT_bit_size(0x01)
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$470, DW_AT_name("ACK3")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$470, DW_AT_bit_size(0x01)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$471, DW_AT_name("ACK4")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$471, DW_AT_bit_size(0x01)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$472, DW_AT_name("ACK5")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$473, DW_AT_name("ACK6")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$473, DW_AT_bit_size(0x01)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$474, DW_AT_name("ACK7")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$474, DW_AT_bit_size(0x01)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$475, DW_AT_name("ACK8")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$476, DW_AT_name("ACK9")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$476, DW_AT_bit_size(0x01)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$477, DW_AT_name("ACK10")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$477, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$477, DW_AT_bit_size(0x01)
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$478, DW_AT_name("ACK11")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$478, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$478, DW_AT_bit_size(0x01)
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$479, DW_AT_name("ACK12")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$480, DW_AT_name("rsvd")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$480, DW_AT_bit_size(0x04)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$481, DW_AT_name("all")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$482, DW_AT_name("bit")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$483, DW_AT_name("ENPIE")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$483, DW_AT_bit_size(0x01)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$484, DW_AT_name("PIEVECT")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$484, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$485, DW_AT_name("all")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$486, DW_AT_name("bit")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$487, DW_AT_name("INTx1")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$487, DW_AT_bit_size(0x01)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$488, DW_AT_name("INTx2")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$488, DW_AT_bit_size(0x01)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$489, DW_AT_name("INTx3")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$490, DW_AT_name("INTx4")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$491, DW_AT_name("INTx5")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$491, DW_AT_bit_size(0x01)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$492, DW_AT_name("INTx6")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$493, DW_AT_name("INTx7")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$494, DW_AT_name("INTx8")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$494, DW_AT_bit_size(0x01)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$495, DW_AT_name("rsvd")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$495, DW_AT_bit_size(0x08)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$496, DW_AT_name("all")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$497, DW_AT_name("bit")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$498, DW_AT_name("INTx1")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$499, DW_AT_name("INTx2")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$500, DW_AT_name("INTx3")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$501, DW_AT_name("INTx4")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$502, DW_AT_name("INTx5")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$503, DW_AT_name("INTx6")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$504, DW_AT_name("INTx7")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$505, DW_AT_name("INTx8")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$506, DW_AT_name("rsvd")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$506, DW_AT_bit_size(0x08)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$507, DW_AT_name("all")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$508, DW_AT_name("bit")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x1a)
$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$509, DW_AT_name("PIECTRL")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$510, DW_AT_name("PIEACK")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$511, DW_AT_name("PIEIER1")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$512, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$513, DW_AT_name("PIEIER2")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$514, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$515, DW_AT_name("PIEIER3")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$516, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$517, DW_AT_name("PIEIER4")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$518, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$519, DW_AT_name("PIEIER5")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$520, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$521, DW_AT_name("PIEIER6")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$522, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$523, DW_AT_name("PIEIER7")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$524, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$525, DW_AT_name("PIEIER8")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$526, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$527, DW_AT_name("PIEIER9")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$528, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$529, DW_AT_name("PIEIER10")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$530, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$531, DW_AT_name("PIEIER11")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$532, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$533, DW_AT_name("PIEIER12")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$534, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45

$C$DW$535	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$45)

$C$DW$T$67	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$535)


$C$DW$T$46	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$46, DW_AT_name("PRIORITYCTRL1_BITS")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x01)
$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$536, DW_AT_name("CH1PRIORITY")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_CH1PRIORITY")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$537, DW_AT_name("rsvd1")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$537, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$47, DW_AT_name("PRIORITYCTRL1_REG")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x01)
$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$538, DW_AT_name("all")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$539, DW_AT_name("bit")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("PRIORITYSTAT_BITS")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$540, DW_AT_name("ACTIVESTS")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_ACTIVESTS")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$540, DW_AT_bit_size(0x03)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$541, DW_AT_name("rsvd1")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$541, DW_AT_bit_size(0x01)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$542, DW_AT_name("ACTIVESTS_SHADOW")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_ACTIVESTS_SHADOW")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$542, DW_AT_bit_size(0x03)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$543, DW_AT_name("rsvd2")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$543, DW_AT_bit_size(0x09)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$49, DW_AT_name("PRIORITYSTAT_REG")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x01)
$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$544, DW_AT_name("all")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$545, DW_AT_name("bit")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49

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

$C$DW$T$50	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$50, DW_AT_address_class(0x20)


$C$DW$T$87	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$87, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$87, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x200)
$C$DW$546	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$546, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$87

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

$C$DW$T$68	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$68, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)

$C$DW$T$72	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$72, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)

$C$DW$T$69	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$69, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$69, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$24	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$24, DW_AT_name("int16")
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$547	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$19)

$C$DW$T$76	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$547)

$C$DW$T$77	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$T$77, DW_AT_address_class(0x20)


$C$DW$T$33	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x19)
$C$DW$548	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$548, DW_AT_upper_bound(0x18)

	.dwendtag $C$DW$T$33

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("Uint32")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)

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

$C$DW$T$91	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$91, DW_AT_address_class(0x20)


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("_bufferqueue")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x0a)
$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$549, DW_AT_name("cmd")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$550, DW_AT_name("opera")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_opera")
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$551, DW_AT_name("len")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$552, DW_AT_name("Data_l")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_Data_l")
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$553, DW_AT_name("bExpand")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$554, DW_AT_name("pExtraStr")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_pExtraStr")
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$555, DW_AT_name("RecBuf")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_RecBuf")
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51

$C$DW$T$52	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$52, DW_AT_name("bufferqueue")
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)


$C$DW$T$53	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x14)
$C$DW$556	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$556, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("_receivebufferqueue")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x16)
$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$557, DW_AT_name("pHead")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_pHead")
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$558, DW_AT_name("pEnd")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_pEnd")
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$559, DW_AT_name("receiveBuf")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_receiveBuf")
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54

$C$DW$T$103	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$103, DW_AT_name("receivebufferqueue")
	.dwattr $C$DW$T$103, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$103, DW_AT_language(DW_LANG_C)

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

$C$DW$560	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$560, DW_AT_name("AL")
	.dwattr $C$DW$560, DW_AT_location[DW_OP_reg0]

$C$DW$561	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$561, DW_AT_name("AH")
	.dwattr $C$DW$561, DW_AT_location[DW_OP_reg1]

$C$DW$562	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$562, DW_AT_name("PL")
	.dwattr $C$DW$562, DW_AT_location[DW_OP_reg2]

$C$DW$563	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$563, DW_AT_name("PH")
	.dwattr $C$DW$563, DW_AT_location[DW_OP_reg3]

$C$DW$564	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$564, DW_AT_name("SP")
	.dwattr $C$DW$564, DW_AT_location[DW_OP_reg20]

$C$DW$565	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$565, DW_AT_name("XT")
	.dwattr $C$DW$565, DW_AT_location[DW_OP_reg21]

$C$DW$566	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$566, DW_AT_name("T")
	.dwattr $C$DW$566, DW_AT_location[DW_OP_reg22]

$C$DW$567	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$567, DW_AT_name("ST0")
	.dwattr $C$DW$567, DW_AT_location[DW_OP_reg23]

$C$DW$568	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$568, DW_AT_name("ST1")
	.dwattr $C$DW$568, DW_AT_location[DW_OP_reg24]

$C$DW$569	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$569, DW_AT_name("PC")
	.dwattr $C$DW$569, DW_AT_location[DW_OP_reg25]

$C$DW$570	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$570, DW_AT_name("RPC")
	.dwattr $C$DW$570, DW_AT_location[DW_OP_reg26]

$C$DW$571	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$571, DW_AT_name("FP")
	.dwattr $C$DW$571, DW_AT_location[DW_OP_reg28]

$C$DW$572	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$572, DW_AT_name("DP")
	.dwattr $C$DW$572, DW_AT_location[DW_OP_reg29]

$C$DW$573	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$573, DW_AT_name("SXM")
	.dwattr $C$DW$573, DW_AT_location[DW_OP_reg30]

$C$DW$574	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$574, DW_AT_name("PM")
	.dwattr $C$DW$574, DW_AT_location[DW_OP_reg31]

$C$DW$575	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$575, DW_AT_name("OVM")
	.dwattr $C$DW$575, DW_AT_location[DW_OP_regx 0x20]

$C$DW$576	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$576, DW_AT_name("PAGE0")
	.dwattr $C$DW$576, DW_AT_location[DW_OP_regx 0x21]

$C$DW$577	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$577, DW_AT_name("AMODE")
	.dwattr $C$DW$577, DW_AT_location[DW_OP_regx 0x22]

$C$DW$578	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$578, DW_AT_name("INTM")
	.dwattr $C$DW$578, DW_AT_location[DW_OP_regx 0x23]

$C$DW$579	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$579, DW_AT_name("IFR")
	.dwattr $C$DW$579, DW_AT_location[DW_OP_regx 0x24]

$C$DW$580	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$580, DW_AT_name("IER")
	.dwattr $C$DW$580, DW_AT_location[DW_OP_regx 0x25]

$C$DW$581	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$581, DW_AT_name("V")
	.dwattr $C$DW$581, DW_AT_location[DW_OP_regx 0x26]

$C$DW$582	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$582, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$582, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$583	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$583, DW_AT_name("VOL")
	.dwattr $C$DW$583, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$584	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$584, DW_AT_name("AR0")
	.dwattr $C$DW$584, DW_AT_location[DW_OP_reg4]

$C$DW$585	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$585, DW_AT_name("XAR0")
	.dwattr $C$DW$585, DW_AT_location[DW_OP_reg5]

$C$DW$586	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$586, DW_AT_name("AR1")
	.dwattr $C$DW$586, DW_AT_location[DW_OP_reg6]

$C$DW$587	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$587, DW_AT_name("XAR1")
	.dwattr $C$DW$587, DW_AT_location[DW_OP_reg7]

$C$DW$588	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$588, DW_AT_name("AR2")
	.dwattr $C$DW$588, DW_AT_location[DW_OP_reg8]

$C$DW$589	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$589, DW_AT_name("XAR2")
	.dwattr $C$DW$589, DW_AT_location[DW_OP_reg9]

$C$DW$590	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$590, DW_AT_name("AR3")
	.dwattr $C$DW$590, DW_AT_location[DW_OP_reg10]

$C$DW$591	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$591, DW_AT_name("XAR3")
	.dwattr $C$DW$591, DW_AT_location[DW_OP_reg11]

$C$DW$592	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$592, DW_AT_name("AR4")
	.dwattr $C$DW$592, DW_AT_location[DW_OP_reg12]

$C$DW$593	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$593, DW_AT_name("XAR4")
	.dwattr $C$DW$593, DW_AT_location[DW_OP_reg13]

$C$DW$594	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$594, DW_AT_name("AR5")
	.dwattr $C$DW$594, DW_AT_location[DW_OP_reg14]

$C$DW$595	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$595, DW_AT_name("XAR5")
	.dwattr $C$DW$595, DW_AT_location[DW_OP_reg15]

$C$DW$596	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$596, DW_AT_name("AR6")
	.dwattr $C$DW$596, DW_AT_location[DW_OP_reg16]

$C$DW$597	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$597, DW_AT_name("XAR6")
	.dwattr $C$DW$597, DW_AT_location[DW_OP_reg17]

$C$DW$598	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$598, DW_AT_name("AR7")
	.dwattr $C$DW$598, DW_AT_location[DW_OP_reg18]

$C$DW$599	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$599, DW_AT_name("XAR7")
	.dwattr $C$DW$599, DW_AT_location[DW_OP_reg19]

$C$DW$600	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$600, DW_AT_name("R0HL")
	.dwattr $C$DW$600, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$601	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$601, DW_AT_name("R0H")
	.dwattr $C$DW$601, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$602	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$602, DW_AT_name("R1HL")
	.dwattr $C$DW$602, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$603	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$603, DW_AT_name("R1H")
	.dwattr $C$DW$603, DW_AT_location[DW_OP_regx 0x30]

$C$DW$604	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$604, DW_AT_name("R2HL")
	.dwattr $C$DW$604, DW_AT_location[DW_OP_regx 0x33]

$C$DW$605	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$605, DW_AT_name("R2H")
	.dwattr $C$DW$605, DW_AT_location[DW_OP_regx 0x34]

$C$DW$606	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$606, DW_AT_name("R3HL")
	.dwattr $C$DW$606, DW_AT_location[DW_OP_regx 0x37]

$C$DW$607	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$607, DW_AT_name("R3H")
	.dwattr $C$DW$607, DW_AT_location[DW_OP_regx 0x38]

$C$DW$608	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$608, DW_AT_name("R4HL")
	.dwattr $C$DW$608, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$609	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$609, DW_AT_name("R4H")
	.dwattr $C$DW$609, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$610	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$610, DW_AT_name("R5HL")
	.dwattr $C$DW$610, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$611	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$611, DW_AT_name("R5H")
	.dwattr $C$DW$611, DW_AT_location[DW_OP_regx 0x40]

$C$DW$612	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$612, DW_AT_name("R6HL")
	.dwattr $C$DW$612, DW_AT_location[DW_OP_regx 0x43]

$C$DW$613	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$613, DW_AT_name("R6H")
	.dwattr $C$DW$613, DW_AT_location[DW_OP_regx 0x44]

$C$DW$614	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$614, DW_AT_name("R7HL")
	.dwattr $C$DW$614, DW_AT_location[DW_OP_regx 0x47]

$C$DW$615	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$615, DW_AT_name("R7H")
	.dwattr $C$DW$615, DW_AT_location[DW_OP_regx 0x48]

$C$DW$616	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$616, DW_AT_name("RBL")
	.dwattr $C$DW$616, DW_AT_location[DW_OP_regx 0x49]

$C$DW$617	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$617, DW_AT_name("RB")
	.dwattr $C$DW$617, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$618	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$618, DW_AT_name("STFL")
	.dwattr $C$DW$618, DW_AT_location[DW_OP_regx 0x27]

$C$DW$619	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$619, DW_AT_name("STF")
	.dwattr $C$DW$619, DW_AT_location[DW_OP_regx 0x28]

$C$DW$620	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$620, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$620, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

