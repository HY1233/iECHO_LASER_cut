;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$142)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$29)

	.dwendtag $C$DW$3


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("DELAY_US")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$5


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("ShowError")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_ShowError")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$11)

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$11)

	.dwendtag $C$DW$7


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$142)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
	.dwendtag $C$DW$10

$C$DW$11	.dwtag  DW_TAG_variable
	.dwattr $C$DW$11, DW_AT_name("GpioDataRegs")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_GpioDataRegs")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external

$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("McbspbRegs")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_McbspbRegs")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external

$C$DW$13	.dwtag  DW_TAG_variable
	.dwattr $C$DW$13, DW_AT_name("GpioCtrlRegs")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_GpioCtrlRegs")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/x25650_eeprom.if F:/iECHO_LASER_cut/realease/x25650_eeprom.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\051562 
	.sect	".text"
	.clink
	.global	_mcbsp_init_dlb

$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("mcbsp_init_dlb")
	.dwattr $C$DW$14, DW_AT_low_pc(_mcbsp_init_dlb)
	.dwattr $C$DW$14, DW_AT_high_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_mcbsp_init_dlb")
	.dwattr $C$DW$14, DW_AT_external
	.dwattr $C$DW$14, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$14, DW_AT_TI_begin_line(0x6a)
	.dwattr $C$DW$14, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$14, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 107,column 1,is_stmt,address _mcbsp_init_dlb,isa 0

	.dwfde $C$DW$CIE, _mcbsp_init_dlb
;----------------------------------------------------------------------
; 106 | void mcbsp_init_dlb()                                                  
; 109 | //*************** RESET MCBSP                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _mcbsp_init_dlb               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_mcbsp_init_dlb:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 110,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | McbspbRegs.SPCR2.bit.FRST=0; // Frame Sync generator reset             
;----------------------------------------------------------------------
        MOVW      DP,#_McbspbRegs+4     ; [CPU_U] 
        AND       @_McbspbRegs+4,#0xff7f ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 111,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | McbspbRegs.SPCR2.bit.GRST=0; // Sample Rate generator Reset            
;----------------------------------------------------------------------
        AND       @_McbspbRegs+4,#0xffbf ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 112,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | McbspbRegs.SPCR2.bit.XRST=0; // Transmitter reset                      
;----------------------------------------------------------------------
        AND       @_McbspbRegs+4,#0xfffe ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 113,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | McbspbRegs.SPCR1.bit.RRST=0; // Receiver reset                         
; 115 | //*************** Initialize McBSP Registers                           
; 116 | // McBSP register settings for Digital loop back                       
;----------------------------------------------------------------------
        AND       @_McbspbRegs+5,#0xfffe ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 117,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | McbspbRegs.SPCR2.all=0x0200; // XRST =0                                
; 118 | //BIT15-12   RESERVED                                                  
; 120 | //BIT11-10   RESERVED                                                  
; 121 | //BIT9               FREE    =1                                        
; 122 | //BIT8               SOFT                                              
; 124 | //BIT7               FRST                                              
; 125 | //BIT6               GRST                                              
; 126 | //BIT5-4             XINTM                                             
; 128 | //BIT3               XSYNCERR                                          
; 129 | //BIT2               XEMPTY                                            
; 130 | //BIT1               XRDY                                              
; 131 | //BIT0               XRST                                              
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+4,#512   ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 132,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | McbspbRegs.SPCR1.all=0x1800; //CLKSTP=11B,DLB disable,   0x8000; // RRS
;     | T =0, DLB enabled                                                      
; 133 | //BIT15              DLB                                               
; 134 | //BIT14-13   RJUST                                                     
; 135 | //BIT12              CLKSTP  =1                                        
; 137 | //BIT11              CLKSTP  =1                                        
; 138 | //BIT10-8    RESERVED                                                  
; 140 | //BIT7               DXENA                                             
; 141 | //BIT6               RESERVED                                          
; 142 | //BIT5-4             RINTM                                             
; 144 | //BIT3               RSYNCERR                                          
; 145 | //BIT2               RFULL                                             
; 146 | //BIT1               RRDY                                              
; 147 | //BIT0               RRST                                              
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+5,#6144  ; [CPU_] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 148,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | McbspbRegs.RCR2.all=0x0001;  // RDATDLY = 1                            
; 149 | //BIT15              RPHASE                                            
; 150 | //BIT14-12   RFRLEN2                                                   
; 152 | //BIT12-8    RFRLEN2                                                   
; 154 | //BIT7-5             RWDLEN2                                           
; 155 | //BIT4               RCOMPAND                                          
; 157 | //BIT3               RCOMPAND                                          
; 158 | //BIT2               RFIG                                              
; 159 | //BIT1-0             RDATDLY         =1                                
;----------------------------------------------------------------------
        MOVB      @_McbspbRegs+6,#1,UNC ; [CPU_] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 161,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | McbspbRegs.RCR1.all=0x0;                                               
; 162 | //BIT15              RESERVED                                          
; 163 | //BIT14-12   RFRLEN1                                                   
; 165 | //BIT12-8    RFRLEN1                                                   
; 167 | //BIT7-5             RWDLEN1                                           
; 168 | //BIT4               RESERVED                                          
; 170 | //BIT3-0             RESERVED                                          
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+7,#0     ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 172,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | McbspbRegs.XCR2.all=0x0001;  // XDATDLY = 1                            
; 173 | //BIT15              XPHASE                                            
; 174 | //BIT14-12   XFRLEN2                                                   
; 176 | //BIT12-8    XFRLEN2                                                   
; 178 | //BIT7-5             XWDLEN2                                           
; 179 | //BIT4               XCOMPAND                                          
; 181 | //BIT3               XCOMPAND                                          
; 182 | //BIT2               XFIG                                              
; 183 | //BIT1-0             XDATDLY                                           
;----------------------------------------------------------------------
        MOVB      @_McbspbRegs+8,#1,UNC ; [CPU_] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 185,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | McbspbRegs.XCR1.all=0x0;                                               
; 186 | //BIT15              RESERVED                                          
; 187 | //BIT14-12   XFRLEN1                                                   
; 189 | //BIT12-8    XFRLEN1                                                   
; 191 | //BIT7-5             XWDLEN1                                           
; 192 | //BIT4               RESERVED                                          
; 194 | //BIT3-0             RESERVED                                          
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+9,#0     ; [CPU_] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 196,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 196 | McbspbRegs.SRGR2.all=0X2001; //0x3140;                                 
; 197 |      //bit15         GSYNC                                             
; 198 |      //BIT14         RESERVED                                          
; 199 |      //BIT13         CLKSM   =1                                        
; 200 |      //BIT12         FSGM    =0                                        
; 202 |      //BIT11-0       FPER    =1                                        
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+10,#8193 ; [CPU_] |196| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 203,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | McbspbRegs.SRGR1.all=0x0124; //FWID=1,CLKGDV=0X24=36;// 0x010f;        
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+11,#292  ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 204,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | McbspbRegs.SRGR1.bit.CLKGDV = 36;  //36 1Mhz                           
; 205 | //BIT15-8    FWID    =1                                                
; 206 | //BIT7-0             CLKGDV  =36                                       
;----------------------------------------------------------------------
        AND       AL,@_McbspbRegs+11,#0xff00 ; [CPU_] |204| 
        ORB       AL,#0x24              ; [CPU_] |204| 
        MOV       @_McbspbRegs+11,AL    ; [CPU_] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 207,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | McbspbRegs.MCR2.all=0x0;                                               
; 208 | //BIT15-10   RESERVED                                                  
; 209 | //BIT9               XMCME                                             
; 210 | //BIT8-7             XPBBLK                                            
; 211 | //BIT6-5             XPABLK                                            
; 212 | //BIT4-2             XCBLK                                             
; 213 | //BIT1-0             XMCM                                              
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+12,#0    ; [CPU_] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 214,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | McbspbRegs.MCR1.all=0x0;                                               
; 215 | //BIT15-10   RESERVED                                                  
; 216 | //BIT9               RMCME                                             
; 217 | //BIT8-7             RPBBLK                                            
; 218 | //BIT6-5             RPABLK                                            
; 219 | //BIT4-2             RCBLK                                             
; 220 | //BIT1               RESERVED                                          
; 221 | //BIT0               RMCM                                              
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+13,#0    ; [CPU_] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 222,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 222 | McbspbRegs.PCR.all=0X0A08;   //0x0A00;                                 
; 223 | //BIT15-12   RESERVED=0                                                
; 225 | //BIT11              FSXM    =1                                        
; 226 | //BIT10              FSRM                                              
; 227 | //BIT9               CLKXM   =1                                        
; 228 | //BIT8               CLKRM                                             
; 230 | //BIT7               SCLKME  =0                                        
; 231 | //BIT6               RESERVED                                          
; 232 | //BIT5               DXSTAT                                            
; 233 | //BIT4               DRSTAT                                            
; 235 | //BIT3               FSXP    =1                                        
; 236 | //BIT2               FSRP    =0                                        
; 237 | //BIT1               CLKXP   =0                                        
; 238 | //BIT0               CLKRP   =0                                        
; 240 | // McbspbRegs.MFFINT.bit.XINT = 1; // Enable Transmit Interrupts       
; 241 | // McbspbRegs.MFFINT.bit.RINT = 1; // Enable Receive Interrupts        
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+18,#2568 ; [CPU_] |222| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 244,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | McbspbRegs.SPCR1.bit.CLKSTP = 3;                                       
;----------------------------------------------------------------------
        OR        @_McbspbRegs+5,#0x1800 ; [CPU_] |244| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 245,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | McbspbRegs.PCR.bit.CLKXP = 0;        //rising                          
;----------------------------------------------------------------------
        AND       @_McbspbRegs+18,#0xfffd ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 246,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | McbspbRegs.PCR.bit.CLKRP = 0;        //1;    //falling                 
;----------------------------------------------------------------------
        AND       @_McbspbRegs+18,#0xfffe ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 247,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | McbspbRegs.PCR.bit.CLKXM = 1;        //Master                          
; 248 | delay_loop();                   // Wait at least 2 SRG clock cycles    
;----------------------------------------------------------------------
        OR        @_McbspbRegs+18,#0x0200 ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 250,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | McbspbRegs.PCR.bit.SCLKME = 0;                                         
;----------------------------------------------------------------------
        AND       @_McbspbRegs+18,#0xff7f ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 251,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | McbspbRegs.SRGR2.bit.CLKSM = 1;                                        
;----------------------------------------------------------------------
        OR        @_McbspbRegs+10,#0x2000 ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 252,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | McbspbRegs.PCR.bit.FSXM =1;                                            
;----------------------------------------------------------------------
        OR        @_McbspbRegs+18,#0x0800 ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 253,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | McbspbRegs.SRGR2.bit.FSGM = 0;                                         
;----------------------------------------------------------------------
        AND       @_McbspbRegs+10,#0xefff ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 254,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | McbspbRegs.PCR.bit.FSXP = 1;                                           
;----------------------------------------------------------------------
        OR        @_McbspbRegs+18,#0x0008 ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 255,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 255 | McbspbRegs.RCR2.bit.RDATDLY = 1;                                       
;----------------------------------------------------------------------
        AND       AL,@_McbspbRegs+6,#0xfffc ; [CPU_] |255| 
        ORB       AL,#0x01              ; [CPU_] |255| 
        MOV       @_McbspbRegs+6,AL     ; [CPU_] |255| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 256,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | McbspbRegs.XCR2.bit.XDATDLY = 1;                                       
; 259 | //************* Enable Sample rate generator                           
;----------------------------------------------------------------------
        AND       AL,@_McbspbRegs+8,#0xfffc ; [CPU_] |256| 
        ORB       AL,#0x01              ; [CPU_] |256| 
        MOV       @_McbspbRegs+8,AL     ; [CPU_] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 260,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | McbspbRegs.SPCR2.bit.GRST=1;                                           
; 261 | delay_loop();                   // Wait at least 2 SRG clock cycles    
; 263 | //************ Enable TX/RX unit                                       
; 264 |      clkg_delay_loop();           // Wait at least 2 CLKG cycles       
;----------------------------------------------------------------------
        OR        @_McbspbRegs+4,#0x0040 ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 265,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | McbspbRegs.SPCR2.bit.XRST=1;                                           
;----------------------------------------------------------------------
        OR        @_McbspbRegs+4,#0x0001 ; [CPU_] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 266,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | McbspbRegs.SPCR1.bit.RRST=1;                                           
; 268 | //************ Frame Sync generator reset                              
;----------------------------------------------------------------------
        OR        @_McbspbRegs+5,#0x0001 ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 269,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | McbspbRegs.SPCR2.bit.FRST=1;                                           
;----------------------------------------------------------------------
        OR        @_McbspbRegs+4,#0x0080 ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 270,column 1,is_stmt,isa 0
$C$DW$15	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$15, DW_AT_low_pc(0x00)
	.dwattr $C$DW$15, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$14, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$14, DW_AT_TI_end_line(0x10e)
	.dwattr $C$DW$14, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$14

	.sect	".text"
	.clink
	.global	_InitMcbspbGpioTospiB

$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("InitMcbspbGpioTospiB")
	.dwattr $C$DW$16, DW_AT_low_pc(_InitMcbspbGpioTospiB)
	.dwattr $C$DW$16, DW_AT_high_pc(0x00)
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_InitMcbspbGpioTospiB")
	.dwattr $C$DW$16, DW_AT_external
	.dwattr $C$DW$16, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$16, DW_AT_TI_begin_line(0x110)
	.dwattr $C$DW$16, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$16, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 273,column 1,is_stmt,address _InitMcbspbGpioTospiB,isa 0

	.dwfde $C$DW$CIE, _InitMcbspbGpioTospiB
;----------------------------------------------------------------------
; 272 | void InitMcbspbGpioTospiB(void)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitMcbspbGpioTospiB         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitMcbspbGpioTospiB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 274,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | GpioCtrlRegs.GPAMUX2.bit.GPIO24 = 3;    // GPIO24 is MDXB pin (Comment
;     | as needed)                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_GpioCtrlRegs+9   ; [CPU_U] 
        OR        @_GpioCtrlRegs+9,#0x0003 ; [CPU_] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | GpioCtrlRegs.GPAMUX2.bit.GPIO25 = 3;    // GPIO25 is MDRB pin (Comment
;     | as needed)                                                             
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+9,#0x000c ; [CPU_] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | GpioCtrlRegs.GPAMUX2.bit.GPIO26 = 3;    // GPIO26 is MCLKXB pin (Commen
;     | t as needed)                                                           
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+9,#0x0030 ; [CPU_] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 3;    //…ËŒ™io, ‰≥ˆ1ªÚ£∞ //3; // GPIO
;     | 27 is MFSXB pin (Comment as needed)                                    
; 280 | //GpioCtrlRegs.GPADIR.bit.GPIO27  = 1;  //…ËŒ™ ‰≥ˆø⁄                   
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+9,#0x00c0 ; [CPU_] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 282,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 282 | GpioCtrlRegs.GPAPUD.bit.GPIO24 = 0;         // Enable pull-up on GPIO24
;     |  (MDXB) (Comment as needed)                                            
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+13,#0xfeff ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | GpioCtrlRegs.GPAPUD.bit.GPIO25 = 0;         // Enable pull-up on GPIO25
;     |  (MDRB) (Comment as needed)                                            
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+13,#0xfdff ; [CPU_] |283| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 284,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | GpioCtrlRegs.GPAPUD.bit.GPIO26 = 0;         // Enable pull-up on GPIO26
;     |  (MCLKXB) (Comment as needed)                                          
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+13,#0xfbff ; [CPU_] |284| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 285,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | GpioCtrlRegs.GPAPUD.bit.GPIO27 = 0;         // Enable pull-up on GPIO27
;     |  (MFSXB) (Comment as needed)                                           
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+13,#0xf7ff ; [CPU_] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 287,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | GpioCtrlRegs.GPAQSEL2.bit.GPIO25 = 3;   // Asynch input GPIO25 (MDRB) (
;     | Comment as needed)                                                     
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+5,#0x000c ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 288,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | GpioCtrlRegs.GPAQSEL2.bit.GPIO26 = 3;   // Asynch input GPIO26(MCLKXB)
;     | (Comment as needed)                                                    
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+5,#0x0030 ; [CPU_] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 289,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | GpioCtrlRegs.GPAQSEL2.bit.GPIO27 = 3;   // Asynch input GPIO27 (MFSXB)
;     | (Comment as needed)                                                    
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+5,#0x00c0 ; [CPU_] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 292,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 293,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$17	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$17, DW_AT_low_pc(0x00)
	.dwattr $C$DW$17, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$16, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$16, DW_AT_TI_end_line(0x125)
	.dwattr $C$DW$16, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$16

	.sect	".text"
	.clink
	.global	_EnableEEPROM

$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("EnableEEPROM")
	.dwattr $C$DW$18, DW_AT_low_pc(_EnableEEPROM)
	.dwattr $C$DW$18, DW_AT_high_pc(0x00)
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_EnableEEPROM")
	.dwattr $C$DW$18, DW_AT_external
	.dwattr $C$DW$18, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$18, DW_AT_TI_begin_line(0x12e)
	.dwattr $C$DW$18, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$18, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 303,column 1,is_stmt,address _EnableEEPROM,isa 0

	.dwfde $C$DW$CIE, _EnableEEPROM
;----------------------------------------------------------------------
; 302 | void EnableEEPROM(void) //‘ –Ìeeprom                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EnableEEPROM                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_EnableEEPROM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 304,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 305,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 0;    //io                           
;----------------------------------------------------------------------
        MOVW      DP,#_GpioCtrlRegs+9   ; [CPU_U] 
        AND       @_GpioCtrlRegs+9,#0xff3f ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 306,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | GpioCtrlRegs.GPADIR.bit.GPIO27  = 1;    // ‰≥ˆø⁄                       
;----------------------------------------------------------------------
        OR        @_GpioCtrlRegs+11,#0x0800 ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 307,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 308,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | GpioDataRegs.GPADAT.bit.GPIO27  = 0;    // ‰≥ˆ0                        
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       @_GpioDataRegs+1,#0xf7ff ; [CPU_] |308| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 309,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | US_DELAY(2);                                                           
;----------------------------------------------------------------------
        MOVB      ACC,#58               ; [CPU_] |309| 
        SPM       #0                    ; [CPU_] 
