;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:45 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/modbus/port/portserial.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$54)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
	.dwendtag $C$DW$3


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("FtoINT")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_FtoINT")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$64)

	.dwendtag $C$DW$4

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("ScicRegs")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_ScicRegs")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/portserial.if F:/iECHO_LASER_cut/realease/portserial.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\513202 
	.sect	".text"
	.clink
	.global	_xMBPortSerialInit

$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("xMBPortSerialInit")
	.dwattr $C$DW$7, DW_AT_low_pc(_xMBPortSerialInit)
	.dwattr $C$DW$7, DW_AT_high_pc(0x00)
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_xMBPortSerialInit")
	.dwattr $C$DW$7, DW_AT_external
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$7, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/port/portserial.c")
	.dwattr $C$DW$7, DW_AT_TI_begin_line(0x50)
	.dwattr $C$DW$7, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$7, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 81,column 1,is_stmt,address _xMBPortSerialInit,isa 0

	.dwfde $C$DW$CIE, _xMBPortSerialInit
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_name("ucPort")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_ucPort")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$8, DW_AT_location[DW_OP_reg12]

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$9, DW_AT_location[DW_OP_reg0]

$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_name("ucDataBits")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_ucDataBits")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$10, DW_AT_location[DW_OP_reg14]

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_name("eParity")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_eParity")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$11, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
;  80 | BOOL xMBPortSerialInit( UCHAR ucPort, ULONG ulBaudRate, UCHAR ucDataBit
;     | s, eMBParity eParity )//sc显示串口                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBPortSerialInit            FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  8 SOE     *
;***************************************************************

_xMBPortSerialInit:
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
;* R4HL  assigned to _ulBaudRate
$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$12, DW_AT_location[DW_OP_regx 0x3b]

;* AL    assigned to _ucDataBits
$C$DW$13	.dwtag  DW_TAG_variable
	.dwattr $C$DW$13, DW_AT_name("ucDataBits")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_ucDataBits")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$13, DW_AT_location[DW_OP_reg0]

;* AR3   assigned to _eParity
$C$DW$14	.dwtag  DW_TAG_variable
	.dwattr $C$DW$14, DW_AT_name("eParity")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_eParity")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$14, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _cpu_sr
$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("cpu_sr")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _bInitialized
$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("bInitialized")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_bInitialized")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg6]

        MOV32     R4H,ACC               ; [CPU_] |81| 
        MOV       AL,AR5                ; [CPU_] |81| 
        MOVZ      AR3,*-SP[11]          ; [CPU_] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 82,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  82 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |82| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 83,column 34,is_stmt,isa 0
;----------------------------------------------------------------------
;  83 | BOOL            bInitialized = TRUE;                                   
;  85 |     // 根据 位 数  确定 是否重设                                       
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |83| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 86,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  86 | switch ( ucDataBits )                                                  
;  88 | case 8:                                                                
;  89 |     break;                                                             
;  90 | case 7:                                                                
;  91 |     break;                                                             
;  92 | default:                                                               
;----------------------------------------------------------------------
        ADDB      AL,#-7                ; [CPU_] |86| 
        CMPB      AL,#1                 ; [CPU_] |86| 
        B         $C$L1,LOS             ; [CPU_] |86| 
        ; branchcc occurs ; [] |86| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 93,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | bInitialized = FALSE;                                                  
