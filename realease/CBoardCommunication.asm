;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("../CBoardCommunication.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_CrevDly+0,32
	.bits	100,16			; _CrevDly @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("OSTimeDly")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_OSTimeDly")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$40)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$37)

	.dwendtag $C$DW$3


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("DELAY_US")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$5

	.global	_CrevDly
_CrevDly:	.usect	".ebss",1,1,0
$C$DW$7	.dwtag  DW_TAG_variable
	.dwattr $C$DW$7, DW_AT_name("CrevDly")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_CrevDly")
	.dwattr $C$DW$7, DW_AT_location[DW_OP_addr _CrevDly]
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$7, DW_AT_external

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("MainBoardNo")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_MainBoardNo")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
	.dwendtag $C$DW$9


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("crcchk")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_crcchk")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$53)

	.dwendtag $C$DW$10


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("crc_byte")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_crc_byte")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$11)

$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$12


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("CBoardStrToInt")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_CBoardStrToInt")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$53)

	.dwendtag $C$DW$15

$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("DspIOBlock")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_DspIOBlock")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("GpioDataRegs")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_GpioDataRegs")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\503322 
	.sect	".text"
	.clink
	.global	_GetSDO

$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("GetSDO")
	.dwattr $C$DW$19, DW_AT_low_pc(_GetSDO)
	.dwattr $C$DW$19, DW_AT_high_pc(0x00)
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_GetSDO")
	.dwattr $C$DW$19, DW_AT_external
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$19, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$19, DW_AT_TI_begin_line(0x1d)
	.dwattr $C$DW$19, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$19, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../CBoardCommunication.c",line 30,column 1,is_stmt,address _GetSDO,isa 0

	.dwfde $C$DW$CIE, _GetSDO
;----------------------------------------------------------------------
;  29 | int GetSDO(void)                                                       
;  31 | int nRet;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetSDO                       FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_GetSDO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("nRet")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "../CBoardCommunication.c",line 32,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  32 | if(MainBoardNo) nRet = SPI_SDO2; // 新主板有 CAN, 采用未用 口 GPIO11做
;     | SDO 即 XIN12 ,  XIN10 做 GLK_PWM                                       
;----------------------------------------------------------------------
        MOVW      DP,#_MainBoardNo      ; [CPU_U] 
        MOV       AL,@_MainBoardNo      ; [CPU_] |32| 
        B         $C$L1,EQ              ; [CPU_] |32| 
        ; branchcc occurs ; [] |32| 
	.dwpsn	file "../CBoardCommunication.c",line 32,column 18,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x0800 ; [CPU_] |32| 
        LSR       AL,11                 ; [CPU_] |32| 
        MOV       *-SP[1],AL            ; [CPU_] |32| 
        B         $C$L2,UNC             ; [CPU_] |32| 
        ; branch occurs ; [] |32| 
$C$L1:    
	.dwpsn	file "../CBoardCommunication.c",line 33,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
;  33 | else                    nRet = SPI_SDO1;         // 无 CAN, 用 XIN9 SDO
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x0100 ; [CPU_] |33| 
        LSR       AL,8                  ; [CPU_] |33| 
        MOV       *-SP[1],AL            ; [CPU_] |33| 
$C$L2:    
	.dwpsn	file "../CBoardCommunication.c",line 34,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  34 | return nRet;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "../CBoardCommunication.c",line 36,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$21	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$21, DW_AT_low_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$19, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$19, DW_AT_TI_end_line(0x24)
	.dwattr $C$DW$19, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$19

	.sect	".text"
	.clink
	.global	_spi_delay

$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("spi_delay")
	.dwattr $C$DW$22, DW_AT_low_pc(_spi_delay)
	.dwattr $C$DW$22, DW_AT_high_pc(0x00)
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_spi_delay")
	.dwattr $C$DW$22, DW_AT_external
	.dwattr $C$DW$22, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$22, DW_AT_TI_begin_line(0x2b)
	.dwattr $C$DW$22, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$22, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../CBoardCommunication.c",line 44,column 1,is_stmt,address _spi_delay,isa 0

	.dwfde $C$DW$CIE, _spi_delay
$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_name("x")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  43 | void spi_delay(unsigned int x)                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _spi_delay                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_spi_delay:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("x")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$24, DW_AT_location[DW_OP_breg20 -1]

$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("i")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
;  45 | unsigned int i;                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |44| 
	.dwpsn	file "../CBoardCommunication.c",line 46,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  46 | for(i=0; i<x ; i++);                                                   
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |46| 
	.dwpsn	file "../CBoardCommunication.c",line 46,column 11,is_stmt,isa 0
        CMP       AL,*-SP[2]            ; [CPU_] |46| 
        B         $C$L4,LOS             ; [CPU_] |46| 
        ; branchcc occurs ; [] |46| 
$C$L3:    
	.dwpsn	file "../CBoardCommunication.c",line 46,column 17,is_stmt,isa 0
        INC       *-SP[2]               ; [CPU_] |46| 
	.dwpsn	file "../CBoardCommunication.c",line 46,column 11,is_stmt,isa 0
        CMP       AL,*-SP[2]            ; [CPU_] |46| 
        B         $C$L3,HI              ; [CPU_] |46| 
        ; branchcc occurs ; [] |46| 
	.dwpsn	file "../CBoardCommunication.c",line 48,column 1,is_stmt,isa 0
$C$L4:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$22, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$22, DW_AT_TI_end_line(0x30)
	.dwattr $C$DW$22, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$22

	.sect	".text"
	.clink
	.global	_SPICLKLOW

$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("SPICLKLOW")
	.dwattr $C$DW$27, DW_AT_low_pc(_SPICLKLOW)
	.dwattr $C$DW$27, DW_AT_high_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_SPICLKLOW")
	.dwattr $C$DW$27, DW_AT_external
	.dwattr $C$DW$27, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$27, DW_AT_TI_begin_line(0x32)
	.dwattr $C$DW$27, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$27, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 51,column 1,is_stmt,address _SPICLKLOW,isa 0

	.dwfde $C$DW$CIE, _SPICLKLOW
;----------------------------------------------------------------------
;  50 | void SPICLKLOW(void)                                                   
;  52 | //DisableInterrupt;                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPICLKLOW                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPICLKLOW:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 53,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  53 | SPI_CLK0 = 1;   DspIOBlock.X008 = 0;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+4   ; [CPU_U] 
        OR        @_GpioDataRegs+4,#0x8000 ; [CPU_] |53| 
	.dwpsn	file "../CBoardCommunication.c",line 53,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
;  54 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+3     ; [CPU_U] 
        MOV       @_DspIOBlock+3,#0     ; [CPU_] |53| 
	.dwpsn	file "../CBoardCommunication.c",line 55,column 1,is_stmt,isa 0
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$27, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$27, DW_AT_TI_end_line(0x37)
	.dwattr $C$DW$27, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$27

	.sect	".text"
	.clink
	.global	_SPICLKHIGH

$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("SPICLKHIGH")
	.dwattr $C$DW$29, DW_AT_low_pc(_SPICLKHIGH)
	.dwattr $C$DW$29, DW_AT_high_pc(0x00)
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_SPICLKHIGH")
	.dwattr $C$DW$29, DW_AT_external
	.dwattr $C$DW$29, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$29, DW_AT_TI_begin_line(0x38)
	.dwattr $C$DW$29, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$29, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 57,column 1,is_stmt,address _SPICLKHIGH,isa 0

	.dwfde $C$DW$CIE, _SPICLKHIGH
;----------------------------------------------------------------------
;  56 | void SPICLKHIGH(void)                                                  
;  58 | //DisableInterrupt;                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPICLKHIGH                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPICLKHIGH:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 59,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | SPI_CLK1 = 1;   DspIOBlock.X008 = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+2   ; [CPU_U] 
        OR        @_GpioDataRegs+2,#0x8000 ; [CPU_] |59| 
	.dwpsn	file "../CBoardCommunication.c",line 59,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+3     ; [CPU_U] 
        MOVB      @_DspIOBlock+3,#1,UNC ; [CPU_] |59| 
	.dwpsn	file "../CBoardCommunication.c",line 61,column 1,is_stmt,isa 0
$C$DW$30	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$30, DW_AT_low_pc(0x00)
	.dwattr $C$DW$30, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$29, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$29, DW_AT_TI_end_line(0x3d)
	.dwattr $C$DW$29, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$29

	.sect	".text"
	.clink
	.global	_SPISELSB

$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("SPISELSB")
	.dwattr $C$DW$31, DW_AT_low_pc(_SPISELSB)
	.dwattr $C$DW$31, DW_AT_high_pc(0x00)
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_SPISELSB")
	.dwattr $C$DW$31, DW_AT_external
	.dwattr $C$DW$31, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$31, DW_AT_TI_begin_line(0x3f)
	.dwattr $C$DW$31, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$31, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 64,column 1,is_stmt,address _SPISELSB,isa 0

	.dwfde $C$DW$CIE, _SPISELSB
;----------------------------------------------------------------------
;  63 | void SPISELSB(void)  // OLD XO11, NEW XO23                             
;  65 | //ESTOP0;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPISELSB                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPISELSB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 66,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | if(MainBoardNo == 0)    // 旧板                                        
;----------------------------------------------------------------------
        MOVW      DP,#_MainBoardNo      ; [CPU_U] 
        MOV       AL,@_MainBoardNo      ; [CPU_] |66| 
        B         $C$L5,NEQ             ; [CPU_] |66| 
        ; branchcc occurs ; [] |66| 
	.dwpsn	file "../CBoardCommunication.c",line 67,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | { SPI_SSB0 = 1; DspIOBlock.X011 = 0;}                                  
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+5   ; [CPU_U] 
        OR        @_GpioDataRegs+5,#0x0004 ; [CPU_] |67| 
	.dwpsn	file "../CBoardCommunication.c",line 67,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
;  68 | else // 新板                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+6     ; [CPU_U] 
        MOV       @_DspIOBlock+6,#0     ; [CPU_] |67| 
	.dwpsn	file "../CBoardCommunication.c",line 67,column 38,is_stmt,isa 0
        B         $C$L6,UNC             ; [CPU_] |67| 
        ; branch occurs ; [] |67| 
$C$L5:    
	.dwpsn	file "../CBoardCommunication.c",line 69,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  69 | { SPI_SSB0A = 1;        DspIOBlock.X023 = 0;}                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+12  ; [CPU_U] 
        OR        @_GpioDataRegs+12,#0x0010 ; [CPU_] |69| 
	.dwpsn	file "../CBoardCommunication.c",line 69,column 19,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+18    ; [CPU_U] 
        MOV       @_DspIOBlock+18,#0    ; [CPU_] |69| 
	.dwpsn	file "../CBoardCommunication.c",line 70,column 1,is_stmt,isa 0
$C$L6:    
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$31, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$31, DW_AT_TI_end_line(0x46)
	.dwattr $C$DW$31, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$31

	.sect	".text"
	.clink
	.global	_SPIUNSELSB

$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("SPIUNSELSB")
	.dwattr $C$DW$33, DW_AT_low_pc(_SPIUNSELSB)
	.dwattr $C$DW$33, DW_AT_high_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_SPIUNSELSB")
	.dwattr $C$DW$33, DW_AT_external
	.dwattr $C$DW$33, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$33, DW_AT_TI_begin_line(0x47)
	.dwattr $C$DW$33, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$33, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 72,column 1,is_stmt,address _SPIUNSELSB,isa 0

	.dwfde $C$DW$CIE, _SPIUNSELSB
;----------------------------------------------------------------------
;  71 | void SPIUNSELSB(void) // OLD XO11, NEW XO23                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPIUNSELSB                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPIUNSELSB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 73,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  73 | if(MainBoardNo == 0)    // 旧板                                        
;----------------------------------------------------------------------
        MOVW      DP,#_MainBoardNo      ; [CPU_U] 
        MOV       AL,@_MainBoardNo      ; [CPU_] |73| 
        B         $C$L7,NEQ             ; [CPU_] |73| 
        ; branchcc occurs ; [] |73| 
	.dwpsn	file "../CBoardCommunication.c",line 74,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | { SPI_SSB1 = 1;         DspIOBlock.X011 = 1;}                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+3   ; [CPU_U] 
        OR        @_GpioDataRegs+3,#0x0004 ; [CPU_] |74| 
	.dwpsn	file "../CBoardCommunication.c",line 74,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
;  75 | else // new                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+6     ; [CPU_U] 
        MOVB      @_DspIOBlock+6,#1,UNC ; [CPU_] |74| 
	.dwpsn	file "../CBoardCommunication.c",line 74,column 39,is_stmt,isa 0
        B         $C$L8,UNC             ; [CPU_] |74| 
        ; branch occurs ; [] |74| 
$C$L7:    
	.dwpsn	file "../CBoardCommunication.c",line 76,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  76 | { SPI_SSB1A = 1;        DspIOBlock.X023 = 1;}                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+10  ; [CPU_U] 
        OR        @_GpioDataRegs+10,#0x0010 ; [CPU_] |76| 
	.dwpsn	file "../CBoardCommunication.c",line 76,column 19,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+18    ; [CPU_U] 
        MOVB      @_DspIOBlock+18,#1,UNC ; [CPU_] |76| 
	.dwpsn	file "../CBoardCommunication.c",line 77,column 1,is_stmt,isa 0
$C$L8:    
$C$DW$34	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$34, DW_AT_low_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$33, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$33, DW_AT_TI_end_line(0x4d)
	.dwattr $C$DW$33, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$33

	.sect	".text"
	.clink
	.global	_SPISDA0

$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("SPISDA0")
	.dwattr $C$DW$35, DW_AT_low_pc(_SPISDA0)
	.dwattr $C$DW$35, DW_AT_high_pc(0x00)
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_SPISDA0")
	.dwattr $C$DW$35, DW_AT_external
	.dwattr $C$DW$35, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$35, DW_AT_TI_begin_line(0x4e)
	.dwattr $C$DW$35, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$35, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 79,column 1,is_stmt,address _SPISDA0,isa 0

	.dwfde $C$DW$CIE, _SPISDA0
;----------------------------------------------------------------------
;  78 | void SPISDA0(void) // 清 0                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPISDA0                      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPISDA0:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 80,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  80 | SPI_SDA0 = 1;   DspIOBlock.X009 = 0;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+5   ; [CPU_U] 
        OR        @_GpioDataRegs+5,#0x0001 ; [CPU_] |80| 
	.dwpsn	file "../CBoardCommunication.c",line 80,column 16,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+4     ; [CPU_U] 
        MOV       @_DspIOBlock+4,#0     ; [CPU_] |80| 
	.dwpsn	file "../CBoardCommunication.c",line 81,column 1,is_stmt,isa 0
$C$DW$36	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$36, DW_AT_low_pc(0x00)
	.dwattr $C$DW$36, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$35, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$35, DW_AT_TI_end_line(0x51)
	.dwattr $C$DW$35, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$35

	.sect	".text"
	.clink
	.global	_SPISDA1

$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("SPISDA1")
	.dwattr $C$DW$37, DW_AT_low_pc(_SPISDA1)
	.dwattr $C$DW$37, DW_AT_high_pc(0x00)
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_SPISDA1")
	.dwattr $C$DW$37, DW_AT_external
	.dwattr $C$DW$37, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$37, DW_AT_TI_begin_line(0x52)
	.dwattr $C$DW$37, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$37, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "../CBoardCommunication.c",line 83,column 1,is_stmt,address _SPISDA1,isa 0

	.dwfde $C$DW$CIE, _SPISDA1
;----------------------------------------------------------------------
;  82 | void SPISDA1(void)  //置 1                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SPISDA1                      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SPISDA1:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "../CBoardCommunication.c",line 84,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  84 | SPI_SDA1 = 1;   DspIOBlock.X009 = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+3   ; [CPU_U] 
        OR        @_GpioDataRegs+3,#0x0001 ; [CPU_] |84| 
	.dwpsn	file "../CBoardCommunication.c",line 84,column 16,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+4     ; [CPU_U] 
        MOVB      @_DspIOBlock+4,#1,UNC ; [CPU_] |84| 
	.dwpsn	file "../CBoardCommunication.c",line 85,column 1,is_stmt,isa 0
$C$DW$38	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$38, DW_AT_low_pc(0x00)
	.dwattr $C$DW$38, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$37, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$37, DW_AT_TI_end_line(0x55)
	.dwattr $C$DW$37, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$37

	.sect	".text"
	.clink
	.global	_LaserSendClock

$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("LaserSendClock")
	.dwattr $C$DW$39, DW_AT_low_pc(_LaserSendClock)
	.dwattr $C$DW$39, DW_AT_high_pc(0x00)
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_LaserSendClock")
	.dwattr $C$DW$39, DW_AT_external
	.dwattr $C$DW$39, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$39, DW_AT_TI_begin_line(0x5b)
	.dwattr $C$DW$39, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$39, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "../CBoardCommunication.c",line 92,column 1,is_stmt,address _LaserSendClock,isa 0

	.dwfde $C$DW$CIE, _LaserSendClock
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_name("cx")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_cx")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg0]

$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_name("prec")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_prec")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  91 | void LaserSendClock(U16 cx,U16 *prec) // 8bit clk, send cx, receive pre
;     | c                                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LaserSendClock               FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_LaserSendClock:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("cx")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_cx")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_breg20 -1]

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("prec")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_prec")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_breg20 -4]

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("rec")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_rec")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_breg20 -5]

;----------------------------------------------------------------------
;  93 | U16 rec;                                                               
;  94 | //-------------------                                                  
;  95 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |92| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |92| 
	.dwpsn	file "../CBoardCommunication.c",line 96,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  96 | rec = 0;                                                               
;  97 | //-------bit 7------------                                             
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |96| 
	.dwpsn	file "../CBoardCommunication.c",line 98,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |98| 