$C$DW$19	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$19, DW_AT_low_pc(0x00)
	.dwattr $C$DW$19, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$19, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |309| 
        ; call occurs [#_DSP28x_usDelay] ; [] |309| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 310,column 1,is_stmt,isa 0
$C$DW$20	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$20, DW_AT_low_pc(0x00)
	.dwattr $C$DW$20, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$18, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$18, DW_AT_TI_end_line(0x136)
	.dwattr $C$DW$18, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$18

	.sect	".text"
	.clink
	.global	_DisableEEPROM

$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("DisableEEPROM")
	.dwattr $C$DW$21, DW_AT_low_pc(_DisableEEPROM)
	.dwattr $C$DW$21, DW_AT_high_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_DisableEEPROM")
	.dwattr $C$DW$21, DW_AT_external
	.dwattr $C$DW$21, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$21, DW_AT_TI_begin_line(0x138)
	.dwattr $C$DW$21, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$21, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 313,column 1,is_stmt,address _DisableEEPROM,isa 0

	.dwfde $C$DW$CIE, _DisableEEPROM
;----------------------------------------------------------------------
; 312 | void DisableEEPROM(void)  //Ω˚÷πeeprom                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DisableEEPROM                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DisableEEPROM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 314,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 315,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 3;    //spi_cs;                      
;----------------------------------------------------------------------
        MOVW      DP,#_GpioCtrlRegs+9   ; [CPU_U] 
        OR        @_GpioCtrlRegs+9,#0x00c0 ; [CPU_] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 316,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | EDIS;                                                                  
; 317 | //GpioDataRegs.GPADAT.bit.GPIO27  = 1;    //spi_cs πÿ±’                
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 318,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 318 | US_DELAY(3); //5US                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |318| 
        SPM       #0                    ; [CPU_] 
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$22, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |318| 
        ; call occurs [#_DSP28x_usDelay] ; [] |318| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 319,column 1,is_stmt,isa 0
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$21, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$21, DW_AT_TI_end_line(0x13f)
	.dwattr $C$DW$21, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$21

	.sect	".text"
	.clink
	.global	_IE_SPIOut

$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("IE_SPIOut")
	.dwattr $C$DW$24, DW_AT_low_pc(_IE_SPIOut)
	.dwattr $C$DW$24, DW_AT_high_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_IE_SPIOut")
	.dwattr $C$DW$24, DW_AT_external
	.dwattr $C$DW$24, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$24, DW_AT_TI_begin_line(0x143)
	.dwattr $C$DW$24, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$24, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 324,column 1,is_stmt,address _IE_SPIOut,isa 0

	.dwfde $C$DW$CIE, _IE_SPIOut
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_name("SPIByte")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_SPIByte")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$25, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 323 | void IE_SPIOut(unsigned int SPIByte)                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IE_SPIOut                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IE_SPIOut:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _SPIByte
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("SPIByte")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_SPIByte")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$26, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _cnt1
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("cnt1")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_cnt1")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$27, DW_AT_location[DW_OP_reg14]

        MOVZ      AR6,AL                ; [CPU_] |324| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 325,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | long cnt1 = 0;                                                         
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |325| 
        MOVL      XAR4,#50000           ; [CPU_U] |328| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 326,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 326 | while(!McbspbRegs.SPCR2.bit.XRDY  )   //µ»ø’œ–∑¢ÀÕ                     
;----------------------------------------------------------------------
        MOVW      DP,#_McbspbRegs+4     ; [CPU_U] 
        TBIT      @_McbspbRegs+4,#1     ; [CPU_] |326| 
        B         $C$L2,TC              ; [CPU_] |326| 
        ; branchcc occurs ; [] |326| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 328,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | cnt1 ++;                                                               
; 329 | if(cnt1 >= 50000) break; // 10 ms                                      
;----------------------------------------------------------------------
        ADDB      XAR5,#1               ; [CPU_] |328| 
        MOVL      ACC,XAR4              ; [CPU_] |328| 
        CMPL      ACC,XAR5              ; [CPU_] |328| 
        B         $C$L1,GT              ; [CPU_] |328| 
        ; branchcc occurs ; [] |328| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 331,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 331 | McbspbRegs.DXR1.all= SPIByte;           //≤È—Ø∑Ω Ω∑¢ÀÕ                 
;----------------------------------------------------------------------
        MOV       @_McbspbRegs+3,AR6    ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 332,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 332 | US_DELAY(14);   //15                                    //µ»∑¢ÀÕÕÍ≥…   
;----------------------------------------------------------------------
        MOVL      XAR4,#418             ; [CPU_U] |332| 
        MOVL      ACC,XAR4              ; [CPU_] |332| 
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$28, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |332| 
        ; call occurs [#_DSP28x_usDelay] ; [] |332| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 334,column 1,is_stmt,isa 0
$C$DW$29	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$29, DW_AT_low_pc(0x00)
	.dwattr $C$DW$29, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$24, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$24, DW_AT_TI_end_line(0x14e)
	.dwattr $C$DW$24, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$24

	.sect	".text"
	.clink
	.global	_IE_SPIIn

$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("IE_SPIIn")
	.dwattr $C$DW$30, DW_AT_low_pc(_IE_SPIIn)
	.dwattr $C$DW$30, DW_AT_high_pc(0x00)
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_IE_SPIIn")
	.dwattr $C$DW$30, DW_AT_external
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$30, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$30, DW_AT_TI_begin_line(0x152)
	.dwattr $C$DW$30, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$30, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 339,column 1,is_stmt,address _IE_SPIIn,isa 0

	.dwfde $C$DW$CIE, _IE_SPIIn
;----------------------------------------------------------------------
; 338 | unsigned int IE_SPIIn(void)                                            
; 340 | long cnt1= 0l;                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IE_SPIIn                     FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  2 SOE     *
;***************************************************************

_IE_SPIIn:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _cnt1
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("cnt1")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_cnt1")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg6]

$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("ByteSPIIn")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_ByteSPIIn")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 341,column 33,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | volatile unsigned int ByteSPIIn=0;                                     
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |341| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 343,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | for(cnt1 = 1;cnt1 < 40; cnt1++);                                       
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |343| 
        MOVB      ACC,#40               ; [CPU_] |343| 
        CMPL      ACC,XAR1              ; [CPU_] |343| 
        B         $C$L4,LEQ             ; [CPU_] |343| 
        ; branchcc occurs ; [] |343| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 343,column 26,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |343| 
        CMPL      ACC,XAR1              ; [CPU_] |343| 
        B         $C$L3,GT              ; [CPU_] |343| 
        ; branchcc occurs ; [] |343| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 344,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | if(McbspbRegs.SPCR1.bit.RRDY) ByteSPIIn = McbspbRegs.DRR1.all; //«Â0   
;----------------------------------------------------------------------
        MOVW      DP,#_McbspbRegs+5     ; [CPU_U] 
        TBIT      @_McbspbRegs+5,#1     ; [CPU_] |344| 
        B         $C$L5,NTC             ; [CPU_] |344| 
        ; branchcc occurs ; [] |344| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 344,column 32,is_stmt,isa 0
        MOV       AL,@_McbspbRegs+1     ; [CPU_] |344| 
        MOV       *-SP[1],AL            ; [CPU_] |344| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 345,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | IE_SPIOut(0);   //∑¢ÀÕ ±÷”¬ˆ≥Â                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |345| 
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$33, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |345| 
        ; call occurs [#_IE_SPIOut] ; [] |345| 
        MOVL      XAR4,#20000           ; [CPU_U] |348| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 346,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | while(!McbspbRegs.SPCR1.bit.RRDY)                                      
;----------------------------------------------------------------------
        MOVW      DP,#_McbspbRegs+5     ; [CPU_U] 
        TBIT      @_McbspbRegs+5,#1     ; [CPU_] |346| 
        B         $C$L7,TC              ; [CPU_] |346| 
        ; branchcc occurs ; [] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 348,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | cnt1 ++;                                                               
; 349 | if(cnt1 >= 20000) break;  //1 ms                                       
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |348| 
        MOVL      ACC,XAR4              ; [CPU_] |348| 
        CMPL      ACC,XAR1              ; [CPU_] |348| 
        B         $C$L6,GT              ; [CPU_] |348| 
        ; branchcc occurs ; [] |348| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 351,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | ByteSPIIn=(unsigned int)McbspbRegs.DRR1.all ;  //≤È—Ø∑Ω Ω∂¡»°          
;----------------------------------------------------------------------
        MOV       AL,@_McbspbRegs+1     ; [CPU_] |351| 
        MOV       *-SP[1],AL            ; [CPU_] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | return (ByteSPIIn);                                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 353,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$34	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$34, DW_AT_low_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$30, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$30, DW_AT_TI_end_line(0x161)
	.dwattr $C$DW$30, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$30

	.sect	".text"
	.clink
	.global	_MC_EnWriteEEPROM

$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("MC_EnWriteEEPROM")
	.dwattr $C$DW$35, DW_AT_low_pc(_MC_EnWriteEEPROM)
	.dwattr $C$DW$35, DW_AT_high_pc(0x00)
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_MC_EnWriteEEPROM")
	.dwattr $C$DW$35, DW_AT_external
	.dwattr $C$DW$35, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$35, DW_AT_TI_begin_line(0x167)
	.dwattr $C$DW$35, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$35, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 360,column 1,is_stmt,address _MC_EnWriteEEPROM,isa 0

	.dwfde $C$DW$CIE, _MC_EnWriteEEPROM
;----------------------------------------------------------------------
; 359 | void MC_EnWriteEEPROM(void)                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_EnWriteEEPROM             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MC_EnWriteEEPROM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 361,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | IE_SPIOut(0x0006);     // πƒ‹–¥≤Ÿ◊˜                                    
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |361| 
$C$DW$36	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$36, DW_AT_low_pc(0x00)
	.dwattr $C$DW$36, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$36, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |361| 
        ; call occurs [#_IE_SPIOut] ; [] |361| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 362,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 362 | US_DELAY(10);                   //50US                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#298             ; [CPU_U] |362| 
        MOVL      ACC,XAR4              ; [CPU_] |362| 
$C$DW$37	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$37, DW_AT_low_pc(0x00)
	.dwattr $C$DW$37, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$37, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |362| 
        ; call occurs [#_DSP28x_usDelay] ; [] |362| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 363,column 1,is_stmt,isa 0
$C$DW$38	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$38, DW_AT_low_pc(0x00)
	.dwattr $C$DW$38, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$35, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$35, DW_AT_TI_end_line(0x16b)
	.dwattr $C$DW$35, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$35

	.sect	".text"
	.clink
	.global	_MC_NoProtectEEPROM

$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("MC_NoProtectEEPROM")
	.dwattr $C$DW$39, DW_AT_low_pc(_MC_NoProtectEEPROM)
	.dwattr $C$DW$39, DW_AT_high_pc(0x00)
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_MC_NoProtectEEPROM")
	.dwattr $C$DW$39, DW_AT_external
	.dwattr $C$DW$39, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$39, DW_AT_TI_begin_line(0x16f)
	.dwattr $C$DW$39, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$39, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 368,column 1,is_stmt,address _MC_NoProtectEEPROM,isa 0

	.dwfde $C$DW$CIE, _MC_NoProtectEEPROM
;----------------------------------------------------------------------
; 367 | void MC_NoProtectEEPROM(void)                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_NoProtectEEPROM           FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MC_NoProtectEEPROM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 369,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | IE_SPIOut(0x0001);                                                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |369| 
$C$DW$40	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$40, DW_AT_low_pc(0x00)
	.dwattr $C$DW$40, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$40, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |369| 
        ; call occurs [#_IE_SPIOut] ; [] |369| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 370,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | IE_SPIOut(0x0000);      //–¥◊¥Ã¨◊÷                                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |370| 
$C$DW$41	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$41, DW_AT_low_pc(0x00)
	.dwattr $C$DW$41, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$41, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |370| 
        ; call occurs [#_IE_SPIOut] ; [] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 371,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | US_DELAY(10);                                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#298             ; [CPU_U] |371| 
        MOVL      ACC,XAR4              ; [CPU_] |371| 
$C$DW$42	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$42, DW_AT_low_pc(0x00)
	.dwattr $C$DW$42, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$42, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |371| 
        ; call occurs [#_DSP28x_usDelay] ; [] |371| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 372,column 1,is_stmt,isa 0
$C$DW$43	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$43, DW_AT_low_pc(0x00)
	.dwattr $C$DW$43, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$39, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$39, DW_AT_TI_end_line(0x174)
	.dwattr $C$DW$39, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$39

	.sect	".text"
	.clink
	.global	_MC_ReadStatusEEPROM

$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("MC_ReadStatusEEPROM")
	.dwattr $C$DW$44, DW_AT_low_pc(_MC_ReadStatusEEPROM)
	.dwattr $C$DW$44, DW_AT_high_pc(0x00)
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_MC_ReadStatusEEPROM")
	.dwattr $C$DW$44, DW_AT_external
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$44, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$44, DW_AT_TI_begin_line(0x179)
	.dwattr $C$DW$44, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$44, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 378,column 1,is_stmt,address _MC_ReadStatusEEPROM,isa 0

	.dwfde $C$DW$CIE, _MC_ReadStatusEEPROM
;----------------------------------------------------------------------
; 377 | unsigned int MC_ReadStatusEEPROM(void)                                 
; 379 | unsigned int u1;                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_ReadStatusEEPROM          FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_MC_ReadStatusEEPROM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _u1
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("u1")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_u1")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 380,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 380 | EnableEEPROM();                                                        
;----------------------------------------------------------------------
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_name("_EnableEEPROM")
	.dwattr $C$DW$46, DW_AT_TI_call

        LCR       #_EnableEEPROM        ; [CPU_] |380| 
        ; call occurs [#_EnableEEPROM] ; [] |380| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 381,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | IE_SPIOut(0x0005);                                                     
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |381| 
$C$DW$47	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$47, DW_AT_low_pc(0x00)
	.dwattr $C$DW$47, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$47, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |381| 
        ; call occurs [#_IE_SPIOut] ; [] |381| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 382,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | US_DELAY(10);           //10US                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#298             ; [CPU_U] |382| 
        MOVL      ACC,XAR4              ; [CPU_] |382| 
$C$DW$48	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$48, DW_AT_low_pc(0x00)
	.dwattr $C$DW$48, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$48, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |382| 
        ; call occurs [#_DSP28x_usDelay] ; [] |382| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | u1=IE_SPIIn();                                                         
;----------------------------------------------------------------------
$C$DW$49	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$49, DW_AT_low_pc(0x00)
	.dwattr $C$DW$49, DW_AT_name("_IE_SPIIn")
	.dwattr $C$DW$49, DW_AT_TI_call

        LCR       #_IE_SPIIn            ; [CPU_] |383| 
        ; call occurs [#_IE_SPIIn] ; [] |383| 
        MOVZ      AR1,AL                ; [CPU_] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | DisableEEPROM();                                                       
;----------------------------------------------------------------------
$C$DW$50	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$50, DW_AT_low_pc(0x00)
	.dwattr $C$DW$50, DW_AT_name("_DisableEEPROM")
	.dwattr $C$DW$50, DW_AT_TI_call

        LCR       #_DisableEEPROM       ; [CPU_] |384| 
        ; call occurs [#_DisableEEPROM] ; [] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | return(u1);                                                            
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 386,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$44, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$44, DW_AT_TI_end_line(0x182)
	.dwattr $C$DW$44, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$44

	.sect	".text"
	.clink
	.global	_MC_InitEEPROM

$C$DW$52	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$52, DW_AT_name("MC_InitEEPROM")
	.dwattr $C$DW$52, DW_AT_low_pc(_MC_InitEEPROM)
	.dwattr $C$DW$52, DW_AT_high_pc(0x00)
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_MC_InitEEPROM")
	.dwattr $C$DW$52, DW_AT_external
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$52, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$52, DW_AT_TI_begin_line(0x187)
	.dwattr $C$DW$52, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$52, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 392,column 1,is_stmt,address _MC_InitEEPROM,isa 0

	.dwfde $C$DW$CIE, _MC_InitEEPROM
;----------------------------------------------------------------------
; 391 | int MC_InitEEPROM(void)                                                
; 393 | unsigned int u2;                                                       
; 394 | unsigned int u1;                                                       
; 395 | bool nRet;                                                             
; 396 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_InitEEPROM                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_MC_InitEEPROM:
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
;* AR2   assigned to _u2
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("u2")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_u2")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _u1
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("u1")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_u1")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _nRet
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("nRet")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _cpu_sr
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("cpu_sr")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$142)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg10]

	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 398,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | u1 = 0;                                                                
; 399 | nRet = SUCCEED;                                                        
; 400 | while(1)                                                               
; 402 |         u1++;                                                          
; 403 |         DisableInterrupt;                                              
; 404 |         MC_EnWriteEEPROM();                                            
; 405 |         US_DELAY(500);                                                 
; 406 |         MC_NoProtectEEPROM();   //…Ë÷√≤ª±£ª§ƒ£ Ω                       
; 407 |         US_DELAY(500);                                                 
; 408 |         MC_EnWriteEEPROM();                                            
; 409 |         US_DELAY(500);                                                 
; 410 |         u2=MC_ReadStatusEEPROM();                                      
; 411 |         EnableInterrupt;                                               
; 412 |         if((u2&0x000e)==0x0002)                                        
; 414 |                 nRet = SUCCEED;                                        
; 415 |                 break;                          //∂¡»°◊¥Ã¨◊÷£¨…Ë÷√≥…π¶‘
;     | ÚÕÀ≥ˆ—≠ª∑                                                              
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |398| 
        B         $C$L9,UNC             ; [CPU_] 
        ; branch occurs ; [] 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 417,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | nRet = EEPROMINIERROR;                                                 
;----------------------------------------------------------------------
        MOVB      XAR2,#14              ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 418,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | ShowError(EEPROM_INI_ERROR,u1);                                        
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |418| 
        MOV       AH,AR1                ; [CPU_] |418| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_name("_ShowError")
	.dwattr $C$DW$57, DW_AT_TI_call

        LCR       #_ShowError           ; [CPU_] |418| 
        ; call occurs [#_ShowError] ; [] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 419,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | if(u1 == 3)      break; //◊Ó∂‡3¥Œ£¨1s                                  
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |419| 
        B         $C$L10,EQ             ; [CPU_] |419| 
        ; branchcc occurs ; [] |419| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 420,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | DELAY_US(500000);       //0.5s                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#500000          ; [CPU_U] |420| 
        MOVL      ACC,XAR4              ; [CPU_] |420| 
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$58, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |420| 
        ; call occurs [#_DELAY_US] ; [] |420| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 402,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |402| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 403,column 3,is_stmt,isa 0
$C$DW$59	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$59, DW_AT_low_pc(0x00)
	.dwattr $C$DW$59, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$59, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |403| 
        ; call occurs [#_CPU_SR_Save] ; [] |403| 
        MOVZ      AR3,AL                ; [CPU_] |403| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 404,column 3,is_stmt,isa 0
$C$DW$60	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$60, DW_AT_low_pc(0x00)
	.dwattr $C$DW$60, DW_AT_name("_MC_EnWriteEEPROM")
	.dwattr $C$DW$60, DW_AT_TI_call

        LCR       #_MC_EnWriteEEPROM    ; [CPU_] |404| 
        ; call occurs [#_MC_EnWriteEEPROM] ; [] |404| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 405,column 3,is_stmt,isa 0
        MOVL      XAR4,#14997           ; [CPU_U] |405| 
        MOVL      ACC,XAR4              ; [CPU_] |405| 
$C$DW$61	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$61, DW_AT_low_pc(0x00)
	.dwattr $C$DW$61, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$61, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |405| 
        ; call occurs [#_DSP28x_usDelay] ; [] |405| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 406,column 3,is_stmt,isa 0
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_name("_MC_NoProtectEEPROM")
	.dwattr $C$DW$62, DW_AT_TI_call

        LCR       #_MC_NoProtectEEPROM  ; [CPU_] |406| 
        ; call occurs [#_MC_NoProtectEEPROM] ; [] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 407,column 3,is_stmt,isa 0
        MOVL      XAR4,#14997           ; [CPU_U] |407| 
        MOVL      ACC,XAR4              ; [CPU_] |407| 
$C$DW$63	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$63, DW_AT_low_pc(0x00)
	.dwattr $C$DW$63, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$63, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |407| 
        ; call occurs [#_DSP28x_usDelay] ; [] |407| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 408,column 3,is_stmt,isa 0
$C$DW$64	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$64, DW_AT_low_pc(0x00)
	.dwattr $C$DW$64, DW_AT_name("_MC_EnWriteEEPROM")
	.dwattr $C$DW$64, DW_AT_TI_call

        LCR       #_MC_EnWriteEEPROM    ; [CPU_] |408| 
        ; call occurs [#_MC_EnWriteEEPROM] ; [] |408| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 409,column 3,is_stmt,isa 0
        MOVL      XAR4,#14997           ; [CPU_U] |409| 
        MOVL      ACC,XAR4              ; [CPU_] |409| 
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |409| 
        ; call occurs [#_DSP28x_usDelay] ; [] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 410,column 3,is_stmt,isa 0
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_MC_ReadStatusEEPROM")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_MC_ReadStatusEEPROM ; [CPU_] |410| 
        ; call occurs [#_MC_ReadStatusEEPROM] ; [] |410| 
        MOVZ      AR2,AL                ; [CPU_] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 411,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |411| 
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |411| 
        ; call occurs [#_CPU_SR_Restore] ; [] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 412,column 3,is_stmt,isa 0
        AND       AL,AR2,#0x000e        ; [CPU_] |412| 
        CMPB      AL,#2                 ; [CPU_] |412| 
        B         $C$L8,NEQ             ; [CPU_] |412| 
        ; branchcc occurs ; [] |412| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 414,column 4,is_stmt,isa 0
        MOVB      XAR2,#0               ; [CPU_] |414| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 422,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 423,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$68	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$52, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$52, DW_AT_TI_end_line(0x1a7)
	.dwattr $C$DW$52, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$52

	.sect	".text"
	.clink
	.global	_WriteEEPromByte

$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("WriteEEPromByte")
	.dwattr $C$DW$69, DW_AT_low_pc(_WriteEEPromByte)
	.dwattr $C$DW$69, DW_AT_high_pc(0x00)
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_WriteEEPromByte")
	.dwattr $C$DW$69, DW_AT_external
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$69, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$69, DW_AT_TI_begin_line(0x1aa)
	.dwattr $C$DW$69, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$69, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 427,column 1,is_stmt,address _WriteEEPromByte,isa 0

	.dwfde $C$DW$CIE, _WriteEEPromByte
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_name("Addr")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg0]

$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_name("WordLow")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_WordLow")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 426 | bool WriteEEPromByte(unsigned int Addr,unsigned int WordLow)           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteEEPromByte              FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  4 SOE     *
;***************************************************************

_WriteEEPromByte:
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
;* AR1   assigned to _Addr
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("Addr")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _WordLow
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("WordLow")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_WordLow")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg8]

$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("u2")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_u2")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$74, DW_AT_location[DW_OP_breg20 -1]

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("u1")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_u1")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 428 | volatile unsigned  int u2,u1;                                          
;----------------------------------------------------------------------
        MOVZ      AR2,AH                ; [CPU_] |427| 
        MOVZ      AR1,AL                ; [CPU_] |427| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 429,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 429 | u1=u2=0;                                                               
; 430 | //µ»ø’œ–                                                               
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |429| 
        MOV       *-SP[2],#0            ; [CPU_] |429| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 431,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 431 | while(u1!= 0x02)                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |431| 
        CMPB      AL,#2                 ; [CPU_] |431| 
        B         $C$L14,EQ             ; [CPU_] |431| 
        ; branchcc occurs ; [] |431| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 433,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 433 | u1=MC_ReadStatusEEPROM();                                              
;----------------------------------------------------------------------
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_name("_MC_ReadStatusEEPROM")
	.dwattr $C$DW$76, DW_AT_TI_call

        LCR       #_MC_ReadStatusEEPROM ; [CPU_] |433| 
        ; call occurs [#_MC_ReadStatusEEPROM] ; [] |433| 
        MOV       *-SP[2],AL            ; [CPU_] |433| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 434,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | if(u1== 0x02)  break;                                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |434| 
        CMPB      AL,#2                 ; [CPU_] |434| 
        B         $C$L14,EQ             ; [CPU_] |434| 
        ; branchcc occurs ; [] |434| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 435,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 435 | else if(u1 == 0)                                                       
; 437 |         MC_EnWriteEEPROM();    //‘ –Ì–¥                                
; 438 |         break;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |435| 
        B         $C$L13,EQ             ; [CPU_] |435| 
        ; branchcc occurs ; [] |435| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 440,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 440 | if( u2++ > 20 ) return 0;       //10ms∫Û∑µªÿ–¥≤ª¡À                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |440| 
        INC       *-SP[1]               ; [CPU_] |440| 
        CMPB      AL,#20                ; [CPU_] |440| 
        B         $C$L12,LOS            ; [CPU_] |440| 
        ; branchcc occurs ; [] |440| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 440,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 441 | //OSTimeDly(1);                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |440| 
        B         $C$L15,UNC            ; [CPU_] |440| 
        ; branch occurs ; [] |440| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 442,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 442 | US_DELAY(500);  //500US                                                
; 444 | //–¥»Î                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#14997           ; [CPU_U] |442| 
        MOVL      ACC,XAR4              ; [CPU_] |442| 
$C$DW$77	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$77, DW_AT_low_pc(0x00)
	.dwattr $C$DW$77, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$77, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |442| 
        ; call occurs [#_DSP28x_usDelay] ; [] |442| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 431,column 8,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |431| 
        CMPB      AL,#2                 ; [CPU_] |431| 
        B         $C$L11,NEQ            ; [CPU_] |431| 
        ; branchcc occurs ; [] |431| 
        B         $C$L14,UNC            ; [CPU_] |431| 
        ; branch occurs ; [] |431| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 437,column 4,is_stmt,isa 0
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_MC_EnWriteEEPROM")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_MC_EnWriteEEPROM    ; [CPU_] |437| 
        ; call occurs [#_MC_EnWriteEEPROM] ; [] |437| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 445,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 445 | EnableEEPROM();                                                        
;----------------------------------------------------------------------
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_EnableEEPROM")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_EnableEEPROM        ; [CPU_] |445| 
        ; call occurs [#_EnableEEPROM] ; [] |445| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 446,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 446 | IE_SPIOut(0x0002);      //–¥√¸¡Ó                                       
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |446| 
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$80, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |446| 
        ; call occurs [#_IE_SPIOut] ; [] |446| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 447,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | IE_SPIOut((Addr>>8) & 0x00ff);                                         
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |447| 
        LSR       AL,8                  ; [CPU_] |447| 
$C$DW$81	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$81, DW_AT_low_pc(0x00)
	.dwattr $C$DW$81, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$81, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |447| 
        ; call occurs [#_IE_SPIOut] ; [] |447| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 448,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | IE_SPIOut((Addr>>0) & 0x00ff);                                         
;----------------------------------------------------------------------
        AND       AL,AR1,#0x00ff        ; [CPU_] |448| 
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$82, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |448| 
        ; call occurs [#_IE_SPIOut] ; [] |448| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 449,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | IE_SPIOut(WordLow);                                                    
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |449| 
$C$DW$83	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$83, DW_AT_low_pc(0x00)
	.dwattr $C$DW$83, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$83, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |449| 
        ; call occurs [#_IE_SPIOut] ; [] |449| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 450,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | DisableEEPROM();                                                       
;----------------------------------------------------------------------
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_name("_DisableEEPROM")
	.dwattr $C$DW$84, DW_AT_TI_call

        LCR       #_DisableEEPROM       ; [CPU_] |450| 
        ; call occurs [#_DisableEEPROM] ; [] |450| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 451,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 451 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |451| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 452,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$69, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$69, DW_AT_TI_end_line(0x1c4)
	.dwattr $C$DW$69, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$69

	.sect	".text"
	.clink
	.global	_ReadEEPromByte

$C$DW$86	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$86, DW_AT_name("ReadEEPromByte")
	.dwattr $C$DW$86, DW_AT_low_pc(_ReadEEPromByte)
	.dwattr $C$DW$86, DW_AT_high_pc(0x00)
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_ReadEEPromByte")
	.dwattr $C$DW$86, DW_AT_external
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$86, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$86, DW_AT_TI_begin_line(0x1c6)
	.dwattr $C$DW$86, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$86, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 455,column 1,is_stmt,address _ReadEEPromByte,isa 0

	.dwfde $C$DW$CIE, _ReadEEPromByte
$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_name("Addr")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 454 | unsigned int ReadEEPromByte(unsigned int Addr)                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadEEPromByte               FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  2 SOE     *
;***************************************************************

_ReadEEPromByte:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _Addr
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("Addr")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg6]

;* AR1   assigned to _uReturn
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("uReturn")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_uReturn")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$89, DW_AT_location[DW_OP_reg6]

$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("u2")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_u2")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_breg20 -1]

$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("u1")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_u1")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 456 | unsigned int uReturn;                                                  
; 457 | volatile unsigned  int u2,u1;                                          
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |455| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | u1=0x0ff;                                                              
;----------------------------------------------------------------------
        MOVB      *-SP[2],#255,UNC      ; [CPU_] |458| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 459,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 459 | u2=0;                                                                  
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |459| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 460,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 460 | while(u1 == 0x0FF)  //’˝‘⁄–¥÷‹∆⁄,≤ªƒ‹∂¡                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |460| 
        CMPB      AL,#255               ; [CPU_] |460| 
        B         $C$L17,NEQ            ; [CPU_] |460| 
        ; branchcc occurs ; [] |460| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 462,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | u1=MC_ReadStatusEEPROM();                                              
;----------------------------------------------------------------------
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_name("_MC_ReadStatusEEPROM")
	.dwattr $C$DW$92, DW_AT_TI_call

        LCR       #_MC_ReadStatusEEPROM ; [CPU_] |462| 
        ; call occurs [#_MC_ReadStatusEEPROM] ; [] |462| 
        MOV       *-SP[2],AL            ; [CPU_] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 463,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | US_DELAY(500);  //500US                                                
;----------------------------------------------------------------------
        MOVL      XAR4,#14997           ; [CPU_U] |463| 
        MOVL      ACC,XAR4              ; [CPU_] |463| 
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$93, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |463| 
        ; call occurs [#_DSP28x_usDelay] ; [] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 464,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | if( u2++ > 20 ) break;  //10ms∫Û÷±Ω”∂¡                                 
;----------------------------------------------------------------------
        MOVB      AH,#1                 ; [CPU_] |464| 
        MOV       AL,*-SP[1]            ; [CPU_] |464| 
        ADD       AH,AL                 ; [CPU_] |464| 
        MOV       *-SP[1],AH            ; [CPU_] |464| 
        CMPB      AL,#20                ; [CPU_] |464| 
        B         $C$L17,HI             ; [CPU_] |464| 
        ; branchcc occurs ; [] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 460,column 8,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |460| 
        CMPB      AL,#255               ; [CPU_] |460| 
        B         $C$L16,EQ             ; [CPU_] |460| 
        ; branchcc occurs ; [] |460| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 466,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | EnableEEPROM();                                                        
;----------------------------------------------------------------------
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_name("_EnableEEPROM")
	.dwattr $C$DW$94, DW_AT_TI_call

        LCR       #_EnableEEPROM        ; [CPU_] |466| 
        ; call occurs [#_EnableEEPROM] ; [] |466| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 467,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 467 | IE_SPIOut(0x0003);      //∂¡√¸¡Ó                                       
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |467| 
$C$DW$95	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$95, DW_AT_low_pc(0x00)
	.dwattr $C$DW$95, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$95, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |467| 
        ; call occurs [#_IE_SPIOut] ; [] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 468,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 468 | IE_SPIOut((Addr>>8) & 0x00ff);                                         
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |468| 
        LSR       AL,8                  ; [CPU_] |468| 
$C$DW$96	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$96, DW_AT_low_pc(0x00)
	.dwattr $C$DW$96, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$96, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |468| 
        ; call occurs [#_IE_SPIOut] ; [] |468| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 469,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 469 | IE_SPIOut((Addr>>0) & 0x00ff);                                         
;----------------------------------------------------------------------
        AND       AL,AR1,#0x00ff        ; [CPU_] |469| 
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_name("_IE_SPIOut")
	.dwattr $C$DW$97, DW_AT_TI_call

        LCR       #_IE_SPIOut           ; [CPU_] |469| 
        ; call occurs [#_IE_SPIOut] ; [] |469| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 470,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 470 | uReturn = IE_SPIIn();                                                  
;----------------------------------------------------------------------
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_IE_SPIIn")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_IE_SPIIn            ; [CPU_] |470| 
        ; call occurs [#_IE_SPIIn] ; [] |470| 
        MOVZ      AR1,AL                ; [CPU_] |470| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 471,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 471 | DisableEEPROM();                                                       
;----------------------------------------------------------------------
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_DisableEEPROM")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_DisableEEPROM       ; [CPU_] |471| 
        ; call occurs [#_DisableEEPROM] ; [] |471| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 472,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | return uReturn;                                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |472| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 473,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$86, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$86, DW_AT_TI_end_line(0x1d9)
	.dwattr $C$DW$86, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$86

	.sect	".text"
	.clink
	.global	_delay_loop

$C$DW$101	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$101, DW_AT_name("delay_loop")
	.dwattr $C$DW$101, DW_AT_low_pc(_delay_loop)
	.dwattr $C$DW$101, DW_AT_high_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_delay_loop")
	.dwattr $C$DW$101, DW_AT_external
	.dwattr $C$DW$101, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$101, DW_AT_TI_begin_line(0x1dc)
	.dwattr $C$DW$101, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$101, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 477,column 1,is_stmt,address _delay_loop,isa 0

	.dwfde $C$DW$CIE, _delay_loop
;----------------------------------------------------------------------
; 476 | void delay_loop(void)                                                  
; 478 | long      i;                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _delay_loop                   FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_delay_loop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* R0HL  assigned to _i
$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("i")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_regx 0x2b]

	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 479,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 479 | for (i = 0; i < MCBSP_INIT_DELAY; i++) {} //delay in McBsp init. must b
;     | e at least 2 SRG cycles                                                
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |479| 
        MOV32     R0H,ACC               ; [CPU_] |479| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R0H,R0H               ; [CPU_] |479| 
        NOP       ; [CPU_] 
        CMPF32    R0H,#16128            ; [CPU_] |479| 
        MOVST0    ZF, NF                ; [CPU_] |479| 
        B         $C$L19,GEQ            ; [CPU_] |479| 
        ; branchcc occurs ; [] |479| 
$C$L18:    
        ADDB      ACC,#1                ; [CPU_] |479| 
        MOV32     R0H,ACC               ; [CPU_] |479| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R0H,R0H               ; [CPU_] |479| 
        NOP       ; [CPU_] 
        CMPF32    R0H,#16128            ; [CPU_] |479| 
        MOVST0    ZF, NF                ; [CPU_] |479| 
        B         $C$L18,LT             ; [CPU_] |479| 
        ; branchcc occurs ; [] |479| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 480,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$101, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$101, DW_AT_TI_end_line(0x1e0)
	.dwattr $C$DW$101, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$101

	.sect	".text"
	.clink
	.global	_clkg_delay_loop

$C$DW$104	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$104, DW_AT_name("clkg_delay_loop")
	.dwattr $C$DW$104, DW_AT_low_pc(_clkg_delay_loop)
	.dwattr $C$DW$104, DW_AT_high_pc(0x00)
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_clkg_delay_loop")
	.dwattr $C$DW$104, DW_AT_external
	.dwattr $C$DW$104, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$104, DW_AT_TI_begin_line(0x1e2)
	.dwattr $C$DW$104, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$104, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 483,column 1,is_stmt,address _clkg_delay_loop,isa 0

	.dwfde $C$DW$CIE, _clkg_delay_loop
;----------------------------------------------------------------------
; 482 | void clkg_delay_loop(void)                                             
; 484 | long      i;                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _clkg_delay_loop              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_clkg_delay_loop:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* R0HL  assigned to _i
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("i")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_regx 0x2b]

	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 485,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 485 | for (i = 0; i < MCBSP_CLKG_DELAY; i++) {} //delay in McBsp init. must b
;     | e at least 2 SRG cycles                                                
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |485| 
        MOV32     R0H,ACC               ; [CPU_] |485| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R0H,R0H               ; [CPU_] |485| 
        NOP       ; [CPU_] 
        CMPF32    R0H,#17442            ; [CPU_] |485| 
        MOVST0    ZF, NF                ; [CPU_] |485| 
        B         $C$L21,GEQ            ; [CPU_] |485| 
        ; branchcc occurs ; [] |485| 
$C$L20:    
        ADDB      ACC,#1                ; [CPU_] |485| 
        MOV32     R0H,ACC               ; [CPU_] |485| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R0H,R0H               ; [CPU_] |485| 
        NOP       ; [CPU_] 
        CMPF32    R0H,#17442            ; [CPU_] |485| 
        MOVST0    ZF, NF                ; [CPU_] |485| 
        B         $C$L20,LT             ; [CPU_] |485| 
        ; branchcc occurs ; [] |485| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 486,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$104, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$104, DW_AT_TI_end_line(0x1e6)
	.dwattr $C$DW$104, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$104

	.sect	".text"
	.clink
	.global	_EEpromWriteOrRead

$C$DW$107	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$107, DW_AT_name("EEpromWriteOrRead")
	.dwattr $C$DW$107, DW_AT_low_pc(_EEpromWriteOrRead)
	.dwattr $C$DW$107, DW_AT_high_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_EEpromWriteOrRead")
	.dwattr $C$DW$107, DW_AT_external
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$107, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$107, DW_AT_TI_begin_line(0x1ed)
	.dwattr $C$DW$107, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$107, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 494,column 1,is_stmt,address _EEpromWriteOrRead,isa 0

	.dwfde $C$DW$CIE, _EEpromWriteOrRead
$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("p")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg12]

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_name("Addr")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg0]

$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_name("bRead")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 493 | int EEpromWriteOrRead(unsigned int *p,unsigned int Addr,bool bRead)    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EEpromWriteOrRead            FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_EEpromWriteOrRead:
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
;* AR2   assigned to _p
$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("p")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$111, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _Addr
$C$DW$112	.dwtag  DW_TAG_variable
	.dwattr $C$DW$112, DW_AT_name("Addr")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_Addr")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_reg10]

;* AH    assigned to _bRead
$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("bRead")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg1]

;* AR1   assigned to _count
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("count")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_reg6]

        MOVZ      AR3,AL                ; [CPU_] |494| 
        MOVL      XAR2,XAR4             ; [CPU_] |494| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 495,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 495 | int count=0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |495| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 497,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 497 | if(!bRead) //–¥                                                        
; 499 |         while(count++<3 &&!WriteEEPromByte(Addr,*p));                  
;----------------------------------------------------------------------
        CMPB      AH,#0                 ; [CPU_] |497| 
        B         $C$L23,NEQ            ; [CPU_] |497| 
        ; branchcc occurs ; [] |497| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 500,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 501 | else    //∂¡                                                           
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |500| 
        MOV       AL,AR1                ; [CPU_] |500| 
        CMPB      AL,#4                 ; [CPU_] |500| 
        B         $C$L24,GEQ            ; [CPU_] |500| 
        ; branchcc occurs ; [] |500| 
        MOV       AH,*+XAR2[0]          ; [CPU_] |500| 
        MOV       AL,AR3                ; [CPU_] |500| 
$C$DW$115	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$115, DW_AT_low_pc(0x00)
	.dwattr $C$DW$115, DW_AT_name("_WriteEEPromByte")
	.dwattr $C$DW$115, DW_AT_TI_call

        LCR       #_WriteEEPromByte     ; [CPU_] |500| 
        ; call occurs [#_WriteEEPromByte] ; [] |500| 
        CMPB      AL,#0                 ; [CPU_] |500| 
        B         $C$L22,EQ             ; [CPU_] |500| 
        ; branchcc occurs ; [] |500| 
        B         $C$L24,UNC            ; [CPU_] |500| 
        ; branch occurs ; [] |500| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 503,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | *p = ReadEEPromByte(Addr);                                             
;----------------------------------------------------------------------
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_name("_ReadEEPromByte")
	.dwattr $C$DW$116, DW_AT_TI_call

        LCR       #_ReadEEPromByte      ; [CPU_] |503| 
        ; call occurs [#_ReadEEPromByte] ; [] |503| 
        MOV       *+XAR2[0],AL          ; [CPU_] |503| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |505| 
	.dwpsn	file "F:/iECHO_LASER_cut/x25650_eeprom.c",line 507,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$107, DW_AT_TI_end_file("F:/iECHO_LASER_cut/x25650_eeprom.c")
	.dwattr $C$DW$107, DW_AT_TI_end_line(0x1fb)
	.dwattr $C$DW$107, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$107

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_CPU_SR_Restore
	.global	_DSP28x_usDelay
	.global	_DELAY_US
	.global	_ShowError
	.global	_CPU_SR_Save
	.global	_GpioDataRegs
	.global	_McbspbRegs
	.global	_GpioCtrlRegs

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("DRR1_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$118, DW_AT_name("LWLB")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_LWLB")
	.dwattr $C$DW$118, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$118, DW_AT_bit_size(0x08)
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$119, DW_AT_name("LWHB")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_LWHB")
	.dwattr $C$DW$119, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$119, DW_AT_bit_size(0x08)
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$21	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$21, DW_AT_name("DRR1_REG")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$120, DW_AT_name("all")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$121, DW_AT_name("bit")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("DRR2_BITS")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$122, DW_AT_name("HWLB")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_HWLB")
	.dwattr $C$DW$122, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$122, DW_AT_bit_size(0x08)
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$123, DW_AT_name("HWHB")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_HWHB")
	.dwattr $C$DW$123, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$123, DW_AT_bit_size(0x08)
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("DRR2_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$124, DW_AT_name("all")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$125, DW_AT_name("bit")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("DXR1_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$126, DW_AT_name("LWLB")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_LWLB")
	.dwattr $C$DW$126, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$126, DW_AT_bit_size(0x08)
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$127, DW_AT_name("LWHB")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_LWHB")
	.dwattr $C$DW$127, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$127, DW_AT_bit_size(0x08)
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("DXR1_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$128, DW_AT_name("all")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$129, DW_AT_name("bit")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("DXR2_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$130, DW_AT_name("HWLB")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_HWLB")
	.dwattr $C$DW$130, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$130, DW_AT_bit_size(0x08)
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$131, DW_AT_name("HWHB")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_HWHB")
	.dwattr $C$DW$131, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$131, DW_AT_bit_size(0x08)
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("DXR2_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$132, DW_AT_name("all")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$133, DW_AT_name("bit")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("GPA1_BITS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x02)
$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$134, DW_AT_name("GPIO0")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$134, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$134, DW_AT_bit_size(0x02)
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$135, DW_AT_name("GPIO1")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$135, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$135, DW_AT_bit_size(0x02)
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$136, DW_AT_name("GPIO2")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$136, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$136, DW_AT_bit_size(0x02)
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$137, DW_AT_name("GPIO3")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$137, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$137, DW_AT_bit_size(0x02)
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$138, DW_AT_name("GPIO4")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$138, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$138, DW_AT_bit_size(0x02)
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$139, DW_AT_name("GPIO5")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$139, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$139, DW_AT_bit_size(0x02)
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$140, DW_AT_name("GPIO6")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$140, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$140, DW_AT_bit_size(0x02)
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$141, DW_AT_name("GPIO7")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$141, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$141, DW_AT_bit_size(0x02)
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$142, DW_AT_name("GPIO8")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$142, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$142, DW_AT_bit_size(0x02)
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$143, DW_AT_name("GPIO9")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$143, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$143, DW_AT_bit_size(0x02)
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$144, DW_AT_name("GPIO10")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$144, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$144, DW_AT_bit_size(0x02)
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$145, DW_AT_name("GPIO11")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$145, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$145, DW_AT_bit_size(0x02)
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$146, DW_AT_name("GPIO12")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$146, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$146, DW_AT_bit_size(0x02)
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$147, DW_AT_name("GPIO13")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$147, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$147, DW_AT_bit_size(0x02)
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$148, DW_AT_name("GPIO14")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$148, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$148, DW_AT_bit_size(0x02)
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$149, DW_AT_name("GPIO15")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$149, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$149, DW_AT_bit_size(0x02)
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("GPA1_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x02)
$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$150, DW_AT_name("all")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$151, DW_AT_name("bit")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("GPA2_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x02)
$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$152, DW_AT_name("GPIO16")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$152, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$152, DW_AT_bit_size(0x02)
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$153, DW_AT_name("GPIO17")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$153, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$153, DW_AT_bit_size(0x02)
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$154, DW_AT_name("GPIO18")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$154, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$154, DW_AT_bit_size(0x02)
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$155, DW_AT_name("GPIO19")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$155, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$155, DW_AT_bit_size(0x02)
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$156, DW_AT_name("GPIO20")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$156, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$156, DW_AT_bit_size(0x02)
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$157, DW_AT_name("GPIO21")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$157, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$157, DW_AT_bit_size(0x02)
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$158, DW_AT_name("GPIO22")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$158, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$158, DW_AT_bit_size(0x02)
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$159, DW_AT_name("GPIO23")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$159, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$159, DW_AT_bit_size(0x02)
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$160, DW_AT_name("GPIO24")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$160, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$160, DW_AT_bit_size(0x02)
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$161, DW_AT_name("GPIO25")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$161, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$161, DW_AT_bit_size(0x02)
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$162, DW_AT_name("GPIO26")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$162, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$162, DW_AT_bit_size(0x02)
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$163, DW_AT_name("GPIO27")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$163, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$163, DW_AT_bit_size(0x02)
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$164, DW_AT_name("GPIO28")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$164, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$164, DW_AT_bit_size(0x02)
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$165, DW_AT_name("GPIO29")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$165, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$165, DW_AT_bit_size(0x02)
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$166, DW_AT_name("GPIO30")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$166, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$166, DW_AT_bit_size(0x02)
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$167, DW_AT_name("GPIO31")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$167, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$167, DW_AT_bit_size(0x02)
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("GPA2_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x02)
$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$168, DW_AT_name("all")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$169, DW_AT_name("bit")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("GPACTRL_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x02)
$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$170, DW_AT_name("QUALPRD0")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_QUALPRD0")
	.dwattr $C$DW$170, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$170, DW_AT_bit_size(0x08)
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$171, DW_AT_name("QUALPRD1")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_QUALPRD1")
	.dwattr $C$DW$171, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$171, DW_AT_bit_size(0x08)
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$172, DW_AT_name("QUALPRD2")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_QUALPRD2")
	.dwattr $C$DW$172, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$172, DW_AT_bit_size(0x08)
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$173, DW_AT_name("QUALPRD3")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_QUALPRD3")
	.dwattr $C$DW$173, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$173, DW_AT_bit_size(0x08)
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("GPACTRL_REG")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x02)
$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$174, DW_AT_name("all")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$175, DW_AT_name("bit")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("GPADAT_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x02)
$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$176, DW_AT_name("GPIO0")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$176, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$176, DW_AT_bit_size(0x01)
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$177, DW_AT_name("GPIO1")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$177, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$177, DW_AT_bit_size(0x01)
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$178, DW_AT_name("GPIO2")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$178, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$178, DW_AT_bit_size(0x01)
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$179, DW_AT_name("GPIO3")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$179, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$179, DW_AT_bit_size(0x01)
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$180, DW_AT_name("GPIO4")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$180, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$180, DW_AT_bit_size(0x01)
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$181, DW_AT_name("GPIO5")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$181, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$181, DW_AT_bit_size(0x01)
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$182, DW_AT_name("GPIO6")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$182, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$182, DW_AT_bit_size(0x01)
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$183, DW_AT_name("GPIO7")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$183, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$183, DW_AT_bit_size(0x01)
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$184, DW_AT_name("GPIO8")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$184, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$184, DW_AT_bit_size(0x01)
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$185, DW_AT_name("GPIO9")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$185, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$185, DW_AT_bit_size(0x01)
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$186, DW_AT_name("GPIO10")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$186, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$186, DW_AT_bit_size(0x01)
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$187, DW_AT_name("GPIO11")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$187, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$187, DW_AT_bit_size(0x01)
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$188, DW_AT_name("GPIO12")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$188, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$188, DW_AT_bit_size(0x01)
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$189, DW_AT_name("GPIO13")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$189, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$189, DW_AT_bit_size(0x01)
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$190, DW_AT_name("GPIO14")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$190, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$190, DW_AT_bit_size(0x01)
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$191, DW_AT_name("GPIO15")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$191, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$191, DW_AT_bit_size(0x01)
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$192, DW_AT_name("GPIO16")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$192, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$192, DW_AT_bit_size(0x01)
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$193, DW_AT_name("GPIO17")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$193, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$193, DW_AT_bit_size(0x01)
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$194, DW_AT_name("GPIO18")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$194, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$194, DW_AT_bit_size(0x01)
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$195, DW_AT_name("GPIO19")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$195, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$195, DW_AT_bit_size(0x01)
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$196, DW_AT_name("GPIO20")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$196, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$196, DW_AT_bit_size(0x01)
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$197, DW_AT_name("GPIO21")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$197, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$197, DW_AT_bit_size(0x01)
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$198, DW_AT_name("GPIO22")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$198, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$198, DW_AT_bit_size(0x01)
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$199, DW_AT_name("GPIO23")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$199, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$199, DW_AT_bit_size(0x01)
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$200, DW_AT_name("GPIO24")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$200, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$200, DW_AT_bit_size(0x01)
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$201, DW_AT_name("GPIO25")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$201, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$201, DW_AT_bit_size(0x01)
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$202, DW_AT_name("GPIO26")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$202, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$202, DW_AT_bit_size(0x01)
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$203, DW_AT_name("GPIO27")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$203, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$203, DW_AT_bit_size(0x01)
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$204, DW_AT_name("GPIO28")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$204, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$204, DW_AT_bit_size(0x01)
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$205, DW_AT_name("GPIO29")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$205, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$205, DW_AT_bit_size(0x01)
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$206, DW_AT_name("GPIO30")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$206, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$206, DW_AT_bit_size(0x01)
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$207, DW_AT_name("GPIO31")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$207, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$207, DW_AT_bit_size(0x01)
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("GPADAT_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x02)
$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$208, DW_AT_name("all")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$209, DW_AT_name("bit")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("GPB1_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x02)
$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$210, DW_AT_name("GPIO32")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$210, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$210, DW_AT_bit_size(0x02)
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$211, DW_AT_name("GPIO33")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$211, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$211, DW_AT_bit_size(0x02)
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$212, DW_AT_name("GPIO34")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$212, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$212, DW_AT_bit_size(0x02)
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$213, DW_AT_name("GPIO35")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$213, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$213, DW_AT_bit_size(0x02)
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$214, DW_AT_name("GPIO36")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$214, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$214, DW_AT_bit_size(0x02)
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_name("GPIO37")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$215, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$215, DW_AT_bit_size(0x02)
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_name("GPIO38")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$216, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$216, DW_AT_bit_size(0x02)
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$217, DW_AT_name("GPIO39")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$217, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$217, DW_AT_bit_size(0x02)
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$218, DW_AT_name("GPIO40")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$218, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$218, DW_AT_bit_size(0x02)
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$219, DW_AT_name("GPIO41")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$219, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$219, DW_AT_bit_size(0x02)
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$220, DW_AT_name("GPIO42")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$220, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$220, DW_AT_bit_size(0x02)
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$221, DW_AT_name("GPIO43")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$221, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$221, DW_AT_bit_size(0x02)
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$222, DW_AT_name("GPIO44")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$222, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$222, DW_AT_bit_size(0x02)
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$223, DW_AT_name("GPIO45")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$223, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$223, DW_AT_bit_size(0x02)
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$224, DW_AT_name("GPIO46")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$224, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$224, DW_AT_bit_size(0x02)
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$225, DW_AT_name("GPIO47")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$225, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$225, DW_AT_bit_size(0x02)
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("GPB1_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x02)
$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$226, DW_AT_name("all")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$227, DW_AT_name("bit")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("GPB2_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x02)
$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$228, DW_AT_name("GPIO48")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$228, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$228, DW_AT_bit_size(0x02)
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$229, DW_AT_name("GPIO49")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$229, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$229, DW_AT_bit_size(0x02)
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$230, DW_AT_name("GPIO50")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$230, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$230, DW_AT_bit_size(0x02)
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$231, DW_AT_name("GPIO51")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$231, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$231, DW_AT_bit_size(0x02)
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$232, DW_AT_name("GPIO52")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$232, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$232, DW_AT_bit_size(0x02)
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$233, DW_AT_name("GPIO53")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$233, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$233, DW_AT_bit_size(0x02)
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_name("GPIO54")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$234, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$234, DW_AT_bit_size(0x02)
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$235, DW_AT_name("GPIO55")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$235, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$235, DW_AT_bit_size(0x02)
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$236, DW_AT_name("GPIO56")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$236, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$236, DW_AT_bit_size(0x02)
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$237, DW_AT_name("GPIO57")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$237, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$237, DW_AT_bit_size(0x02)
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$238, DW_AT_name("GPIO58")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$238, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$238, DW_AT_bit_size(0x02)
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$239, DW_AT_name("GPIO59")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$239, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$239, DW_AT_bit_size(0x02)
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$240, DW_AT_name("GPIO60")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$240, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$240, DW_AT_bit_size(0x02)
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$241, DW_AT_name("GPIO61")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$241, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$241, DW_AT_bit_size(0x02)
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$242, DW_AT_name("GPIO62")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$242, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$242, DW_AT_bit_size(0x02)
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$243, DW_AT_name("GPIO63")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$243, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$243, DW_AT_bit_size(0x02)
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("GPB2_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x02)
$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$244, DW_AT_name("all")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$245, DW_AT_name("bit")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("GPBCTRL_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x02)
$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$246, DW_AT_name("QUALPRD0")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_QUALPRD0")
	.dwattr $C$DW$246, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$246, DW_AT_bit_size(0x08)
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$247, DW_AT_name("QUALPRD1")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_QUALPRD1")
	.dwattr $C$DW$247, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$247, DW_AT_bit_size(0x08)
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$248, DW_AT_name("QUALPRD2")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_QUALPRD2")
	.dwattr $C$DW$248, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$248, DW_AT_bit_size(0x08)
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$249, DW_AT_name("QUALPRD3")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_QUALPRD3")
	.dwattr $C$DW$249, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$249, DW_AT_bit_size(0x08)
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("GPBCTRL_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x02)
$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$250, DW_AT_name("all")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$251, DW_AT_name("bit")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("GPBDAT_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x02)
$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$252, DW_AT_name("GPIO32")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$252, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$252, DW_AT_bit_size(0x01)
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$253, DW_AT_name("GPIO33")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$253, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$253, DW_AT_bit_size(0x01)
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$254, DW_AT_name("GPIO34")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$254, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$254, DW_AT_bit_size(0x01)
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$255, DW_AT_name("GPIO35")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$255, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$255, DW_AT_bit_size(0x01)
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$256, DW_AT_name("GPIO36")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$256, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$256, DW_AT_bit_size(0x01)
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$257, DW_AT_name("GPIO37")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$257, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$257, DW_AT_bit_size(0x01)
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$258, DW_AT_name("GPIO38")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$258, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$258, DW_AT_bit_size(0x01)
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$259, DW_AT_name("GPIO39")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$259, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$259, DW_AT_bit_size(0x01)
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$260, DW_AT_name("GPIO40")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$260, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$260, DW_AT_bit_size(0x01)
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$261, DW_AT_name("GPIO41")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$261, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$261, DW_AT_bit_size(0x01)
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$262, DW_AT_name("GPIO42")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$262, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$262, DW_AT_bit_size(0x01)
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$263, DW_AT_name("GPIO43")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$263, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$263, DW_AT_bit_size(0x01)
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$264, DW_AT_name("GPIO44")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$264, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$264, DW_AT_bit_size(0x01)
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$265, DW_AT_name("GPIO45")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$265, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$265, DW_AT_bit_size(0x01)
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$266, DW_AT_name("GPIO46")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$266, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$266, DW_AT_bit_size(0x01)
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$267, DW_AT_name("GPIO47")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$267, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$267, DW_AT_bit_size(0x01)
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$268, DW_AT_name("GPIO48")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$268, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$268, DW_AT_bit_size(0x01)
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$269, DW_AT_name("GPIO49")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$269, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$269, DW_AT_bit_size(0x01)
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$270, DW_AT_name("GPIO50")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$270, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$270, DW_AT_bit_size(0x01)
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$271, DW_AT_name("GPIO51")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$271, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$271, DW_AT_bit_size(0x01)
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$272, DW_AT_name("GPIO52")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$272, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$272, DW_AT_bit_size(0x01)
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$273, DW_AT_name("GPIO53")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$273, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$273, DW_AT_bit_size(0x01)
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$274, DW_AT_name("GPIO54")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$274, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$274, DW_AT_bit_size(0x01)
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$275, DW_AT_name("GPIO55")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$275, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$275, DW_AT_bit_size(0x01)
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$276	.dwtag  DW_TAG_member
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$276, DW_AT_name("GPIO56")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$276, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$276, DW_AT_bit_size(0x01)
	.dwattr $C$DW$276, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$276, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$277, DW_AT_name("GPIO57")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$277, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$277, DW_AT_bit_size(0x01)
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$278, DW_AT_name("GPIO58")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$278, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$278, DW_AT_bit_size(0x01)
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$279, DW_AT_name("GPIO59")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$279, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$279, DW_AT_bit_size(0x01)
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$280	.dwtag  DW_TAG_member
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$280, DW_AT_name("GPIO60")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$280, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$280, DW_AT_bit_size(0x01)
	.dwattr $C$DW$280, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$280, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$281, DW_AT_name("GPIO61")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$281, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$281, DW_AT_bit_size(0x01)
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$282, DW_AT_name("GPIO62")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$282, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$282, DW_AT_bit_size(0x01)
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$283, DW_AT_name("GPIO63")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$283, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$283, DW_AT_bit_size(0x01)
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("GPBDAT_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x02)
$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$284, DW_AT_name("all")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$285, DW_AT_name("bit")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("GPC1_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x02)
$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$286, DW_AT_name("GPIO64")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$286, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$286, DW_AT_bit_size(0x02)
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$287, DW_AT_name("GPIO65")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$287, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$287, DW_AT_bit_size(0x02)
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$288, DW_AT_name("GPIO66")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$288, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$288, DW_AT_bit_size(0x02)
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$289, DW_AT_name("GPIO67")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$289, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$289, DW_AT_bit_size(0x02)
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$290, DW_AT_name("GPIO68")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$290, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$290, DW_AT_bit_size(0x02)
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$291, DW_AT_name("GPIO69")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$291, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$291, DW_AT_bit_size(0x02)
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$292, DW_AT_name("GPIO70")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$292, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$292, DW_AT_bit_size(0x02)
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$293, DW_AT_name("GPIO71")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$293, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$293, DW_AT_bit_size(0x02)
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$294, DW_AT_name("GPIO72")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$294, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$294, DW_AT_bit_size(0x02)
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$295, DW_AT_name("GPIO73")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$295, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$295, DW_AT_bit_size(0x02)
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$296, DW_AT_name("GPIO74")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$296, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$296, DW_AT_bit_size(0x02)
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$297, DW_AT_name("GPIO75")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$297, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$297, DW_AT_bit_size(0x02)
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$298, DW_AT_name("GPIO76")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$298, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$298, DW_AT_bit_size(0x02)
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$299, DW_AT_name("GPIO77")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$299, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$299, DW_AT_bit_size(0x02)
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$300, DW_AT_name("GPIO78")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$300, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$300, DW_AT_bit_size(0x02)
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$301, DW_AT_name("GPIO79")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$301, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$301, DW_AT_bit_size(0x02)
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("GPC1_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x02)
$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$302, DW_AT_name("all")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$303, DW_AT_name("bit")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("GPC2_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$304, DW_AT_name("GPIO80")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$304, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$304, DW_AT_bit_size(0x02)
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$305, DW_AT_name("GPIO81")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$305, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$305, DW_AT_bit_size(0x02)
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$306, DW_AT_name("GPIO82")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$306, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$306, DW_AT_bit_size(0x02)
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$307, DW_AT_name("GPIO83")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$307, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$307, DW_AT_bit_size(0x02)
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$308, DW_AT_name("GPIO84")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$308, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$308, DW_AT_bit_size(0x02)
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$309, DW_AT_name("GPIO85")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$309, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$309, DW_AT_bit_size(0x02)
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$310, DW_AT_name("GPIO86")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$310, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$310, DW_AT_bit_size(0x02)
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$311, DW_AT_name("GPIO87")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$311, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$311, DW_AT_bit_size(0x02)
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$312, DW_AT_name("rsvd")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$312, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$312, DW_AT_bit_size(0x10)
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("GPC2_REG")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x02)
$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$313, DW_AT_name("all")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$314, DW_AT_name("bit")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("GPCDAT_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x02)
$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$315, DW_AT_name("GPIO64")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$315, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$315, DW_AT_bit_size(0x01)
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$316, DW_AT_name("GPIO65")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$316, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$316, DW_AT_bit_size(0x01)
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$317, DW_AT_name("GPIO66")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$317, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$317, DW_AT_bit_size(0x01)
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$318, DW_AT_name("GPIO67")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$318, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$318, DW_AT_bit_size(0x01)
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$319, DW_AT_name("GPIO68")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$319, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$319, DW_AT_bit_size(0x01)
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$320, DW_AT_name("GPIO69")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$320, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$320, DW_AT_bit_size(0x01)
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$321, DW_AT_name("GPIO70")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$321, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$321, DW_AT_bit_size(0x01)
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$322, DW_AT_name("GPIO71")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$322, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$322, DW_AT_bit_size(0x01)
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$323, DW_AT_name("GPIO72")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$323, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$323, DW_AT_bit_size(0x01)
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$324, DW_AT_name("GPIO73")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$324, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$324, DW_AT_bit_size(0x01)
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$325, DW_AT_name("GPIO74")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$325, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$325, DW_AT_bit_size(0x01)
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$326, DW_AT_name("GPIO75")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$326, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$326, DW_AT_bit_size(0x01)
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$327, DW_AT_name("GPIO76")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$327, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$327, DW_AT_bit_size(0x01)
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$328, DW_AT_name("GPIO77")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$328, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$328, DW_AT_bit_size(0x01)
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$329, DW_AT_name("GPIO78")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$329, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$329, DW_AT_bit_size(0x01)
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$330, DW_AT_name("GPIO79")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$330, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$330, DW_AT_bit_size(0x01)
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$331, DW_AT_name("GPIO80")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$331, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$331, DW_AT_bit_size(0x01)
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$332, DW_AT_name("GPIO81")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$332, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$332, DW_AT_bit_size(0x01)
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$333, DW_AT_name("GPIO82")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$333, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$333, DW_AT_bit_size(0x01)
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$334, DW_AT_name("GPIO83")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$334, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$334, DW_AT_bit_size(0x01)
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$335, DW_AT_name("GPIO84")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$335, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$335, DW_AT_bit_size(0x01)
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$336, DW_AT_name("GPIO85")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$336, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$336, DW_AT_bit_size(0x01)
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$337, DW_AT_name("GPIO86")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$337, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$337, DW_AT_bit_size(0x01)
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$338, DW_AT_name("GPIO87")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$338, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$338, DW_AT_bit_size(0x01)
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$339, DW_AT_name("rsvd1")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$339, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$339, DW_AT_bit_size(0x08)
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("GPCDAT_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x02)
$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$340, DW_AT_name("all")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$341, DW_AT_name("bit")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("GPIO_CTRL_REGS")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x2e)
$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$342, DW_AT_name("GPACTRL")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_GPACTRL")
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$343, DW_AT_name("GPAQSEL1")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_GPAQSEL1")
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$344, DW_AT_name("GPAQSEL2")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_GPAQSEL2")
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$345, DW_AT_name("GPAMUX1")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_GPAMUX1")
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$346, DW_AT_name("GPAMUX2")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_GPAMUX2")
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$347, DW_AT_name("GPADIR")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_GPADIR")
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$348, DW_AT_name("GPAPUD")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_GPAPUD")
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$349, DW_AT_name("rsvd1")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$350, DW_AT_name("GPBCTRL")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_GPBCTRL")
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$351, DW_AT_name("GPBQSEL1")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_GPBQSEL1")
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$352, DW_AT_name("GPBQSEL2")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_GPBQSEL2")
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$353, DW_AT_name("GPBMUX1")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_GPBMUX1")
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$354, DW_AT_name("GPBMUX2")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_GPBMUX2")
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$355, DW_AT_name("GPBDIR")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_GPBDIR")
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$356, DW_AT_name("GPBPUD")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_GPBPUD")
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$357, DW_AT_name("rsvd2")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$358, DW_AT_name("GPCMUX1")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_GPCMUX1")
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$359, DW_AT_name("GPCMUX2")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_GPCMUX2")
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$360, DW_AT_name("GPCDIR")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_GPCDIR")
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$361, DW_AT_name("GPCPUD")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_GPCPUD")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52

$C$DW$362	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$52)

$C$DW$T$118	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$362)


$C$DW$T$53	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$53, DW_AT_name("GPIO_DATA_REGS")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x20)
$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$363, DW_AT_name("GPADAT")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_GPADAT")
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$364, DW_AT_name("GPASET")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_GPASET")
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$365, DW_AT_name("GPACLEAR")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_GPACLEAR")
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$366, DW_AT_name("GPATOGGLE")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_GPATOGGLE")
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$367, DW_AT_name("GPBDAT")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_GPBDAT")
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$368, DW_AT_name("GPBSET")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_GPBSET")
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$369, DW_AT_name("GPBCLEAR")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_GPBCLEAR")
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$370, DW_AT_name("GPBTOGGLE")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_GPBTOGGLE")
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$371, DW_AT_name("GPCDAT")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_GPCDAT")
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$372, DW_AT_name("GPCSET")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_GPCSET")
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$373, DW_AT_name("GPCCLEAR")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_GPCCLEAR")
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$374, DW_AT_name("GPCTOGGLE")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_GPCTOGGLE")
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$375, DW_AT_name("rsvd1")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53

$C$DW$376	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$53)

$C$DW$T$119	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$376)


$C$DW$T$55	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$55, DW_AT_name("MCBSP_REGS")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x25)
$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$377, DW_AT_name("DRR2")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_DRR2")
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$378, DW_AT_name("DRR1")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_DRR1")
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$379, DW_AT_name("DXR2")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_DXR2")
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$380, DW_AT_name("DXR1")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_DXR1")
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$381, DW_AT_name("SPCR2")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_SPCR2")
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$382, DW_AT_name("SPCR1")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_SPCR1")
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$383, DW_AT_name("RCR2")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_RCR2")
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$384, DW_AT_name("RCR1")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_RCR1")
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$385, DW_AT_name("XCR2")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_XCR2")
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$386, DW_AT_name("XCR1")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_XCR1")
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$387, DW_AT_name("SRGR2")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_SRGR2")
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$388, DW_AT_name("SRGR1")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_SRGR1")
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$389, DW_AT_name("MCR2")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_MCR2")
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$390, DW_AT_name("MCR1")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_MCR1")
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$391, DW_AT_name("RCERA")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_RCERA")
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$392, DW_AT_name("RCERB")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_RCERB")
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$393, DW_AT_name("XCERA")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_XCERA")
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$394, DW_AT_name("XCERB")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_XCERB")
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$395, DW_AT_name("PCR")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_PCR")
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$396, DW_AT_name("RCERC")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_RCERC")
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$397, DW_AT_name("RCERD")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_RCERD")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$398, DW_AT_name("XCERC")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_XCERC")
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$399, DW_AT_name("XCERD")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_XCERD")
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$400, DW_AT_name("RCERE")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_RCERE")
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$401, DW_AT_name("RCERF")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_RCERF")
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$402, DW_AT_name("XCERE")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_XCERE")
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$403, DW_AT_name("XCERF")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_XCERF")
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$404, DW_AT_name("RCERG")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_RCERG")
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$405, DW_AT_name("RCERH")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_RCERH")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$406, DW_AT_name("XCERG")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_XCERG")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$407, DW_AT_name("XCERH")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_XCERH")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$408, DW_AT_name("rsvd1")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$409, DW_AT_name("MFFINT")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_MFFINT")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x23]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$410, DW_AT_name("rsvd2")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55

$C$DW$411	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$55)

$C$DW$T$120	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$120, DW_AT_type(*$C$DW$411)


$C$DW$T$56	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$56, DW_AT_name("MCR1_BITS")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x01)
$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$412, DW_AT_name("RMCM")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_RMCM")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$413, DW_AT_name("rsvd")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$414, DW_AT_name("RCBLK")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_RCBLK")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$414, DW_AT_bit_size(0x03)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$415, DW_AT_name("RPABLK")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_RPABLK")
	.dwattr $C$DW$415, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$415, DW_AT_bit_size(0x02)
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$416, DW_AT_name("RPBBLK")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_RPBBLK")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$416, DW_AT_bit_size(0x02)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$417, DW_AT_name("RMCME")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_RMCME")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$418, DW_AT_name("rsvd1")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$418, DW_AT_bit_size(0x06)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$57	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$57, DW_AT_name("MCR1_REG")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x01)
$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$419, DW_AT_name("all")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$420, DW_AT_name("bit")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$58, DW_AT_name("MCR2_BITS")
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x01)
$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$421, DW_AT_name("XMCM")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_XMCM")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$421, DW_AT_bit_size(0x02)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$422, DW_AT_name("XCBLK")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_XCBLK")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$422, DW_AT_bit_size(0x03)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$423, DW_AT_name("XPABLK")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_XPABLK")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$423, DW_AT_bit_size(0x02)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$424, DW_AT_name("XPBBLK")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_XPBBLK")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$424, DW_AT_bit_size(0x02)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$425, DW_AT_name("XMCME")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_XMCME")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$426, DW_AT_name("rsvd")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$426, DW_AT_bit_size(0x06)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$59, DW_AT_name("MCR2_REG")
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x01)
$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$427, DW_AT_name("all")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$428, DW_AT_name("bit")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$60, DW_AT_name("MFFINT_BITS")
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x01)
$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$429, DW_AT_name("XINT")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_XINT")
	.dwattr $C$DW$429, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$429, DW_AT_bit_size(0x01)
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$430, DW_AT_name("rsvd1")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$430, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$430, DW_AT_bit_size(0x01)
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$431, DW_AT_name("RINT")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_RINT")
	.dwattr $C$DW$431, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$431, DW_AT_bit_size(0x01)
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$432, DW_AT_name("rsvd2")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$432, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$60


$C$DW$T$61	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$61, DW_AT_name("MFFINT_REG")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x01)
$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$433, DW_AT_name("all")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$434, DW_AT_name("bit")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61


$C$DW$T$62	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$62, DW_AT_name("PCR_BITS")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x01)
$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$435, DW_AT_name("CLKRP")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_CLKRP")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$435, DW_AT_bit_size(0x01)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$436, DW_AT_name("CLKXP")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_CLKXP")
	.dwattr $C$DW$436, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$436, DW_AT_bit_size(0x01)
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$437, DW_AT_name("FSRP")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_FSRP")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$437, DW_AT_bit_size(0x01)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$438, DW_AT_name("FSXP")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_FSXP")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$438, DW_AT_bit_size(0x01)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$439, DW_AT_name("DR_STAT")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_DR_STAT")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$439, DW_AT_bit_size(0x01)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$440, DW_AT_name("DX_STAT")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_DX_STAT")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$440, DW_AT_bit_size(0x01)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$441, DW_AT_name("CLKS_STAT")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_CLKS_STAT")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$441, DW_AT_bit_size(0x01)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$442, DW_AT_name("SCLKME")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_SCLKME")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$442, DW_AT_bit_size(0x01)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$443, DW_AT_name("CLKRM")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_CLKRM")
	.dwattr $C$DW$443, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$443, DW_AT_bit_size(0x01)
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$444, DW_AT_name("CLKXM")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_CLKXM")
	.dwattr $C$DW$444, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$444, DW_AT_bit_size(0x01)
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$445, DW_AT_name("FSRM")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_FSRM")
	.dwattr $C$DW$445, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$445, DW_AT_bit_size(0x01)
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$446, DW_AT_name("FSXM")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_FSXM")
	.dwattr $C$DW$446, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$446, DW_AT_bit_size(0x01)
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$447, DW_AT_name("RIOEN")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_RIOEN")
	.dwattr $C$DW$447, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$447, DW_AT_bit_size(0x01)
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$448, DW_AT_name("XIOEN")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_XIOEN")
	.dwattr $C$DW$448, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$448, DW_AT_bit_size(0x01)
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$449, DW_AT_name("IDEL_EN")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_IDEL_EN")
	.dwattr $C$DW$449, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$449, DW_AT_bit_size(0x01)
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$450, DW_AT_name("rsvd")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$450, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$450, DW_AT_bit_size(0x01)
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62


$C$DW$T$63	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$63, DW_AT_name("PCR_REG")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x01)
$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$451, DW_AT_name("all")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$452, DW_AT_name("bit")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$64, DW_AT_name("RCERA_BITS")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x01)
$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$453, DW_AT_name("RCEA0")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_RCEA0")
	.dwattr $C$DW$453, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$453, DW_AT_bit_size(0x01)
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$454, DW_AT_name("RCEA1")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_RCEA1")
	.dwattr $C$DW$454, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$454, DW_AT_bit_size(0x01)
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$455, DW_AT_name("RCEA2")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_RCEA2")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$455, DW_AT_bit_size(0x01)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$456, DW_AT_name("RCEA3")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_RCEA3")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$456, DW_AT_bit_size(0x01)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$457, DW_AT_name("RCEA4")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_RCEA4")
	.dwattr $C$DW$457, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$457, DW_AT_bit_size(0x01)
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$458, DW_AT_name("RCEA5")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_RCEA5")
	.dwattr $C$DW$458, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$458, DW_AT_bit_size(0x01)
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$459, DW_AT_name("RCEA6")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_RCEA6")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$459, DW_AT_bit_size(0x01)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$460, DW_AT_name("RCEA7")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_RCEA7")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$461, DW_AT_name("RCEA8")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_RCEA8")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$462, DW_AT_name("RCEA9")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_RCEA9")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$462, DW_AT_bit_size(0x01)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$463, DW_AT_name("RCEA10")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_RCEA10")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$463, DW_AT_bit_size(0x01)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$464, DW_AT_name("RCEA11")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_RCEA11")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$464, DW_AT_bit_size(0x01)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$465, DW_AT_name("RCEA12")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_RCEA12")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$465, DW_AT_bit_size(0x01)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$466, DW_AT_name("RCEA13")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_RCEA13")
	.dwattr $C$DW$466, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$466, DW_AT_bit_size(0x01)
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$467, DW_AT_name("RCEA14")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_RCEA14")
	.dwattr $C$DW$467, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$467, DW_AT_bit_size(0x01)
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$468, DW_AT_name("RCEA15")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_RCEA15")
	.dwattr $C$DW$468, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$468, DW_AT_bit_size(0x01)
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$65	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$65, DW_AT_name("RCERA_REG")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x01)
$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$469, DW_AT_name("all")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$470, DW_AT_name("bit")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$66, DW_AT_name("RCERB_BITS")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x01)
$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$471, DW_AT_name("RCEB0")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_RCEB0")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$471, DW_AT_bit_size(0x01)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$472, DW_AT_name("RCEB1")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_RCEB1")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$473, DW_AT_name("RCEB2")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_RCEB2")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$473, DW_AT_bit_size(0x01)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$474, DW_AT_name("RCEB3")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_RCEB3")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$474, DW_AT_bit_size(0x01)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$475, DW_AT_name("RCEB4")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_RCEB4")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$476, DW_AT_name("RCEB5")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_RCEB5")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$476, DW_AT_bit_size(0x01)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$477, DW_AT_name("RCEB6")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_RCEB6")
	.dwattr $C$DW$477, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$477, DW_AT_bit_size(0x01)
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$478, DW_AT_name("RCEB7")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_RCEB7")
	.dwattr $C$DW$478, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$478, DW_AT_bit_size(0x01)
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$479, DW_AT_name("RCEB8")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_RCEB8")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$480, DW_AT_name("RCEB9")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_RCEB9")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$480, DW_AT_bit_size(0x01)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$481, DW_AT_name("RCEB10")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_RCEB10")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$481, DW_AT_bit_size(0x01)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$482, DW_AT_name("RCEB11")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_RCEB11")
	.dwattr $C$DW$482, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$482, DW_AT_bit_size(0x01)
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$483, DW_AT_name("RCEB12")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_RCEB12")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$483, DW_AT_bit_size(0x01)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$484, DW_AT_name("RCEB13")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_RCEB13")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$484, DW_AT_bit_size(0x01)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$485, DW_AT_name("RCEB14")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_RCEB14")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$485, DW_AT_bit_size(0x01)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$486, DW_AT_name("RCEB15")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_RCEB15")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$486, DW_AT_bit_size(0x01)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$67, DW_AT_name("RCERB_REG")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x01)
$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$487, DW_AT_name("all")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$488, DW_AT_name("bit")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$68, DW_AT_name("RCERC_BITS")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x01)
$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$489, DW_AT_name("RCEC0")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_RCEC0")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$490, DW_AT_name("RCEC1")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_RCEC1")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$491, DW_AT_name("RCEC2")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_RCEC2")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$491, DW_AT_bit_size(0x01)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$492, DW_AT_name("RCEC3")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_RCEC3")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$493, DW_AT_name("RCEC4")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_RCEC4")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$494, DW_AT_name("RCEC5")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_RCEC5")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$494, DW_AT_bit_size(0x01)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$495, DW_AT_name("RCEC6")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_RCEC6")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$495, DW_AT_bit_size(0x01)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$496, DW_AT_name("RCEC7")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_RCEC7")
	.dwattr $C$DW$496, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$496, DW_AT_bit_size(0x01)
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$497, DW_AT_name("RCEC8")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_RCEC8")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$497, DW_AT_bit_size(0x01)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$498, DW_AT_name("RCEC9")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_RCEC9")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$499, DW_AT_name("RCEC10")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_RCEC10")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$500, DW_AT_name("RCEC11")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_RCEC11")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$501, DW_AT_name("RCEC12")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_RCEC12")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$502, DW_AT_name("RCEC13")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_RCEC13")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$503, DW_AT_name("RCEC14")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_RCEC14")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$504, DW_AT_name("RCEC15")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_RCEC15")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68