;  95 | //------ 重设置 SCIC ----------                                        
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |93| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 96,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  96 | if( bInitialized )                                                     
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L5,EQ              ; [CPU_] |96| 
        ; branchcc occurs ; [] |96| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 98,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$17	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$17, DW_AT_low_pc(0x00)
	.dwattr $C$DW$17, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$17, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |98| 
        ; call occurs [#_CPU_SR_Save] ; [] |98| 
        MOVZ      AR2,AL                ; [CPU_] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 99,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | ScicRegs.SCICTL1.bit.SWRESET = 0;       //enable sciC, 重设            
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+1       ; [CPU_U] 
        AND       @_ScicRegs+1,#0xffdf  ; [CPU_] |99| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 100,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 100 | ScicRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback            
; 101 |                                // No parity,8 char bits,               
; 102 |                                // async mode, idle-line protocol       
;----------------------------------------------------------------------
        MOVB      @_ScicRegs,#7,UNC     ; [CPU_] |100| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 103,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 103 | ScicRegs.SCICCR.bit.STOPBITS = 1; // 2 stop bit;                       
; 104 | // 奇偶校验                                                            
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0080    ; [CPU_] |103| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 105,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | switch ( eParity )                                                     
; 107 | case MB_PAR_NONE:                                                      
; 108 |             ScicRegs.SCICCR.bit.PARITYENA = 0; // 无奇偶 校验          
; 109 |     break;                                                             
; 110 | case MB_PAR_ODD: // ODD 奇校验                                         
; 111 |        ScicRegs.SCICCR.bit.PARITY = 0;              //ODD parity 奇校验
; 112 |        ScicRegs.SCICCR.bit.PARITYENA = 1;                              
; 113 |     break;                                                             
; 114 | case MB_PAR_EVEN: // EVEN 偶校验                                       
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] |105| 
        B         $C$L3,EQ              ; [CPU_] |105| 
        ; branchcc occurs ; [] |105| 
        CMPB      AL,#1                 ; [CPU_] |105| 
        B         $C$L2,EQ              ; [CPU_] |105| 
        ; branchcc occurs ; [] |105| 
        CMPB      AL,#2                 ; [CPU_] |105| 
        B         $C$L4,NEQ             ; [CPU_] |105| 
        ; branchcc occurs ; [] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 115,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | ScicRegs.SCICCR.bit.PARITY = 1;              //even parity 偶校验      
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0040    ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 116,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | ScicRegs.SCICCR.bit.PARITYENA = 1;                                     
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0020    ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 117,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | break;                                                                 
; 119 | // 波特 率 设置                                                        
;----------------------------------------------------------------------
        B         $C$L4,UNC             ; [CPU_] |117| 
        ; branch occurs ; [] |117| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 111,column 6,is_stmt,isa 0
        AND       @_ScicRegs,#0xffbf    ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 112,column 6,is_stmt,isa 0
        OR        @_ScicRegs,#0x0020    ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 113,column 10,is_stmt,isa 0
        B         $C$L4,UNC             ; [CPU_] |113| 
        ; branch occurs ; [] |113| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 108,column 7,is_stmt,isa 0
        AND       @_ScicRegs,#0xffdf    ; [CPU_] |108| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 120,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | ScicRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,     
; 121 |                                 // Disable RX ERR interrupt, SLEEP, TXW
;     | AKE                                                                    
;----------------------------------------------------------------------
        MOVB      @_ScicRegs+1,#3,UNC   ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 122,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | ScicRegs.SCICTL1.bit.RXERRINTENA = 1;        //Enable Rx ERR interrupt;
;----------------------------------------------------------------------
        OR        @_ScicRegs+1,#0x0040  ; [CPU_] |122| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 123,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | ScicRegs.SCICTL2.bit.TXINTENA =0;                                      
;----------------------------------------------------------------------
        AND       @_ScicRegs+4,#0xfffe  ; [CPU_] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 124,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | ScicRegs.SCICTL2.bit.RXBKINTENA =1;                                    
;----------------------------------------------------------------------
        OR        @_ScicRegs+4,#0x0002  ; [CPU_] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 125,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | ScicRegs.SCIHBAUD    =0x0000;                                          
;----------------------------------------------------------------------
        MOV       @_ScicRegs+2,#0       ; [CPU_] |125| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 126,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | ScicRegs.SCILBAUD    = FtoINT(((F32)LSPCLK_FREQ/((F32)ulBaudRate*8)))-1
;     | ; //  SCIC_PRD;                                                        
; 127 | //ScicRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back                
;----------------------------------------------------------------------
        UI32TOF32 R0H,R4H               ; [CPU_] |126| 
        NOP       ; [CPU_] 
        MPYF32    R1H,R0H,#16640        ; [CPU_] |126| 
        MOVIZ     R0H,#19471            ; [CPU_] |126| 
        MOVXI     R0H,#3352             ; [CPU_] |126| 
