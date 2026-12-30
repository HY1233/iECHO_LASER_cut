;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$36)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("convert")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_convert")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$39)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$32)

	.dwendtag $C$DW$3

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("bLineWangZhen")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_bLineWangZhen")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("DirectionCommandA")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_DirectionCommandA")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$47)

	.dwendtag $C$DW$7


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
	.dwendtag $C$DW$9


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("DirectionCommand")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_DirectionCommand")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$47)

	.dwendtag $C$DW$10

	.global	_QueueP
_QueueP:	.usect	".ebss",2,1,1
$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("QueueP")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_QueueP")
	.dwattr $C$DW$12, DW_AT_location[DW_OP_addr _QueueP]
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$12, DW_AT_external

$C$DW$13	.dwtag  DW_TAG_variable
	.dwattr $C$DW$13, DW_AT_name("MotionDistance")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_MotionDistance")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("fabs")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_fabs")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$14

$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("MotionTime")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_MotionTime")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external

	.global	_QueueBlock
_QueueBlock:	.usect	"QueueBlock_Ram",4006,1,1
$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("QueueBlock")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_QueueBlock")
	.dwattr $C$DW$17, DW_AT_location[DW_OP_addr _QueueBlock]
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$17, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/wyj_Queue.if F:/iECHO_LASER_cut/realease/wyj_Queue.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\505402 
	.sect	".text"
	.clink
	.global	_Queue_init

$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("Queue_init")
	.dwattr $C$DW$18, DW_AT_low_pc(_Queue_init)
	.dwattr $C$DW$18, DW_AT_high_pc(0x00)
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_Queue_init")
	.dwattr $C$DW$18, DW_AT_external
	.dwattr $C$DW$18, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$18, DW_AT_TI_begin_line(0x31)
	.dwattr $C$DW$18, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$18, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 50,column 1,is_stmt,address _Queue_init,isa 0

	.dwfde $C$DW$CIE, _Queue_init
;----------------------------------------------------------------------
;  49 | void Queue_init(void)                                                  
;  51 | int i;                                                                 
;  52 | struct command_regs* Temp;                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Queue_init                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Queue_init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _i
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("i")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg0]

;* AR4   assigned to _Temp
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("Temp")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_Temp")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 54,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  54 | QueueBlock.nLength=Qsize;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        MOV       @_QueueBlock+4004,#400 ; [CPU_] |54| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 55,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  55 | QueueBlock.pHead = (struct command_regs *)QueueBlock.com_queue;        
;----------------------------------------------------------------------
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |55| 
        MOVL      @_QueueBlock+4000,XAR4 ; [CPU_] |55| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 56,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  56 | QueueBlock.pEnd  = (struct command_regs *)QueueBlock.com_queue;        
;----------------------------------------------------------------------
        MOVL      @_QueueBlock+4002,XAR4 ; [CPU_] |56| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 57,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
;  57 | for(i=0;i<Qsize;i++)                                                   
;  59 | //              ClearCmd((struct command_regs*)(&QueueBlock.com_queue[i
;     | ]));                                                                   
;----------------------------------------------------------------------
        MOVB      AH,#0                 ; [CPU_] |57| 
        MOV       AL,AH                 ; [CPU_] |57| 
        CMP       AH,#400               ; [CPU_] |57| 
        B         $C$L2,GEQ             ; [CPU_] |57| 
        ; branchcc occurs ; [] |57| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 60,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | Temp=(struct command_regs *)(&QueueBlock.com_queue[i]);                
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] 
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |60| 
        MPYB      ACC,T,#10             ; [CPU_] |60| 
        ADDL      XAR4,ACC              ; [CPU_] |60| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 61,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  61 | Temp->data[0]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[0],#0          ; [CPU_] |61| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 62,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  62 | Temp->data[1]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[1],#0          ; [CPU_] |62| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 63,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | Temp->data[2]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[2],#0          ; [CPU_] |63| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 64,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  64 | Temp->data[3]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[3],#0          ; [CPU_] |64| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 65,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  65 | Temp->data[4]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[4],#0          ; [CPU_] |65| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 66,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | Temp->data[5]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[5],#0          ; [CPU_] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 67,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | Temp->data[6]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[6],#0          ; [CPU_] |67| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 68,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  68 | Temp->data[7]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[7],#0          ; [CPU_] |68| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 57,column 18,is_stmt,isa 0
        MOV       AL,T                  ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |57| 
        MOV       T,AL                  ; [CPU_] |57| 
        CMP       T,#400                ; [CPU_] |57| 
        B         $C$L1,LT              ; [CPU_] |57| 
        ; branchcc occurs ; [] |57| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 70,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  70 | QueueBlock.nLength = 0; //sizeof(struct command_regs);                 
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        MOV       @_QueueBlock+4004,#0  ; [CPU_] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 71,column 1,is_stmt,isa 0
$C$DW$21	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$21, DW_AT_low_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$18, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$18, DW_AT_TI_end_line(0x47)
	.dwattr $C$DW$18, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$18

	.sect	".text"
	.clink
	.global	_GetQueueLength

$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("GetQueueLength")
	.dwattr $C$DW$22, DW_AT_low_pc(_GetQueueLength)
	.dwattr $C$DW$22, DW_AT_high_pc(0x00)
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_GetQueueLength")
	.dwattr $C$DW$22, DW_AT_external
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$22, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$22, DW_AT_TI_begin_line(0x4a)
	.dwattr $C$DW$22, DW_AT_TI_begin_column(0x08)
	.dwattr $C$DW$22, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 75,column 1,is_stmt,address _GetQueueLength,isa 0

	.dwfde $C$DW$CIE, _GetQueueLength
;----------------------------------------------------------------------
;  74 | int_16 GetQueueLength()                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetQueueLength               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetQueueLength:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 76,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  76 | return QueueBlock.nLength;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        MOV       AL,@_QueueBlock+4004  ; [CPU_] |76| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 77,column 1,is_stmt,isa 0
$C$DW$23	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$23, DW_AT_low_pc(0x00)
	.dwattr $C$DW$23, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$22, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$22, DW_AT_TI_end_line(0x4d)
	.dwattr $C$DW$22, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$22

	.sect	".text"
	.clink
	.global	_MovepEnd

$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("MovepEnd")
	.dwattr $C$DW$24, DW_AT_low_pc(_MovepEnd)
	.dwattr $C$DW$24, DW_AT_high_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_MovepEnd")
	.dwattr $C$DW$24, DW_AT_external
	.dwattr $C$DW$24, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$24, DW_AT_TI_begin_line(0x4f)
	.dwattr $C$DW$24, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$24, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 80,column 1,is_stmt,address _MovepEnd,isa 0

	.dwfde $C$DW$CIE, _MovepEnd