$C$DW$T$69	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$69, DW_AT_name("RCERC_REG")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x01)
$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$505, DW_AT_name("all")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$506, DW_AT_name("bit")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69


$C$DW$T$70	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$70, DW_AT_name("RCERD_BITS")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x01)
$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$507, DW_AT_name("RCED0")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_RCED0")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$508, DW_AT_name("RCED1")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_RCED1")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$508, DW_AT_bit_size(0x01)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$509, DW_AT_name("RCED2")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_RCED2")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$510, DW_AT_name("RCED3")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_RCED3")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$511, DW_AT_name("RCED4")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_RCED4")
	.dwattr $C$DW$511, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$511, DW_AT_bit_size(0x01)
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$512, DW_AT_name("RCED5")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_RCED5")
	.dwattr $C$DW$512, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$512, DW_AT_bit_size(0x01)
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$513, DW_AT_name("RCED6")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_RCED6")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$513, DW_AT_bit_size(0x01)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$514, DW_AT_name("RCED7")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_RCED7")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$515, DW_AT_name("RCED8")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_RCED8")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$516, DW_AT_name("RCED9")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_RCED9")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$517, DW_AT_name("RCED10")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_RCED10")
	.dwattr $C$DW$517, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$517, DW_AT_bit_size(0x01)
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$518, DW_AT_name("RCED11")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_RCED11")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$518, DW_AT_bit_size(0x01)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$519, DW_AT_name("RCED12")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_RCED12")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$520, DW_AT_name("RCED13")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_RCED13")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$521, DW_AT_name("RCED14")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_RCED14")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$522, DW_AT_name("RCED15")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_RCED15")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70