$C$DW$18	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$18, DW_AT_low_pc(0x00)
	.dwattr $C$DW$18, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$18, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |126| 
        ; call occurs [#FS$$DIV] ; [] |126| 
$C$DW$19	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$19, DW_AT_low_pc(0x00)
	.dwattr $C$DW$19, DW_AT_name("_FtoINT")
	.dwattr $C$DW$19, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |126| 
        ; call occurs [#_FtoINT] ; [] |126| 
        ADDF32    R0H,R0H,#49024        ; [CPU_] |126| 
        NOP       ; [CPU_] 
        F32TOUI16 R0H,R0H               ; [CPU_] |126| 
        NOP       ; [CPU_] 
        MOVW      DP,#_ScicRegs+3       ; [CPU_U] 
        MOV32     ACC,R0H               ; [CPU_] |126| 
        MOV       @_ScicRegs+3,AL       ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 128,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | ScicRegs.SCIFFTX.bit.SCIRST = 0;     //clear txfifo                    
;----------------------------------------------------------------------
        AND       @_ScicRegs+10,#0x7fff ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 129,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 129 | ScicRegs.SCIFFTX.all=0xC028;  //TXFFINT enable                         
;----------------------------------------------------------------------
        MOV       @_ScicRegs+10,#49192  ; [CPU_] |129| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 130,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 130 | ScicRegs.SCIFFTX.bit.TXFFIENA = 0;   // 先禁 止 TXFFINT                
;----------------------------------------------------------------------
        AND       @_ScicRegs+10,#0xffdf ; [CPU_] |130| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 131,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | ScicRegs.SCIFFRX.all=0x002a;  //1ms 4 字符, 0x002a = receive 10 bytes  
;----------------------------------------------------------------------
        MOVB      @_ScicRegs+11,#42,UNC ; [CPU_] |131| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 132,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | ScicRegs.SCIFFCT.all=0x0000;                                           
; 133 | //ScicRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset       
;----------------------------------------------------------------------
        MOV       @_ScicRegs+12,#0      ; [CPU_] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 134,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | ScicRegs.SCICTL1.bit.SWRESET = 1;    //enable scib                     
;----------------------------------------------------------------------
        OR        @_ScicRegs+1,#0x0020  ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 135,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | ScicRegs.SCIFFTX.bit.TXFIFOXRESET=1;                                   
;----------------------------------------------------------------------
        OR        @_ScicRegs+10,#0x2000 ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 136,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | ScicRegs.SCIFFRX.bit.RXFIFORESET=1;                                    
;----------------------------------------------------------------------
        OR        @_ScicRegs+11,#0x2000 ; [CPU_] |136| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 140,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |140| 
$C$DW$20	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$20, DW_AT_low_pc(0x00)
	.dwattr $C$DW$20, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$20, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |140| 
        ; call occurs [#_CPU_SR_Restore] ; [] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 142,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | return bInitialized;                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/port/portserial.c",line 143,column 1,is_stmt,isa 0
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
$C$DW$21	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$21, DW_AT_low_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$7, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/port/portserial.c")
	.dwattr $C$DW$7, DW_AT_TI_end_line(0x8f)
	.dwattr $C$DW$7, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$7

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_CPU_SR_Restore
	.global	_CPU_SR_Save
	.global	_FtoINT
	.global	_ScicRegs
	.global	FS$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$39	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$22	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$22, DW_AT_name("MB_PAR_NONE")
	.dwattr $C$DW$22, DW_AT_const_value(0x00)

$C$DW$23	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$23, DW_AT_name("MB_PAR_ODD")
	.dwattr $C$DW$23, DW_AT_const_value(0x01)

$C$DW$24	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$24, DW_AT_name("MB_PAR_EVEN")
	.dwattr $C$DW$24, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$39

$C$DW$T$40	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$40, DW_AT_name("eMBParity")
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$T$40, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("SCICCR_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$25	.dwtag  DW_TAG_member
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$25, DW_AT_name("SCICHAR")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_SCICHAR")
	.dwattr $C$DW$25, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$25, DW_AT_bit_size(0x03)
	.dwattr $C$DW$25, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$25, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$26	.dwtag  DW_TAG_member
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$26, DW_AT_name("ADDRIDLE_MODE")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_ADDRIDLE_MODE")
	.dwattr $C$DW$26, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$26, DW_AT_bit_size(0x01)
	.dwattr $C$DW$26, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$26, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$27	.dwtag  DW_TAG_member
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$27, DW_AT_name("LOOPBKENA")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_LOOPBKENA")
	.dwattr $C$DW$27, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$27, DW_AT_bit_size(0x01)
	.dwattr $C$DW$27, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$27, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$28	.dwtag  DW_TAG_member
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$28, DW_AT_name("PARITYENA")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_PARITYENA")
	.dwattr $C$DW$28, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$28, DW_AT_bit_size(0x01)
	.dwattr $C$DW$28, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$28, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$29	.dwtag  DW_TAG_member
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$29, DW_AT_name("PARITY")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_PARITY")
	.dwattr $C$DW$29, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$29, DW_AT_bit_size(0x01)
	.dwattr $C$DW$29, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$29, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$30	.dwtag  DW_TAG_member
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$30, DW_AT_name("STOPBITS")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_STOPBITS")
	.dwattr $C$DW$30, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$30, DW_AT_bit_size(0x01)
	.dwattr $C$DW$30, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$30, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$31	.dwtag  DW_TAG_member
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$31, DW_AT_name("rsvd1")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$31, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$31, DW_AT_bit_size(0x08)
	.dwattr $C$DW$31, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$31, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$21	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$21, DW_AT_name("SCICCR_REG")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$32	.dwtag  DW_TAG_member
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$32, DW_AT_name("all")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$32, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$32, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$33	.dwtag  DW_TAG_member
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$33, DW_AT_name("bit")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$33, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$33, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("SCICTL1_BITS")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$34	.dwtag  DW_TAG_member
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$34, DW_AT_name("RXENA")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_RXENA")
	.dwattr $C$DW$34, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$34, DW_AT_bit_size(0x01)
	.dwattr $C$DW$34, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$34, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$35	.dwtag  DW_TAG_member
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$35, DW_AT_name("TXENA")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_TXENA")
	.dwattr $C$DW$35, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$35, DW_AT_bit_size(0x01)
	.dwattr $C$DW$35, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$35, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$36	.dwtag  DW_TAG_member
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$36, DW_AT_name("SLEEP")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_SLEEP")
	.dwattr $C$DW$36, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$36, DW_AT_bit_size(0x01)
	.dwattr $C$DW$36, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$36, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$37	.dwtag  DW_TAG_member
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$37, DW_AT_name("TXWAKE")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_TXWAKE")
	.dwattr $C$DW$37, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$37, DW_AT_bit_size(0x01)
	.dwattr $C$DW$37, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$37, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$38	.dwtag  DW_TAG_member
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$38, DW_AT_name("rsvd")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$38, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$38, DW_AT_bit_size(0x01)
	.dwattr $C$DW$38, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$38, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$39	.dwtag  DW_TAG_member
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$39, DW_AT_name("SWRESET")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_SWRESET")
	.dwattr $C$DW$39, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$39, DW_AT_bit_size(0x01)
	.dwattr $C$DW$39, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$39, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$40	.dwtag  DW_TAG_member
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$40, DW_AT_name("RXERRINTENA")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_RXERRINTENA")
	.dwattr $C$DW$40, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$40, DW_AT_bit_size(0x01)
	.dwattr $C$DW$40, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$40, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$41	.dwtag  DW_TAG_member
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$41, DW_AT_name("rsvd1")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$41, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$41, DW_AT_bit_size(0x09)
	.dwattr $C$DW$41, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$41, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("SCICTL1_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$42	.dwtag  DW_TAG_member
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$42, DW_AT_name("all")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$42, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$42, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$43	.dwtag  DW_TAG_member
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$43, DW_AT_name("bit")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$43, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$43, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("SCICTL2_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$44	.dwtag  DW_TAG_member
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$44, DW_AT_name("TXINTENA")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_TXINTENA")
	.dwattr $C$DW$44, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$44, DW_AT_bit_size(0x01)
	.dwattr $C$DW$44, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$44, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$45	.dwtag  DW_TAG_member
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$45, DW_AT_name("RXBKINTENA")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_RXBKINTENA")
	.dwattr $C$DW$45, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$45, DW_AT_bit_size(0x01)
	.dwattr $C$DW$45, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$45, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$46	.dwtag  DW_TAG_member
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$46, DW_AT_name("rsvd")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$46, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$46, DW_AT_bit_size(0x04)
	.dwattr $C$DW$46, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$46, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$47	.dwtag  DW_TAG_member
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$47, DW_AT_name("TXEMPTY")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_TXEMPTY")
	.dwattr $C$DW$47, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$47, DW_AT_bit_size(0x01)
	.dwattr $C$DW$47, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$47, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$48	.dwtag  DW_TAG_member
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$48, DW_AT_name("TXRDY")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_TXRDY")
	.dwattr $C$DW$48, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$48, DW_AT_bit_size(0x01)
	.dwattr $C$DW$48, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$48, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$49	.dwtag  DW_TAG_member
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$49, DW_AT_name("rsvd1")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$49, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$49, DW_AT_bit_size(0x08)
	.dwattr $C$DW$49, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$49, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("SCICTL2_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$50	.dwtag  DW_TAG_member
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$50, DW_AT_name("all")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$50, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$50, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$51	.dwtag  DW_TAG_member
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$51, DW_AT_name("bit")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$51, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$51, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("SCIFFCT_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$52, DW_AT_name("FFTXDLY")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_FFTXDLY")
	.dwattr $C$DW$52, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$52, DW_AT_bit_size(0x08)
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$53	.dwtag  DW_TAG_member
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$53, DW_AT_name("rsvd")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$53, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$53, DW_AT_bit_size(0x05)
	.dwattr $C$DW$53, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$53, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$54	.dwtag  DW_TAG_member
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$54, DW_AT_name("CDC")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_CDC")
	.dwattr $C$DW$54, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$54, DW_AT_bit_size(0x01)
	.dwattr $C$DW$54, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$54, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$55	.dwtag  DW_TAG_member
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$55, DW_AT_name("ABDCLR")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_ABDCLR")
	.dwattr $C$DW$55, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$55, DW_AT_bit_size(0x01)
	.dwattr $C$DW$55, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$55, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$56	.dwtag  DW_TAG_member
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$56, DW_AT_name("ABD")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_ABD")
	.dwattr $C$DW$56, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$56, DW_AT_bit_size(0x01)
	.dwattr $C$DW$56, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$56, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("SCIFFCT_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$57	.dwtag  DW_TAG_member
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$57, DW_AT_name("all")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$57, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$57, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$58	.dwtag  DW_TAG_member
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$58, DW_AT_name("bit")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$58, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$58, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("SCIFFRX_BITS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$59	.dwtag  DW_TAG_member
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$59, DW_AT_name("RXFFIL")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_RXFFIL")
	.dwattr $C$DW$59, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$59, DW_AT_bit_size(0x05)
	.dwattr $C$DW$59, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$59, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$60, DW_AT_name("RXFFIENA")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_RXFFIENA")
	.dwattr $C$DW$60, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$60, DW_AT_bit_size(0x01)
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$61	.dwtag  DW_TAG_member
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$61, DW_AT_name("RXFFINTCLR")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_RXFFINTCLR")
	.dwattr $C$DW$61, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$61, DW_AT_bit_size(0x01)
	.dwattr $C$DW$61, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$61, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$62, DW_AT_name("RXFFINT")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_RXFFINT")
	.dwattr $C$DW$62, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$62, DW_AT_bit_size(0x01)
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$63	.dwtag  DW_TAG_member
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$63, DW_AT_name("RXFFST")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_RXFFST")
	.dwattr $C$DW$63, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$63, DW_AT_bit_size(0x05)
	.dwattr $C$DW$63, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$63, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$64	.dwtag  DW_TAG_member
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_name("RXFIFORESET")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_RXFIFORESET")
	.dwattr $C$DW$64, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$64, DW_AT_bit_size(0x01)
	.dwattr $C$DW$64, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$64, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$65	.dwtag  DW_TAG_member
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$65, DW_AT_name("RXFFOVRCLR")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_RXFFOVRCLR")
	.dwattr $C$DW$65, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$65, DW_AT_bit_size(0x01)
	.dwattr $C$DW$65, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$65, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$66	.dwtag  DW_TAG_member
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$66, DW_AT_name("RXFFOVF")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_RXFFOVF")
	.dwattr $C$DW$66, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$66, DW_AT_bit_size(0x01)
	.dwattr $C$DW$66, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$66, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$29, DW_AT_name("SCIFFRX_REG")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$67	.dwtag  DW_TAG_member
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$67, DW_AT_name("all")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$67, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$67, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$68	.dwtag  DW_TAG_member
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$68, DW_AT_name("bit")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$68, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$68, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("SCIFFTX_BITS")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$69	.dwtag  DW_TAG_member
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$69, DW_AT_name("TXFFIL")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_TXFFIL")
	.dwattr $C$DW$69, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$69, DW_AT_bit_size(0x05)
	.dwattr $C$DW$69, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$69, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$70	.dwtag  DW_TAG_member
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$70, DW_AT_name("TXFFIENA")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_TXFFIENA")
	.dwattr $C$DW$70, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$70, DW_AT_bit_size(0x01)
	.dwattr $C$DW$70, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$70, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$71	.dwtag  DW_TAG_member
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$71, DW_AT_name("TXFFINTCLR")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_TXFFINTCLR")
	.dwattr $C$DW$71, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$71, DW_AT_bit_size(0x01)
	.dwattr $C$DW$71, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$71, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$72	.dwtag  DW_TAG_member
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$72, DW_AT_name("TXFFINT")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_TXFFINT")
	.dwattr $C$DW$72, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$72, DW_AT_bit_size(0x01)
	.dwattr $C$DW$72, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$72, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$73	.dwtag  DW_TAG_member
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$73, DW_AT_name("TXFFST")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_TXFFST")
	.dwattr $C$DW$73, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$73, DW_AT_bit_size(0x05)
	.dwattr $C$DW$73, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$73, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$74	.dwtag  DW_TAG_member
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$74, DW_AT_name("TXFIFOXRESET")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_TXFIFOXRESET")
	.dwattr $C$DW$74, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$74, DW_AT_bit_size(0x01)
	.dwattr $C$DW$74, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$74, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$75	.dwtag  DW_TAG_member
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$75, DW_AT_name("SCIFFENA")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_SCIFFENA")
	.dwattr $C$DW$75, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$75, DW_AT_bit_size(0x01)
	.dwattr $C$DW$75, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$75, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$76	.dwtag  DW_TAG_member
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$76, DW_AT_name("SCIRST")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_SCIRST")
	.dwattr $C$DW$76, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$76, DW_AT_bit_size(0x01)
	.dwattr $C$DW$76, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$76, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$31, DW_AT_name("SCIFFTX_REG")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$77	.dwtag  DW_TAG_member
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$77, DW_AT_name("all")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$77, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$77, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$78	.dwtag  DW_TAG_member
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$78, DW_AT_name("bit")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$78, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$78, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_name("SCIPRI_BITS")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$79	.dwtag  DW_TAG_member
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$79, DW_AT_name("rsvd")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$79, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$79, DW_AT_bit_size(0x03)
	.dwattr $C$DW$79, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$79, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$80	.dwtag  DW_TAG_member
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$80, DW_AT_name("FREE")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$80, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$80, DW_AT_bit_size(0x01)
	.dwattr $C$DW$80, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$80, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$81	.dwtag  DW_TAG_member
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$81, DW_AT_name("SOFT")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$81, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$81, DW_AT_bit_size(0x01)
	.dwattr $C$DW$81, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$81, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$82	.dwtag  DW_TAG_member
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$82, DW_AT_name("rsvd1")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$82, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$82, DW_AT_bit_size(0x03)
	.dwattr $C$DW$82, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$82, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$33, DW_AT_name("SCIPRI_REG")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$83	.dwtag  DW_TAG_member
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$83, DW_AT_name("all")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$83, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$83, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$84	.dwtag  DW_TAG_member
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$84, DW_AT_name("bit")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$84, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$84, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("SCIRXBUF_BITS")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_name("RXDT")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_RXDT")
	.dwattr $C$DW$85, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$85, DW_AT_bit_size(0x08)
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$86, DW_AT_name("rsvd")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$86, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$86, DW_AT_bit_size(0x06)
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$87	.dwtag  DW_TAG_member
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$87, DW_AT_name("SCIFFPE")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_SCIFFPE")
	.dwattr $C$DW$87, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$87, DW_AT_bit_size(0x01)
	.dwattr $C$DW$87, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$87, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$88	.dwtag  DW_TAG_member
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$88, DW_AT_name("SCIFFFE")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_SCIFFFE")
	.dwattr $C$DW$88, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$88, DW_AT_bit_size(0x01)
	.dwattr $C$DW$88, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$88, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$35, DW_AT_name("SCIRXBUF_REG")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$89, DW_AT_name("all")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$90, DW_AT_name("bit")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$36, DW_AT_name("SCIRXST_BITS")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$91, DW_AT_name("rsvd")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$91, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$91, DW_AT_bit_size(0x01)
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$92, DW_AT_name("RXWAKE")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_RXWAKE")
	.dwattr $C$DW$92, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$92, DW_AT_bit_size(0x01)
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$93, DW_AT_name("PE")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_PE")
	.dwattr $C$DW$93, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$93, DW_AT_bit_size(0x01)
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$94, DW_AT_name("OE")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_OE")
	.dwattr $C$DW$94, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$94, DW_AT_bit_size(0x01)
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$95, DW_AT_name("FE")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_FE")
	.dwattr $C$DW$95, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$95, DW_AT_bit_size(0x01)
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$96, DW_AT_name("BRKDT")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_BRKDT")
	.dwattr $C$DW$96, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$96, DW_AT_bit_size(0x01)
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$97, DW_AT_name("RXRDY")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_RXRDY")
	.dwattr $C$DW$97, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$97, DW_AT_bit_size(0x01)
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$98, DW_AT_name("RXERROR")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_RXERROR")
	.dwattr $C$DW$98, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$98, DW_AT_bit_size(0x01)
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$37, DW_AT_name("SCIRXST_REG")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$99, DW_AT_name("all")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$100, DW_AT_name("bit")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$38, DW_AT_name("SCI_REGS")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x10)
$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$101, DW_AT_name("SCICCR")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_SCICCR")
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$102, DW_AT_name("SCICTL1")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_SCICTL1")
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$103, DW_AT_name("SCIHBAUD")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_SCIHBAUD")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$104, DW_AT_name("SCILBAUD")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_SCILBAUD")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$105, DW_AT_name("SCICTL2")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_SCICTL2")
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$106, DW_AT_name("SCIRXST")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_SCIRXST")
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$107, DW_AT_name("SCIRXEMU")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_SCIRXEMU")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$108, DW_AT_name("SCIRXBUF")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_SCIRXBUF")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$109, DW_AT_name("rsvd1")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$110, DW_AT_name("SCITXBUF")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_SCITXBUF")
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$111, DW_AT_name("SCIFFTX")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_SCIFFTX")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$112, DW_AT_name("SCIFFRX")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_SCIFFRX")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$113, DW_AT_name("SCIFFCT")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_SCIFFCT")
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$114, DW_AT_name("rsvd2")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$115, DW_AT_name("rsvd3")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$116, DW_AT_name("SCIPRI")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_SCIPRI")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38

$C$DW$117	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$38)

$C$DW$T$52	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$117)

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

$C$DW$T$57	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$57, DW_AT_name("UCHAR")
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$57, DW_AT_language(DW_LANG_C)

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

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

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

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$59	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$59, DW_AT_name("ULONG")
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)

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

$C$DW$T$64	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$64, DW_AT_name("F32")
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

$C$DW$T$69	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$69, DW_AT_name("BOOL")
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$69, DW_AT_language(DW_LANG_C)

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

$C$DW$118	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$118, DW_AT_name("AL")
	.dwattr $C$DW$118, DW_AT_location[DW_OP_reg0]

$C$DW$119	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$119, DW_AT_name("AH")
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg1]

$C$DW$120	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$120, DW_AT_name("PL")
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg2]