;----------------------------------------------------------------------
;  79 | void MovepEnd(void)                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MovepEnd                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MovepEnd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 81,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  81 | if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.
;     | com_queue+(Qsize-1)*sizeof(struct command_regs)))                      
;  82 |   QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;         
;  83 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_QueueBlock+3990 ; [CPU_U] |81| 
        MOVW      DP,#_QueueBlock+4002  ; [CPU_U] 
        MOVL      ACC,XAR4              ; [CPU_] |81| 
        CMPL      ACC,@_QueueBlock+4002 ; [CPU_] |81| 
        B         $C$L3,LOS             ; [CPU_] |81| 
        ; branchcc occurs ; [] |81| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 84,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  84 | QueueBlock.pEnd++;                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |84| 
        ADDL      @_QueueBlock+4002,ACC ; [CPU_] |84| 
        B         $C$L4,UNC             ; [CPU_] |84| 
        ; branch occurs ; [] |84| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 82,column 4,is_stmt,isa 0
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |82| 
        MOVL      @_QueueBlock+4002,XAR4 ; [CPU_] |82| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 85,column 1,is_stmt,isa 0
$C$DW$25	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$25, DW_AT_low_pc(0x00)
	.dwattr $C$DW$25, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$24, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$24, DW_AT_TI_end_line(0x55)
	.dwattr $C$DW$24, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$24

	.sect	"RamFuncs"
	.clink
	.global	_GetpHead

$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("GetpHead")
	.dwattr $C$DW$26, DW_AT_low_pc(_GetpHead)
	.dwattr $C$DW$26, DW_AT_high_pc(0x00)
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_GetpHead")
	.dwattr $C$DW$26, DW_AT_external
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$26, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$26, DW_AT_TI_begin_line(0x57)
	.dwattr $C$DW$26, DW_AT_TI_begin_column(0x16)
	.dwattr $C$DW$26, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 88,column 1,is_stmt,address _GetpHead,isa 0

	.dwfde $C$DW$CIE, _GetpHead
;----------------------------------------------------------------------
;  87 | struct command_regs* GetpHead(void)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetpHead                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetpHead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 89,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | return QueueBlock.pHead;                                               
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4000  ; [CPU_U] 
        MOVL      XAR4,@_QueueBlock+4000 ; [CPU_] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 90,column 1,is_stmt,isa 0
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$26, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$26, DW_AT_TI_end_line(0x5a)
	.dwattr $C$DW$26, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$26

	.sect	".text"
	.clink
	.global	_RestorepHead

$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("RestorepHead")
	.dwattr $C$DW$28, DW_AT_low_pc(_RestorepHead)
	.dwattr $C$DW$28, DW_AT_high_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_RestorepHead")
	.dwattr $C$DW$28, DW_AT_external
	.dwattr $C$DW$28, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$28, DW_AT_TI_begin_line(0x5b)
	.dwattr $C$DW$28, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$28, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 92,column 1,is_stmt,address _RestorepHead,isa 0

	.dwfde $C$DW$CIE, _RestorepHead
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_name("p")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg12]

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_name("len")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  91 | void RestorepHead(struct command_regs* p,int len)                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _RestorepHead                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_RestorepHead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _p
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("p")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg12]

;* AL    assigned to _len
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("len")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 93,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | QueueBlock.pHead = p;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4000  ; [CPU_U] 
        MOVL      @_QueueBlock+4000,XAR4 ; [CPU_] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 94,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  94 | QueueBlock.nLength = len;                                              
;----------------------------------------------------------------------
        MOV       @_QueueBlock+4004,AL  ; [CPU_] |94| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 95,column 1,is_stmt,isa 0
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$28, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$28, DW_AT_TI_end_line(0x5f)
	.dwattr $C$DW$28, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$28

	.sect	".text"
	.clink
	.global	_WriteInA

$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("WriteInA")
	.dwattr $C$DW$34, DW_AT_low_pc(_WriteInA)
	.dwattr $C$DW$34, DW_AT_high_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_WriteInA")
	.dwattr $C$DW$34, DW_AT_external
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$34, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$34, DW_AT_TI_begin_line(0x64)
	.dwattr $C$DW$34, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$34, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 101,column 1,is_stmt,address _WriteInA,isa 0

	.dwfde $C$DW$CIE, _WriteInA
$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_name("word1")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 100 | bool WriteInA(struct command_regs1 *word1)  // only use in interrupt   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteInA                     FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 10 Auto,  0 SOE     *
;***************************************************************

_WriteInA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("word")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 102 | int_16 length;                                                         
; 103 | struct command_regs word;                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 104,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | convert(word1,&word);                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |104| 
        SUBB      XAR5,#10              ; [CPU_U] |104| 
        MOVZ      AR5,AR5               ; [CPU_] |104| 
$C$DW$37	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$37, DW_AT_low_pc(0x00)
	.dwattr $C$DW$37, DW_AT_name("_convert")
	.dwattr $C$DW$37, DW_AT_TI_call

        LCR       #_convert             ; [CPU_] |104| 
        ; call occurs [#_convert] ; [] |104| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | word.data[7] = 0;       // bEnKiReal;   // ¥Ê»Î‘ –Ìµ∂÷«ƒ‹±Í÷æ, µ∂÷«ƒ‹”√
;     |                                                                        
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | length= QueueBlock.nLength;     // GetQueueLength();                   
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        CMP       @_QueueBlock+4004,#398 ; [CPU_] |107| 
        B         $C$L5,LEQ             ; [CPU_] |107| 
        ; branchcc occurs ; [] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 108,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | if(length>Qsize-2)      return 0;       //≤ªƒ‹–¥,∑µªÿ ß∞‹              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |108| 
        B         $C$L8,UNC             ; [CPU_] |108| 
        ; branch occurs ; [] |108| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 109,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | QueueBlock.nLength++;                                                  
;----------------------------------------------------------------------
        INC       @_QueueBlock+4004     ; [CPU_] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | *(QueueBlock.pEnd) = word;                                             
; 111 | //MovepEnd();                                           //“∆∂Ø÷∏’Î     
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |110| 
        MOVL      XAR4,@_QueueBlock+4002 ; [CPU_] |110| 
        SUBB      XAR5,#10              ; [CPU_U] |110| 
        MOVZ      AR7,AR5               ; [CPU_] |110| 
        RPT       #9
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.
;     | com_queue+(Qsize-1)*sizeof(struct command_regs)))                      
; 113 |   QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;         
; 114 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_QueueBlock+3990 ; [CPU_U] |112| 
        MOVL      ACC,XAR4              ; [CPU_] |112| 
        CMPL      ACC,@_QueueBlock+4002 ; [CPU_] |112| 
        B         $C$L6,LOS             ; [CPU_] |112| 
        ; branchcc occurs ; [] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 115,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | QueueBlock.pEnd++;                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |115| 
        ADDL      @_QueueBlock+4002,ACC ; [CPU_] |115| 
        B         $C$L7,UNC             ; [CPU_] |115| 
        ; branch occurs ; [] |115| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 113,column 4,is_stmt,isa 0
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |113| 
        MOVL      @_QueueBlock+4002,XAR4 ; [CPU_] |113| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 117,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | return 1;                                               //∑µªÿ≥…π¶     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |117| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 118,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$38	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$38, DW_AT_low_pc(0x00)
	.dwattr $C$DW$38, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$34, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$34, DW_AT_TI_end_line(0x76)
	.dwattr $C$DW$34, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$34

	.sect	".text"
	.clink
	.global	_WriteIn