$C$DW$T$71	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$71, DW_AT_name("RCERD_REG")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x01)
$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$523, DW_AT_name("all")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$524, DW_AT_name("bit")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$72, DW_AT_name("RCERE_BITS")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x01)
$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$525, DW_AT_name("RCEE0")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_RCEE0")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$526, DW_AT_name("RCEE1")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_RCEE1")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$527, DW_AT_name("RCEE2")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_RCEE2")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$527, DW_AT_bit_size(0x01)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$528, DW_AT_name("RCEE3")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_RCEE3")
	.dwattr $C$DW$528, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$528, DW_AT_bit_size(0x01)
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$529, DW_AT_name("RCEE4")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_RCEE4")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$530, DW_AT_name("RCEE5")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_RCEE5")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$530, DW_AT_bit_size(0x01)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$531, DW_AT_name("RCEE6")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_RCEE6")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$531, DW_AT_bit_size(0x01)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$532, DW_AT_name("RCEE7")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_RCEE7")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$533, DW_AT_name("RCEE8")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_RCEE8")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$534, DW_AT_name("RCEE9")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_RCEE9")
	.dwattr $C$DW$534, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$534, DW_AT_bit_size(0x01)
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$535, DW_AT_name("RCEE10")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_RCEE10")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$535, DW_AT_bit_size(0x01)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$536, DW_AT_name("RCEE11")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_RCEE11")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$537, DW_AT_name("RCEE12")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_RCEE12")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$538, DW_AT_name("RCEE13")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_RCEE13")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$539, DW_AT_name("RCEE14")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_RCEE14")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$540, DW_AT_name("RCEE15")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_RCEE15")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$73, DW_AT_name("RCERE_REG")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x01)
$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$541, DW_AT_name("all")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$542, DW_AT_name("bit")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$74, DW_AT_name("RCERF_BITS")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x01)
$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$543, DW_AT_name("RCEF0")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_RCEF0")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$543, DW_AT_bit_size(0x01)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$544, DW_AT_name("RCEF1")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_RCEF1")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$545, DW_AT_name("RCEF2")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_RCEF2")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$545, DW_AT_bit_size(0x01)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$546, DW_AT_name("RCEF3")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_RCEF3")
	.dwattr $C$DW$546, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$546, DW_AT_bit_size(0x01)
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$547, DW_AT_name("RCEF4")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_RCEF4")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$547, DW_AT_bit_size(0x01)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$548, DW_AT_name("RCEF5")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_RCEF5")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$549, DW_AT_name("RCEF6")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_RCEF6")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$549, DW_AT_bit_size(0x01)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$550, DW_AT_name("RCEF7")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_RCEF7")
	.dwattr $C$DW$550, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$550, DW_AT_bit_size(0x01)
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$551, DW_AT_name("RCEF8")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_RCEF8")
	.dwattr $C$DW$551, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$551, DW_AT_bit_size(0x01)
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$552, DW_AT_name("RCEF9")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_RCEF9")
	.dwattr $C$DW$552, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$552, DW_AT_bit_size(0x01)
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$553, DW_AT_name("RCEF10")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_RCEF10")
	.dwattr $C$DW$553, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$553, DW_AT_bit_size(0x01)
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$554, DW_AT_name("RCEF11")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_RCEF11")
	.dwattr $C$DW$554, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$554, DW_AT_bit_size(0x01)
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$555, DW_AT_name("RCEF12")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_RCEF12")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$555, DW_AT_bit_size(0x01)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$556, DW_AT_name("RCEF13")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_RCEF13")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$556, DW_AT_bit_size(0x01)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$557, DW_AT_name("RCEF14")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_RCEF14")
	.dwattr $C$DW$557, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$557, DW_AT_bit_size(0x01)
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$558, DW_AT_name("RCEF15")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_RCEF15")
	.dwattr $C$DW$558, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$558, DW_AT_bit_size(0x01)
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74