$C$DW$45	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$45, DW_AT_low_pc(0x00)
	.dwattr $C$DW$45, DW_AT_name("_spi_delay")
	.dwattr $C$DW$45, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |98| 
        ; call occurs [#_spi_delay] ; [] |98| 
	.dwpsn	file "../CBoardCommunication.c",line 99,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |99| 
        B         $C$L9,NTC             ; [CPU_] |99| 
        ; branchcc occurs ; [] |99| 
	.dwpsn	file "../CBoardCommunication.c",line 99,column 22,is_stmt,isa 0
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$46, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |99| 
        ; call occurs [#_SPISDA1] ; [] |99| 
        B         $C$L10,UNC            ; [CPU_] |99| 
        ; branch occurs ; [] |99| 
$C$L9:    
	.dwpsn	file "../CBoardCommunication.c",line 100,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 100 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$47	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$47, DW_AT_low_pc(0x00)
	.dwattr $C$DW$47, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$47, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |100| 
        ; call occurs [#_SPISDA0] ; [] |100| 
$C$L10:    
	.dwpsn	file "../CBoardCommunication.c",line 101,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |101| 
        MOV       *-SP[1],AL            ; [CPU_] |101| 
	.dwpsn	file "../CBoardCommunication.c",line 102,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 103 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |102| 
$C$DW$48	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$48, DW_AT_low_pc(0x00)
	.dwattr $C$DW$48, DW_AT_name("_spi_delay")
	.dwattr $C$DW$48, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |102| 
        ; call occurs [#_spi_delay] ; [] |102| 
	.dwpsn	file "../CBoardCommunication.c",line 104,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$49	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$49, DW_AT_low_pc(0x00)
	.dwattr $C$DW$49, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$49, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |104| 
        ; call occurs [#_SPICLKHIGH] ; [] |104| 
	.dwpsn	file "../CBoardCommunication.c",line 105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |105| 
$C$DW$50	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$50, DW_AT_low_pc(0x00)
	.dwattr $C$DW$50, DW_AT_name("_spi_delay")
	.dwattr $C$DW$50, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |105| 
        ; call occurs [#_spi_delay] ; [] |105| 
	.dwpsn	file "../CBoardCommunication.c",line 106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |106| 
        MOV       *-SP[5],AL            ; [CPU_] |106| 
	.dwpsn	file "../CBoardCommunication.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | rec |= SPI_SDO;                                                        
; 108 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_name("_GetSDO")
	.dwattr $C$DW$51, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |107| 
        ; call occurs [#_GetSDO] ; [] |107| 
        OR        *-SP[5],AL            ; [CPU_] |107| 
	.dwpsn	file "../CBoardCommunication.c",line 109,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 111 | //-------bit 6------------                                             
;----------------------------------------------------------------------
$C$DW$52	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$52, DW_AT_low_pc(0x00)
	.dwattr $C$DW$52, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$52, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |109| 
        ; call occurs [#_SPICLKLOW] ; [] |109| 
	.dwpsn	file "../CBoardCommunication.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |112| 
$C$DW$53	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$53, DW_AT_low_pc(0x00)
	.dwattr $C$DW$53, DW_AT_name("_spi_delay")
	.dwattr $C$DW$53, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |112| 
        ; call occurs [#_spi_delay] ; [] |112| 
	.dwpsn	file "../CBoardCommunication.c",line 113,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |113| 
        B         $C$L11,NTC            ; [CPU_] |113| 
        ; branchcc occurs ; [] |113| 
	.dwpsn	file "../CBoardCommunication.c",line 113,column 22,is_stmt,isa 0
$C$DW$54	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$54, DW_AT_low_pc(0x00)
	.dwattr $C$DW$54, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$54, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |113| 
        ; call occurs [#_SPISDA1] ; [] |113| 
        B         $C$L12,UNC            ; [CPU_] |113| 
        ; branch occurs ; [] |113| 
$C$L11:    
	.dwpsn	file "../CBoardCommunication.c",line 114,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$55	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$55, DW_AT_low_pc(0x00)
	.dwattr $C$DW$55, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$55, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |114| 
        ; call occurs [#_SPISDA0] ; [] |114| 
$C$L12:    
	.dwpsn	file "../CBoardCommunication.c",line 115,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |115| 
        MOV       *-SP[1],AL            ; [CPU_] |115| 
	.dwpsn	file "../CBoardCommunication.c",line 116,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 117 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |116| 
$C$DW$56	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$56, DW_AT_low_pc(0x00)
	.dwattr $C$DW$56, DW_AT_name("_spi_delay")
	.dwattr $C$DW$56, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |116| 
        ; call occurs [#_spi_delay] ; [] |116| 
	.dwpsn	file "../CBoardCommunication.c",line 118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |118| 
        ; call occurs [#_SPICLKHIGH] ; [] |118| 
	.dwpsn	file "../CBoardCommunication.c",line 119,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |119| 
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_name("_spi_delay")
	.dwattr $C$DW$58, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |119| 
        ; call occurs [#_spi_delay] ; [] |119| 
	.dwpsn	file "../CBoardCommunication.c",line 120,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |120| 
        MOV       *-SP[5],AL            ; [CPU_] |120| 
	.dwpsn	file "../CBoardCommunication.c",line 121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | rec |= SPI_SDO;                                                        
; 122 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$59	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$59, DW_AT_low_pc(0x00)
	.dwattr $C$DW$59, DW_AT_name("_GetSDO")
	.dwattr $C$DW$59, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |121| 
        ; call occurs [#_GetSDO] ; [] |121| 
        OR        *-SP[5],AL            ; [CPU_] |121| 
	.dwpsn	file "../CBoardCommunication.c",line 123,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 124 | //-------bit 5------------                                             
;----------------------------------------------------------------------
$C$DW$60	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$60, DW_AT_low_pc(0x00)
	.dwattr $C$DW$60, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$60, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |123| 
        ; call occurs [#_SPICLKLOW] ; [] |123| 
	.dwpsn	file "../CBoardCommunication.c",line 125,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |125| 
$C$DW$61	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$61, DW_AT_low_pc(0x00)
	.dwattr $C$DW$61, DW_AT_name("_spi_delay")
	.dwattr $C$DW$61, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |125| 
        ; call occurs [#_spi_delay] ; [] |125| 
	.dwpsn	file "../CBoardCommunication.c",line 126,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |126| 
        B         $C$L13,NTC            ; [CPU_] |126| 
        ; branchcc occurs ; [] |126| 
	.dwpsn	file "../CBoardCommunication.c",line 126,column 22,is_stmt,isa 0
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$62, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |126| 
        ; call occurs [#_SPISDA1] ; [] |126| 
        B         $C$L14,UNC            ; [CPU_] |126| 
        ; branch occurs ; [] |126| 
$C$L13:    
	.dwpsn	file "../CBoardCommunication.c",line 127,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$63	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$63, DW_AT_low_pc(0x00)
	.dwattr $C$DW$63, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$63, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |127| 
        ; call occurs [#_SPISDA0] ; [] |127| 
$C$L14:    
	.dwpsn	file "../CBoardCommunication.c",line 128,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |128| 
        MOV       *-SP[1],AL            ; [CPU_] |128| 
	.dwpsn	file "../CBoardCommunication.c",line 129,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 130 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |129| 
$C$DW$64	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$64, DW_AT_low_pc(0x00)
	.dwattr $C$DW$64, DW_AT_name("_spi_delay")
	.dwattr $C$DW$64, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |129| 
        ; call occurs [#_spi_delay] ; [] |129| 
	.dwpsn	file "../CBoardCommunication.c",line 131,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |131| 
        ; call occurs [#_SPICLKHIGH] ; [] |131| 
	.dwpsn	file "../CBoardCommunication.c",line 132,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |132| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_spi_delay")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |132| 
        ; call occurs [#_spi_delay] ; [] |132| 
	.dwpsn	file "../CBoardCommunication.c",line 133,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 133 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |133| 
        MOV       *-SP[5],AL            ; [CPU_] |133| 
	.dwpsn	file "../CBoardCommunication.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | rec |= SPI_SDO;                                                        
; 135 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_GetSDO")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |134| 
        ; call occurs [#_GetSDO] ; [] |134| 
        OR        *-SP[5],AL            ; [CPU_] |134| 
	.dwpsn	file "../CBoardCommunication.c",line 136,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 137 | //-------bit 4------------                                             
;----------------------------------------------------------------------
$C$DW$68	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$68, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |136| 
        ; call occurs [#_SPICLKLOW] ; [] |136| 
	.dwpsn	file "../CBoardCommunication.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |138| 
$C$DW$69	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$69, DW_AT_low_pc(0x00)
	.dwattr $C$DW$69, DW_AT_name("_spi_delay")
	.dwattr $C$DW$69, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |138| 
        ; call occurs [#_spi_delay] ; [] |138| 
	.dwpsn	file "../CBoardCommunication.c",line 139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |139| 
        B         $C$L15,NTC            ; [CPU_] |139| 
        ; branchcc occurs ; [] |139| 
	.dwpsn	file "../CBoardCommunication.c",line 139,column 22,is_stmt,isa 0
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$70, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |139| 
        ; call occurs [#_SPISDA1] ; [] |139| 
        B         $C$L16,UNC            ; [CPU_] |139| 
        ; branch occurs ; [] |139| 
$C$L15:    
	.dwpsn	file "../CBoardCommunication.c",line 140,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$71	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$71, DW_AT_low_pc(0x00)
	.dwattr $C$DW$71, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$71, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |140| 
        ; call occurs [#_SPISDA0] ; [] |140| 
$C$L16:    
	.dwpsn	file "../CBoardCommunication.c",line 141,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |141| 
        MOV       *-SP[1],AL            ; [CPU_] |141| 
	.dwpsn	file "../CBoardCommunication.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 143 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |142| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_spi_delay")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |142| 
        ; call occurs [#_spi_delay] ; [] |142| 
	.dwpsn	file "../CBoardCommunication.c",line 144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |144| 
        ; call occurs [#_SPICLKHIGH] ; [] |144| 
	.dwpsn	file "../CBoardCommunication.c",line 145,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | spi_delay(SPI_QIYUDELAY); //(100);                                     
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |145| 
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_name("_spi_delay")
	.dwattr $C$DW$74, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |145| 
        ; call occurs [#_spi_delay] ; [] |145| 
	.dwpsn	file "../CBoardCommunication.c",line 146,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 146 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |146| 
        MOV       *-SP[5],AL            ; [CPU_] |146| 
	.dwpsn	file "../CBoardCommunication.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | rec |= SPI_SDO;                                                        
; 148 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_name("_GetSDO")
	.dwattr $C$DW$75, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |147| 
        ; call occurs [#_GetSDO] ; [] |147| 
        OR        *-SP[5],AL            ; [CPU_] |147| 
	.dwpsn	file "../CBoardCommunication.c",line 149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 150 | //-------bit 3------------                                             
;----------------------------------------------------------------------
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$76, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |149| 
        ; call occurs [#_SPICLKLOW] ; [] |149| 
	.dwpsn	file "../CBoardCommunication.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |151| 
$C$DW$77	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$77, DW_AT_low_pc(0x00)
	.dwattr $C$DW$77, DW_AT_name("_spi_delay")
	.dwattr $C$DW$77, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |151| 
        ; call occurs [#_spi_delay] ; [] |151| 
	.dwpsn	file "../CBoardCommunication.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |152| 
        B         $C$L17,NTC            ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
	.dwpsn	file "../CBoardCommunication.c",line 152,column 22,is_stmt,isa 0
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |152| 
        ; call occurs [#_SPISDA1] ; [] |152| 
        B         $C$L18,UNC            ; [CPU_] |152| 
        ; branch occurs ; [] |152| 
$C$L17:    
	.dwpsn	file "../CBoardCommunication.c",line 153,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |153| 
        ; call occurs [#_SPISDA0] ; [] |153| 
$C$L18:    
	.dwpsn	file "../CBoardCommunication.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |154| 
        MOV       *-SP[1],AL            ; [CPU_] |154| 
	.dwpsn	file "../CBoardCommunication.c",line 155,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 156 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |155| 
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_name("_spi_delay")
	.dwattr $C$DW$80, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |155| 
        ; call occurs [#_spi_delay] ; [] |155| 
	.dwpsn	file "../CBoardCommunication.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$81	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$81, DW_AT_low_pc(0x00)
	.dwattr $C$DW$81, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$81, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |157| 
        ; call occurs [#_SPICLKHIGH] ; [] |157| 
	.dwpsn	file "../CBoardCommunication.c",line 158,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |158| 
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_name("_spi_delay")
	.dwattr $C$DW$82, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |158| 
        ; call occurs [#_spi_delay] ; [] |158| 
	.dwpsn	file "../CBoardCommunication.c",line 159,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |159| 
        MOV       *-SP[5],AL            ; [CPU_] |159| 
	.dwpsn	file "../CBoardCommunication.c",line 160,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | rec |= SPI_SDO;                                                        
; 161 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$83	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$83, DW_AT_low_pc(0x00)
	.dwattr $C$DW$83, DW_AT_name("_GetSDO")
	.dwattr $C$DW$83, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |160| 
        ; call occurs [#_GetSDO] ; [] |160| 
        OR        *-SP[5],AL            ; [CPU_] |160| 
	.dwpsn	file "../CBoardCommunication.c",line 162,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 163 | //-------bit 2------------                                             
;----------------------------------------------------------------------
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$84, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |162| 
        ; call occurs [#_SPICLKLOW] ; [] |162| 
	.dwpsn	file "../CBoardCommunication.c",line 164,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |164| 
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_name("_spi_delay")
	.dwattr $C$DW$85, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |164| 
        ; call occurs [#_spi_delay] ; [] |164| 
	.dwpsn	file "../CBoardCommunication.c",line 165,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |165| 
        B         $C$L19,NTC            ; [CPU_] |165| 
        ; branchcc occurs ; [] |165| 
	.dwpsn	file "../CBoardCommunication.c",line 165,column 22,is_stmt,isa 0
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$86, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |165| 
        ; call occurs [#_SPISDA1] ; [] |165| 
        B         $C$L20,UNC            ; [CPU_] |165| 
        ; branch occurs ; [] |165| 
$C$L19:    
	.dwpsn	file "../CBoardCommunication.c",line 166,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$87, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |166| 
        ; call occurs [#_SPISDA0] ; [] |166| 
$C$L20:    
	.dwpsn	file "../CBoardCommunication.c",line 167,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |167| 
        MOV       *-SP[1],AL            ; [CPU_] |167| 
	.dwpsn	file "../CBoardCommunication.c",line 168,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 169 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |168| 
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_name("_spi_delay")
	.dwattr $C$DW$88, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |168| 
        ; call occurs [#_spi_delay] ; [] |168| 
	.dwpsn	file "../CBoardCommunication.c",line 170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$89, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |170| 
        ; call occurs [#_SPICLKHIGH] ; [] |170| 
	.dwpsn	file "../CBoardCommunication.c",line 171,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |171| 
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_name("_spi_delay")
	.dwattr $C$DW$90, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |171| 
        ; call occurs [#_spi_delay] ; [] |171| 
	.dwpsn	file "../CBoardCommunication.c",line 172,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |172| 
        MOV       *-SP[5],AL            ; [CPU_] |172| 
	.dwpsn	file "../CBoardCommunication.c",line 173,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 173 | rec |= SPI_SDO;                                                        
; 174 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_name("_GetSDO")
	.dwattr $C$DW$91, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |173| 
        ; call occurs [#_GetSDO] ; [] |173| 
        OR        *-SP[5],AL            ; [CPU_] |173| 
	.dwpsn	file "../CBoardCommunication.c",line 175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 176 | //-------bit 1------------                                             
;----------------------------------------------------------------------
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$92, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |175| 
        ; call occurs [#_SPICLKLOW] ; [] |175| 
	.dwpsn	file "../CBoardCommunication.c",line 177,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |177| 
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_name("_spi_delay")
	.dwattr $C$DW$93, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |177| 
        ; call occurs [#_spi_delay] ; [] |177| 
	.dwpsn	file "../CBoardCommunication.c",line 178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |178| 
        B         $C$L21,NTC            ; [CPU_] |178| 
        ; branchcc occurs ; [] |178| 
	.dwpsn	file "../CBoardCommunication.c",line 178,column 22,is_stmt,isa 0
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$94, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |178| 
        ; call occurs [#_SPISDA1] ; [] |178| 
        B         $C$L22,UNC            ; [CPU_] |178| 
        ; branch occurs ; [] |178| 
$C$L21:    
	.dwpsn	file "../CBoardCommunication.c",line 179,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$95	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$95, DW_AT_low_pc(0x00)
	.dwattr $C$DW$95, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$95, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |179| 
        ; call occurs [#_SPISDA0] ; [] |179| 
$C$L22:    
	.dwpsn	file "../CBoardCommunication.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[1] << #1     ; [CPU_] |180| 
        MOV       *-SP[1],AL            ; [CPU_] |180| 
	.dwpsn	file "../CBoardCommunication.c",line 181,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 182 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |181| 
$C$DW$96	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$96, DW_AT_low_pc(0x00)
	.dwattr $C$DW$96, DW_AT_name("_spi_delay")
	.dwattr $C$DW$96, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |181| 
        ; call occurs [#_spi_delay] ; [] |181| 
	.dwpsn	file "../CBoardCommunication.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$97, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |183| 
        ; call occurs [#_SPICLKHIGH] ; [] |183| 
	.dwpsn	file "../CBoardCommunication.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |184| 
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_spi_delay")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |184| 
        ; call occurs [#_spi_delay] ; [] |184| 
	.dwpsn	file "../CBoardCommunication.c",line 185,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |185| 
        MOV       *-SP[5],AL            ; [CPU_] |185| 
	.dwpsn	file "../CBoardCommunication.c",line 186,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 186 | rec |= SPI_SDO;                                                        
; 187 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_GetSDO")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |186| 
        ; call occurs [#_GetSDO] ; [] |186| 
        OR        *-SP[5],AL            ; [CPU_] |186| 
	.dwpsn	file "../CBoardCommunication.c",line 188,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 189 | //-------bit 0------------                                             
;----------------------------------------------------------------------
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$100, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |188| 
        ; call occurs [#_SPICLKLOW] ; [] |188| 
	.dwpsn	file "../CBoardCommunication.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);                          
;----------------------------------------------------------------------
        MOVB      AL,#20                ; [CPU_] |190| 
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_name("_spi_delay")
	.dwattr $C$DW$101, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |190| 
        ; call occurs [#_spi_delay] ; [] |190| 
	.dwpsn	file "../CBoardCommunication.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[1],#7            ; [CPU_] |191| 
        B         $C$L23,NTC            ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
	.dwpsn	file "../CBoardCommunication.c",line 191,column 22,is_stmt,isa 0
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$102, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |191| 
        ; call occurs [#_SPISDA1] ; [] |191| 
        B         $C$L24,UNC            ; [CPU_] |191| 
        ; branch occurs ; [] |191| 
$C$L23:    
	.dwpsn	file "../CBoardCommunication.c",line 192,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$103, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |192| 
        ; call occurs [#_SPISDA0] ; [] |192| 
$C$L24:    
	.dwpsn	file "../CBoardCommunication.c",line 193,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 194 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |193| 
$C$DW$104	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$104, DW_AT_low_pc(0x00)
	.dwattr $C$DW$104, DW_AT_name("_spi_delay")
	.dwattr $C$DW$104, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |193| 
        ; call occurs [#_spi_delay] ; [] |193| 
	.dwpsn	file "../CBoardCommunication.c",line 195,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 195 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$105, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |195| 
        ; call occurs [#_SPICLKHIGH] ; [] |195| 
	.dwpsn	file "../CBoardCommunication.c",line 196,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |196| 
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_name("_spi_delay")
	.dwattr $C$DW$106, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |196| 
        ; call occurs [#_spi_delay] ; [] |196| 
	.dwpsn	file "../CBoardCommunication.c",line 197,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[5] << #1     ; [CPU_] |197| 
        MOV       *-SP[5],AL            ; [CPU_] |197| 
	.dwpsn	file "../CBoardCommunication.c",line 198,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 198 | rec |= SPI_SDO;                                                        
; 199 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_name("_GetSDO")
	.dwattr $C$DW$107, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |198| 
        ; call occurs [#_GetSDO] ; [] |198| 
        OR        *-SP[5],AL            ; [CPU_] |198| 
	.dwpsn	file "../CBoardCommunication.c",line 200,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | SPICLKLOW();    //SPI_CLK = 0;                                         
;----------------------------------------------------------------------
$C$DW$108	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$108, DW_AT_low_pc(0x00)
	.dwattr $C$DW$108, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$108, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |200| 
        ; call occurs [#_SPICLKLOW] ; [] |200| 
	.dwpsn	file "../CBoardCommunication.c",line 202,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |202| 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_spi_delay")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |202| 
        ; call occurs [#_spi_delay] ; [] |202| 
	.dwpsn	file "../CBoardCommunication.c",line 203,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | SPISDA0();                                                             
;----------------------------------------------------------------------
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$110, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |203| 
        ; call occurs [#_SPISDA0] ; [] |203| 
	.dwpsn	file "../CBoardCommunication.c",line 205,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 205 | *prec = rec;                                                           
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |205| 
        MOV       AL,*-SP[5]            ; [CPU_] |205| 
        MOV       *+XAR4[0],AL          ; [CPU_] |205| 
	.dwpsn	file "../CBoardCommunication.c",line 207,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$39, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$39, DW_AT_TI_end_line(0xcf)
	.dwattr $C$DW$39, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$39

	.sect	".text"
	.clink
	.global	_LaserPLSwideSetA

$C$DW$112	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$112, DW_AT_name("LaserPLSwideSetA")
	.dwattr $C$DW$112, DW_AT_low_pc(_LaserPLSwideSetA)
	.dwattr $C$DW$112, DW_AT_high_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_LaserPLSwideSetA")
	.dwattr $C$DW$112, DW_AT_external
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$112, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$112, DW_AT_TI_begin_line(0xd1)
	.dwattr $C$DW$112, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$112, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "../CBoardCommunication.c",line 210,column 1,is_stmt,address _LaserPLSwideSetA,isa 0

	.dwfde $C$DW$CIE, _LaserPLSwideSetA
$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("plswide")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_plswide")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 209 | int LaserPLSwideSetA(U16 plswide) // 设置 脉宽                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LaserPLSwideSetA             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_LaserPLSwideSetA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("plswide")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_plswide")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -1]

$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("cx")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_cx")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_breg20 -2]

$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("rec")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_rec")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_breg20 -3]

$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("cpu_sr")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_breg20 -4]

$C$DW$118	.dwtag  DW_TAG_label
	.dwattr $C$DW$118, DW_AT_name("FailOut")
	.dwattr $C$DW$118, DW_AT_low_pc($C$L27)
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_FailOut")

;----------------------------------------------------------------------
; 212 | U16 cx;                                                                
; 213 | U16 rec;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |210| 
	.dwpsn	file "../CBoardCommunication.c",line 214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | CPU_SR_ALLOC();                                                        
; 216 | //ESTOP0;                                                              
; 217 | //------- 准备 -----------                                             
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |214| 
	.dwpsn	file "../CBoardCommunication.c",line 218,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | SPICLKLOW();    //SPI_CLK = 0;                                         
;----------------------------------------------------------------------
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |218| 
        ; call occurs [#_SPICLKLOW] ; [] |218| 
	.dwpsn	file "../CBoardCommunication.c",line 219,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | SPISELSB();             //选中                                         
;----------------------------------------------------------------------
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_name("_SPISELSB")
	.dwattr $C$DW$120, DW_AT_TI_call

        LCR       #_SPISELSB            ; [CPU_] |219| 
        ; call occurs [#_SPISELSB] ; [] |219| 
	.dwpsn	file "../CBoardCommunication.c",line 220,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | DELAY_US(30); // 等 30us                                               
; 222 | //-------------------------                                            
;----------------------------------------------------------------------
        MOVB      ACC,#30               ; [CPU_] |220| 
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$121, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |220| 
        ; call occurs [#_DELAY_US] ; [] |220| 
	.dwpsn	file "../CBoardCommunication.c",line 223,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 223 | DisableInterrupt;                                                      
; 225 | //---------先发 送 侦头  0xA5-----------------                         
;----------------------------------------------------------------------
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$122, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |223| 
        ; call occurs [#_CPU_SR_Save] ; [] |223| 
        MOV       *-SP[4],AL            ; [CPU_] |223| 
	.dwpsn	file "../CBoardCommunication.c",line 226,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | cx = 0xA5;                                                             
;----------------------------------------------------------------------
        MOVB      *-SP[2],#165,UNC      ; [CPU_] |226| 
	.dwpsn	file "../CBoardCommunication.c",line 227,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | LaserSendClock(cx,&rec);                                               
; 228 | //ESTOP0;                                                              
; 229 | //-------发送命令字 0x01-----------------                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |227| 
        MOV       AL,*-SP[2]            ; [CPU_] |227| 
        SUBB      XAR4,#3               ; [CPU_U] |227| 
        MOVZ      AR4,AR4               ; [CPU_] |227| 
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_LaserSendClock")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_LaserSendClock      ; [CPU_] |227| 
        ; call occurs [#_LaserSendClock] ; [] |227| 
	.dwpsn	file "../CBoardCommunication.c",line 230,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 230 | cx = 0x01;                                                             
;----------------------------------------------------------------------
        MOVB      *-SP[2],#1,UNC        ; [CPU_] |230| 
	.dwpsn	file "../CBoardCommunication.c",line 231,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | LaserSendClock(cx,&rec);                                               
; 232 | //if(rec != 0xA5)  { ESTOP0; goto FailOut; }// 返回失败                
; 233 | //ESTOP0;                                                              
; 234 | //-------发送 高8 位-----------------                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |231| 
        MOV       AL,*-SP[2]            ; [CPU_] |231| 
        SUBB      XAR4,#3               ; [CPU_U] |231| 
        MOVZ      AR4,AR4               ; [CPU_] |231| 
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_name("_LaserSendClock")
	.dwattr $C$DW$124, DW_AT_TI_call

        LCR       #_LaserSendClock      ; [CPU_] |231| 
        ; call occurs [#_LaserSendClock] ; [] |231| 
	.dwpsn	file "../CBoardCommunication.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | cx = (plswide>>8)&0x0FF;                                               
;----------------------------------------------------------------------
        AND       AL,*-SP[1],#0xff00    ; [CPU_] |235| 
        LSR       AL,8                  ; [CPU_] |235| 
        MOV       *-SP[2],AL            ; [CPU_] |235| 
	.dwpsn	file "../CBoardCommunication.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | LaserSendClock(cx,&rec);                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |236| 
        SUBB      XAR4,#3               ; [CPU_U] |236| 
        MOVZ      AR4,AR4               ; [CPU_] |236| 
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_LaserSendClock")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_LaserSendClock      ; [CPU_] |236| 
        ; call occurs [#_LaserSendClock] ; [] |236| 
	.dwpsn	file "../CBoardCommunication.c",line 237,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | if(rec != 0x00)  { ESTOP0; goto FailOut; }// 返回失败                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |237| 
        B         $C$L25,EQ             ; [CPU_] |237| 
        ; branchcc occurs ; [] |237| 
	.dwpsn	file "../CBoardCommunication.c",line 237,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 239 | //-------发送 低8 位-----------------                                  
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "../CBoardCommunication.c",line 237,column 29,is_stmt,isa 0
        B         $C$L27,UNC            ; [CPU_] |237| 
        ; branch occurs ; [] |237| 
$C$L25:    
	.dwpsn	file "../CBoardCommunication.c",line 240,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 240 | cx = (plswide>>0)&0x0FF;                                               
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |240| 
        ANDB      AL,#0xff              ; [CPU_] |240| 
        MOV       *-SP[2],AL            ; [CPU_] |240| 
	.dwpsn	file "../CBoardCommunication.c",line 241,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | LaserSendClock(cx,&rec);                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |241| 
        SUBB      XAR4,#3               ; [CPU_U] |241| 
        MOVZ      AR4,AR4               ; [CPU_] |241| 
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_name("_LaserSendClock")
	.dwattr $C$DW$126, DW_AT_TI_call

        LCR       #_LaserSendClock      ; [CPU_] |241| 
        ; call occurs [#_LaserSendClock] ; [] |241| 
	.dwpsn	file "../CBoardCommunication.c",line 242,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | if(rec != 0x00)  { ESTOP0; goto FailOut; }// 返回失败                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |242| 
        B         $C$L26,EQ             ; [CPU_] |242| 
        ; branchcc occurs ; [] |242| 
	.dwpsn	file "../CBoardCommunication.c",line 242,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | //-------------恢复-------------                                       
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "../CBoardCommunication.c",line 242,column 29,is_stmt,isa 0
        B         $C$L27,UNC            ; [CPU_] |242| 
        ; branch occurs ; [] |242| 
$C$L26:    
	.dwpsn	file "../CBoardCommunication.c",line 245,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | spi_delay(SPI_QIYUDELAY); // 20us;                                     
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |245| 
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_spi_delay")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |245| 
        ; call occurs [#_spi_delay] ; [] |245| 
	.dwpsn	file "../CBoardCommunication.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | SPIUNSELSB();   //spi复位                                              
;----------------------------------------------------------------------
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_SPIUNSELSB")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_SPIUNSELSB          ; [CPU_] |246| 
        ; call occurs [#_SPIUNSELSB] ; [] |246| 
	.dwpsn	file "../CBoardCommunication.c",line 247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | DELAY_US(SPI_QIYUDELAY); //(10);                                       
;----------------------------------------------------------------------
        MOVB      ACC,#40               ; [CPU_] |247| 
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$129, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |247| 
        ; call occurs [#_DELAY_US] ; [] |247| 
	.dwpsn	file "../CBoardCommunication.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |248| 
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$130, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |248| 
        ; call occurs [#_CPU_SR_Restore] ; [] |248| 
	.dwpsn	file "../CBoardCommunication.c",line 249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | return true;                                                           
; 251 | FailOut:        // 返回失败                                            
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |249| 
        B         $C$L28,UNC            ; [CPU_] |249| 
        ; branch occurs ; [] |249| 
$C$L27:    
	.dwpsn	file "../CBoardCommunication.c",line 252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | SPIUNSELSB();   //spi复位                                              
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_SPIUNSELSB")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_SPIUNSELSB          ; [CPU_] |252| 
        ; call occurs [#_SPIUNSELSB] ; [] |252| 
	.dwpsn	file "../CBoardCommunication.c",line 253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | DELAY_US(SPI_QIYUDELAY); //(10);                                       
;----------------------------------------------------------------------
        MOVB      ACC,#40               ; [CPU_] |253| 
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |253| 
        ; call occurs [#_DELAY_US] ; [] |253| 
	.dwpsn	file "../CBoardCommunication.c",line 254,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |254| 
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$133, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |254| 
        ; call occurs [#_CPU_SR_Restore] ; [] |254| 
	.dwpsn	file "../CBoardCommunication.c",line 255,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 255 | return false;                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |255| 
$C$L28:    
	.dwpsn	file "../CBoardCommunication.c",line 257,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$112, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$112, DW_AT_TI_end_line(0x101)
	.dwattr $C$DW$112, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$112

	.sect	".text"
	.clink
	.global	_LaserPLSwideSet

$C$DW$135	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$135, DW_AT_name("LaserPLSwideSet")
	.dwattr $C$DW$135, DW_AT_low_pc(_LaserPLSwideSet)
	.dwattr $C$DW$135, DW_AT_high_pc(0x00)
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_LaserPLSwideSet")
	.dwattr $C$DW$135, DW_AT_external
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$135, DW_AT_TI_begin_line(0x103)
	.dwattr $C$DW$135, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$135, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "../CBoardCommunication.c",line 260,column 1,is_stmt,address _LaserPLSwideSet,isa 0

	.dwfde $C$DW$CIE, _LaserPLSwideSet
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("plswide")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_plswide")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 259 | int LaserPLSwideSet(U16 plswide) // 设置 脉宽                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LaserPLSwideSet              FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  0 SOE     *
;***************************************************************

_LaserPLSwideSet:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("plswide")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_plswide")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_breg20 -1]

$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("i")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -2]

$C$DW$139	.dwtag  DW_TAG_variable
	.dwattr $C$DW$139, DW_AT_name("nRet")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_breg20 -3]

        MOV       *-SP[1],AL            ; [CPU_] |260| 
	.dwpsn	file "../CBoardCommunication.c",line 261,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | int i = 0;                                                             
; 262 | int nRet; // = LaserPLSwideSetA(plswide);                              
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |261| 
	.dwpsn	file "../CBoardCommunication.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | ESTOP0;                                                                
; 264 | do{                                                                    
;----------------------------------------------------------------------
 ESTOP0
$C$L29:    
	.dwpsn	file "../CBoardCommunication.c",line 265,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | i++;                                                                   
;----------------------------------------------------------------------
        INC       *-SP[2]               ; [CPU_] |265| 
	.dwpsn	file "../CBoardCommunication.c",line 266,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | nRet = LaserPLSwideSetA(plswide);                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |266| 
        SPM       #0                    ; [CPU_] 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_LaserPLSwideSetA")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_LaserPLSwideSetA    ; [CPU_] |266| 
        ; call occurs [#_LaserPLSwideSetA] ; [] |266| 
        MOV       *-SP[3],AL            ; [CPU_] |266| 
	.dwpsn	file "../CBoardCommunication.c",line 267,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | if(nRet != true)  DELAY_US(100000);  // 100ms后再通信                  
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |267| 
        B         $C$L30,EQ             ; [CPU_] |267| 
        ; branchcc occurs ; [] |267| 
	.dwpsn	file "../CBoardCommunication.c",line 267,column 21,is_stmt,isa 0
        MOVL      XAR4,#100000          ; [CPU_U] |267| 
        MOVL      ACC,XAR4              ; [CPU_] |267| 
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$141, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |267| 
        ; call occurs [#_DELAY_US] ; [] |267| 
$C$L30:    
	.dwpsn	file "../CBoardCommunication.c",line 268,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | if(i > 10)  return LASERCOMERR; // 激光通信出错                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |268| 
        CMPB      AL,#10                ; [CPU_] |268| 
        B         $C$L31,LEQ            ; [CPU_] |268| 
        ; branchcc occurs ; [] |268| 
	.dwpsn	file "../CBoardCommunication.c",line 268,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#216               ; [CPU_] |268| 
        B         $C$L32,UNC            ; [CPU_] |268| 
        ; branch occurs ; [] |268| 
$C$L31:    
	.dwpsn	file "../CBoardCommunication.c",line 271,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | }while(nRet !=true );                                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |271| 
        CMPB      AL,#1                 ; [CPU_] |271| 
        B         $C$L29,NEQ            ; [CPU_] |271| 
        ; branchcc occurs ; [] |271| 
	.dwpsn	file "../CBoardCommunication.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |272| 
$C$L32:    
	.dwpsn	file "../CBoardCommunication.c",line 273,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$135, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$135, DW_AT_TI_end_line(0x111)
	.dwattr $C$DW$135, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$135

	.sect	".text"
	.clink
	.global	_SpiComm_send

$C$DW$143	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$143, DW_AT_name("SpiComm_send")
	.dwattr $C$DW$143, DW_AT_low_pc(_SpiComm_send)
	.dwattr $C$DW$143, DW_AT_high_pc(0x00)
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_SpiComm_send")
	.dwattr $C$DW$143, DW_AT_external
	.dwattr $C$DW$143, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$143, DW_AT_TI_begin_line(0x114)
	.dwattr $C$DW$143, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$143, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "../CBoardCommunication.c",line 277,column 1,is_stmt,address _SpiComm_send,isa 0

	.dwfde $C$DW$CIE, _SpiComm_send
$C$DW$144	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$144, DW_AT_name("cc")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 276 | void SpiComm_send(unsigned char *cc)                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SpiComm_send                 FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_SpiComm_send:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$145	.dwtag  DW_TAG_variable
	.dwattr $C$DW$145, DW_AT_name("cc")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_breg20 -2]

$C$DW$146	.dwtag  DW_TAG_variable
	.dwattr $C$DW$146, DW_AT_name("cx")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_cx")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_breg20 -3]

$C$DW$147	.dwtag  DW_TAG_variable
	.dwattr $C$DW$147, DW_AT_name("rec")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_rec")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_breg20 -4]

$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("cpu_sr")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_breg20 -5]

        MOVL      *-SP[2],XAR4          ; [CPU_] |277| 
	.dwpsn	file "../CBoardCommunication.c",line 278,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | unsigned char cx = *cc;                                                
; 279 | unsigned char rec;                                                     
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[2]          ; [CPU_] |278| 
        MOV       AL,*XAR7              ; [CPU_] |278| 
        MOV       *-SP[3],AL            ; [CPU_] |278| 
	.dwpsn	file "../CBoardCommunication.c",line 280,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |280| 
	.dwpsn	file "../CBoardCommunication.c",line 282,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 282 | SPICLKLOW();    //SPI_CLK = 0;                                         
;----------------------------------------------------------------------
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |282| 
        ; call occurs [#_SPICLKLOW] ; [] |282| 
	.dwpsn	file "../CBoardCommunication.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | SPISELSB();             //选中                                         
;----------------------------------------------------------------------
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_name("_SPISELSB")
	.dwattr $C$DW$150, DW_AT_TI_call

        LCR       #_SPISELSB            ; [CPU_] |283| 
        ; call occurs [#_SPISELSB] ; [] |283| 
	.dwpsn	file "../CBoardCommunication.c",line 284,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | if((cx & 0x80) > 0) SPISDA1(); // 置 1                                 
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |284| 
        B         $C$L33,NTC            ; [CPU_] |284| 
        ; branchcc occurs ; [] |284| 
	.dwpsn	file "../CBoardCommunication.c",line 284,column 22,is_stmt,isa 0
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |284| 
        ; call occurs [#_SPISDA1] ; [] |284| 
        B         $C$L34,UNC            ; [CPU_] |284| 
        ; branch occurs ; [] |284| 
$C$L33:    
	.dwpsn	file "../CBoardCommunication.c",line 285,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | else                            SPISDA0();      // 清 0                
;----------------------------------------------------------------------
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |285| 
        ; call occurs [#_SPISDA0] ; [] |285| 
$C$L34:    
	.dwpsn	file "../CBoardCommunication.c",line 286,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |286| 
        MOV       *-SP[3],AL            ; [CPU_] |286| 
	.dwpsn	file "../CBoardCommunication.c",line 287,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | rec = 0;                                                               
; 288 | //-------bit 7------------                                             
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |287| 
	.dwpsn	file "../CBoardCommunication.c",line 289,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | DELAY_US(30); // 等 30us                                               
;----------------------------------------------------------------------
        MOVB      ACC,#30               ; [CPU_] |289| 
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |289| 
        ; call occurs [#_DELAY_US] ; [] |289| 
	.dwpsn	file "../CBoardCommunication.c",line 290,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 290 | DisableInterrupt;                                                      
; 291 | //CLK HIGH                                                             
;----------------------------------------------------------------------
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |290| 
        ; call occurs [#_CPU_SR_Save] ; [] |290| 
        MOV       *-SP[5],AL            ; [CPU_] |290| 
	.dwpsn	file "../CBoardCommunication.c",line 292,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |292| 
        ; call occurs [#_SPICLKHIGH] ; [] |292| 
	.dwpsn	file "../CBoardCommunication.c",line 293,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |293| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_spi_delay")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |293| 
        ; call occurs [#_spi_delay] ; [] |293| 
	.dwpsn	file "../CBoardCommunication.c",line 294,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | rec |= SPI_SDO;                                                        
; 295 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_GetSDO")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |294| 
        ; call occurs [#_GetSDO] ; [] |294| 
        OR        *-SP[4],AL            ; [CPU_] |294| 
	.dwpsn	file "../CBoardCommunication.c",line 296,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 297 | //-------bit 6------------                                             
;----------------------------------------------------------------------
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |296| 
        ; call occurs [#_SPICLKLOW] ; [] |296| 
	.dwpsn	file "../CBoardCommunication.c",line 298,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |298| 
        B         $C$L35,NTC            ; [CPU_] |298| 
        ; branchcc occurs ; [] |298| 
	.dwpsn	file "../CBoardCommunication.c",line 298,column 22,is_stmt,isa 0
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |298| 
        ; call occurs [#_SPISDA1] ; [] |298| 
        B         $C$L36,UNC            ; [CPU_] |298| 
        ; branch occurs ; [] |298| 
$C$L35:    
	.dwpsn	file "../CBoardCommunication.c",line 299,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$160, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |299| 
        ; call occurs [#_SPISDA0] ; [] |299| 
$C$L36:    
	.dwpsn	file "../CBoardCommunication.c",line 300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |300| 
        MOV       *-SP[3],AL            ; [CPU_] |300| 
	.dwpsn	file "../CBoardCommunication.c",line 301,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 301 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 302 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |301| 
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_name("_spi_delay")
	.dwattr $C$DW$161, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |301| 
        ; call occurs [#_spi_delay] ; [] |301| 
	.dwpsn	file "../CBoardCommunication.c",line 303,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |303| 
        ; call occurs [#_SPICLKHIGH] ; [] |303| 
	.dwpsn	file "../CBoardCommunication.c",line 304,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |304| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_spi_delay")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |304| 
        ; call occurs [#_spi_delay] ; [] |304| 
	.dwpsn	file "../CBoardCommunication.c",line 305,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |305| 
        MOV       *-SP[4],AL            ; [CPU_] |305| 
	.dwpsn	file "../CBoardCommunication.c",line 306,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | rec |= SPI_SDO;                                                        
; 307 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_GetSDO")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |306| 
        ; call occurs [#_GetSDO] ; [] |306| 
        OR        *-SP[4],AL            ; [CPU_] |306| 
	.dwpsn	file "../CBoardCommunication.c",line 308,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 309 | //-------bit 5------------                                             
;----------------------------------------------------------------------
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |308| 
        ; call occurs [#_SPICLKLOW] ; [] |308| 
	.dwpsn	file "../CBoardCommunication.c",line 310,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |310| 
        B         $C$L37,NTC            ; [CPU_] |310| 
        ; branchcc occurs ; [] |310| 
	.dwpsn	file "../CBoardCommunication.c",line 310,column 22,is_stmt,isa 0
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |310| 
        ; call occurs [#_SPISDA1] ; [] |310| 
        B         $C$L38,UNC            ; [CPU_] |310| 
        ; branch occurs ; [] |310| 
$C$L37:    
	.dwpsn	file "../CBoardCommunication.c",line 311,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$167, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |311| 
        ; call occurs [#_SPISDA0] ; [] |311| 
$C$L38:    
	.dwpsn	file "../CBoardCommunication.c",line 312,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 312 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |312| 
        MOV       *-SP[3],AL            ; [CPU_] |312| 
	.dwpsn	file "../CBoardCommunication.c",line 313,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 313 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 314 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |313| 
$C$DW$168	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$168, DW_AT_low_pc(0x00)
	.dwattr $C$DW$168, DW_AT_name("_spi_delay")
	.dwattr $C$DW$168, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |313| 
        ; call occurs [#_spi_delay] ; [] |313| 
	.dwpsn	file "../CBoardCommunication.c",line 315,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$169	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$169, DW_AT_low_pc(0x00)
	.dwattr $C$DW$169, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$169, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |315| 
        ; call occurs [#_SPICLKHIGH] ; [] |315| 
	.dwpsn	file "../CBoardCommunication.c",line 316,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |316| 
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_spi_delay")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |316| 
        ; call occurs [#_spi_delay] ; [] |316| 
	.dwpsn	file "../CBoardCommunication.c",line 317,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |317| 
        MOV       *-SP[4],AL            ; [CPU_] |317| 
	.dwpsn	file "../CBoardCommunication.c",line 318,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 318 | rec |= SPI_SDO;                                                        
; 319 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_GetSDO")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |318| 
        ; call occurs [#_GetSDO] ; [] |318| 
        OR        *-SP[4],AL            ; [CPU_] |318| 
	.dwpsn	file "../CBoardCommunication.c",line 320,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 321 | //-------bit 4------------                                             
;----------------------------------------------------------------------
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$172, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |320| 
        ; call occurs [#_SPICLKLOW] ; [] |320| 
	.dwpsn	file "../CBoardCommunication.c",line 322,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 322 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |322| 
        B         $C$L39,NTC            ; [CPU_] |322| 
        ; branchcc occurs ; [] |322| 
	.dwpsn	file "../CBoardCommunication.c",line 322,column 22,is_stmt,isa 0
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$173, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |322| 
        ; call occurs [#_SPISDA1] ; [] |322| 
        B         $C$L40,UNC            ; [CPU_] |322| 
        ; branch occurs ; [] |322| 
$C$L39:    
	.dwpsn	file "../CBoardCommunication.c",line 323,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$174	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$174, DW_AT_low_pc(0x00)
	.dwattr $C$DW$174, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$174, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |323| 
        ; call occurs [#_SPISDA0] ; [] |323| 
$C$L40:    
	.dwpsn	file "../CBoardCommunication.c",line 324,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 324 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |324| 
        MOV       *-SP[3],AL            ; [CPU_] |324| 
	.dwpsn	file "../CBoardCommunication.c",line 325,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 326 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |325| 
$C$DW$175	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$175, DW_AT_low_pc(0x00)
	.dwattr $C$DW$175, DW_AT_name("_spi_delay")
	.dwattr $C$DW$175, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |325| 
        ; call occurs [#_spi_delay] ; [] |325| 
	.dwpsn	file "../CBoardCommunication.c",line 327,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |327| 
        ; call occurs [#_SPICLKHIGH] ; [] |327| 
	.dwpsn	file "../CBoardCommunication.c",line 328,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | spi_delay(SPI_QIYUDELAY); //(100);                                     
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |328| 
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_spi_delay")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |328| 
        ; call occurs [#_spi_delay] ; [] |328| 
	.dwpsn	file "../CBoardCommunication.c",line 329,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |329| 
        MOV       *-SP[4],AL            ; [CPU_] |329| 
	.dwpsn	file "../CBoardCommunication.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | rec |= SPI_SDO;                                                        
; 331 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_GetSDO")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |330| 
        ; call occurs [#_GetSDO] ; [] |330| 
        OR        *-SP[4],AL            ; [CPU_] |330| 
	.dwpsn	file "../CBoardCommunication.c",line 332,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 332 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 333 | //-------bit 3------------                                             
;----------------------------------------------------------------------
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |332| 
        ; call occurs [#_SPICLKLOW] ; [] |332| 
	.dwpsn	file "../CBoardCommunication.c",line 334,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 334 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |334| 
        B         $C$L41,NTC            ; [CPU_] |334| 
        ; branchcc occurs ; [] |334| 
	.dwpsn	file "../CBoardCommunication.c",line 334,column 22,is_stmt,isa 0
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |334| 
        ; call occurs [#_SPISDA1] ; [] |334| 
        B         $C$L42,UNC            ; [CPU_] |334| 
        ; branch occurs ; [] |334| 
$C$L41:    
	.dwpsn	file "../CBoardCommunication.c",line 335,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$181, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |335| 
        ; call occurs [#_SPISDA0] ; [] |335| 
$C$L42:    
	.dwpsn	file "../CBoardCommunication.c",line 336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |336| 
        MOV       *-SP[3],AL            ; [CPU_] |336| 
	.dwpsn	file "../CBoardCommunication.c",line 337,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 338 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |337| 
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_name("_spi_delay")
	.dwattr $C$DW$182, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |337| 
        ; call occurs [#_spi_delay] ; [] |337| 
	.dwpsn	file "../CBoardCommunication.c",line 339,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$183	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$183, DW_AT_low_pc(0x00)
	.dwattr $C$DW$183, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$183, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |339| 
        ; call occurs [#_SPICLKHIGH] ; [] |339| 
	.dwpsn	file "../CBoardCommunication.c",line 340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |340| 
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_spi_delay")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |340| 
        ; call occurs [#_spi_delay] ; [] |340| 
	.dwpsn	file "../CBoardCommunication.c",line 341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |341| 
        MOV       *-SP[4],AL            ; [CPU_] |341| 
	.dwpsn	file "../CBoardCommunication.c",line 342,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | rec |= SPI_SDO;                                                        
; 343 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_GetSDO")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |342| 
        ; call occurs [#_GetSDO] ; [] |342| 
        OR        *-SP[4],AL            ; [CPU_] |342| 
	.dwpsn	file "../CBoardCommunication.c",line 344,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 345 | //-------bit 2------------                                             
;----------------------------------------------------------------------
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |344| 
        ; call occurs [#_SPICLKLOW] ; [] |344| 
	.dwpsn	file "../CBoardCommunication.c",line 346,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |346| 
        B         $C$L43,NTC            ; [CPU_] |346| 
        ; branchcc occurs ; [] |346| 
	.dwpsn	file "../CBoardCommunication.c",line 346,column 22,is_stmt,isa 0
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |346| 
        ; call occurs [#_SPISDA1] ; [] |346| 
        B         $C$L44,UNC            ; [CPU_] |346| 
        ; branch occurs ; [] |346| 
$C$L43:    
	.dwpsn	file "../CBoardCommunication.c",line 347,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |347| 
        ; call occurs [#_SPISDA0] ; [] |347| 
$C$L44:    
	.dwpsn	file "../CBoardCommunication.c",line 348,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |348| 
        MOV       *-SP[3],AL            ; [CPU_] |348| 
	.dwpsn	file "../CBoardCommunication.c",line 349,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 350 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |349| 
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_spi_delay")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |349| 
        ; call occurs [#_spi_delay] ; [] |349| 
	.dwpsn	file "../CBoardCommunication.c",line 351,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$190, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |351| 
        ; call occurs [#_SPICLKHIGH] ; [] |351| 
	.dwpsn	file "../CBoardCommunication.c",line 352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |352| 
$C$DW$191	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$191, DW_AT_low_pc(0x00)
	.dwattr $C$DW$191, DW_AT_name("_spi_delay")
	.dwattr $C$DW$191, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |352| 
        ; call occurs [#_spi_delay] ; [] |352| 
	.dwpsn	file "../CBoardCommunication.c",line 353,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |353| 
        MOV       *-SP[4],AL            ; [CPU_] |353| 
	.dwpsn	file "../CBoardCommunication.c",line 354,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 354 | rec |= SPI_SDO;                                                        
; 355 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_name("_GetSDO")
	.dwattr $C$DW$192, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |354| 
        ; call occurs [#_GetSDO] ; [] |354| 
        OR        *-SP[4],AL            ; [CPU_] |354| 
	.dwpsn	file "../CBoardCommunication.c",line 356,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 357 | //-------bit 1------------                                             
;----------------------------------------------------------------------
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$193, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |356| 
        ; call occurs [#_SPICLKLOW] ; [] |356| 
	.dwpsn	file "../CBoardCommunication.c",line 358,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |358| 
        B         $C$L45,NTC            ; [CPU_] |358| 
        ; branchcc occurs ; [] |358| 
	.dwpsn	file "../CBoardCommunication.c",line 358,column 22,is_stmt,isa 0
$C$DW$194	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$194, DW_AT_low_pc(0x00)
	.dwattr $C$DW$194, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$194, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |358| 
        ; call occurs [#_SPISDA1] ; [] |358| 
        B         $C$L46,UNC            ; [CPU_] |358| 
        ; branch occurs ; [] |358| 
$C$L45:    
	.dwpsn	file "../CBoardCommunication.c",line 359,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |359| 
        ; call occurs [#_SPISDA0] ; [] |359| 
$C$L46:    
	.dwpsn	file "../CBoardCommunication.c",line 360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[3] << #1     ; [CPU_] |360| 
        MOV       *-SP[3],AL            ; [CPU_] |360| 
	.dwpsn	file "../CBoardCommunication.c",line 361,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 362 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |361| 
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_name("_spi_delay")
	.dwattr $C$DW$196, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |361| 
        ; call occurs [#_spi_delay] ; [] |361| 
	.dwpsn	file "../CBoardCommunication.c",line 363,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 363 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$197, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |363| 
        ; call occurs [#_SPICLKHIGH] ; [] |363| 
	.dwpsn	file "../CBoardCommunication.c",line 364,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 364 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |364| 
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_name("_spi_delay")
	.dwattr $C$DW$198, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |364| 
        ; call occurs [#_spi_delay] ; [] |364| 
	.dwpsn	file "../CBoardCommunication.c",line 365,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |365| 
        MOV       *-SP[4],AL            ; [CPU_] |365| 
	.dwpsn	file "../CBoardCommunication.c",line 366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | rec |= SPI_SDO;                                                        
; 367 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_GetSDO")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |366| 
        ; call occurs [#_GetSDO] ; [] |366| 
        OR        *-SP[4],AL            ; [CPU_] |366| 
	.dwpsn	file "../CBoardCommunication.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 369 | //-------bit 0------------                                             
;----------------------------------------------------------------------
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |368| 
        ; call occurs [#_SPICLKLOW] ; [] |368| 
	.dwpsn	file "../CBoardCommunication.c",line 370,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | if((cx & 0x80) > 0) SPISDA1();                                         
;----------------------------------------------------------------------
        TBIT      *-SP[3],#7            ; [CPU_] |370| 
        B         $C$L47,NTC            ; [CPU_] |370| 
        ; branchcc occurs ; [] |370| 
	.dwpsn	file "../CBoardCommunication.c",line 370,column 22,is_stmt,isa 0
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_SPISDA1")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_SPISDA1             ; [CPU_] |370| 
        ; call occurs [#_SPISDA1] ; [] |370| 
        B         $C$L48,UNC            ; [CPU_] |370| 
        ; branch occurs ; [] |370| 
$C$L47:    
	.dwpsn	file "../CBoardCommunication.c",line 371,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | else                            SPISDA0();                             
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |371| 
        ; call occurs [#_SPISDA0] ; [] |371| 
$C$L48:    
	.dwpsn	file "../CBoardCommunication.c",line 372,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 372 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
; 373 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |372| 
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_name("_spi_delay")
	.dwattr $C$DW$203, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |372| 
        ; call occurs [#_spi_delay] ; [] |372| 
	.dwpsn	file "../CBoardCommunication.c",line 374,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 374 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$204	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$204, DW_AT_low_pc(0x00)
	.dwattr $C$DW$204, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$204, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |374| 
        ; call occurs [#_SPICLKHIGH] ; [] |374| 
	.dwpsn	file "../CBoardCommunication.c",line 375,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | spi_delay(SPI_QIYUDELAY); //spi_delay(100);                            
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |375| 
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_spi_delay")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |375| 
        ; call occurs [#_spi_delay] ; [] |375| 
	.dwpsn	file "../CBoardCommunication.c",line 376,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | rec <<= 1;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[4] << #1     ; [CPU_] |376| 
        MOV       *-SP[4],AL            ; [CPU_] |376| 
	.dwpsn	file "../CBoardCommunication.c",line 377,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 377 | rec |= SPI_SDO;                                                        
; 378 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_name("_GetSDO")
	.dwattr $C$DW$206, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |377| 
        ; call occurs [#_GetSDO] ; [] |377| 
        OR        *-SP[4],AL            ; [CPU_] |377| 
	.dwpsn	file "../CBoardCommunication.c",line 379,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 380 | //-------------恢复-------------                                       
;----------------------------------------------------------------------
$C$DW$207	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$207, DW_AT_low_pc(0x00)
	.dwattr $C$DW$207, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$207, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |379| 
        ; call occurs [#_SPICLKLOW] ; [] |379| 
	.dwpsn	file "../CBoardCommunication.c",line 381,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | spi_delay(SPI_QIYUDELAY); // 20us;                                     
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |381| 
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_spi_delay")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |381| 
        ; call occurs [#_spi_delay] ; [] |381| 
	.dwpsn	file "../CBoardCommunication.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |383| 
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |383| 
        ; call occurs [#_CPU_SR_Restore] ; [] |383| 
	.dwpsn	file "../CBoardCommunication.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | SPIUNSELSB();   //spi复位                                              
;----------------------------------------------------------------------
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_SPIUNSELSB")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_SPIUNSELSB          ; [CPU_] |384| 
        ; call occurs [#_SPIUNSELSB] ; [] |384| 
	.dwpsn	file "../CBoardCommunication.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | DELAY_US(SPI_QIYUDELAY); //(10);                                       
;----------------------------------------------------------------------
        MOVB      ACC,#40               ; [CPU_] |385| 
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$211, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |385| 
        ; call occurs [#_DELAY_US] ; [] |385| 
	.dwpsn	file "../CBoardCommunication.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | *cc = rec;                                                             
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |386| 
        MOV       AL,*-SP[4]            ; [CPU_] |386| 
        MOV       *+XAR4[0],AL          ; [CPU_] |386| 
	.dwpsn	file "../CBoardCommunication.c",line 388,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$143, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$143, DW_AT_TI_end_line(0x184)
	.dwattr $C$DW$143, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$143

	.sect	".text"
	.clink
	.global	_SpiComm_receive

$C$DW$213	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$213, DW_AT_name("SpiComm_receive")
	.dwattr $C$DW$213, DW_AT_low_pc(_SpiComm_receive)
	.dwattr $C$DW$213, DW_AT_high_pc(0x00)
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_SpiComm_receive")
	.dwattr $C$DW$213, DW_AT_external
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$213, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$213, DW_AT_TI_begin_line(0x187)
	.dwattr $C$DW$213, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$213, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../CBoardCommunication.c",line 392,column 1,is_stmt,address _SpiComm_receive,isa 0

	.dwfde $C$DW$CIE, _SpiComm_receive
;----------------------------------------------------------------------
; 391 | unsigned char SpiComm_receive(void)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SpiComm_receive              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SpiComm_receive:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("cpu_sr")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_breg20 -1]

$C$DW$215	.dwtag  DW_TAG_variable
	.dwattr $C$DW$215, DW_AT_name("cx")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_cx")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "../CBoardCommunication.c",line 393,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | CPU_SR_ALLOC();                                                        
; 394 | unsigned char cx;                                                      
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |393| 
	.dwpsn	file "../CBoardCommunication.c",line 395,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 395 | SPICLKLOW();    //SPI_CLK = 0;                                         
;----------------------------------------------------------------------
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$216, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |395| 
        ; call occurs [#_SPICLKLOW] ; [] |395| 
	.dwpsn	file "../CBoardCommunication.c",line 396,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | SPISELSB();     //                                                     
;----------------------------------------------------------------------
$C$DW$217	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$217, DW_AT_low_pc(0x00)
	.dwattr $C$DW$217, DW_AT_name("_SPISELSB")
	.dwattr $C$DW$217, DW_AT_TI_call

        LCR       #_SPISELSB            ; [CPU_] |396| 
        ; call occurs [#_SPISELSB] ; [] |396| 
	.dwpsn	file "../CBoardCommunication.c",line 397,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 397 | SPISDA0();      //SPI_SDA0 = 1;   //SDA清0                             
;----------------------------------------------------------------------
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_SPISDA0")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_SPISDA0             ; [CPU_] |397| 
        ; call occurs [#_SPISDA0] ; [] |397| 
	.dwpsn	file "../CBoardCommunication.c",line 398,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | cx = 0;                                                                
; 399 | //-------bit 7------------                                             
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |398| 
	.dwpsn	file "../CBoardCommunication.c",line 400,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | DELAY_US(CrevDly);      //100US                                        
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_CrevDly          ; [CPU_U] 
        MOV       ACC,@_CrevDly         ; [CPU_] |400| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |400| 
        ; call occurs [#_DELAY_US] ; [] |400| 
	.dwpsn	file "../CBoardCommunication.c",line 401,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 401 | DisableInterrupt;                                                      
; 402 | //CLK HIGH                                                             
;----------------------------------------------------------------------
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |401| 
        ; call occurs [#_CPU_SR_Save] ; [] |401| 
        MOV       *-SP[1],AL            ; [CPU_] |401| 
	.dwpsn	file "../CBoardCommunication.c",line 403,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 403 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |403| 
        ; call occurs [#_SPICLKHIGH] ; [] |403| 
	.dwpsn	file "../CBoardCommunication.c",line 404,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 404 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |404| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_spi_delay")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |404| 
        ; call occurs [#_spi_delay] ; [] |404| 
	.dwpsn	file "../CBoardCommunication.c",line 405,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 405 | cx |= SPI_SDO;                                                         
; 406 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_GetSDO")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |405| 
        ; call occurs [#_GetSDO] ; [] |405| 
        OR        *-SP[2],AL            ; [CPU_] |405| 
	.dwpsn	file "../CBoardCommunication.c",line 407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 408 | //-------bit 6------------                                             
;----------------------------------------------------------------------
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |407| 
        ; call occurs [#_SPICLKLOW] ; [] |407| 
	.dwpsn	file "../CBoardCommunication.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |409| 
        MOV       *-SP[2],AL            ; [CPU_] |409| 
	.dwpsn	file "../CBoardCommunication.c",line 410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | spi_delay(SPI_QIYUDELAY);                                              
; 411 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |410| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_spi_delay")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |410| 
        ; call occurs [#_spi_delay] ; [] |410| 
	.dwpsn	file "../CBoardCommunication.c",line 412,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 412 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |412| 
        ; call occurs [#_SPICLKHIGH] ; [] |412| 
	.dwpsn	file "../CBoardCommunication.c",line 413,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |413| 
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_name("_spi_delay")
	.dwattr $C$DW$227, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |413| 
        ; call occurs [#_spi_delay] ; [] |413| 
	.dwpsn	file "../CBoardCommunication.c",line 414,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | cx |= SPI_SDO;                                                         
; 415 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_GetSDO")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |414| 
        ; call occurs [#_GetSDO] ; [] |414| 
        OR        *-SP[2],AL            ; [CPU_] |414| 
	.dwpsn	file "../CBoardCommunication.c",line 416,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 417 | //-------bit 5------------                                             
;----------------------------------------------------------------------
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |416| 
        ; call occurs [#_SPICLKLOW] ; [] |416| 
	.dwpsn	file "../CBoardCommunication.c",line 418,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |418| 
        MOV       *-SP[2],AL            ; [CPU_] |418| 
	.dwpsn	file "../CBoardCommunication.c",line 419,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | spi_delay(SPI_QIYUDELAY);                                              
; 420 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |419| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_spi_delay")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |419| 
        ; call occurs [#_spi_delay] ; [] |419| 
	.dwpsn	file "../CBoardCommunication.c",line 421,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$231, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |421| 
        ; call occurs [#_SPICLKHIGH] ; [] |421| 
	.dwpsn	file "../CBoardCommunication.c",line 422,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |422| 
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_name("_spi_delay")
	.dwattr $C$DW$232, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |422| 
        ; call occurs [#_spi_delay] ; [] |422| 
	.dwpsn	file "../CBoardCommunication.c",line 423,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 423 | cx |= SPI_SDO;                                                         
; 424 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_name("_GetSDO")
	.dwattr $C$DW$233, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |423| 
        ; call occurs [#_GetSDO] ; [] |423| 
        OR        *-SP[2],AL            ; [CPU_] |423| 
	.dwpsn	file "../CBoardCommunication.c",line 425,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 425 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 426 | //-------bit 4------------                                             
;----------------------------------------------------------------------
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$234, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |425| 
        ; call occurs [#_SPICLKLOW] ; [] |425| 
	.dwpsn	file "../CBoardCommunication.c",line 427,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 427 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |427| 
        MOV       *-SP[2],AL            ; [CPU_] |427| 
	.dwpsn	file "../CBoardCommunication.c",line 428,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 428 | spi_delay(SPI_QIYUDELAY);                                              
; 429 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |428| 
$C$DW$235	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$235, DW_AT_low_pc(0x00)
	.dwattr $C$DW$235, DW_AT_name("_spi_delay")
	.dwattr $C$DW$235, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |428| 
        ; call occurs [#_spi_delay] ; [] |428| 
	.dwpsn	file "../CBoardCommunication.c",line 430,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 430 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$236, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |430| 
        ; call occurs [#_SPICLKHIGH] ; [] |430| 
	.dwpsn	file "../CBoardCommunication.c",line 431,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 431 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |431| 
$C$DW$237	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$237, DW_AT_low_pc(0x00)
	.dwattr $C$DW$237, DW_AT_name("_spi_delay")
	.dwattr $C$DW$237, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |431| 
        ; call occurs [#_spi_delay] ; [] |431| 
	.dwpsn	file "../CBoardCommunication.c",line 432,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 432 | cx |= SPI_SDO;                                                         
; 433 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$238	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$238, DW_AT_low_pc(0x00)
	.dwattr $C$DW$238, DW_AT_name("_GetSDO")
	.dwattr $C$DW$238, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |432| 
        ; call occurs [#_GetSDO] ; [] |432| 
        OR        *-SP[2],AL            ; [CPU_] |432| 
	.dwpsn	file "../CBoardCommunication.c",line 434,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 435 | //-------bit 3------------                                             
;----------------------------------------------------------------------
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |434| 
        ; call occurs [#_SPICLKLOW] ; [] |434| 
	.dwpsn	file "../CBoardCommunication.c",line 436,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 436 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |436| 
        MOV       *-SP[2],AL            ; [CPU_] |436| 
	.dwpsn	file "../CBoardCommunication.c",line 437,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 437 | spi_delay(SPI_QIYUDELAY);                                              
; 438 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |437| 
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_name("_spi_delay")
	.dwattr $C$DW$240, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |437| 
        ; call occurs [#_spi_delay] ; [] |437| 
	.dwpsn	file "../CBoardCommunication.c",line 439,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 439 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |439| 
        ; call occurs [#_SPICLKHIGH] ; [] |439| 
	.dwpsn	file "../CBoardCommunication.c",line 440,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 440 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |440| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("_spi_delay")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |440| 
        ; call occurs [#_spi_delay] ; [] |440| 
	.dwpsn	file "../CBoardCommunication.c",line 441,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 441 | cx |= SPI_SDO;                                                         
; 442 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("_GetSDO")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |441| 
        ; call occurs [#_GetSDO] ; [] |441| 
        OR        *-SP[2],AL            ; [CPU_] |441| 
	.dwpsn	file "../CBoardCommunication.c",line 443,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 443 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 444 | //-------bit 2------------                                             
;----------------------------------------------------------------------
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$244, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |443| 
        ; call occurs [#_SPICLKLOW] ; [] |443| 
	.dwpsn	file "../CBoardCommunication.c",line 445,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 445 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |445| 
        MOV       *-SP[2],AL            ; [CPU_] |445| 
	.dwpsn	file "../CBoardCommunication.c",line 446,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 446 | spi_delay(SPI_QIYUDELAY);                                              
; 447 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |446| 
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_spi_delay")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |446| 
        ; call occurs [#_spi_delay] ; [] |446| 
	.dwpsn	file "../CBoardCommunication.c",line 448,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$246, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |448| 
        ; call occurs [#_SPICLKHIGH] ; [] |448| 
	.dwpsn	file "../CBoardCommunication.c",line 449,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |449| 
$C$DW$247	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$247, DW_AT_low_pc(0x00)
	.dwattr $C$DW$247, DW_AT_name("_spi_delay")
	.dwattr $C$DW$247, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |449| 
        ; call occurs [#_spi_delay] ; [] |449| 
	.dwpsn	file "../CBoardCommunication.c",line 450,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | cx |= SPI_SDO;                                                         
; 451 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_name("_GetSDO")
	.dwattr $C$DW$248, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |450| 
        ; call occurs [#_GetSDO] ; [] |450| 
        OR        *-SP[2],AL            ; [CPU_] |450| 
	.dwpsn	file "../CBoardCommunication.c",line 452,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 453 | //-------bit 1------------                                             
;----------------------------------------------------------------------
$C$DW$249	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$249, DW_AT_low_pc(0x00)
	.dwattr $C$DW$249, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$249, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |452| 
        ; call occurs [#_SPICLKLOW] ; [] |452| 
	.dwpsn	file "../CBoardCommunication.c",line 454,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |454| 
        MOV       *-SP[2],AL            ; [CPU_] |454| 
	.dwpsn	file "../CBoardCommunication.c",line 455,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 455 | spi_delay(SPI_QIYUDELAY);                                              
; 456 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |455| 
$C$DW$250	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$250, DW_AT_low_pc(0x00)
	.dwattr $C$DW$250, DW_AT_name("_spi_delay")
	.dwattr $C$DW$250, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |455| 
        ; call occurs [#_spi_delay] ; [] |455| 
	.dwpsn	file "../CBoardCommunication.c",line 457,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 457 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$251	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$251, DW_AT_low_pc(0x00)
	.dwattr $C$DW$251, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$251, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |457| 
        ; call occurs [#_SPICLKHIGH] ; [] |457| 
	.dwpsn	file "../CBoardCommunication.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |458| 
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_name("_spi_delay")
	.dwattr $C$DW$252, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |458| 
        ; call occurs [#_spi_delay] ; [] |458| 
	.dwpsn	file "../CBoardCommunication.c",line 459,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 459 | cx |= SPI_SDO;                                                         
; 460 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_GetSDO")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |459| 
        ; call occurs [#_GetSDO] ; [] |459| 
        OR        *-SP[2],AL            ; [CPU_] |459| 
	.dwpsn	file "../CBoardCommunication.c",line 461,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 462 | //-------bit 0------------                                             
;----------------------------------------------------------------------
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |461| 
        ; call occurs [#_SPICLKLOW] ; [] |461| 
	.dwpsn	file "../CBoardCommunication.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | cx <<= 1;                                                              
;----------------------------------------------------------------------
        MOV       ACC,*-SP[2] << #1     ; [CPU_] |463| 
        MOV       *-SP[2],AL            ; [CPU_] |463| 
	.dwpsn	file "../CBoardCommunication.c",line 464,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | spi_delay(SPI_QIYUDELAY);                                              
; 465 | //CLK HIGH                                                             
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |464| 
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_name("_spi_delay")
	.dwattr $C$DW$255, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |464| 
        ; call occurs [#_spi_delay] ; [] |464| 
	.dwpsn	file "../CBoardCommunication.c",line 466,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | SPICLKHIGH();   //SPI_CLK = 1;                                         
;----------------------------------------------------------------------
$C$DW$256	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$256, DW_AT_low_pc(0x00)
	.dwattr $C$DW$256, DW_AT_name("_SPICLKHIGH")
	.dwattr $C$DW$256, DW_AT_TI_call

        LCR       #_SPICLKHIGH          ; [CPU_] |466| 
        ; call occurs [#_SPICLKHIGH] ; [] |466| 
	.dwpsn	file "../CBoardCommunication.c",line 467,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 467 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |467| 
$C$DW$257	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$257, DW_AT_low_pc(0x00)
	.dwattr $C$DW$257, DW_AT_name("_spi_delay")
	.dwattr $C$DW$257, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |467| 
        ; call occurs [#_spi_delay] ; [] |467| 
	.dwpsn	file "../CBoardCommunication.c",line 468,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 468 | cx |= SPI_SDO;                                                         
; 469 | //CLK LOW                                                              
;----------------------------------------------------------------------
$C$DW$258	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$258, DW_AT_low_pc(0x00)
	.dwattr $C$DW$258, DW_AT_name("_GetSDO")
	.dwattr $C$DW$258, DW_AT_TI_call

        LCR       #_GetSDO              ; [CPU_] |468| 
        ; call occurs [#_GetSDO] ; [] |468| 
        OR        *-SP[2],AL            ; [CPU_] |468| 
	.dwpsn	file "../CBoardCommunication.c",line 470,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 470 | SPICLKLOW();    //SPI_CLK = 0;                                         
; 471 | //-------------恢复-------------                                       
;----------------------------------------------------------------------
$C$DW$259	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$259, DW_AT_low_pc(0x00)
	.dwattr $C$DW$259, DW_AT_name("_SPICLKLOW")
	.dwattr $C$DW$259, DW_AT_TI_call

        LCR       #_SPICLKLOW           ; [CPU_] |470| 
        ; call occurs [#_SPICLKLOW] ; [] |470| 
	.dwpsn	file "../CBoardCommunication.c",line 472,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | spi_delay(SPI_QIYUDELAY);                                              
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |472| 
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_spi_delay")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_spi_delay           ; [CPU_] |472| 
        ; call occurs [#_spi_delay] ; [] |472| 
	.dwpsn	file "../CBoardCommunication.c",line 474,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 474 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |474| 
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$261, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |474| 
        ; call occurs [#_CPU_SR_Restore] ; [] |474| 
	.dwpsn	file "../CBoardCommunication.c",line 475,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | SPIUNSELSB();   //      //spi复                                        
; 476 | //DELAY_US(100);                                                       
;----------------------------------------------------------------------
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_name("_SPIUNSELSB")
	.dwattr $C$DW$262, DW_AT_TI_call

        LCR       #_SPIUNSELSB          ; [CPU_] |475| 
        ; call occurs [#_SPIUNSELSB] ; [] |475| 
	.dwpsn	file "../CBoardCommunication.c",line 477,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 477 | return cx;                                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |477| 
	.dwpsn	file "../CBoardCommunication.c",line 479,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$213, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$213, DW_AT_TI_end_line(0x1df)
	.dwattr $C$DW$213, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$213

	.sect	".text"
	.clink
	.global	_CBoard_Cmd_send

$C$DW$264	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$264, DW_AT_name("CBoard_Cmd_send")
	.dwattr $C$DW$264, DW_AT_low_pc(_CBoard_Cmd_send)
	.dwattr $C$DW$264, DW_AT_high_pc(0x00)
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_CBoard_Cmd_send")
	.dwattr $C$DW$264, DW_AT_external
	.dwattr $C$DW$264, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$264, DW_AT_TI_begin_line(0x1e7)
	.dwattr $C$DW$264, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$264, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "../CBoardCommunication.c",line 488,column 1,is_stmt,address _CBoard_Cmd_send,isa 0

	.dwfde $C$DW$CIE, _CBoard_Cmd_send
$C$DW$265	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$265, DW_AT_name("cmd")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$265, DW_AT_location[DW_OP_reg0]

$C$DW$266	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$266, DW_AT_name("datano")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_datano")
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$266, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 487 | void CBoard_Cmd_send(unsigned char cmd,unsigned int datano)            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CBoard_Cmd_send              FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_CBoard_Cmd_send:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$267	.dwtag  DW_TAG_variable
	.dwattr $C$DW$267, DW_AT_name("cmd")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$267, DW_AT_location[DW_OP_breg20 -1]

$C$DW$268	.dwtag  DW_TAG_variable
	.dwattr $C$DW$268, DW_AT_name("datano")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_datano")
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$268, DW_AT_location[DW_OP_breg20 -2]

$C$DW$269	.dwtag  DW_TAG_variable
	.dwattr $C$DW$269, DW_AT_name("cc")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$269, DW_AT_location[DW_OP_breg20 -3]

$C$DW$270	.dwtag  DW_TAG_variable
	.dwattr $C$DW$270, DW_AT_name("crcx")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_crcx")
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$270, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 489 | unsigned char cc;                                                      
; 490 | unsigned int crcx;                                                     
;----------------------------------------------------------------------
        MOV       *-SP[2],AH            ; [CPU_] |488| 
        MOV       *-SP[1],AL            ; [CPU_] |488| 
	.dwpsn	file "../CBoardCommunication.c",line 491,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 491 | cc = SOH;                                                              
;----------------------------------------------------------------------
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |491| 
	.dwpsn	file "../CBoardCommunication.c",line 492,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 492 | crcx = 0;                                                              
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |492| 
	.dwpsn	file "../CBoardCommunication.c",line 493,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 493 | SpiComm_send(&cc); //通信开始                                          
; 494 | //高4位                                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |493| 
        SUBB      XAR4,#3               ; [CPU_U] |493| 
        MOVZ      AR4,AR4               ; [CPU_] |493| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |493| 
        ; call occurs [#_SpiComm_send] ; [] |493| 
	.dwpsn	file "../CBoardCommunication.c",line 495,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 495 | cc = ((cmd>>4)&0x0f);  //高4位                                         
;----------------------------------------------------------------------
        AND       AL,*-SP[1],#0x00f0    ; [CPU_] |495| 
        LSR       AL,4                  ; [CPU_] |495| 
        MOV       *-SP[3],AL            ; [CPU_] |495| 
	.dwpsn	file "../CBoardCommunication.c",line 496,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 496 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |496| 
        B         $C$L49,HIS            ; [CPU_] |496| 
        ; branchcc occurs ; [] |496| 
	.dwpsn	file "../CBoardCommunication.c",line 496,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |496| 
        B         $C$L50,UNC            ; [CPU_] |496| 
        ; branch occurs ; [] |496| 
$C$L49:    
	.dwpsn	file "../CBoardCommunication.c",line 497,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 497 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |497| 
$C$L50:    
	.dwpsn	file "../CBoardCommunication.c",line 498,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | crcx = crc_byte(crcx,cc);       //crc?                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |498| 
        MOV       AH,*-SP[3]            ; [CPU_] |498| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_crc_byte")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |498| 
        ; call occurs [#_crc_byte] ; [] |498| 
        MOV       *-SP[4],AL            ; [CPU_] |498| 
	.dwpsn	file "../CBoardCommunication.c",line 499,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 499 | SpiComm_send(&cc);                                                     
; 500 | //低4位                                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |499| 
        SUBB      XAR4,#3               ; [CPU_U] |499| 
        MOVZ      AR4,AR4               ; [CPU_] |499| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |499| 
        ; call occurs [#_SpiComm_send] ; [] |499| 
	.dwpsn	file "../CBoardCommunication.c",line 501,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 501 | cc = (cmd&0x0f);  //低4位                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |501| 
        ANDB      AL,#0x0f              ; [CPU_] |501| 
        MOV       *-SP[3],AL            ; [CPU_] |501| 
	.dwpsn	file "../CBoardCommunication.c",line 502,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |502| 
        B         $C$L51,HIS            ; [CPU_] |502| 
        ; branchcc occurs ; [] |502| 
	.dwpsn	file "../CBoardCommunication.c",line 502,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |502| 
        B         $C$L52,UNC            ; [CPU_] |502| 
        ; branch occurs ; [] |502| 
$C$L51:    
	.dwpsn	file "../CBoardCommunication.c",line 503,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |503| 
$C$L52:    
	.dwpsn	file "../CBoardCommunication.c",line 504,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 504 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |504| 
        MOV       AH,*-SP[3]            ; [CPU_] |504| 
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_crc_byte")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |504| 
        ; call occurs [#_crc_byte] ; [] |504| 
        MOV       *-SP[4],AL            ; [CPU_] |504| 
	.dwpsn	file "../CBoardCommunication.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | SpiComm_send(&cc);                                                     
; 506 | //文开                                                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |505| 
        SUBB      XAR4,#3               ; [CPU_U] |505| 
        MOVZ      AR4,AR4               ; [CPU_] |505| 
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |505| 
        ; call occurs [#_SpiComm_send] ; [] |505| 
	.dwpsn	file "../CBoardCommunication.c",line 507,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 507 | cc = STX;                                                              
;----------------------------------------------------------------------
        MOVB      *-SP[3],#2,UNC        ; [CPU_] |507| 
	.dwpsn	file "../CBoardCommunication.c",line 508,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 508 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |508| 
        MOV       AH,*-SP[3]            ; [CPU_] |508| 
$C$DW$276	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$276, DW_AT_low_pc(0x00)
	.dwattr $C$DW$276, DW_AT_name("_crc_byte")
	.dwattr $C$DW$276, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |508| 
        ; call occurs [#_crc_byte] ; [] |508| 
        MOV       *-SP[4],AL            ; [CPU_] |508| 
	.dwpsn	file "../CBoardCommunication.c",line 509,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | SpiComm_send(&cc);      //报文开始                                     
; 510 | //                                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |509| 
        SUBB      XAR4,#3               ; [CPU_U] |509| 
        MOVZ      AR4,AR4               ; [CPU_] |509| 
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |509| 
        ; call occurs [#_SpiComm_send] ; [] |509| 
	.dwpsn	file "../CBoardCommunication.c",line 511,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 511 | cc = ((datano>>12)&0x0f);  //高4位                                     
;----------------------------------------------------------------------
        AND       AL,*-SP[2],#0xf000    ; [CPU_] |511| 
        LSR       AL,12                 ; [CPU_] |511| 
        MOV       *-SP[3],AL            ; [CPU_] |511| 
	.dwpsn	file "../CBoardCommunication.c",line 512,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 512 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |512| 
        B         $C$L53,HIS            ; [CPU_] |512| 
        ; branchcc occurs ; [] |512| 
	.dwpsn	file "../CBoardCommunication.c",line 512,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |512| 
        B         $C$L54,UNC            ; [CPU_] |512| 
        ; branch occurs ; [] |512| 
$C$L53:    
	.dwpsn	file "../CBoardCommunication.c",line 513,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |513| 
$C$L54:    
	.dwpsn	file "../CBoardCommunication.c",line 514,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |514| 
        MOV       AH,*-SP[3]            ; [CPU_] |514| 
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_name("_crc_byte")
	.dwattr $C$DW$278, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |514| 
        ; call occurs [#_crc_byte] ; [] |514| 
        MOV       *-SP[4],AL            ; [CPU_] |514| 
	.dwpsn	file "../CBoardCommunication.c",line 515,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 515 | SpiComm_send(&cc);                                                     
; 516 | //低4                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |515| 
        SUBB      XAR4,#3               ; [CPU_U] |515| 
        MOVZ      AR4,AR4               ; [CPU_] |515| 
$C$DW$279	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$279, DW_AT_low_pc(0x00)
	.dwattr $C$DW$279, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$279, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |515| 
        ; call occurs [#_SpiComm_send] ; [] |515| 
	.dwpsn	file "../CBoardCommunication.c",line 517,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 517 | cc = ((datano>>8)&0x0f);  //?位                                        
;----------------------------------------------------------------------
        AND       AL,*-SP[2],#0x0f00    ; [CPU_] |517| 
        LSR       AL,8                  ; [CPU_] |517| 
        MOV       *-SP[3],AL            ; [CPU_] |517| 
	.dwpsn	file "../CBoardCommunication.c",line 518,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |518| 
        B         $C$L55,HIS            ; [CPU_] |518| 
        ; branchcc occurs ; [] |518| 
	.dwpsn	file "../CBoardCommunication.c",line 518,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |518| 
        B         $C$L56,UNC            ; [CPU_] |518| 
        ; branch occurs ; [] |518| 
$C$L55:    
	.dwpsn	file "../CBoardCommunication.c",line 519,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |519| 
$C$L56:    
	.dwpsn	file "../CBoardCommunication.c",line 520,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 520 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |520| 
        MOV       AH,*-SP[3]            ; [CPU_] |520| 
$C$DW$280	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$280, DW_AT_low_pc(0x00)
	.dwattr $C$DW$280, DW_AT_name("_crc_byte")
	.dwattr $C$DW$280, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |520| 
        ; call occurs [#_crc_byte] ; [] |520| 
        MOV       *-SP[4],AL            ; [CPU_] |520| 
	.dwpsn	file "../CBoardCommunication.c",line 521,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 521 | SpiComm_send(&cc);                                                     
; 522 | //高4位                                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |521| 
        SUBB      XAR4,#3               ; [CPU_U] |521| 
        MOVZ      AR4,AR4               ; [CPU_] |521| 
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |521| 
        ; call occurs [#_SpiComm_send] ; [] |521| 
	.dwpsn	file "../CBoardCommunication.c",line 523,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 523 | cc = ((datano>>4)&0x0f);  //高4位                                      
;----------------------------------------------------------------------
        AND       AL,*-SP[2],#0x00f0    ; [CPU_] |523| 
        LSR       AL,4                  ; [CPU_] |523| 
        MOV       *-SP[3],AL            ; [CPU_] |523| 
	.dwpsn	file "../CBoardCommunication.c",line 524,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 524 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |524| 
        B         $C$L57,HIS            ; [CPU_] |524| 
        ; branchcc occurs ; [] |524| 
	.dwpsn	file "../CBoardCommunication.c",line 524,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |524| 
        B         $C$L58,UNC            ; [CPU_] |524| 
        ; branch occurs ; [] |524| 
$C$L57:    
	.dwpsn	file "../CBoardCommunication.c",line 525,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 525 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |525| 
$C$L58:    
	.dwpsn	file "../CBoardCommunication.c",line 526,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 526 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |526| 
        MOV       AH,*-SP[3]            ; [CPU_] |526| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("_crc_byte")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |526| 
        ; call occurs [#_crc_byte] ; [] |526| 
        MOV       *-SP[4],AL            ; [CPU_] |526| 
	.dwpsn	file "../CBoardCommunication.c",line 527,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 527 | SpiComm_send(&cc);                                                     
; 528 | //低4                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |527| 
        SUBB      XAR4,#3               ; [CPU_U] |527| 
        MOVZ      AR4,AR4               ; [CPU_] |527| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |527| 
        ; call occurs [#_SpiComm_send] ; [] |527| 
	.dwpsn	file "../CBoardCommunication.c",line 529,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | cc = (datano&0x0f);  //低4位                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |529| 
        ANDB      AL,#0x0f              ; [CPU_] |529| 
        MOV       *-SP[3],AL            ; [CPU_] |529| 
	.dwpsn	file "../CBoardCommunication.c",line 530,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |530| 
        B         $C$L59,HIS            ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
	.dwpsn	file "../CBoardCommunication.c",line 530,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |530| 
        B         $C$L60,UNC            ; [CPU_] |530| 
        ; branch occurs ; [] |530| 
$C$L59:    
	.dwpsn	file "../CBoardCommunication.c",line 531,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 531 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |531| 
$C$L60:    
	.dwpsn	file "../CBoardCommunication.c",line 532,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 532 | crcx = crc_byte(crcx,cc);       //crc?                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |532| 
        MOV       AH,*-SP[3]            ; [CPU_] |532| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_crc_byte")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |532| 
        ; call occurs [#_crc_byte] ; [] |532| 
        MOV       *-SP[4],AL            ; [CPU_] |532| 
	.dwpsn	file "../CBoardCommunication.c",line 533,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 533 | SpiComm_send(&cc);                                                     
; 534 | //报文结束                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |533| 
        SUBB      XAR4,#3               ; [CPU_U] |533| 
        MOVZ      AR4,AR4               ; [CPU_] |533| 
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$285, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |533| 
        ; call occurs [#_SpiComm_send] ; [] |533| 
	.dwpsn	file "../CBoardCommunication.c",line 535,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 535 | cc = ETX;                                                              
;----------------------------------------------------------------------
        MOVB      *-SP[3],#3,UNC        ; [CPU_] |535| 
	.dwpsn	file "../CBoardCommunication.c",line 536,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 536 | crcx = crc_byte(crcx,cc);       //crc值                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |536| 
        MOV       AH,*-SP[3]            ; [CPU_] |536| 
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_name("_crc_byte")
	.dwattr $C$DW$286, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |536| 
        ; call occurs [#_crc_byte] ; [] |536| 
        MOV       *-SP[4],AL            ; [CPU_] |536| 
	.dwpsn	file "../CBoardCommunication.c",line 537,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 537 | SpiComm_send(&cc);      //报文结束                                     
; 538 | //发crc值                                                              
; 539 | //H高4?                                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |537| 
        SUBB      XAR4,#3               ; [CPU_U] |537| 
        MOVZ      AR4,AR4               ; [CPU_] |537| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$287, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |537| 
        ; call occurs [#_SpiComm_send] ; [] |537| 
	.dwpsn	file "../CBoardCommunication.c",line 540,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 540 | cc = ((crcx>>12)&0x0f);  //h高4位                                      
;----------------------------------------------------------------------
        AND       AL,*-SP[4],#0xf000    ; [CPU_] |540| 
        LSR       AL,12                 ; [CPU_] |540| 
        MOV       *-SP[3],AL            ; [CPU_] |540| 
	.dwpsn	file "../CBoardCommunication.c",line 541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | if(cc < 10) cc += '0';          //16ASCII                            
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |541| 
        B         $C$L61,HIS            ; [CPU_] |541| 
        ; branchcc occurs ; [] |541| 
	.dwpsn	file "../CBoardCommunication.c",line 541,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |541| 
        B         $C$L62,UNC            ; [CPU_] |541| 
        ; branch occurs ; [] |541| 
$C$L61:    
	.dwpsn	file "../CBoardCommunication.c",line 542,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |542| 
$C$L62:    
	.dwpsn	file "../CBoardCommunication.c",line 543,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | SpiComm_send(&cc);                                                     
; 544 | //H低4位                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |543| 
        SUBB      XAR4,#3               ; [CPU_U] |543| 
        MOVZ      AR4,AR4               ; [CPU_] |543| 
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$288, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |543| 
        ; call occurs [#_SpiComm_send] ; [] |543| 
	.dwpsn	file "../CBoardCommunication.c",line 545,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | cc = ((crcx>>8)&0x0f);  //h低4位                                       
;----------------------------------------------------------------------
        AND       AL,*-SP[4],#0x0f00    ; [CPU_] |545| 
        LSR       AL,8                  ; [CPU_] |545| 
        MOV       *-SP[3],AL            ; [CPU_] |545| 
	.dwpsn	file "../CBoardCommunication.c",line 546,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |546| 
        B         $C$L63,HIS            ; [CPU_] |546| 
        ; branchcc occurs ; [] |546| 
	.dwpsn	file "../CBoardCommunication.c",line 546,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |546| 
        B         $C$L64,UNC            ; [CPU_] |546| 
        ; branch occurs ; [] |546| 
$C$L63:    
	.dwpsn	file "../CBoardCommunication.c",line 547,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 547 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |547| 
$C$L64:    
	.dwpsn	file "../CBoardCommunication.c",line 548,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 548 | SpiComm_send(&cc);                                                     
; 549 | //L高4位                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |548| 
        SUBB      XAR4,#3               ; [CPU_U] |548| 
        MOVZ      AR4,AR4               ; [CPU_] |548| 
$C$DW$289	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$289, DW_AT_low_pc(0x00)
	.dwattr $C$DW$289, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$289, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |548| 
        ; call occurs [#_SpiComm_send] ; [] |548| 
	.dwpsn	file "../CBoardCommunication.c",line 550,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 550 | cc = ((crcx>>4)&0x0f);  //h高4位                                       
;----------------------------------------------------------------------
        AND       AL,*-SP[4],#0x00f0    ; [CPU_] |550| 
        LSR       AL,4                  ; [CPU_] |550| 
        MOV       *-SP[3],AL            ; [CPU_] |550| 
	.dwpsn	file "../CBoardCommunication.c",line 551,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 551 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |551| 
        B         $C$L65,HIS            ; [CPU_] |551| 
        ; branchcc occurs ; [] |551| 
	.dwpsn	file "../CBoardCommunication.c",line 551,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |551| 
        B         $C$L66,UNC            ; [CPU_] |551| 
        ; branch occurs ; [] |551| 
$C$L65:    
	.dwpsn	file "../CBoardCommunication.c",line 552,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 552 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |552| 
$C$L66:    
	.dwpsn	file "../CBoardCommunication.c",line 553,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 553 | SpiComm_send(&cc);                                                     
; 554 | //L 4位                                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |553| 
        SUBB      XAR4,#3               ; [CPU_U] |553| 
        MOVZ      AR4,AR4               ; [CPU_] |553| 
$C$DW$290	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$290, DW_AT_low_pc(0x00)
	.dwattr $C$DW$290, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$290, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |553| 
        ; call occurs [#_SpiComm_send] ; [] |553| 
	.dwpsn	file "../CBoardCommunication.c",line 555,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 555 | cc = ((crcx>>0)&0x0f);  //h 4位                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |555| 
        ANDB      AL,#0x0f              ; [CPU_] |555| 
        MOV       *-SP[3],AL            ; [CPU_] |555| 
	.dwpsn	file "../CBoardCommunication.c",line 556,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 556 | if(cc < 10) cc += '0';          //16进制ASCII                          
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |556| 
        B         $C$L67,HIS            ; [CPU_] |556| 
        ; branchcc occurs ; [] |556| 
	.dwpsn	file "../CBoardCommunication.c",line 556,column 14,is_stmt,isa 0
        ADD       *-SP[3],#48           ; [CPU_] |556| 
        B         $C$L68,UNC            ; [CPU_] |556| 
        ; branch occurs ; [] |556| 
$C$L67:    
	.dwpsn	file "../CBoardCommunication.c",line 557,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 557 | else            cc += ('0'+7);                                         
;----------------------------------------------------------------------
        ADD       *-SP[3],#55           ; [CPU_] |557| 
$C$L68:    
	.dwpsn	file "../CBoardCommunication.c",line 558,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 558 | SpiComm_send(&cc);                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |558| 
        SUBB      XAR4,#3               ; [CPU_U] |558| 
        MOVZ      AR4,AR4               ; [CPU_] |558| 
$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("_SpiComm_send")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #_SpiComm_send        ; [CPU_] |558| 
        ; call occurs [#_SpiComm_send] ; [] |558| 
	.dwpsn	file "../CBoardCommunication.c",line 560,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$264, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$264, DW_AT_TI_end_line(0x230)
	.dwattr $C$DW$264, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$264

	.sect	".text"
	.clink
	.global	_GetCBoardData_tsk

$C$DW$293	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$293, DW_AT_name("GetCBoardData_tsk")
	.dwattr $C$DW$293, DW_AT_low_pc(_GetCBoardData_tsk)
	.dwattr $C$DW$293, DW_AT_high_pc(0x00)
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_GetCBoardData_tsk")
	.dwattr $C$DW$293, DW_AT_external
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$293, DW_AT_TI_begin_file("../CBoardCommunication.c")
	.dwattr $C$DW$293, DW_AT_TI_begin_line(0x233)
	.dwattr $C$DW$293, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$293, DW_AT_TI_max_frame_size(-24)
	.dwpsn	file "../CBoardCommunication.c",line 564,column 1,is_stmt,address _GetCBoardData_tsk,isa 0

	.dwfde $C$DW$CIE, _GetCBoardData_tsk
$C$DW$294	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$294, DW_AT_name("cmd")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$294, DW_AT_location[DW_OP_reg0]

$C$DW$295	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$295, DW_AT_name("data")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$295, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 563 | unsigned int GetCBoardData_tsk(int cmd, unsigned int *data)            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCBoardData_tsk            FR SIZE:  22           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 21 Auto,  0 SOE     *
;***************************************************************

_GetCBoardData_tsk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#22                ; [CPU_U] 
	.dwcfi	cfa_offset, -24
$C$DW$296	.dwtag  DW_TAG_variable
	.dwattr $C$DW$296, DW_AT_name("cmd")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$296, DW_AT_location[DW_OP_breg20 -1]

$C$DW$297	.dwtag  DW_TAG_variable
	.dwattr $C$DW$297, DW_AT_name("data")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$297, DW_AT_location[DW_OP_breg20 -4]

$C$DW$298	.dwtag  DW_TAG_variable
	.dwattr $C$DW$298, DW_AT_name("str")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$298, DW_AT_location[DW_OP_breg20 -20]

$C$DW$299	.dwtag  DW_TAG_variable
	.dwattr $C$DW$299, DW_AT_name("i")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$299, DW_AT_location[DW_OP_breg20 -21]

;----------------------------------------------------------------------
; 565 | unsigned char str[16];                                                 
; 566 | unsigned char i;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |564| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |564| 
	.dwpsn	file "../CBoardCommunication.c",line 568,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | CBoard_Cmd_send(cmd,0); //GetQData                                     
;----------------------------------------------------------------------
        MOVB      AH,#0                 ; [CPU_] |568| 
        MOV       AL,*-SP[1]            ; [CPU_] |568| 
$C$DW$300	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$300, DW_AT_low_pc(0x00)
	.dwattr $C$DW$300, DW_AT_name("_CBoard_Cmd_send")
	.dwattr $C$DW$300, DW_AT_TI_call

        LCR       #_CBoard_Cmd_send     ; [CPU_] |568| 
        ; call occurs [#_CBoard_Cmd_send] ; [] |568| 
	.dwpsn	file "../CBoardCommunication.c",line 569,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | for(i=0;i<16;i++)                                                      
;----------------------------------------------------------------------
        MOV       *-SP[21],#0           ; [CPU_] |569| 
	.dwpsn	file "../CBoardCommunication.c",line 569,column 10,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] |569| 
        CMPB      AL,#16                ; [CPU_] |569| 
        B         $C$L70,HIS            ; [CPU_] |569| 
        ; branchcc occurs ; [] |569| 
$C$L69:    
	.dwpsn	file "../CBoardCommunication.c",line 570,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | str[i] = 0;                                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |570| 
        MOVZ      AR0,*-SP[21]          ; [CPU_] |570| 
        SUBB      XAR4,#20              ; [CPU_U] |570| 
        MOVZ      AR4,AR4               ; [CPU_] |570| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |570| 
	.dwpsn	file "../CBoardCommunication.c",line 569,column 15,is_stmt,isa 0
        INC       *-SP[21]              ; [CPU_] |569| 
	.dwpsn	file "../CBoardCommunication.c",line 569,column 10,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] |569| 
        CMPB      AL,#16                ; [CPU_] |569| 
        B         $C$L69,LO             ; [CPU_] |569| 
        ; branchcc occurs ; [] |569| 
$C$L70:    
	.dwpsn	file "../CBoardCommunication.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | OSTimeDly(10);  //等20ms                                               
; 572 | //--------head end check------------                                   
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |571| 
$C$DW$301	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$301, DW_AT_low_pc(0x00)
	.dwattr $C$DW$301, DW_AT_name("_OSTimeDly")
	.dwattr $C$DW$301, DW_AT_TI_call

        LCR       #_OSTimeDly           ; [CPU_] |571| 
        ; call occurs [#_OSTimeDly] ; [] |571| 
	.dwpsn	file "../CBoardCommunication.c",line 573,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | str[0] = SpiComm_receive();                                            
;----------------------------------------------------------------------
$C$DW$302	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$302, DW_AT_low_pc(0x00)
	.dwattr $C$DW$302, DW_AT_name("_SpiComm_receive")
	.dwattr $C$DW$302, DW_AT_TI_call

        LCR       #_SpiComm_receive     ; [CPU_] |573| 
        ; call occurs [#_SpiComm_receive] ; [] |573| 
        MOV       *-SP[20],AL           ; [CPU_] |573| 
	.dwpsn	file "../CBoardCommunication.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | if((str[0] != STX))     return FALSE; // && (str[0] != SOH))           
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |574| 
        B         $C$L71,EQ             ; [CPU_] |574| 
        ; branchcc occurs ; [] |574| 
	.dwpsn	file "../CBoardCommunication.c",line 574,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | //------ 数据 接收 --------                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |574| 
        B         $C$L75,UNC            ; [CPU_] |574| 
        ; branch occurs ; [] |574| 
$C$L71:    
	.dwpsn	file "../CBoardCommunication.c",line 577,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | for(i=1;i<11;i++)                                                      
;----------------------------------------------------------------------
        MOVB      *-SP[21],#1,UNC       ; [CPU_] |577| 
	.dwpsn	file "../CBoardCommunication.c",line 577,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 579 | //OSTimeDly(1); // 等待 2ms                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[21]           ; [CPU_] |577| 
        CMPB      AL,#11                ; [CPU_] |577| 
        B         $C$L73,HIS            ; [CPU_] |577| 
        ; branchcc occurs ; [] |577| 
$C$L72:    
	.dwpsn	file "../CBoardCommunication.c",line 580,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | str[i] = SpiComm_receive();                                            
;----------------------------------------------------------------------
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_name("_SpiComm_receive")
	.dwattr $C$DW$303, DW_AT_TI_call

        LCR       #_SpiComm_receive     ; [CPU_] |580| 
        ; call occurs [#_SpiComm_receive] ; [] |580| 
        MOVZ      AR4,SP                ; [CPU_] |580| 
        MOVZ      AR0,*-SP[21]          ; [CPU_] |580| 
        SUBB      XAR4,#20              ; [CPU_U] |580| 
        MOVZ      AR4,AR4               ; [CPU_] |580| 
        MOV       *+XAR4[AR0],AL        ; [CPU_] |580| 
	.dwpsn	file "../CBoardCommunication.c",line 577,column 15,is_stmt,isa 0
        INC       *-SP[21]              ; [CPU_] |577| 
	.dwpsn	file "../CBoardCommunication.c",line 577,column 10,is_stmt,isa 0
        MOV       AL,*-SP[21]           ; [CPU_] |577| 
        CMPB      AL,#11                ; [CPU_] |577| 
        B         $C$L72,LO             ; [CPU_] |577| 
        ; branchcc occurs ; [] |577| 
$C$L73:    
	.dwpsn	file "../CBoardCommunication.c",line 582,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 582 | str[i] = 0;                                                            
; 584 | //-----------TSK CBOARD-----crc ---------------                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |582| 
        MOVZ      AR0,*-SP[21]          ; [CPU_] |582| 
        SUBB      XAR4,#20              ; [CPU_U] |582| 
        MOVZ      AR4,AR4               ; [CPU_] |582| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |582| 
	.dwpsn	file "../CBoardCommunication.c",line 585,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 585 | if(!crcchk(str))                                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |585| 
        SUBB      XAR4,#20              ; [CPU_U] |585| 
        MOVZ      AR4,AR4               ; [CPU_] |585| 
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_name("_crcchk")
	.dwattr $C$DW$304, DW_AT_TI_call

        LCR       #_crcchk              ; [CPU_] |585| 
        ; call occurs [#_crcchk] ; [] |585| 
        CMPB      AL,#0                 ; [CPU_] |585| 
        B         $C$L74,NEQ            ; [CPU_] |585| 
        ; branchcc occurs ; [] |585| 
	.dwpsn	file "../CBoardCommunication.c",line 587,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | return FALSE;   //crc失败返回失败                                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |587| 
        B         $C$L75,UNC            ; [CPU_] |587| 
        ; branch occurs ; [] |587| 
$C$L74:    
	.dwpsn	file "../CBoardCommunication.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | *data = CBoardStrToInt(str);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |589| 
        SUBB      XAR4,#20              ; [CPU_U] |589| 
        MOVZ      AR4,AR4               ; [CPU_] |589| 
$C$DW$305	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$305, DW_AT_low_pc(0x00)
	.dwattr $C$DW$305, DW_AT_name("_CBoardStrToInt")
	.dwattr $C$DW$305, DW_AT_TI_call

        LCR       #_CBoardStrToInt      ; [CPU_] |589| 
        ; call occurs [#_CBoardStrToInt] ; [] |589| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |589| 
        MOV       *+XAR4[0],AL          ; [CPU_] |589| 
	.dwpsn	file "../CBoardCommunication.c",line 590,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 590 | return TRUE;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |590| 
$C$L75:    
	.dwpsn	file "../CBoardCommunication.c",line 592,column 1,is_stmt,isa 0
        SUBB      SP,#22                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$306	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$306, DW_AT_low_pc(0x00)
	.dwattr $C$DW$306, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$293, DW_AT_TI_end_file("../CBoardCommunication.c")
	.dwattr $C$DW$293, DW_AT_TI_end_line(0x250)
	.dwattr $C$DW$293, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$293

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_OSTimeDly
	.global	_CPU_SR_Restore
	.global	_DELAY_US
	.global	_MainBoardNo
	.global	_CPU_SR_Save
	.global	_crcchk
	.global	_crc_byte
	.global	_CBoardStrToInt
	.global	_DspIOBlock
	.global	_GpioDataRegs

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$19, DW_AT_name("DSPIOstatus_var")
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x14)
$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$307, DW_AT_name("X005")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_X005")
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$308, DW_AT_name("X006")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_X006")
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$309, DW_AT_name("X007")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_X007")
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$310, DW_AT_name("X008")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_X008")
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$311, DW_AT_name("X009")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_X009")
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$312, DW_AT_name("X010")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_X010")
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$313, DW_AT_name("X011")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_X011")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$314, DW_AT_name("X012")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_X012")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$315, DW_AT_name("X013")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_X013")
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$316, DW_AT_name("X014")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_X014")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$317, DW_AT_name("X015")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_X015")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$318, DW_AT_name("X016")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_X016")
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$319, DW_AT_name("X017")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_X017")
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$320, DW_AT_name("X018")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_X018")
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$321, DW_AT_name("X019")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_X019")
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$322, DW_AT_name("X020")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_X020")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$323, DW_AT_name("X021")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_X021")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$324, DW_AT_name("X022")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_X022")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$325, DW_AT_name("X023")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_X023")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$326, DW_AT_name("X024")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_X024")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$19

$C$DW$327	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$19)

$C$DW$T$30	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$327)


$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("GPADAT_BITS")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x02)
$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$328, DW_AT_name("GPIO0")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$328, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$328, DW_AT_bit_size(0x01)
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$329, DW_AT_name("GPIO1")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$329, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$329, DW_AT_bit_size(0x01)
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$330, DW_AT_name("GPIO2")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$330, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$330, DW_AT_bit_size(0x01)
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$331, DW_AT_name("GPIO3")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$331, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$331, DW_AT_bit_size(0x01)
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$332, DW_AT_name("GPIO4")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$332, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$332, DW_AT_bit_size(0x01)
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$333, DW_AT_name("GPIO5")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$333, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$333, DW_AT_bit_size(0x01)
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$334, DW_AT_name("GPIO6")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$334, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$334, DW_AT_bit_size(0x01)
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$335, DW_AT_name("GPIO7")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$335, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$335, DW_AT_bit_size(0x01)
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$336, DW_AT_name("GPIO8")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$336, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$336, DW_AT_bit_size(0x01)
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$337, DW_AT_name("GPIO9")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$337, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$337, DW_AT_bit_size(0x01)
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$338, DW_AT_name("GPIO10")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$338, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$338, DW_AT_bit_size(0x01)
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$339, DW_AT_name("GPIO11")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$339, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$339, DW_AT_bit_size(0x01)
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$340, DW_AT_name("GPIO12")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$340, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$340, DW_AT_bit_size(0x01)
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$341, DW_AT_name("GPIO13")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$341, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$341, DW_AT_bit_size(0x01)
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$342, DW_AT_name("GPIO14")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$342, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$342, DW_AT_bit_size(0x01)
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$343, DW_AT_name("GPIO15")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$343, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$343, DW_AT_bit_size(0x01)
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$344, DW_AT_name("GPIO16")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$344, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$344, DW_AT_bit_size(0x01)
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$345, DW_AT_name("GPIO17")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$345, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$345, DW_AT_bit_size(0x01)
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$346, DW_AT_name("GPIO18")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$346, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$346, DW_AT_bit_size(0x01)
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$347, DW_AT_name("GPIO19")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$347, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$347, DW_AT_bit_size(0x01)
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$348, DW_AT_name("GPIO20")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$348, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$348, DW_AT_bit_size(0x01)
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$349, DW_AT_name("GPIO21")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$349, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$349, DW_AT_bit_size(0x01)
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$350, DW_AT_name("GPIO22")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$350, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$350, DW_AT_bit_size(0x01)
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$351, DW_AT_name("GPIO23")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$351, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$351, DW_AT_bit_size(0x01)
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$352, DW_AT_name("GPIO24")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$352, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$352, DW_AT_bit_size(0x01)
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$353, DW_AT_name("GPIO25")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$353, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$353, DW_AT_bit_size(0x01)
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$354, DW_AT_name("GPIO26")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$354, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$354, DW_AT_bit_size(0x01)
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$355, DW_AT_name("GPIO27")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$355, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$355, DW_AT_bit_size(0x01)
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$356, DW_AT_name("GPIO28")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$356, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$356, DW_AT_bit_size(0x01)
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$357, DW_AT_name("GPIO29")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$357, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$357, DW_AT_bit_size(0x01)
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$358, DW_AT_name("GPIO30")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$358, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$358, DW_AT_bit_size(0x01)
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$359, DW_AT_name("GPIO31")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$359, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$359, DW_AT_bit_size(0x01)
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("GPADAT_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x02)
$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$360, DW_AT_name("all")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$361, DW_AT_name("bit")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("GPBDAT_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x02)
$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$362, DW_AT_name("GPIO32")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$362, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$362, DW_AT_bit_size(0x01)
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$363, DW_AT_name("GPIO33")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$363, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$363, DW_AT_bit_size(0x01)
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$364, DW_AT_name("GPIO34")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$364, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$364, DW_AT_bit_size(0x01)
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$365, DW_AT_name("GPIO35")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$365, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$365, DW_AT_bit_size(0x01)
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$366, DW_AT_name("GPIO36")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$366, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$366, DW_AT_bit_size(0x01)
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$367, DW_AT_name("GPIO37")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$367, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$367, DW_AT_bit_size(0x01)
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$368, DW_AT_name("GPIO38")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$368, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$368, DW_AT_bit_size(0x01)
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$369, DW_AT_name("GPIO39")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$369, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$369, DW_AT_bit_size(0x01)
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$370, DW_AT_name("GPIO40")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$370, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$370, DW_AT_bit_size(0x01)
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$371, DW_AT_name("GPIO41")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$371, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$371, DW_AT_bit_size(0x01)
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$372, DW_AT_name("GPIO42")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$372, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$372, DW_AT_bit_size(0x01)
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$373, DW_AT_name("GPIO43")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$373, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$373, DW_AT_bit_size(0x01)
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$374, DW_AT_name("GPIO44")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$374, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$374, DW_AT_bit_size(0x01)
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$375, DW_AT_name("GPIO45")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$375, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$375, DW_AT_bit_size(0x01)
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$376, DW_AT_name("GPIO46")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$376, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$376, DW_AT_bit_size(0x01)
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$377, DW_AT_name("GPIO47")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$377, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$377, DW_AT_bit_size(0x01)
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$378, DW_AT_name("GPIO48")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$378, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$378, DW_AT_bit_size(0x01)
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$379, DW_AT_name("GPIO49")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$379, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$379, DW_AT_bit_size(0x01)
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$380, DW_AT_name("GPIO50")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$380, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$380, DW_AT_bit_size(0x01)
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$381, DW_AT_name("GPIO51")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$381, DW_AT_bit_size(0x01)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$382, DW_AT_name("GPIO52")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$382, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$382, DW_AT_bit_size(0x01)
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$383, DW_AT_name("GPIO53")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$383, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$383, DW_AT_bit_size(0x01)
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$384, DW_AT_name("GPIO54")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$384, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$384, DW_AT_bit_size(0x01)
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$385, DW_AT_name("GPIO55")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$385, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$385, DW_AT_bit_size(0x01)
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$386, DW_AT_name("GPIO56")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$386, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$386, DW_AT_bit_size(0x01)
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$387, DW_AT_name("GPIO57")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$387, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$387, DW_AT_bit_size(0x01)
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$388, DW_AT_name("GPIO58")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$388, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$388, DW_AT_bit_size(0x01)
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$389, DW_AT_name("GPIO59")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$389, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$389, DW_AT_bit_size(0x01)
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$390, DW_AT_name("GPIO60")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$390, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$390, DW_AT_bit_size(0x01)
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$391, DW_AT_name("GPIO61")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$391, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$391, DW_AT_bit_size(0x01)
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$392, DW_AT_name("GPIO62")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$392, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$392, DW_AT_bit_size(0x01)
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$393, DW_AT_name("GPIO63")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$393, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$393, DW_AT_bit_size(0x01)
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("GPBDAT_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x02)
$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$394, DW_AT_name("all")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$395, DW_AT_name("bit")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("GPCDAT_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x02)
$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$396, DW_AT_name("GPIO64")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$396, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$396, DW_AT_bit_size(0x01)
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$397, DW_AT_name("GPIO65")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$397, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$397, DW_AT_bit_size(0x01)
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$398, DW_AT_name("GPIO66")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$398, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$398, DW_AT_bit_size(0x01)
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$399, DW_AT_name("GPIO67")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$399, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$399, DW_AT_bit_size(0x01)
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$400, DW_AT_name("GPIO68")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$400, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$400, DW_AT_bit_size(0x01)
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$401, DW_AT_name("GPIO69")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$401, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$401, DW_AT_bit_size(0x01)
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$402, DW_AT_name("GPIO70")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$402, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$402, DW_AT_bit_size(0x01)
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$403, DW_AT_name("GPIO71")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$403, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$403, DW_AT_bit_size(0x01)
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$404, DW_AT_name("GPIO72")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$404, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$404, DW_AT_bit_size(0x01)
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$405, DW_AT_name("GPIO73")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$405, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$405, DW_AT_bit_size(0x01)
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$406, DW_AT_name("GPIO74")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$406, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$406, DW_AT_bit_size(0x01)
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$407, DW_AT_name("GPIO75")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$407, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$407, DW_AT_bit_size(0x01)
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$408, DW_AT_name("GPIO76")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$408, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$408, DW_AT_bit_size(0x01)
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$409, DW_AT_name("GPIO77")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$409, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$409, DW_AT_bit_size(0x01)
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$410, DW_AT_name("GPIO78")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$410, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$410, DW_AT_bit_size(0x01)
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$411, DW_AT_name("GPIO79")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$411, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$411, DW_AT_bit_size(0x01)
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$412, DW_AT_name("GPIO80")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$413, DW_AT_name("GPIO81")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$414, DW_AT_name("GPIO82")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$414, DW_AT_bit_size(0x01)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$415, DW_AT_name("GPIO83")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$415, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$415, DW_AT_bit_size(0x01)
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$416, DW_AT_name("GPIO84")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$416, DW_AT_bit_size(0x01)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$417, DW_AT_name("GPIO85")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$418, DW_AT_name("GPIO86")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$419, DW_AT_name("GPIO87")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$420, DW_AT_name("rsvd1")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$420, DW_AT_bit_size(0x08)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("GPCDAT_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x02)
$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$421, DW_AT_name("all")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$422, DW_AT_name("bit")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("GPIO_DATA_REGS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x20)
$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$423, DW_AT_name("GPADAT")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_GPADAT")
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$424, DW_AT_name("GPASET")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_GPASET")
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$425, DW_AT_name("GPACLEAR")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_GPACLEAR")
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$426, DW_AT_name("GPATOGGLE")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_GPATOGGLE")
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$427, DW_AT_name("GPBDAT")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_GPBDAT")
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$428, DW_AT_name("GPBSET")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_GPBSET")
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$429, DW_AT_name("GPBCLEAR")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_GPBCLEAR")
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$430, DW_AT_name("GPBTOGGLE")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_GPBTOGGLE")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$431, DW_AT_name("GPCDAT")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_GPCDAT")
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$432, DW_AT_name("GPCSET")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_GPCSET")
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$433, DW_AT_name("GPCCLEAR")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_GPCCLEAR")
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$434, DW_AT_name("GPCTOGGLE")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_GPCTOGGLE")
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$435, DW_AT_name("rsvd1")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29

$C$DW$436	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$29)

$C$DW$T$35	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$436)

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

$C$DW$T$53	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$53, DW_AT_address_class(0x20)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x10)
$C$DW$437	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$437, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$62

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

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$T$37	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$37, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$T$37, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("U16")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)

$C$DW$T$50	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$50, DW_AT_address_class(0x20)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("Uint16")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$28	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x08)
$C$DW$438	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$438, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$28

$C$DW$T$73	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$73, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$40	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$40, DW_AT_name("INT32U")
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$40, DW_AT_language(DW_LANG_C)

$C$DW$T$22	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$22, DW_AT_name("Uint32")
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$22, DW_AT_language(DW_LANG_C)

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

$C$DW$439	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$439, DW_AT_name("AL")
	.dwattr $C$DW$439, DW_AT_location[DW_OP_reg0]

$C$DW$440	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$440, DW_AT_name("AH")
	.dwattr $C$DW$440, DW_AT_location[DW_OP_reg1]

$C$DW$441	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$441, DW_AT_name("PL")
	.dwattr $C$DW$441, DW_AT_location[DW_OP_reg2]

$C$DW$442	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$442, DW_AT_name("PH")
	.dwattr $C$DW$442, DW_AT_location[DW_OP_reg3]

$C$DW$443	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$443, DW_AT_name("SP")
	.dwattr $C$DW$443, DW_AT_location[DW_OP_reg20]

$C$DW$444	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$444, DW_AT_name("XT")
	.dwattr $C$DW$444, DW_AT_location[DW_OP_reg21]

$C$DW$445	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$445, DW_AT_name("T")
	.dwattr $C$DW$445, DW_AT_location[DW_OP_reg22]

$C$DW$446	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$446, DW_AT_name("ST0")
	.dwattr $C$DW$446, DW_AT_location[DW_OP_reg23]

$C$DW$447	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$447, DW_AT_name("ST1")
	.dwattr $C$DW$447, DW_AT_location[DW_OP_reg24]

$C$DW$448	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$448, DW_AT_name("PC")
	.dwattr $C$DW$448, DW_AT_location[DW_OP_reg25]

$C$DW$449	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$449, DW_AT_name("RPC")
	.dwattr $C$DW$449, DW_AT_location[DW_OP_reg26]

$C$DW$450	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$450, DW_AT_name("FP")
	.dwattr $C$DW$450, DW_AT_location[DW_OP_reg28]

$C$DW$451	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$451, DW_AT_name("DP")
	.dwattr $C$DW$451, DW_AT_location[DW_OP_reg29]

$C$DW$452	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$452, DW_AT_name("SXM")
	.dwattr $C$DW$452, DW_AT_location[DW_OP_reg30]

$C$DW$453	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$453, DW_AT_name("PM")
	.dwattr $C$DW$453, DW_AT_location[DW_OP_reg31]

$C$DW$454	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$454, DW_AT_name("OVM")
	.dwattr $C$DW$454, DW_AT_location[DW_OP_regx 0x20]

$C$DW$455	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$455, DW_AT_name("PAGE0")
	.dwattr $C$DW$455, DW_AT_location[DW_OP_regx 0x21]

$C$DW$456	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$456, DW_AT_name("AMODE")
	.dwattr $C$DW$456, DW_AT_location[DW_OP_regx 0x22]

$C$DW$457	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$457, DW_AT_name("INTM")
	.dwattr $C$DW$457, DW_AT_location[DW_OP_regx 0x23]

$C$DW$458	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$458, DW_AT_name("IFR")
	.dwattr $C$DW$458, DW_AT_location[DW_OP_regx 0x24]

$C$DW$459	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$459, DW_AT_name("IER")
	.dwattr $C$DW$459, DW_AT_location[DW_OP_regx 0x25]

$C$DW$460	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$460, DW_AT_name("V")
	.dwattr $C$DW$460, DW_AT_location[DW_OP_regx 0x26]

$C$DW$461	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$461, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$461, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$462	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$462, DW_AT_name("VOL")
	.dwattr $C$DW$462, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$463	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$463, DW_AT_name("AR0")
	.dwattr $C$DW$463, DW_AT_location[DW_OP_reg4]

$C$DW$464	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$464, DW_AT_name("XAR0")
	.dwattr $C$DW$464, DW_AT_location[DW_OP_reg5]

$C$DW$465	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$465, DW_AT_name("AR1")
	.dwattr $C$DW$465, DW_AT_location[DW_OP_reg6]

$C$DW$466	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$466, DW_AT_name("XAR1")
	.dwattr $C$DW$466, DW_AT_location[DW_OP_reg7]

$C$DW$467	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$467, DW_AT_name("AR2")
	.dwattr $C$DW$467, DW_AT_location[DW_OP_reg8]

$C$DW$468	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$468, DW_AT_name("XAR2")
	.dwattr $C$DW$468, DW_AT_location[DW_OP_reg9]

$C$DW$469	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$469, DW_AT_name("AR3")
	.dwattr $C$DW$469, DW_AT_location[DW_OP_reg10]

$C$DW$470	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$470, DW_AT_name("XAR3")
	.dwattr $C$DW$470, DW_AT_location[DW_OP_reg11]

$C$DW$471	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$471, DW_AT_name("AR4")
	.dwattr $C$DW$471, DW_AT_location[DW_OP_reg12]

$C$DW$472	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$472, DW_AT_name("XAR4")
	.dwattr $C$DW$472, DW_AT_location[DW_OP_reg13]

$C$DW$473	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$473, DW_AT_name("AR5")
	.dwattr $C$DW$473, DW_AT_location[DW_OP_reg14]

$C$DW$474	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$474, DW_AT_name("XAR5")
	.dwattr $C$DW$474, DW_AT_location[DW_OP_reg15]

$C$DW$475	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$475, DW_AT_name("AR6")
	.dwattr $C$DW$475, DW_AT_location[DW_OP_reg16]

$C$DW$476	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$476, DW_AT_name("XAR6")
	.dwattr $C$DW$476, DW_AT_location[DW_OP_reg17]

$C$DW$477	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$477, DW_AT_name("AR7")
	.dwattr $C$DW$477, DW_AT_location[DW_OP_reg18]

$C$DW$478	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$478, DW_AT_name("XAR7")
	.dwattr $C$DW$478, DW_AT_location[DW_OP_reg19]

$C$DW$479	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$479, DW_AT_name("R0HL")
	.dwattr $C$DW$479, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$480	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$480, DW_AT_name("R0H")
	.dwattr $C$DW$480, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$481	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$481, DW_AT_name("R1HL")
	.dwattr $C$DW$481, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$482	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$482, DW_AT_name("R1H")
	.dwattr $C$DW$482, DW_AT_location[DW_OP_regx 0x30]

$C$DW$483	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$483, DW_AT_name("R2HL")
	.dwattr $C$DW$483, DW_AT_location[DW_OP_regx 0x33]

$C$DW$484	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$484, DW_AT_name("R2H")
	.dwattr $C$DW$484, DW_AT_location[DW_OP_regx 0x34]

$C$DW$485	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$485, DW_AT_name("R3HL")
	.dwattr $C$DW$485, DW_AT_location[DW_OP_regx 0x37]

$C$DW$486	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$486, DW_AT_name("R3H")
	.dwattr $C$DW$486, DW_AT_location[DW_OP_regx 0x38]

$C$DW$487	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$487, DW_AT_name("R4HL")
	.dwattr $C$DW$487, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$488	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$488, DW_AT_name("R4H")
	.dwattr $C$DW$488, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$489	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$489, DW_AT_name("R5HL")
	.dwattr $C$DW$489, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$490	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$490, DW_AT_name("R5H")
	.dwattr $C$DW$490, DW_AT_location[DW_OP_regx 0x40]

$C$DW$491	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$491, DW_AT_name("R6HL")
	.dwattr $C$DW$491, DW_AT_location[DW_OP_regx 0x43]

$C$DW$492	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$492, DW_AT_name("R6H")
	.dwattr $C$DW$492, DW_AT_location[DW_OP_regx 0x44]

$C$DW$493	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$493, DW_AT_name("R7HL")
	.dwattr $C$DW$493, DW_AT_location[DW_OP_regx 0x47]

$C$DW$494	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$494, DW_AT_name("R7H")
	.dwattr $C$DW$494, DW_AT_location[DW_OP_regx 0x48]

$C$DW$495	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$495, DW_AT_name("RBL")
	.dwattr $C$DW$495, DW_AT_location[DW_OP_regx 0x49]

$C$DW$496	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$496, DW_AT_name("RB")
	.dwattr $C$DW$496, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$497	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$497, DW_AT_name("STFL")
	.dwattr $C$DW$497, DW_AT_location[DW_OP_regx 0x27]

$C$DW$498	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$498, DW_AT_name("STF")
	.dwattr $C$DW$498, DW_AT_location[DW_OP_regx 0x28]

$C$DW$499	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$499, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$499, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