$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("WriteIn")
	.dwattr $C$DW$39, DW_AT_low_pc(_WriteIn)
	.dwattr $C$DW$39, DW_AT_high_pc(0x00)
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_WriteIn")
	.dwattr $C$DW$39, DW_AT_external
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$39, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$39, DW_AT_TI_begin_line(0x7e)
	.dwattr $C$DW$39, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$39, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 127,column 1,is_stmt,address _WriteIn,isa 0

	.dwfde $C$DW$CIE, _WriteIn
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_name("word1")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 126 | bool WriteIn(struct command_regs1 *word1)  // only use in main         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteIn                      FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 10 Auto,  2 SOE     *
;***************************************************************

_WriteIn:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -14
;* AR1   assigned to _word1
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("word1")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg6]

;* AR6   assigned to _cpu_sr
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("cpu_sr")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg16]

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("word")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 128 | int_16 length;                                                         
; 129 | struct command_regs word;                                              
; 130 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 132,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 132 | convert(word1,&word);                                                  
; 133 | //word.data[7] = 0;     // ÷Õ¡Ù¬ˆ≥Â     // ¥Ê»Î‘ –Ìµ∂÷«ƒ‹±Í÷æ, µ∂÷«ƒ‹”√
;     |                                                                        
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |132| 
        SUBB      XAR5,#10              ; [CPU_U] |132| 
        MOVZ      AR5,AR5               ; [CPU_] |132| 
$C$DW$44	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$44, DW_AT_low_pc(0x00)
	.dwattr $C$DW$44, DW_AT_name("_convert")
	.dwattr $C$DW$44, DW_AT_TI_call

        LCR       #_convert             ; [CPU_] |132| 
        ; call occurs [#_convert] ; [] |132| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$45	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$45, DW_AT_low_pc(0x00)
	.dwattr $C$DW$45, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$45, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |134| 
        ; call occurs [#_CPU_SR_Save] ; [] |134| 
        MOVZ      AR6,AL                ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | length= QueueBlock.nLength;     // GetQueueLength();                   
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        CMP       @_QueueBlock+4004,#396 ; [CPU_] |135| 
        B         $C$L9,LEQ             ; [CPU_] |135| 
        ; branchcc occurs ; [] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 136,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | if(length>Qsize-4)      { EnableInterrupt;      return 0; }     //≤ªƒ‹–
;     | ¥,∑µªÿ ß∞‹                                                             
;----------------------------------------------------------------------
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$46, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |136| 
        ; call occurs [#_CPU_SR_Restore] ; [] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 136,column 40,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |136| 
        B         $C$L12,UNC            ; [CPU_] |136| 
        ; branch occurs ; [] |136| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 137,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | QueueBlock.nLength++;                                                  
;----------------------------------------------------------------------
        INC       @_QueueBlock+4004     ; [CPU_] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | *(QueueBlock.pEnd) = word;                                             
; 139 | //MovepEnd();                                           //“∆∂Ø÷∏’Î     
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |138| 
        MOVL      XAR4,@_QueueBlock+4002 ; [CPU_] |138| 
        SUBB      XAR5,#10              ; [CPU_U] |138| 
        MOVZ      AR7,AR5               ; [CPU_] |138| 
        RPT       #9
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 140,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.
;     | com_queue+(Qsize-1)*sizeof(struct command_regs)))                      
; 141 |   QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;         
; 142 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_QueueBlock+3990 ; [CPU_U] |140| 
        MOVL      ACC,XAR4              ; [CPU_] |140| 
        CMPL      ACC,@_QueueBlock+4002 ; [CPU_] |140| 
        B         $C$L10,LOS            ; [CPU_] |140| 
        ; branchcc occurs ; [] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 143,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 143 | QueueBlock.pEnd++;                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |143| 
        ADDL      @_QueueBlock+4002,ACC ; [CPU_] |143| 
        B         $C$L11,UNC            ; [CPU_] |143| 
        ; branch occurs ; [] |143| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 141,column 4,is_stmt,isa 0
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |141| 
        MOVL      @_QueueBlock+4002,XAR4 ; [CPU_] |141| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | MotionTime +=  word1->dt ;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVB      XAR0,#8               ; [CPU_] |144| 
        MOV32     R0H,@_MotionTime      ; [CPU_] |144| 
        MOV32     R1H,*+XAR1[AR0]       ; [CPU_] |144| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |144| 
        NOP       ; [CPU_] 
        MOV32     @_MotionTime,R0H      ; [CPU_] |144| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 145,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | MotionDistance += word1->savepps;                                      
;----------------------------------------------------------------------
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        UI16TOF32 R1H,*+XAR1[6]         ; [CPU_] |145| 
        MOV32     R0H,@_MotionDistance  ; [CPU_] |145| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |145| 
        NOP       ; [CPU_] 
        MOV32     @_MotionDistance,R0H  ; [CPU_] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |147| 
$C$DW$47	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$47, DW_AT_low_pc(0x00)
	.dwattr $C$DW$47, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$47, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |147| 
        ; call occurs [#_CPU_SR_Restore] ; [] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | return 1;                                               //∑µªÿ≥…π¶     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |148| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 149,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$48	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$48, DW_AT_low_pc(0x00)
	.dwattr $C$DW$48, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$39, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$39, DW_AT_TI_end_line(0x95)
	.dwattr $C$DW$39, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$39

	.sect	".text"
	.clink
	.global	_WriteIn_Fpga_DirectA

$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("WriteIn_Fpga_DirectA")
	.dwattr $C$DW$49, DW_AT_low_pc(_WriteIn_Fpga_DirectA)
	.dwattr $C$DW$49, DW_AT_high_pc(0x00)
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_WriteIn_Fpga_DirectA")
	.dwattr $C$DW$49, DW_AT_external
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$49, DW_AT_TI_begin_line(0x99)
	.dwattr $C$DW$49, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$49, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 154,column 1,is_stmt,address _WriteIn_Fpga_DirectA,isa 0

	.dwfde $C$DW$CIE, _WriteIn_Fpga_DirectA
$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_name("word1")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 153 | bool WriteIn_Fpga_DirectA(struct command_regs1 *word1) //only used in F
;     | pgaReadable_chk(),0---FAIL                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteIn_Fpga_DirectA         FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 26 Auto,  0 SOE     *
;***************************************************************

_WriteIn_Fpga_DirectA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#26                ; [CPU_U] 
	.dwcfi	cfa_offset, -28
;* AR5   assigned to _iRet
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("iRet")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_iRet")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg14]

$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("data")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_breg20 -16]

$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("word")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_breg20 -26]