$C$DW$T$75	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$75, DW_AT_name("RCERF_REG")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x01)
$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$559, DW_AT_name("all")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$560, DW_AT_name("bit")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75


$C$DW$T$76	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$76, DW_AT_name("RCERG_BITS")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x01)
$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$561, DW_AT_name("RCEG0")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_RCEG0")
	.dwattr $C$DW$561, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$561, DW_AT_bit_size(0x01)
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$562, DW_AT_name("RCEG1")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_RCEG1")
	.dwattr $C$DW$562, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$562, DW_AT_bit_size(0x01)
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$563, DW_AT_name("RCEG2")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_RCEG2")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$563, DW_AT_bit_size(0x01)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$564, DW_AT_name("RCEG3")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_RCEG3")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$565, DW_AT_name("RCEG4")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_RCEG4")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$566, DW_AT_name("RCEG5")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_RCEG5")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$567, DW_AT_name("RCEG6")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_RCEG6")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$567, DW_AT_bit_size(0x01)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$568, DW_AT_name("RCEG7")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_RCEG7")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$568, DW_AT_bit_size(0x01)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$569, DW_AT_name("RCEG8")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_RCEG8")
	.dwattr $C$DW$569, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$569, DW_AT_bit_size(0x01)
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$570, DW_AT_name("RCEG9")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_RCEG9")
	.dwattr $C$DW$570, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$570, DW_AT_bit_size(0x01)
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$571, DW_AT_name("RCEG10")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_RCEG10")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$571, DW_AT_bit_size(0x01)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$572, DW_AT_name("RCEG11")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_RCEG11")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$572, DW_AT_bit_size(0x01)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$573, DW_AT_name("RCEG12")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_RCEG12")
	.dwattr $C$DW$573, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$573, DW_AT_bit_size(0x01)
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$574, DW_AT_name("RCEG13")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_RCEG13")
	.dwattr $C$DW$574, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$574, DW_AT_bit_size(0x01)
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$575, DW_AT_name("RCEG14")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_RCEG14")
	.dwattr $C$DW$575, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$575, DW_AT_bit_size(0x01)
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$576, DW_AT_name("RCEG15")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_RCEG15")
	.dwattr $C$DW$576, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$576, DW_AT_bit_size(0x01)
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76