$C$DW$121	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$121, DW_AT_name("PH")
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg3]

$C$DW$122	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$122, DW_AT_name("SP")
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg20]

$C$DW$123	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$123, DW_AT_name("XT")
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg21]

$C$DW$124	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$124, DW_AT_name("T")
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg22]

$C$DW$125	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$125, DW_AT_name("ST0")
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg23]

$C$DW$126	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$126, DW_AT_name("ST1")
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg24]

$C$DW$127	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$127, DW_AT_name("PC")
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg25]

$C$DW$128	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$128, DW_AT_name("RPC")
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg26]

$C$DW$129	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$129, DW_AT_name("FP")
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg28]

$C$DW$130	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$130, DW_AT_name("DP")
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg29]

$C$DW$131	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$131, DW_AT_name("SXM")
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg30]

$C$DW$132	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$132, DW_AT_name("PM")
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg31]

$C$DW$133	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$133, DW_AT_name("OVM")
	.dwattr $C$DW$133, DW_AT_location[DW_OP_regx 0x20]

$C$DW$134	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$134, DW_AT_name("PAGE0")
	.dwattr $C$DW$134, DW_AT_location[DW_OP_regx 0x21]

$C$DW$135	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$135, DW_AT_name("AMODE")
	.dwattr $C$DW$135, DW_AT_location[DW_OP_regx 0x22]