;----------------------------------------------------------------------
; 155 | unsigned int data[16];                                                 
; 156 | int iRet;                                                              
; 157 | struct command_regs word;                                              
; 159 | //ESTOP0;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 161,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | for(iRet = 0; iRet < 16; iRet++)                                       
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |161| 
        MOV       AL,AR5                ; [CPU_] |161| 
        CMPB      AL,#16                ; [CPU_] |161| 
        B         $C$L14,GEQ            ; [CPU_] |161| 
        ; branchcc occurs ; [] |161| 
        SETC      SXM                   ; [CPU_] 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 163,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | data[iRet] = 0;                                                        
;----------------------------------------------------------------------
        MOVZ      AR6,SP                ; [CPU_] |163| 
        SUBB      XAR6,#16              ; [CPU_U] |163| 
        MOVU      ACC,AR6               ; [CPU_] |163| 
        ADD       ACC,AR5               ; [CPU_] |163| 
        MOVL      XAR6,ACC              ; [CPU_] |163| 
        MOV       *+XAR6[0],#0          ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 161,column 27,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |161| 
        MOV       AL,AR5                ; [CPU_] |161| 
        CMPB      AL,#16                ; [CPU_] |161| 
        B         $C$L13,LT             ; [CPU_] |161| 
        ; branchcc occurs ; [] |161| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 165,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | convert(word1,&word);                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |165| 
        SUBB      XAR5,#26              ; [CPU_U] |165| 
        MOVZ      AR5,AR5               ; [CPU_] |165| 
$C$DW$54	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$54, DW_AT_low_pc(0x00)
	.dwattr $C$DW$54, DW_AT_name("_convert")
	.dwattr $C$DW$54, DW_AT_TI_call

        LCR       #_convert             ; [CPU_] |165| 
        ; call occurs [#_convert] ; [] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 166,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | for(iRet = 0; iRet < 7; iRet++)                                        
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |166| 
        MOV       AL,AR5                ; [CPU_] |166| 
        CMPB      AL,#7                 ; [CPU_] |166| 
        B         $C$L16,GEQ            ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
        SETC      SXM                   ; [CPU_] 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 168,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 168 | data[iRet] = word.data[iRet];                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |168| 
        SUBB      XAR4,#26              ; [CPU_U] |168| 
        MOVZ      AR7,AR4               ; [CPU_] |168| 
        MOVZ      AR4,SP                ; [CPU_] |168| 
        MOVL      ACC,XAR7              ; [CPU_] |168| 
        SUBB      XAR4,#16              ; [CPU_U] |168| 
        ADD       ACC,AR5               ; [CPU_] |168| 
        MOVL      XAR7,ACC              ; [CPU_] |168| 
        MOVU      ACC,AR4               ; [CPU_] |168| 
        ADD       ACC,AR5               ; [CPU_] |168| 
        MOVL      XAR4,ACC              ; [CPU_] |168| 
        MOV       AL,*XAR7              ; [CPU_] |168| 
        MOV       *+XAR4[0],AL          ; [CPU_] |168| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 166,column 26,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |166| 
        MOV       AL,AR5                ; [CPU_] |166| 
        CMPB      AL,#7                 ; [CPU_] |166| 
        B         $C$L15,LT             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 171,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | iRet = DirectionCommandA(data);   //only use in interrupt,0---FAIL     
; 173 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |171| 
        SUBB      XAR4,#16              ; [CPU_U] |171| 
        MOVZ      AR4,AR4               ; [CPU_] |171| 
$C$DW$55	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$55, DW_AT_low_pc(0x00)
	.dwattr $C$DW$55, DW_AT_name("_DirectionCommandA")
	.dwattr $C$DW$55, DW_AT_TI_call

        LCR       #_DirectionCommandA   ; [CPU_] |171| 
        ; call occurs [#_DirectionCommandA] ; [] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 174,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 174 | return iRet;                                            //∑µªÿ≥…π¶     
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 175,column 1,is_stmt,isa 0
        SUBB      SP,#26                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$56	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$56, DW_AT_low_pc(0x00)
	.dwattr $C$DW$56, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$49, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$49, DW_AT_TI_end_line(0xaf)
	.dwattr $C$DW$49, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$49

	.sect	".text"
	.clink
	.global	_WriteIn_Fpga_Direct

$C$DW$57	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$57, DW_AT_name("WriteIn_Fpga_Direct")
	.dwattr $C$DW$57, DW_AT_low_pc(_WriteIn_Fpga_Direct)
	.dwattr $C$DW$57, DW_AT_high_pc(0x00)
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_WriteIn_Fpga_Direct")
	.dwattr $C$DW$57, DW_AT_external
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$57, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$57, DW_AT_TI_begin_line(0xb2)
	.dwattr $C$DW$57, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$57, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 179,column 1,is_stmt,address _WriteIn_Fpga_Direct,isa 0

	.dwfde $C$DW$CIE, _WriteIn_Fpga_Direct
$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_name("word1")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$58, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 178 | bool WriteIn_Fpga_Direct(struct command_regs1 *word1) // ∑µªÿ 0, 1,  on
;     | ly used in WriteFpgaCmd                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteIn_Fpga_Direct          FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 26 Auto,  4 SOE     *
;***************************************************************

_WriteIn_Fpga_Direct:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#26                ; [CPU_U] 
	.dwcfi	cfa_offset, -32
;* AR2   assigned to _word1
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("word1")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_word1")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$59, DW_AT_location[DW_OP_reg8]

;* AR4   assigned to _iRet
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("iRet")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_iRet")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg12]

;* AR1   assigned to _cpu_sr
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("cpu_sr")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg6]

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("data")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_breg20 -16]

$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("word")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_breg20 -26]