$C$DW$T$77	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$77, DW_AT_name("RCERG_REG")
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x01)
$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$577, DW_AT_name("all")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$578, DW_AT_name("bit")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$77


$C$DW$T$78	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$78, DW_AT_name("RCERH_BITS")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x01)
$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$579, DW_AT_name("RCEH0")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_RCEH0")
	.dwattr $C$DW$579, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$579, DW_AT_bit_size(0x01)
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$580, DW_AT_name("RCEH1")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_RCEH1")
	.dwattr $C$DW$580, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$580, DW_AT_bit_size(0x01)
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$581, DW_AT_name("RCEH2")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_RCEH2")
	.dwattr $C$DW$581, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$581, DW_AT_bit_size(0x01)
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$582, DW_AT_name("RCEH3")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_RCEH3")
	.dwattr $C$DW$582, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$582, DW_AT_bit_size(0x01)
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$583, DW_AT_name("RCEH4")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_RCEH4")
	.dwattr $C$DW$583, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$583, DW_AT_bit_size(0x01)
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$584, DW_AT_name("RCEH5")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_RCEH5")
	.dwattr $C$DW$584, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$584, DW_AT_bit_size(0x01)
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$585, DW_AT_name("RCEH6")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_RCEH6")
	.dwattr $C$DW$585, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$585, DW_AT_bit_size(0x01)
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$586, DW_AT_name("RCEH7")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_RCEH7")
	.dwattr $C$DW$586, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$586, DW_AT_bit_size(0x01)
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$587, DW_AT_name("RCEH8")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_RCEH8")
	.dwattr $C$DW$587, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$587, DW_AT_bit_size(0x01)
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$588, DW_AT_name("RCEH9")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_RCEH9")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$588, DW_AT_bit_size(0x01)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$589, DW_AT_name("RCEH10")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_RCEH10")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$589, DW_AT_bit_size(0x01)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$590, DW_AT_name("RCEH11")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_RCEH11")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$590, DW_AT_bit_size(0x01)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$591, DW_AT_name("RCEH12")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_RCEH12")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$591, DW_AT_bit_size(0x01)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$592, DW_AT_name("RCEH13")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_RCEH13")
	.dwattr $C$DW$592, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$592, DW_AT_bit_size(0x01)
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$593, DW_AT_name("RCEH14")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_RCEH14")
	.dwattr $C$DW$593, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$593, DW_AT_bit_size(0x01)
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$594, DW_AT_name("RCEH15")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_RCEH15")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$594, DW_AT_bit_size(0x01)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78


$C$DW$T$79	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$79, DW_AT_name("RCERH_REG")
	.dwattr $C$DW$T$79, DW_AT_byte_size(0x01)
$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$595, DW_AT_name("all")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$596, DW_AT_name("bit")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$79


$C$DW$T$80	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$80, DW_AT_name("RCR1_BITS")
	.dwattr $C$DW$T$80, DW_AT_byte_size(0x01)
$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$597, DW_AT_name("rsvd1")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$597, DW_AT_bit_size(0x05)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$598, DW_AT_name("RWDLEN1")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_RWDLEN1")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$598, DW_AT_bit_size(0x03)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$599, DW_AT_name("RFRLEN1")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_RFRLEN1")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$599, DW_AT_bit_size(0x07)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$600, DW_AT_name("rsvd2")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$600, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$600, DW_AT_bit_size(0x01)
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$80


$C$DW$T$81	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$81, DW_AT_name("RCR1_REG")
	.dwattr $C$DW$T$81, DW_AT_byte_size(0x01)
$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$601, DW_AT_name("all")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$602, DW_AT_name("bit")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$81