$C$DW$136	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$136, DW_AT_name("INTM")
	.dwattr $C$DW$136, DW_AT_location[DW_OP_regx 0x23]

$C$DW$137	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$137, DW_AT_name("IFR")
	.dwattr $C$DW$137, DW_AT_location[DW_OP_regx 0x24]

$C$DW$138	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$138, DW_AT_name("IER")
	.dwattr $C$DW$138, DW_AT_location[DW_OP_regx 0x25]

$C$DW$139	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$139, DW_AT_name("V")
	.dwattr $C$DW$139, DW_AT_location[DW_OP_regx 0x26]

$C$DW$140	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$140, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$140, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$141	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$141, DW_AT_name("VOL")
	.dwattr $C$DW$141, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$142	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$142, DW_AT_name("AR0")
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg4]

$C$DW$143	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$143, DW_AT_name("XAR0")
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg5]

$C$DW$144	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$144, DW_AT_name("AR1")
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg6]

$C$DW$145	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$145, DW_AT_name("XAR1")
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg7]

$C$DW$146	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$146, DW_AT_name("AR2")
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg8]

$C$DW$147	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$147, DW_AT_name("XAR2")
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg9]

$C$DW$148	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$148, DW_AT_name("AR3")
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg10]

$C$DW$149	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$149, DW_AT_name("XAR3")
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg11]