;----------------------------------------------------------------------
; 180 | unsigned int data[16];                                                 
; 181 | int iRet;                                                              
; 182 | struct command_regs word;                                              
; 183 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |179| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 185,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | for(iRet = 0; iRet < 16; iRet++)                                       
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |185| 
        MOV       AL,AR4                ; [CPU_] |185| 
        CMPB      AL,#16                ; [CPU_] |185| 
        B         $C$L18,GEQ            ; [CPU_] |185| 
        ; branchcc occurs ; [] |185| 
        SETC      SXM                   ; [CPU_] 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 187,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | data[iRet] = 0;                                                        
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |187| 
        SUBB      XAR5,#16              ; [CPU_U] |187| 
        MOVU      ACC,AR5               ; [CPU_] |187| 
        ADD       ACC,AR4               ; [CPU_] |187| 
        MOVL      XAR5,ACC              ; [CPU_] |187| 
        MOV       *+XAR5[0],#0          ; [CPU_] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 185,column 27,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |185| 
        MOV       AL,AR4                ; [CPU_] |185| 
        CMPB      AL,#16                ; [CPU_] |185| 
        B         $C$L17,LT             ; [CPU_] |185| 
        ; branchcc occurs ; [] |185| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 189,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$64	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$64, DW_AT_low_pc(0x00)
	.dwattr $C$DW$64, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$64, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |189| 
        ; call occurs [#_CPU_SR_Save] ; [] |189| 
        MOVZ      AR1,AL                ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | convert(word1,&word);                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |190| 
        MOVL      XAR4,XAR2             ; [CPU_] |190| 
        SUBB      XAR5,#26              ; [CPU_U] |190| 
        MOVZ      AR5,AR5               ; [CPU_] |190| 
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("_convert")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #_convert             ; [CPU_] |190| 
        ; call occurs [#_convert] ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 191,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | for(iRet = 0; iRet < 7; iRet++)                                        
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |191| 
        MOV       AL,AR4                ; [CPU_] |191| 
        CMPB      AL,#7                 ; [CPU_] |191| 
        B         $C$L20,GEQ            ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
        SETC      SXM                   ; [CPU_] 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 193,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | data[iRet] = word.data[iRet];                                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |193| 
        SUBB      XAR5,#26              ; [CPU_U] |193| 
        MOVZ      AR7,AR5               ; [CPU_] |193| 
        MOVZ      AR5,SP                ; [CPU_] |193| 
        MOVL      ACC,XAR7              ; [CPU_] |193| 
        SUBB      XAR5,#16              ; [CPU_U] |193| 
        ADD       ACC,AR4               ; [CPU_] |193| 
        MOVL      XAR7,ACC              ; [CPU_] |193| 
        MOVU      ACC,AR5               ; [CPU_] |193| 
        ADD       ACC,AR4               ; [CPU_] |193| 
        MOVL      XAR5,ACC              ; [CPU_] |193| 
        MOV       AL,*XAR7              ; [CPU_] |193| 
        MOV       *+XAR5[0],AL          ; [CPU_] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 191,column 26,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |191| 
        MOV       AL,AR4                ; [CPU_] |191| 
        CMPB      AL,#7                 ; [CPU_] |191| 
        B         $C$L19,LT             ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 195,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 195 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |195| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |195| 
        ; call occurs [#_CPU_SR_Restore] ; [] |195| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 197,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 197 | iRet = DirectionCommand(data); //0--FAIL , ª·πÿ÷–∂œ                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |197| 
        SUBB      XAR4,#16              ; [CPU_U] |197| 
        MOVZ      AR4,AR4               ; [CPU_] |197| 
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_DirectionCommand")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_DirectionCommand    ; [CPU_] |197| 
        ; call occurs [#_DirectionCommand] ; [] |197| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 199,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | return iRet;                                            //∑µªÿ≥…π¶     
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 200,column 1,is_stmt,isa 0
        SUBB      SP,#26                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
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
	.dwattr $C$DW$57, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$57, DW_AT_TI_end_line(0xc8)
	.dwattr $C$DW$57, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$57

	.sect	"RamFuncs"
	.clink
	.global	_MoveQueueP

$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("MoveQueueP")
	.dwattr $C$DW$69, DW_AT_low_pc(_MoveQueueP)
	.dwattr $C$DW$69, DW_AT_high_pc(0x00)
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_MoveQueueP")
	.dwattr $C$DW$69, DW_AT_external
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$69, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$69, DW_AT_TI_begin_line(0xce)
	.dwattr $C$DW$69, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$69, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 207,column 1,is_stmt,address _MoveQueueP,isa 0

	.dwfde $C$DW$CIE, _MoveQueueP
;----------------------------------------------------------------------
; 206 | bool MoveQueueP(void) //  “∆ ∂Ø ÷∏ ’Î                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MoveQueueP                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_MoveQueueP:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 208,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | if(QueueP == QueueBlock.pEnd) return 0;                                
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4002  ; [CPU_U] 
        MOVL      ACC,@_QueueBlock+4002 ; [CPU_] |208| 
        MOVW      DP,#_QueueP           ; [CPU_U] 
        CMPL      ACC,@_QueueP          ; [CPU_] |208| 
        B         $C$L21,NEQ            ; [CPU_] |208| 
        ; branchcc occurs ; [] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 208,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | //“∆∂Ø÷∏’Î                                                             
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |208| 
        B         $C$L24,UNC            ; [CPU_] |208| 
        ; branch occurs ; [] |208| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | if(QueueP >= &QueueBlock.com_queue[Qsize-1]) //(QueueBlock.com_queue+(Q
;     | size-1)*sizeof(struct command_regs)))                                  
; 211 |   QueueP = (struct command_regs *)QueueBlock.com_queue;                
; 212 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_QueueBlock+3990 ; [CPU_U] |210| 
        MOVL      ACC,XAR4              ; [CPU_] |210| 
        CMPL      ACC,@_QueueP          ; [CPU_] |210| 
        B         $C$L22,LOS            ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 213,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | QueueP++;        //“∆∂Ø÷∏’Î                                            
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |213| 
        ADDL      @_QueueP,ACC          ; [CPU_] |213| 
        B         $C$L23,UNC            ; [CPU_] |213| 
        ; branch occurs ; [] |213| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 211,column 4,is_stmt,isa 0
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |211| 
        MOVL      @_QueueP,XAR4         ; [CPU_] |211| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | return 1;                                       //∑µªÿ≥…π¶             
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |214| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 216,column 1,is_stmt,isa 0
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$69, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$69, DW_AT_TI_end_line(0xd8)
	.dwattr $C$DW$69, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$69

	.sect	".text"
	.clink
	.global	_ReadOut

$C$DW$71	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$71, DW_AT_name("ReadOut")
	.dwattr $C$DW$71, DW_AT_low_pc(_ReadOut)
	.dwattr $C$DW$71, DW_AT_high_pc(0x00)
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_ReadOut")
	.dwattr $C$DW$71, DW_AT_external
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$71, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$71, DW_AT_TI_begin_line(0xdc)
	.dwattr $C$DW$71, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$71, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 221,column 1,is_stmt,address _ReadOut,isa 0

	.dwfde $C$DW$CIE, _ReadOut
$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_name("word")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 220 | bool ReadOut(struct command_regs* word)                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadOut                      FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadOut:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _word
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("word")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 222 | //CPU_SR_ALLOC();                                                      
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 224,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | if(QueueBlock.pEnd == QueueBlock.pHead)                                
; 226 |         QueueBlock.nLength = 0;                                        
; 227 |         if(fabs(MotionTime) < 0.001)                                   
; 228 |                 MotionTime = 0.0;                                      
; 229 |     if(MotionDistance != 0.0)                                          
; 230 |         MotionDistance = 0.0;  // ÷Õ¡Ù¬ˆ≥Â                             
; 231 |         if(MotionTime != 0.0)                                          
; 232 |                 MotionTime = 0.0;       //«Â0                          
; 233 |         return 0;       //Œﬁ ˝æ›,∑µªÿ ß∞‹                              
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4000  ; [CPU_U] 
        MOVL      ACC,@_QueueBlock+4000 ; [CPU_] |224| 
        CMPL      ACC,@_QueueBlock+4002 ; [CPU_] |224| 
        B         $C$L28,EQ             ; [CPU_] |224| 
        ; branchcc occurs ; [] |224| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | *word = *(QueueBlock.pHead);   //»°÷∏’Î                                
;----------------------------------------------------------------------
        MOVL      XAR7,@_QueueBlock+4000 ; [CPU_] |235| 
        MOVL      XAR5,XAR4             ; [CPU_] |235| 
        RPT       #9
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | if(word->data[0] == 0xFFFF ){                                          
; 237 |         //ESTOP0;                                                      
;----------------------------------------------------------------------
        MOVZ      AR6,*+XAR4[0]         ; [CPU_] |236| 
        MOVL      XAR4,#65535           ; [CPU_U] |236| 
        MOVL      ACC,XAR4              ; [CPU_] |236| 
        CMPL      ACC,XAR6              ; [CPU_] |236| 
        B         $C$L25,NEQ            ; [CPU_] |236| 
        ; branchcc occurs ; [] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 238,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | bLineWangZhen = 0;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_bLineWangZhen    ; [CPU_U] 
        MOV       @_bLineWangZhen,#0    ; [CPU_] |238| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 240,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 240 | QueueBlock.nLength--;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4004  ; [CPU_U] 
        DEC       @_QueueBlock+4004     ; [CPU_] |240| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 241,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | MotionTime -= QueueBlock.pHead->dt; //MotionDistance -= QueueBlock.pHea
;     | d->data[7];      // –Ë—È÷§ dtat[7] = savepps //  ±º‰º∞÷Õ¡Ù¬ˆ≥Â         
; 242 | //PenDown_Distance += QueueBlock.pHead->data[7];                       
; 243 | //“∆∂Ø÷∏’Î                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |241| 
        ADDL      ACC,@_QueueBlock+4000 ; [CPU_] |241| 
        MOVL      XAR4,ACC              ; [CPU_] |241| 
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOV32     R0H,@_MotionTime      ; [CPU_] |241| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |241| 
        SUBF32    R0H,R0H,R1H           ; [CPU_] |241| 
        NOP       ; [CPU_] 
        MOV32     @_MotionTime,R0H      ; [CPU_] |241| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 244,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | if(QueueBlock.pHead>=&QueueBlock.com_queue[Qsize-1]) //(QueueBlock.com_
;     | queue+(Qsize-1)*sizeof(struct command_regs)))                          
; 245 |   QueueBlock.pHead=(struct command_regs *)QueueBlock.com_queue;        
; 246 | else                                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4000  ; [CPU_U] 
        MOVL      XAR4,#_QueueBlock+3990 ; [CPU_U] |244| 
        MOVL      ACC,XAR4              ; [CPU_] |244| 
        CMPL      ACC,@_QueueBlock+4000 ; [CPU_] |244| 
        B         $C$L26,LOS            ; [CPU_] |244| 
        ; branchcc occurs ; [] |244| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 247,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | QueueBlock.pHead++;      //“∆∂Ø÷∏’Î                                    
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |247| 
        ADDL      @_QueueBlock+4000,ACC ; [CPU_] |247| 
        B         $C$L27,UNC            ; [CPU_] |247| 
        ; branch occurs ; [] |247| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 245,column 4,is_stmt,isa 0
        MOVL      XAR4,#_QueueBlock     ; [CPU_U] |245| 
        MOVL      @_QueueBlock+4000,XAR4 ; [CPU_] |245| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | return 1;                                       //∑µªÿ≥…π¶             
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |248| 
        B         $C$L32,UNC            ; [CPU_] |248| 
        ; branch occurs ; [] |248| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 226,column 3,is_stmt,isa 0
        MOV       @_QueueBlock+4004,#0  ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 227,column 3,is_stmt,isa 0
        MOVIZ     R1H,#14979            ; [CPU_] |227| 
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOV32     R0H,@_MotionTime      ; [CPU_] |227| 
        MOVXI     R1H,#4719             ; [CPU_] |227| 
        ABSF32    R0H,R0H               ; [CPU_] |227| 
        CMPF32    R0H,R1H               ; [CPU_] |227| 
        MOVST0    ZF, NF                ; [CPU_] |227| 
        B         $C$L29,GEQ            ; [CPU_] |227| 
        ; branchcc occurs ; [] |227| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 228,column 4,is_stmt,isa 0
        ZERO      R0H                   ; [CPU_] |228| 
        MOV32     @_MotionTime,R0H      ; [CPU_] |228| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 229,column 6,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOV32     R0H,@_MotionDistance  ; [CPU_] |229| 
        CMPF32    R0H,#0                ; [CPU_] |229| 
        MOVST0    ZF, NF                ; [CPU_] |229| 
        B         $C$L30,EQ             ; [CPU_] |229| 
        ; branchcc occurs ; [] |229| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 230,column 7,is_stmt,isa 0
        ZERO      R0H                   ; [CPU_] |230| 
        MOV32     @_MotionDistance,R0H  ; [CPU_] |230| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 231,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOV32     R0H,@_MotionTime      ; [CPU_] |231| 
        CMPF32    R0H,#0                ; [CPU_] |231| 
        MOVST0    ZF, NF                ; [CPU_] |231| 
        B         $C$L31,EQ             ; [CPU_] |231| 
        ; branchcc occurs ; [] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 232,column 4,is_stmt,isa 0
        ZERO      R0H                   ; [CPU_] |232| 
        MOV32     @_MotionTime,R0H      ; [CPU_] |232| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 233,column 3,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |233| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 249,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$71, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$71, DW_AT_TI_end_line(0xf9)
	.dwattr $C$DW$71, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$71

	.sect	"RamFuncs"
	.clink
	.global	_IsEmpty