$C$DW$T$82	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$82, DW_AT_name("RCR2_BITS")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x01)
$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$603, DW_AT_name("RDATDLY")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_RDATDLY")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$603, DW_AT_bit_size(0x02)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$604, DW_AT_name("RFIG")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_RFIG")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$605, DW_AT_name("RCOMPAND")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_RCOMPAND")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$605, DW_AT_bit_size(0x02)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$606, DW_AT_name("RWDLEN2")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_RWDLEN2")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$606, DW_AT_bit_size(0x03)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$607, DW_AT_name("RFRLEN2")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_RFRLEN2")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$607, DW_AT_bit_size(0x07)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$608, DW_AT_name("RPHASE")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_RPHASE")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$608, DW_AT_bit_size(0x01)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82


$C$DW$T$83	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$83, DW_AT_name("RCR2_REG")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$609, DW_AT_name("all")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$610, DW_AT_name("bit")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$84, DW_AT_name("SPCR1_BITS")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x01)
$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$611, DW_AT_name("RRST")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_RRST")
	.dwattr $C$DW$611, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$611, DW_AT_bit_size(0x01)
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$612, DW_AT_name("RRDY")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_RRDY")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$612, DW_AT_bit_size(0x01)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$613, DW_AT_name("RFULL")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_RFULL")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$613, DW_AT_bit_size(0x01)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$614, DW_AT_name("RSYNCERR")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_RSYNCERR")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$614, DW_AT_bit_size(0x01)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$615, DW_AT_name("RINTM")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_RINTM")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$615, DW_AT_bit_size(0x02)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$616, DW_AT_name("ABIS")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_ABIS")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$616, DW_AT_bit_size(0x01)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$617, DW_AT_name("DXENA")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_DXENA")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$617, DW_AT_bit_size(0x01)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$618, DW_AT_name("rsvd")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$618, DW_AT_bit_size(0x03)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$619, DW_AT_name("CLKSTP")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_CLKSTP")
	.dwattr $C$DW$619, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$619, DW_AT_bit_size(0x02)
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$620, DW_AT_name("RJUST")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_RJUST")
	.dwattr $C$DW$620, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$620, DW_AT_bit_size(0x02)
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$621, DW_AT_name("DLB")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_DLB")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$621, DW_AT_bit_size(0x01)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$85, DW_AT_name("SPCR1_REG")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x01)
$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$622, DW_AT_name("all")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$623, DW_AT_name("bit")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$86, DW_AT_name("SPCR2_BITS")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x01)
$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$624, DW_AT_name("XRST")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_XRST")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$624, DW_AT_bit_size(0x01)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$625, DW_AT_name("XRDY")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_XRDY")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$625, DW_AT_bit_size(0x01)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$626, DW_AT_name("XEMPTY")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_XEMPTY")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$626, DW_AT_bit_size(0x01)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$627, DW_AT_name("XSYNCERR")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_XSYNCERR")
	.dwattr $C$DW$627, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$627, DW_AT_bit_size(0x01)
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$628, DW_AT_name("XINTM")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_XINTM")
	.dwattr $C$DW$628, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$628, DW_AT_bit_size(0x02)
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$629, DW_AT_name("GRST")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_GRST")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$629, DW_AT_bit_size(0x01)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$630, DW_AT_name("FRST")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_FRST")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$630, DW_AT_bit_size(0x01)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$631, DW_AT_name("SOFT")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$631, DW_AT_bit_size(0x01)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$632, DW_AT_name("FREE")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$632, DW_AT_bit_size(0x01)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$633, DW_AT_name("rsvd")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$633, DW_AT_bit_size(0x06)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86


$C$DW$T$87	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$87, DW_AT_name("SPCR2_REG")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x01)
$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$634, DW_AT_name("all")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$635, DW_AT_name("bit")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$88, DW_AT_name("SRGR1_BITS")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x01)
$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$636, DW_AT_name("CLKGDV")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_CLKGDV")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$636, DW_AT_bit_size(0x08)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$637, DW_AT_name("FWID")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_FWID")
	.dwattr $C$DW$637, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$637, DW_AT_bit_size(0x08)
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$89, DW_AT_name("SRGR1_REG")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x01)
$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$638, DW_AT_name("all")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$639, DW_AT_name("bit")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("SRGR2_BITS")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x01)
$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$640, DW_AT_name("FPER")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_FPER")
	.dwattr $C$DW$640, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$640, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$641, DW_AT_name("FSGM")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_FSGM")
	.dwattr $C$DW$641, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$641, DW_AT_bit_size(0x01)
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$642, DW_AT_name("CLKSM")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_CLKSM")
	.dwattr $C$DW$642, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$642, DW_AT_bit_size(0x01)
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$643, DW_AT_name("rsvd")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$643, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$643, DW_AT_bit_size(0x01)
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$644, DW_AT_name("GSYNC")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_GSYNC")
	.dwattr $C$DW$644, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$644, DW_AT_bit_size(0x01)
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$91, DW_AT_name("SRGR2_REG")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x01)
$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$645, DW_AT_name("all")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$646, DW_AT_name("bit")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$92, DW_AT_name("XCERA_BITS")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x01)
$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$647, DW_AT_name("XCERA0")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_XCERA0")
	.dwattr $C$DW$647, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$647, DW_AT_bit_size(0x01)
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$648, DW_AT_name("XCERA1")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_XCERA1")
	.dwattr $C$DW$648, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$648, DW_AT_bit_size(0x01)
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$649, DW_AT_name("XCERA2")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_XCERA2")
	.dwattr $C$DW$649, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$649, DW_AT_bit_size(0x01)
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$650, DW_AT_name("XCERA3")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_XCERA3")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$651, DW_AT_name("XCERA4")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_XCERA4")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$651, DW_AT_bit_size(0x01)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$652, DW_AT_name("XCERA5")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_XCERA5")
	.dwattr $C$DW$652, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$652, DW_AT_bit_size(0x01)
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$653, DW_AT_name("XCERA6")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_XCERA6")
	.dwattr $C$DW$653, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$653, DW_AT_bit_size(0x01)
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$654, DW_AT_name("XCERA7")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_XCERA7")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$655, DW_AT_name("XCERA8")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_XCERA8")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$656, DW_AT_name("XCERA9")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_XCERA9")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$657, DW_AT_name("XCERA10")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_XCERA10")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$658, DW_AT_name("XCERA11")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_XCERA11")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$659, DW_AT_name("XCERA12")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_XCERA12")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$660, DW_AT_name("XCERA13")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_XCERA13")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$661, DW_AT_name("XCERA14")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_XCERA14")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$662, DW_AT_name("XCERA15")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_XCERA15")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$93, DW_AT_name("XCERA_REG")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x01)
$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$663, DW_AT_name("all")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$664, DW_AT_name("bit")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$94, DW_AT_name("XCERB_BITS")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$665, DW_AT_name("XCERB0")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_XCERB0")
	.dwattr $C$DW$665, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$665, DW_AT_bit_size(0x01)
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$666, DW_AT_name("XCERB1")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_XCERB1")
	.dwattr $C$DW$666, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$666, DW_AT_bit_size(0x01)
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$667, DW_AT_name("XCERB2")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_XCERB2")
	.dwattr $C$DW$667, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$667, DW_AT_bit_size(0x01)
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$668, DW_AT_name("XCERB3")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_XCERB3")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$668, DW_AT_bit_size(0x01)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$669, DW_AT_name("XCERB4")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_XCERB4")
	.dwattr $C$DW$669, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$669, DW_AT_bit_size(0x01)
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$670, DW_AT_name("XCERB5")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_XCERB5")
	.dwattr $C$DW$670, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$670, DW_AT_bit_size(0x01)
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$671, DW_AT_name("XCERB6")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_XCERB6")
	.dwattr $C$DW$671, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$671, DW_AT_bit_size(0x01)
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$672, DW_AT_name("XCERB7")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_XCERB7")
	.dwattr $C$DW$672, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$672, DW_AT_bit_size(0x01)
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$673, DW_AT_name("XCERB8")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_XCERB8")
	.dwattr $C$DW$673, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$673, DW_AT_bit_size(0x01)
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$674, DW_AT_name("XCERB9")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_XCERB9")
	.dwattr $C$DW$674, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$674, DW_AT_bit_size(0x01)
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$675, DW_AT_name("XCERB10")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_XCERB10")
	.dwattr $C$DW$675, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$675, DW_AT_bit_size(0x01)
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$676, DW_AT_name("XCERB11")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_XCERB11")
	.dwattr $C$DW$676, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$676, DW_AT_bit_size(0x01)
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$677, DW_AT_name("XCERB12")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_XCERB12")
	.dwattr $C$DW$677, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$677, DW_AT_bit_size(0x01)
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$678, DW_AT_name("XCERB13")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_XCERB13")
	.dwattr $C$DW$678, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$678, DW_AT_bit_size(0x01)
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$679, DW_AT_name("XCERB14")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_XCERB14")
	.dwattr $C$DW$679, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$679, DW_AT_bit_size(0x01)
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$680, DW_AT_name("XCERB15")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_XCERB15")
	.dwattr $C$DW$680, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$680, DW_AT_bit_size(0x01)
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$95, DW_AT_name("XCERB_REG")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x01)
$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$681, DW_AT_name("all")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$682, DW_AT_name("bit")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95


$C$DW$T$96	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$96, DW_AT_name("XCERC_BITS")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x01)
$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$683, DW_AT_name("XCERC0")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_XCERC0")
	.dwattr $C$DW$683, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$683, DW_AT_bit_size(0x01)
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$684, DW_AT_name("XCERC1")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_XCERC1")
	.dwattr $C$DW$684, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$684, DW_AT_bit_size(0x01)
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$685, DW_AT_name("XCERC2")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_XCERC2")
	.dwattr $C$DW$685, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$685, DW_AT_bit_size(0x01)
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$686, DW_AT_name("XCERC3")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_XCERC3")
	.dwattr $C$DW$686, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$686, DW_AT_bit_size(0x01)
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$687, DW_AT_name("XCERC4")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_XCERC4")
	.dwattr $C$DW$687, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$687, DW_AT_bit_size(0x01)
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$688, DW_AT_name("XCERC5")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_XCERC5")
	.dwattr $C$DW$688, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$688, DW_AT_bit_size(0x01)
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$689, DW_AT_name("XCERC6")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_XCERC6")
	.dwattr $C$DW$689, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$689, DW_AT_bit_size(0x01)
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$690, DW_AT_name("XCERC7")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_XCERC7")
	.dwattr $C$DW$690, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$690, DW_AT_bit_size(0x01)
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$691, DW_AT_name("XCERC8")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_XCERC8")
	.dwattr $C$DW$691, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$691, DW_AT_bit_size(0x01)
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$692, DW_AT_name("XCERC9")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_XCERC9")
	.dwattr $C$DW$692, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$692, DW_AT_bit_size(0x01)
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$693, DW_AT_name("XCERC10")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_XCERC10")
	.dwattr $C$DW$693, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$693, DW_AT_bit_size(0x01)
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$694, DW_AT_name("XCERC11")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_XCERC11")
	.dwattr $C$DW$694, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$694, DW_AT_bit_size(0x01)
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$695, DW_AT_name("XCERC12")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_XCERC12")
	.dwattr $C$DW$695, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$695, DW_AT_bit_size(0x01)
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$696, DW_AT_name("XCERC13")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_XCERC13")
	.dwattr $C$DW$696, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$696, DW_AT_bit_size(0x01)
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$697, DW_AT_name("XCERC14")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_XCERC14")
	.dwattr $C$DW$697, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$697, DW_AT_bit_size(0x01)
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$698, DW_AT_name("XCERC15")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_XCERC15")
	.dwattr $C$DW$698, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$698, DW_AT_bit_size(0x01)
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96


$C$DW$T$97	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$97, DW_AT_name("XCERC_REG")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x01)
$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$699, DW_AT_name("all")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$700, DW_AT_name("bit")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97


$C$DW$T$98	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$98, DW_AT_name("XCERD_BITS")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x01)
$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$701, DW_AT_name("XCERD0")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_XCERD0")
	.dwattr $C$DW$701, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$701, DW_AT_bit_size(0x01)
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$702, DW_AT_name("XCERD1")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_XCERD1")
	.dwattr $C$DW$702, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$702, DW_AT_bit_size(0x01)
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$703, DW_AT_name("XCERD2")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_XCERD2")
	.dwattr $C$DW$703, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$703, DW_AT_bit_size(0x01)
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$704, DW_AT_name("XCERD3")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_XCERD3")
	.dwattr $C$DW$704, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$704, DW_AT_bit_size(0x01)
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$705, DW_AT_name("XCERD4")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_XCERD4")
	.dwattr $C$DW$705, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$705, DW_AT_bit_size(0x01)
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$706, DW_AT_name("XCERD5")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_XCERD5")
	.dwattr $C$DW$706, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$706, DW_AT_bit_size(0x01)
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$707, DW_AT_name("XCERD6")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_XCERD6")
	.dwattr $C$DW$707, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$707, DW_AT_bit_size(0x01)
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$708, DW_AT_name("XCERD7")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_XCERD7")
	.dwattr $C$DW$708, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$708, DW_AT_bit_size(0x01)
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$709, DW_AT_name("XCERD8")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_XCERD8")
	.dwattr $C$DW$709, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$709, DW_AT_bit_size(0x01)
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$710, DW_AT_name("XCERD9")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_XCERD9")
	.dwattr $C$DW$710, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$710, DW_AT_bit_size(0x01)
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$711, DW_AT_name("XCERD10")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_XCERD10")
	.dwattr $C$DW$711, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$711, DW_AT_bit_size(0x01)
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$712, DW_AT_name("XCERD11")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_XCERD11")
	.dwattr $C$DW$712, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$712, DW_AT_bit_size(0x01)
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$713, DW_AT_name("XCERD12")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_XCERD12")
	.dwattr $C$DW$713, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$713, DW_AT_bit_size(0x01)
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$714, DW_AT_name("XCERD13")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_XCERD13")
	.dwattr $C$DW$714, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$714, DW_AT_bit_size(0x01)
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$715, DW_AT_name("XCERD14")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_XCERD14")
	.dwattr $C$DW$715, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$715, DW_AT_bit_size(0x01)
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$716, DW_AT_name("XCERD15")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_XCERD15")
	.dwattr $C$DW$716, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$716, DW_AT_bit_size(0x01)
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98


$C$DW$T$99	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$99, DW_AT_name("XCERD_REG")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x01)
$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$717, DW_AT_name("all")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$718, DW_AT_name("bit")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("XCERE_BITS")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x01)
$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$719, DW_AT_name("XCERE0")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_XCERE0")
	.dwattr $C$DW$719, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$719, DW_AT_bit_size(0x01)
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$720, DW_AT_name("XCERE1")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_XCERE1")
	.dwattr $C$DW$720, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$720, DW_AT_bit_size(0x01)
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$721, DW_AT_name("XCERE2")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_XCERE2")
	.dwattr $C$DW$721, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$721, DW_AT_bit_size(0x01)
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$722	.dwtag  DW_TAG_member
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$722, DW_AT_name("XCERE3")
	.dwattr $C$DW$722, DW_AT_TI_symbol_name("_XCERE3")
	.dwattr $C$DW$722, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$722, DW_AT_bit_size(0x01)
	.dwattr $C$DW$722, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$722, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$723, DW_AT_name("XCERE4")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_XCERE4")
	.dwattr $C$DW$723, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$723, DW_AT_bit_size(0x01)
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$724	.dwtag  DW_TAG_member
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$724, DW_AT_name("XCERE5")
	.dwattr $C$DW$724, DW_AT_TI_symbol_name("_XCERE5")
	.dwattr $C$DW$724, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$724, DW_AT_bit_size(0x01)
	.dwattr $C$DW$724, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$724, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$725, DW_AT_name("XCERE6")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_XCERE6")
	.dwattr $C$DW$725, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$725, DW_AT_bit_size(0x01)
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$726, DW_AT_name("XCERE7")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_XCERE7")
	.dwattr $C$DW$726, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$726, DW_AT_bit_size(0x01)
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$727, DW_AT_name("XCERE8")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_XCERE8")
	.dwattr $C$DW$727, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$727, DW_AT_bit_size(0x01)
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$728, DW_AT_name("XCERE9")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_XCERE9")
	.dwattr $C$DW$728, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$728, DW_AT_bit_size(0x01)
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$729, DW_AT_name("XCERE10")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_XCERE10")
	.dwattr $C$DW$729, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$729, DW_AT_bit_size(0x01)
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$730	.dwtag  DW_TAG_member
	.dwattr $C$DW$730, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$730, DW_AT_name("XCERE11")
	.dwattr $C$DW$730, DW_AT_TI_symbol_name("_XCERE11")
	.dwattr $C$DW$730, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$730, DW_AT_bit_size(0x01)
	.dwattr $C$DW$730, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$730, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$731, DW_AT_name("XCERE12")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_XCERE12")
	.dwattr $C$DW$731, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$731, DW_AT_bit_size(0x01)
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$732, DW_AT_name("XCERE13")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_XCERE13")
	.dwattr $C$DW$732, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$732, DW_AT_bit_size(0x01)
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$733, DW_AT_name("XCERE14")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_XCERE14")
	.dwattr $C$DW$733, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$733, DW_AT_bit_size(0x01)
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$734, DW_AT_name("XCERE15")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_XCERE15")
	.dwattr $C$DW$734, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$734, DW_AT_bit_size(0x01)
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$101, DW_AT_name("XCERE_REG")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x01)
$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$735, DW_AT_name("all")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$736, DW_AT_name("bit")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("XCERF_BITS")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x01)
$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$737, DW_AT_name("XCERF0")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_XCERF0")
	.dwattr $C$DW$737, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$737, DW_AT_bit_size(0x01)
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$738, DW_AT_name("XCERF1")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_XCERF1")
	.dwattr $C$DW$738, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$738, DW_AT_bit_size(0x01)
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$739, DW_AT_name("XCERF2")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_XCERF2")
	.dwattr $C$DW$739, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$739, DW_AT_bit_size(0x01)
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$740, DW_AT_name("XCERF3")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_XCERF3")
	.dwattr $C$DW$740, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$740, DW_AT_bit_size(0x01)
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$741, DW_AT_name("XCERF4")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_XCERF4")
	.dwattr $C$DW$741, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$741, DW_AT_bit_size(0x01)
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$742, DW_AT_name("XCERF5")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_XCERF5")
	.dwattr $C$DW$742, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$742, DW_AT_bit_size(0x01)
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$743, DW_AT_name("XCERF6")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_XCERF6")
	.dwattr $C$DW$743, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$743, DW_AT_bit_size(0x01)
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$744, DW_AT_name("XCERF7")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_XCERF7")
	.dwattr $C$DW$744, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$744, DW_AT_bit_size(0x01)
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$745, DW_AT_name("XCERF8")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_XCERF8")
	.dwattr $C$DW$745, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$745, DW_AT_bit_size(0x01)
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$746, DW_AT_name("XCERF9")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_XCERF9")
	.dwattr $C$DW$746, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$746, DW_AT_bit_size(0x01)
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$747, DW_AT_name("XCERF10")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_XCERF10")
	.dwattr $C$DW$747, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$747, DW_AT_bit_size(0x01)
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$748, DW_AT_name("XCERF11")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_XCERF11")
	.dwattr $C$DW$748, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$748, DW_AT_bit_size(0x01)
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$749, DW_AT_name("XCERF12")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_XCERF12")
	.dwattr $C$DW$749, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$749, DW_AT_bit_size(0x01)
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$750, DW_AT_name("XCERF13")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_XCERF13")
	.dwattr $C$DW$750, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$750, DW_AT_bit_size(0x01)
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$751, DW_AT_name("XCERF14")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_XCERF14")
	.dwattr $C$DW$751, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$751, DW_AT_bit_size(0x01)
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$752, DW_AT_name("XCERF15")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_XCERF15")
	.dwattr $C$DW$752, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$752, DW_AT_bit_size(0x01)
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102