$C$DW$150	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$150, DW_AT_name("AR4")
	.dwattr $C$DW$150, DW_AT_location[DW_OP_reg12]

$C$DW$151	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$151, DW_AT_name("XAR4")
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg13]

$C$DW$152	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$152, DW_AT_name("AR5")
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg14]

$C$DW$153	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$153, DW_AT_name("XAR5")
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg15]

$C$DW$154	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$154, DW_AT_name("AR6")
	.dwattr $C$DW$154, DW_AT_location[DW_OP_reg16]

$C$DW$155	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$155, DW_AT_name("XAR6")
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg17]

$C$DW$156	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$156, DW_AT_name("AR7")
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg18]

$C$DW$157	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$157, DW_AT_name("XAR7")
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg19]

$C$DW$158	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$158, DW_AT_name("R0HL")
	.dwattr $C$DW$158, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$159	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$159, DW_AT_name("R0H")
	.dwattr $C$DW$159, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$160	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$160, DW_AT_name("R1HL")
	.dwattr $C$DW$160, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$161	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$161, DW_AT_name("R1H")
	.dwattr $C$DW$161, DW_AT_location[DW_OP_regx 0x30]

$C$DW$162	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$162, DW_AT_name("R2HL")
	.dwattr $C$DW$162, DW_AT_location[DW_OP_regx 0x33]