$C$DW$75	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$75, DW_AT_name("IsEmpty")
	.dwattr $C$DW$75, DW_AT_low_pc(_IsEmpty)
	.dwattr $C$DW$75, DW_AT_high_pc(0x00)
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_IsEmpty")
	.dwattr $C$DW$75, DW_AT_external
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$75, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$75, DW_AT_TI_begin_line(0xfc)
	.dwattr $C$DW$75, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$75, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 253,column 1,is_stmt,address _IsEmpty,isa 0

	.dwfde $C$DW$CIE, _IsEmpty
;----------------------------------------------------------------------
; 252 | bool IsEmpty(void)                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsEmpty                      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsEmpty:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 254,column 42,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | if(QueueBlock.pEnd == QueueBlock.pHead) return 1;       //             
; 255 | else
;     |  return 0;                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_QueueBlock+4000  ; [CPU_U] 
        MOVL      ACC,@_QueueBlock+4000 ; [CPU_] |254| 
        MOVB      XAR6,#0               ; [CPU_] |254| 
        CMPL      ACC,@_QueueBlock+4002 ; [CPU_] |254| 
        B         $C$L33,NEQ            ; [CPU_] |254| 
        ; branchcc occurs ; [] |254| 
        MOVB      XAR6,#1               ; [CPU_] |254| 