$C$DW$T$103	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$103, DW_AT_name("XCERF_REG")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$753, DW_AT_name("all")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$754, DW_AT_name("bit")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103


$C$DW$T$104	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$104, DW_AT_name("XCERG_BITS")
	.dwattr $C$DW$T$104, DW_AT_byte_size(0x01)
$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$755, DW_AT_name("XCERG0")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_XCERG0")
	.dwattr $C$DW$755, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$755, DW_AT_bit_size(0x01)
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$756, DW_AT_name("XCERG1")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_XCERG1")
	.dwattr $C$DW$756, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$756, DW_AT_bit_size(0x01)
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$757, DW_AT_name("XCERG2")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_XCERG2")
	.dwattr $C$DW$757, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$757, DW_AT_bit_size(0x01)
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$758, DW_AT_name("XCERG3")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_XCERG3")
	.dwattr $C$DW$758, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$758, DW_AT_bit_size(0x01)
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$759, DW_AT_name("XCERG4")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_XCERG4")
	.dwattr $C$DW$759, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$759, DW_AT_bit_size(0x01)
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$760, DW_AT_name("XCERG5")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_XCERG5")
	.dwattr $C$DW$760, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$760, DW_AT_bit_size(0x01)
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$761, DW_AT_name("XCERG6")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_XCERG6")
	.dwattr $C$DW$761, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$761, DW_AT_bit_size(0x01)
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$762, DW_AT_name("XCERG7")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_XCERG7")
	.dwattr $C$DW$762, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$762, DW_AT_bit_size(0x01)
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$763, DW_AT_name("XCERG8")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_XCERG8")
	.dwattr $C$DW$763, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$763, DW_AT_bit_size(0x01)
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$764, DW_AT_name("XCERG9")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_XCERG9")
	.dwattr $C$DW$764, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$764, DW_AT_bit_size(0x01)
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$765, DW_AT_name("XCERG10")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_XCERG10")
	.dwattr $C$DW$765, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$765, DW_AT_bit_size(0x01)
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$766, DW_AT_name("XCERG11")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_XCERG11")
	.dwattr $C$DW$766, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$766, DW_AT_bit_size(0x01)
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$767, DW_AT_name("XCERG12")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_XCERG12")
	.dwattr $C$DW$767, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$767, DW_AT_bit_size(0x01)
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$768, DW_AT_name("XCERG13")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_XCERG13")
	.dwattr $C$DW$768, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$768, DW_AT_bit_size(0x01)
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$769, DW_AT_name("XCERG14")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_XCERG14")
	.dwattr $C$DW$769, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$769, DW_AT_bit_size(0x01)
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$770, DW_AT_name("XCERG15")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_XCERG15")
	.dwattr $C$DW$770, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$770, DW_AT_bit_size(0x01)
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$104


$C$DW$T$105	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$105, DW_AT_name("XCERG_REG")
	.dwattr $C$DW$T$105, DW_AT_byte_size(0x01)
$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$771, DW_AT_name("all")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$772, DW_AT_name("bit")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$105


$C$DW$T$106	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$106, DW_AT_name("XCERH_BITS")
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x01)
$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$773, DW_AT_name("XCEH0")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_XCEH0")
	.dwattr $C$DW$773, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$773, DW_AT_bit_size(0x01)
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$774, DW_AT_name("XCEH1")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_XCEH1")
	.dwattr $C$DW$774, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$774, DW_AT_bit_size(0x01)
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$775, DW_AT_name("XCEH2")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_XCEH2")
	.dwattr $C$DW$775, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$775, DW_AT_bit_size(0x01)
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$776, DW_AT_name("XCEH3")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_XCEH3")
	.dwattr $C$DW$776, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$776, DW_AT_bit_size(0x01)
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$777, DW_AT_name("XCEH4")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_XCEH4")
	.dwattr $C$DW$777, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$777, DW_AT_bit_size(0x01)
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$778, DW_AT_name("XCEH5")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_XCEH5")
	.dwattr $C$DW$778, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$778, DW_AT_bit_size(0x01)
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$779, DW_AT_name("XCEH6")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_XCEH6")
	.dwattr $C$DW$779, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$779, DW_AT_bit_size(0x01)
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$780, DW_AT_name("XCEH7")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_XCEH7")
	.dwattr $C$DW$780, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$780, DW_AT_bit_size(0x01)
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$781, DW_AT_name("XCEH8")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_XCEH8")
	.dwattr $C$DW$781, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$781, DW_AT_bit_size(0x01)
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$782, DW_AT_name("XCEH9")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_XCEH9")
	.dwattr $C$DW$782, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$782, DW_AT_bit_size(0x01)
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$783, DW_AT_name("XCEH10")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_XCEH10")
	.dwattr $C$DW$783, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$783, DW_AT_bit_size(0x01)
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$784, DW_AT_name("XCEH11")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_XCEH11")
	.dwattr $C$DW$784, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$784, DW_AT_bit_size(0x01)
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$785, DW_AT_name("XCEH12")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_XCEH12")
	.dwattr $C$DW$785, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$785, DW_AT_bit_size(0x01)
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$786, DW_AT_name("XCEH13")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_XCEH13")
	.dwattr $C$DW$786, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$786, DW_AT_bit_size(0x01)
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$787, DW_AT_name("XCEH14")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_XCEH14")
	.dwattr $C$DW$787, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$787, DW_AT_bit_size(0x01)
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$788, DW_AT_name("XCEH15")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_XCEH15")
	.dwattr $C$DW$788, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$788, DW_AT_bit_size(0x01)
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$106


$C$DW$T$107	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$107, DW_AT_name("XCERH_REG")
	.dwattr $C$DW$T$107, DW_AT_byte_size(0x01)
$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$789, DW_AT_name("all")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$790, DW_AT_name("bit")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$107


$C$DW$T$108	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$108, DW_AT_name("XCR1_BITS")
	.dwattr $C$DW$T$108, DW_AT_byte_size(0x01)
$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$791, DW_AT_name("rsvd1")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$791, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$791, DW_AT_bit_size(0x05)
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$792, DW_AT_name("XWDLEN1")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_XWDLEN1")
	.dwattr $C$DW$792, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$792, DW_AT_bit_size(0x03)
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$793, DW_AT_name("XFRLEN1")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_XFRLEN1")
	.dwattr $C$DW$793, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$793, DW_AT_bit_size(0x07)
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$794, DW_AT_name("rsvd2")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$794, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$794, DW_AT_bit_size(0x01)
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$108


$C$DW$T$109	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$109, DW_AT_name("XCR1_REG")
	.dwattr $C$DW$T$109, DW_AT_byte_size(0x01)
$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$795, DW_AT_name("all")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$796, DW_AT_name("bit")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$109


$C$DW$T$110	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$110, DW_AT_name("XCR2_BITS")
	.dwattr $C$DW$T$110, DW_AT_byte_size(0x01)
$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$797, DW_AT_name("XDATDLY")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_XDATDLY")
	.dwattr $C$DW$797, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$797, DW_AT_bit_size(0x02)
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$798, DW_AT_name("XFIG")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_XFIG")
	.dwattr $C$DW$798, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$798, DW_AT_bit_size(0x01)
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$799, DW_AT_name("XCOMPAND")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_XCOMPAND")
	.dwattr $C$DW$799, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$799, DW_AT_bit_size(0x02)
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$800, DW_AT_name("XWDLEN2")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_XWDLEN2")
	.dwattr $C$DW$800, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$800, DW_AT_bit_size(0x03)
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$801, DW_AT_name("XFRLEN2")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_XFRLEN2")
	.dwattr $C$DW$801, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$801, DW_AT_bit_size(0x07)
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$802, DW_AT_name("XPHASE")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_XPHASE")
	.dwattr $C$DW$802, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$802, DW_AT_bit_size(0x01)
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$110


$C$DW$T$111	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$111, DW_AT_name("XCR2_REG")
	.dwattr $C$DW$T$111, DW_AT_byte_size(0x01)
$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$803, DW_AT_name("all")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$804, DW_AT_name("bit")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$111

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

$C$DW$T$141	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$141, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$141, DW_AT_language(DW_LANG_C)

$C$DW$T$142	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$142, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$142, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$T$142, DW_AT_language(DW_LANG_C)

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


$C$DW$T$51	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x08)
$C$DW$805	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$805, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$51


$C$DW$T$54	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x04)
$C$DW$806	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$806, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$54

$C$DW$T$158	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$158, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$158, DW_AT_address_class(0x20)

$C$DW$807	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$11)

$C$DW$T$164	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$164, DW_AT_type(*$C$DW$807)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("Uint32")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)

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

$C$DW$808	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$808, DW_AT_name("AL")
	.dwattr $C$DW$808, DW_AT_location[DW_OP_reg0]

$C$DW$809	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$809, DW_AT_name("AH")
	.dwattr $C$DW$809, DW_AT_location[DW_OP_reg1]

$C$DW$810	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$810, DW_AT_name("PL")
	.dwattr $C$DW$810, DW_AT_location[DW_OP_reg2]

$C$DW$811	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$811, DW_AT_name("PH")
	.dwattr $C$DW$811, DW_AT_location[DW_OP_reg3]

$C$DW$812	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$812, DW_AT_name("SP")
	.dwattr $C$DW$812, DW_AT_location[DW_OP_reg20]

$C$DW$813	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$813, DW_AT_name("XT")
	.dwattr $C$DW$813, DW_AT_location[DW_OP_reg21]

$C$DW$814	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$814, DW_AT_name("T")
	.dwattr $C$DW$814, DW_AT_location[DW_OP_reg22]

$C$DW$815	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$815, DW_AT_name("ST0")
	.dwattr $C$DW$815, DW_AT_location[DW_OP_reg23]

$C$DW$816	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$816, DW_AT_name("ST1")
	.dwattr $C$DW$816, DW_AT_location[DW_OP_reg24]

$C$DW$817	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$817, DW_AT_name("PC")
	.dwattr $C$DW$817, DW_AT_location[DW_OP_reg25]

$C$DW$818	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$818, DW_AT_name("RPC")
	.dwattr $C$DW$818, DW_AT_location[DW_OP_reg26]

$C$DW$819	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$819, DW_AT_name("FP")
	.dwattr $C$DW$819, DW_AT_location[DW_OP_reg28]

$C$DW$820	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$820, DW_AT_name("DP")
	.dwattr $C$DW$820, DW_AT_location[DW_OP_reg29]

$C$DW$821	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$821, DW_AT_name("SXM")
	.dwattr $C$DW$821, DW_AT_location[DW_OP_reg30]

$C$DW$822	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$822, DW_AT_name("PM")
	.dwattr $C$DW$822, DW_AT_location[DW_OP_reg31]

$C$DW$823	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$823, DW_AT_name("OVM")
	.dwattr $C$DW$823, DW_AT_location[DW_OP_regx 0x20]

$C$DW$824	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$824, DW_AT_name("PAGE0")
	.dwattr $C$DW$824, DW_AT_location[DW_OP_regx 0x21]

$C$DW$825	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$825, DW_AT_name("AMODE")
	.dwattr $C$DW$825, DW_AT_location[DW_OP_regx 0x22]

$C$DW$826	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$826, DW_AT_name("INTM")
	.dwattr $C$DW$826, DW_AT_location[DW_OP_regx 0x23]

$C$DW$827	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$827, DW_AT_name("IFR")
	.dwattr $C$DW$827, DW_AT_location[DW_OP_regx 0x24]

$C$DW$828	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$828, DW_AT_name("IER")
	.dwattr $C$DW$828, DW_AT_location[DW_OP_regx 0x25]

$C$DW$829	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$829, DW_AT_name("V")
	.dwattr $C$DW$829, DW_AT_location[DW_OP_regx 0x26]

$C$DW$830	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$830, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$830, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$831	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$831, DW_AT_name("VOL")
	.dwattr $C$DW$831, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$832	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$832, DW_AT_name("AR0")
	.dwattr $C$DW$832, DW_AT_location[DW_OP_reg4]

$C$DW$833	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$833, DW_AT_name("XAR0")
	.dwattr $C$DW$833, DW_AT_location[DW_OP_reg5]

$C$DW$834	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$834, DW_AT_name("AR1")
	.dwattr $C$DW$834, DW_AT_location[DW_OP_reg6]

$C$DW$835	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$835, DW_AT_name("XAR1")
	.dwattr $C$DW$835, DW_AT_location[DW_OP_reg7]

$C$DW$836	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$836, DW_AT_name("AR2")
	.dwattr $C$DW$836, DW_AT_location[DW_OP_reg8]

$C$DW$837	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$837, DW_AT_name("XAR2")
	.dwattr $C$DW$837, DW_AT_location[DW_OP_reg9]

$C$DW$838	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$838, DW_AT_name("AR3")
	.dwattr $C$DW$838, DW_AT_location[DW_OP_reg10]

$C$DW$839	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$839, DW_AT_name("XAR3")
	.dwattr $C$DW$839, DW_AT_location[DW_OP_reg11]

$C$DW$840	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$840, DW_AT_name("AR4")
	.dwattr $C$DW$840, DW_AT_location[DW_OP_reg12]

$C$DW$841	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$841, DW_AT_name("XAR4")
	.dwattr $C$DW$841, DW_AT_location[DW_OP_reg13]

$C$DW$842	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$842, DW_AT_name("AR5")
	.dwattr $C$DW$842, DW_AT_location[DW_OP_reg14]

$C$DW$843	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$843, DW_AT_name("XAR5")
	.dwattr $C$DW$843, DW_AT_location[DW_OP_reg15]

$C$DW$844	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$844, DW_AT_name("AR6")
	.dwattr $C$DW$844, DW_AT_location[DW_OP_reg16]

$C$DW$845	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$845, DW_AT_name("XAR6")
	.dwattr $C$DW$845, DW_AT_location[DW_OP_reg17]

$C$DW$846	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$846, DW_AT_name("AR7")
	.dwattr $C$DW$846, DW_AT_location[DW_OP_reg18]

$C$DW$847	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$847, DW_AT_name("XAR7")
	.dwattr $C$DW$847, DW_AT_location[DW_OP_reg19]

$C$DW$848	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$848, DW_AT_name("R0HL")
	.dwattr $C$DW$848, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$849	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$849, DW_AT_name("R0H")
	.dwattr $C$DW$849, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$850	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$850, DW_AT_name("R1HL")
	.dwattr $C$DW$850, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$851	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$851, DW_AT_name("R1H")
	.dwattr $C$DW$851, DW_AT_location[DW_OP_regx 0x30]

$C$DW$852	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$852, DW_AT_name("R2HL")
	.dwattr $C$DW$852, DW_AT_location[DW_OP_regx 0x33]

$C$DW$853	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$853, DW_AT_name("R2H")
	.dwattr $C$DW$853, DW_AT_location[DW_OP_regx 0x34]

$C$DW$854	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$854, DW_AT_name("R3HL")
	.dwattr $C$DW$854, DW_AT_location[DW_OP_regx 0x37]

$C$DW$855	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$855, DW_AT_name("R3H")
	.dwattr $C$DW$855, DW_AT_location[DW_OP_regx 0x38]

$C$DW$856	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$856, DW_AT_name("R4HL")
	.dwattr $C$DW$856, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$857	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$857, DW_AT_name("R4H")
	.dwattr $C$DW$857, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$858	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$858, DW_AT_name("R5HL")
	.dwattr $C$DW$858, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$859	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$859, DW_AT_name("R5H")
	.dwattr $C$DW$859, DW_AT_location[DW_OP_regx 0x40]

$C$DW$860	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$860, DW_AT_name("R6HL")
	.dwattr $C$DW$860, DW_AT_location[DW_OP_regx 0x43]

$C$DW$861	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$861, DW_AT_name("R6H")
	.dwattr $C$DW$861, DW_AT_location[DW_OP_regx 0x44]

$C$DW$862	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$862, DW_AT_name("R7HL")
	.dwattr $C$DW$862, DW_AT_location[DW_OP_regx 0x47]

$C$DW$863	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$863, DW_AT_name("R7H")
	.dwattr $C$DW$863, DW_AT_location[DW_OP_regx 0x48]

$C$DW$864	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$864, DW_AT_name("RBL")
	.dwattr $C$DW$864, DW_AT_location[DW_OP_regx 0x49]

$C$DW$865	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$865, DW_AT_name("RB")
	.dwattr $C$DW$865, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$866	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$866, DW_AT_name("STFL")
	.dwattr $C$DW$866, DW_AT_location[DW_OP_regx 0x27]

$C$DW$867	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$867, DW_AT_name("STF")
	.dwattr $C$DW$867, DW_AT_location[DW_OP_regx 0x28]

$C$DW$868	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$868, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$868, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