$C$DW$163	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$163, DW_AT_name("R2H")
	.dwattr $C$DW$163, DW_AT_location[DW_OP_regx 0x34]

$C$DW$164	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$164, DW_AT_name("R3HL")
	.dwattr $C$DW$164, DW_AT_location[DW_OP_regx 0x37]

$C$DW$165	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$165, DW_AT_name("R3H")
	.dwattr $C$DW$165, DW_AT_location[DW_OP_regx 0x38]

$C$DW$166	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$166, DW_AT_name("R4HL")
	.dwattr $C$DW$166, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$167	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$167, DW_AT_name("R4H")
	.dwattr $C$DW$167, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$168	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$168, DW_AT_name("R5HL")
	.dwattr $C$DW$168, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$169	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$169, DW_AT_name("R5H")
	.dwattr $C$DW$169, DW_AT_location[DW_OP_regx 0x40]

$C$DW$170	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$170, DW_AT_name("R6HL")
	.dwattr $C$DW$170, DW_AT_location[DW_OP_regx 0x43]

$C$DW$171	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$171, DW_AT_name("R6H")
	.dwattr $C$DW$171, DW_AT_location[DW_OP_regx 0x44]

$C$DW$172	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$172, DW_AT_name("R7HL")
	.dwattr $C$DW$172, DW_AT_location[DW_OP_regx 0x47]

$C$DW$173	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$173, DW_AT_name("R7H")
	.dwattr $C$DW$173, DW_AT_location[DW_OP_regx 0x48]

$C$DW$174	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$174, DW_AT_name("RBL")
	.dwattr $C$DW$174, DW_AT_location[DW_OP_regx 0x49]

$C$DW$175	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$175, DW_AT_name("RB")
	.dwattr $C$DW$175, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$176	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$176, DW_AT_name("STFL")
	.dwattr $C$DW$176, DW_AT_location[DW_OP_regx 0x27]

$C$DW$177	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$177, DW_AT_name("STF")
	.dwattr $C$DW$177, DW_AT_location[DW_OP_regx 0x28]

$C$DW$178	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$178, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$178, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