$C$L33:    
        MOV       AL,AR6                ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 256,column 1,is_stmt,isa 0
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$75, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$75, DW_AT_TI_end_line(0x100)
	.dwattr $C$DW$75, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$75

	.sect	".text"
	.clink
	.global	_ClearCmd2

$C$DW$77	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$77, DW_AT_name("ClearCmd2")
	.dwattr $C$DW$77, DW_AT_low_pc(_ClearCmd2)
	.dwattr $C$DW$77, DW_AT_high_pc(0x00)
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_ClearCmd2")
	.dwattr $C$DW$77, DW_AT_external
	.dwattr $C$DW$77, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$77, DW_AT_TI_begin_line(0x103)
	.dwattr $C$DW$77, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$77, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 260,column 1,is_stmt,address _ClearCmd2,isa 0

	.dwfde $C$DW$CIE, _ClearCmd2
$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("word")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 259 | void ClearCmd2(struct command_regs1 *word)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearCmd2                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearCmd2:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _word
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("word")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | word->CmdorOther.all= 0 ;                                              
;----------------------------------------------------------------------
        MOV       *+XAR4[0],#0          ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | word->data1.all = 0L;                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |262| 
        MOVL      *+XAR4[2],ACC         ; [CPU_] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | word->data2.all = 0L;                                                  
;----------------------------------------------------------------------
        MOVL      *+XAR4[4],ACC         ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 264,column 1,is_stmt,isa 0
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$77, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$77, DW_AT_TI_end_line(0x108)
	.dwattr $C$DW$77, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$77

	.sect	".text"
	.clink
	.global	_ClearCmd

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("ClearCmd")
	.dwattr $C$DW$81, DW_AT_low_pc(_ClearCmd)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_ClearCmd")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0x10b)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 268,column 1,is_stmt,address _ClearCmd,isa 0

	.dwfde $C$DW$CIE, _ClearCmd
$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("word")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 267 | void ClearCmd(struct command_regs *word)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearCmd                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearCmd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _word
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("word")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_word")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | word->data[0]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[0],#0          ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | word->data[1]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[1],#0          ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | word->data[2]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[2],#0          ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | word->data[3]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[3],#0          ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | word->data[4]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[4],#0          ; [CPU_] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | word->data[5]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[5],#0          ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | word->data[6]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[6],#0          ; [CPU_] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | word->data[7]= 0 ;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR4[7],#0          ; [CPU_] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/wyj_Queue.c",line 277,column 1,is_stmt,isa 0
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/wyj_Queue.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0x115)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_CPU_SR_Restore
	.global	_convert
	.global	_bLineWangZhen
	.global	_DirectionCommandA
	.global	_CPU_SR_Save
	.global	_DirectionCommand
	.global	_MotionDistance
	.global	_MotionTime

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$20, DW_AT_name("Highword_com")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$85, DW_AT_name("all")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$86, DW_AT_name("MotionStart")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_MotionStart")
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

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

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$33	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$33, DW_AT_name("int_16")
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("U16")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint_16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)


$C$DW$T$24	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x08)
$C$DW$87	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$87, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$24

$C$DW$T$47	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$47, DW_AT_address_class(0x20)


$C$DW$T$57	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$57, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x10)
$C$DW$88	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$88, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$57

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$27	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$27, DW_AT_name("Uint_32")
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)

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

$C$DW$T$60	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$60, DW_AT_name("F32")
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)


$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("cmdMotionStart_bit")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$89, DW_AT_name("XYZARCON")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_XYZARCON")
	.dwattr $C$DW$89, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$89, DW_AT_bit_size(0x01)
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$90, DW_AT_name("XYZLINEON")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_XYZLINEON")
	.dwattr $C$DW$90, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$90, DW_AT_bit_size(0x01)
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$91, DW_AT_name("UVWLINEON")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_UVWLINEON")
	.dwattr $C$DW$91, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$91, DW_AT_bit_size(0x01)
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$92, DW_AT_name("JKLMLINEON")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_JKLMLINEON")
	.dwattr $C$DW$92, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$92, DW_AT_bit_size(0x01)
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$93, DW_AT_name("RESTARTSACC")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_RESTARTSACC")
	.dwattr $C$DW$93, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$93, DW_AT_bit_size(0x01)
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$94, DW_AT_name("SELECTSACC")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_SELECTSACC")
	.dwattr $C$DW$94, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$94, DW_AT_bit_size(0x01)
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$95, DW_AT_name("ReloadVel")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_ReloadVel")
	.dwattr $C$DW$95, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$95, DW_AT_bit_size(0x01)
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$96, DW_AT_name("JKLMCLPOFF")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_JKLMCLPOFF")
	.dwattr $C$DW$96, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$96, DW_AT_bit_size(0x01)
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$97, DW_AT_name("rsvd")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$97, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$97, DW_AT_bit_size(0x08)
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$22, DW_AT_name("cmdMotionStart_var")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$98, DW_AT_name("all")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$99, DW_AT_name("BIT")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_BIT")
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("cmdreg_bit")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$100, DW_AT_name("value")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$100, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$100, DW_AT_bit_size(0x07)
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$101, DW_AT_name("cmd")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$101, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$101, DW_AT_bit_size(0x01)
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$102, DW_AT_name("reserved")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_reserved")
	.dwattr $C$DW$102, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$102, DW_AT_bit_size(0x08)
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("command_regs")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x0a)
$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$103, DW_AT_name("data")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$104, DW_AT_name("dt")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_dt")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$31	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$31, DW_AT_byte_size(0xfa0)
$C$DW$105	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$105, DW_AT_upper_bound(0x18f)

	.dwendtag $C$DW$T$31

$C$DW$T$32	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$32, DW_AT_address_class(0x20)


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("command_regs1")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x0a)
$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$106, DW_AT_name("CmdorOther")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_CmdorOther")
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$107, DW_AT_name("data1")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_data1")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$108, DW_AT_name("data2")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_data2")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$109, DW_AT_name("savepps")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_savepps")
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$110, DW_AT_name("dt")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_dt")
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26

$C$DW$T$39	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$39, DW_AT_address_class(0x20)


$C$DW$T$28	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$28, DW_AT_name("data32")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x02)
$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$111, DW_AT_name("all")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$112, DW_AT_name("bit")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("data32_BIT_B")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x02)
$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$113, DW_AT_name("LOWWord")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_LOWWord")
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$114, DW_AT_name("HighWord")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_HighWord")
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("dataorcmd_var")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$115, DW_AT_name("bit")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$116, DW_AT_name("error_code")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_error_code")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$117, DW_AT_name("version")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_version")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$118, DW_AT_name("all")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("queue_vars")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0xfa6)
$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$119, DW_AT_name("com_queue")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_com_queue")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$120, DW_AT_name("pHead")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_pHead")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0xfa0]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$121, DW_AT_name("pEnd")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_pEnd")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0xfa2]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$122, DW_AT_name("nLength")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_nLength")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0xfa4]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34

$C$DW$123	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$34)

$C$DW$T$66	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$123)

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

$C$DW$124	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$124, DW_AT_name("AL")
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg0]

$C$DW$125	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$125, DW_AT_name("AH")
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg1]

$C$DW$126	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$126, DW_AT_name("PL")
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg2]

$C$DW$127	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$127, DW_AT_name("PH")
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg3]

$C$DW$128	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$128, DW_AT_name("SP")
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg20]

$C$DW$129	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$129, DW_AT_name("XT")
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg21]

$C$DW$130	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$130, DW_AT_name("T")
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg22]

$C$DW$131	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$131, DW_AT_name("ST0")
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg23]

$C$DW$132	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$132, DW_AT_name("ST1")
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg24]

$C$DW$133	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$133, DW_AT_name("PC")
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg25]

$C$DW$134	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$134, DW_AT_name("RPC")
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg26]

$C$DW$135	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$135, DW_AT_name("FP")
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg28]

$C$DW$136	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$136, DW_AT_name("DP")
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg29]

$C$DW$137	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$137, DW_AT_name("SXM")
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg30]

$C$DW$138	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$138, DW_AT_name("PM")
	.dwattr $C$DW$138, DW_AT_location[DW_OP_reg31]

$C$DW$139	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$139, DW_AT_name("OVM")
	.dwattr $C$DW$139, DW_AT_location[DW_OP_regx 0x20]

$C$DW$140	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$140, DW_AT_name("PAGE0")
	.dwattr $C$DW$140, DW_AT_location[DW_OP_regx 0x21]

$C$DW$141	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$141, DW_AT_name("AMODE")
	.dwattr $C$DW$141, DW_AT_location[DW_OP_regx 0x22]

$C$DW$142	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$142, DW_AT_name("INTM")
	.dwattr $C$DW$142, DW_AT_location[DW_OP_regx 0x23]

$C$DW$143	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$143, DW_AT_name("IFR")
	.dwattr $C$DW$143, DW_AT_location[DW_OP_regx 0x24]

$C$DW$144	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$144, DW_AT_name("IER")
	.dwattr $C$DW$144, DW_AT_location[DW_OP_regx 0x25]

$C$DW$145	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$145, DW_AT_name("V")
	.dwattr $C$DW$145, DW_AT_location[DW_OP_regx 0x26]

$C$DW$146	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$146, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$146, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$147	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$147, DW_AT_name("VOL")
	.dwattr $C$DW$147, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$148	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$148, DW_AT_name("AR0")
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg4]

$C$DW$149	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$149, DW_AT_name("XAR0")
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg5]

$C$DW$150	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$150, DW_AT_name("AR1")
	.dwattr $C$DW$150, DW_AT_location[DW_OP_reg6]

$C$DW$151	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$151, DW_AT_name("XAR1")
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg7]

$C$DW$152	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$152, DW_AT_name("AR2")
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg8]

$C$DW$153	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$153, DW_AT_name("XAR2")
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg9]

$C$DW$154	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$154, DW_AT_name("AR3")
	.dwattr $C$DW$154, DW_AT_location[DW_OP_reg10]

$C$DW$155	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$155, DW_AT_name("XAR3")
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg11]

$C$DW$156	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$156, DW_AT_name("AR4")
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg12]

$C$DW$157	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$157, DW_AT_name("XAR4")
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg13]

$C$DW$158	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$158, DW_AT_name("AR5")
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg14]

$C$DW$159	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$159, DW_AT_name("XAR5")
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg15]

$C$DW$160	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$160, DW_AT_name("AR6")
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg16]

$C$DW$161	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$161, DW_AT_name("XAR6")
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg17]

$C$DW$162	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$162, DW_AT_name("AR7")
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg18]

$C$DW$163	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$163, DW_AT_name("XAR7")
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg19]

$C$DW$164	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$164, DW_AT_name("R0HL")
	.dwattr $C$DW$164, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$165	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$165, DW_AT_name("R0H")
	.dwattr $C$DW$165, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$166	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$166, DW_AT_name("R1HL")
	.dwattr $C$DW$166, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$167	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$167, DW_AT_name("R1H")
	.dwattr $C$DW$167, DW_AT_location[DW_OP_regx 0x30]

$C$DW$168	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$168, DW_AT_name("R2HL")
	.dwattr $C$DW$168, DW_AT_location[DW_OP_regx 0x33]

$C$DW$169	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$169, DW_AT_name("R2H")
	.dwattr $C$DW$169, DW_AT_location[DW_OP_regx 0x34]

$C$DW$170	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$170, DW_AT_name("R3HL")
	.dwattr $C$DW$170, DW_AT_location[DW_OP_regx 0x37]

$C$DW$171	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$171, DW_AT_name("R3H")
	.dwattr $C$DW$171, DW_AT_location[DW_OP_regx 0x38]

$C$DW$172	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$172, DW_AT_name("R4HL")
	.dwattr $C$DW$172, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$173	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$173, DW_AT_name("R4H")
	.dwattr $C$DW$173, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$174	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$174, DW_AT_name("R5HL")
	.dwattr $C$DW$174, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$175	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$175, DW_AT_name("R5H")
	.dwattr $C$DW$175, DW_AT_location[DW_OP_regx 0x40]

$C$DW$176	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$176, DW_AT_name("R6HL")
	.dwattr $C$DW$176, DW_AT_location[DW_OP_regx 0x43]

$C$DW$177	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$177, DW_AT_name("R6H")
	.dwattr $C$DW$177, DW_AT_location[DW_OP_regx 0x44]

$C$DW$178	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$178, DW_AT_name("R7HL")
	.dwattr $C$DW$178, DW_AT_location[DW_OP_regx 0x47]

$C$DW$179	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$179, DW_AT_name("R7H")
	.dwattr $C$DW$179, DW_AT_location[DW_OP_regx 0x48]

$C$DW$180	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$180, DW_AT_name("RBL")
	.dwattr $C$DW$180, DW_AT_location[DW_OP_regx 0x49]

$C$DW$181	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$181, DW_AT_name("RB")
	.dwattr $C$DW$181, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$182	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$182, DW_AT_name("STFL")
	.dwattr $C$DW$182, DW_AT_location[DW_OP_regx 0x27]

$C$DW$183	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$183, DW_AT_name("STF")
	.dwattr $C$DW$183, DW_AT_location[DW_OP_regx 0x28]

$C$DW$184	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$184, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$184, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

