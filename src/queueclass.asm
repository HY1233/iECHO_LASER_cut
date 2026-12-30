*******************************************************
* TMS320C24xx ANSI C Codegen Version 7.04       
*******************************************************
;	dspac -w2 -v2xx -iF:/CCStudio_v3.3/c2400/cgtools/include queueclass.c C:\DOCUME~1\ADMINI~1\LOCALS~1\Temp\queueclass.if 
;	dspopt -h1 -v2xx -O3 -Z C:\DOCUME~1\ADMINI~1\LOCALS~1\Temp\queueclass.if C:\DOCUME~1\ADMINI~1\LOCALS~1\Temp\queueclass.opt 
;	dspcg -o -n -s -v2xx C:\DOCUME~1\ADMINI~1\LOCALS~1\Temp\queueclass.opt queueclass.asm C:\DOCUME~1\ADMINI~1\LOCALS~1\Temp\queueclass.tmp 
	.port
	.bss	_QFlat,5,1
	.bss	_m_pQ_v,5
	.file	"queueclass.c"
	.file	"..\include\type_def.h"
	.sym	_U8,0,14,13,16
	.sym	_PU8,0,30,13,16
	.sym	_I16,0,4,13,16
	.sym	_PI16,0,20,13,16
	.sym	_U16,0,14,13,16
	.sym	_PU16,0,30,13,16
	.sym	_I32,0,5,13,32
	.sym	_PI32,0,21,13,16
	.sym	_U32,0,15,13,32
	.sym	_PU32,0,31,13,16
	.sym	_F32,0,6,13,32
	.sym	_PF32,0,22,13,16
	.sym	_F64,0,6,13,32
	.sym	_PF64,0,22,13,16
	.sym	_Boolean,0,4,13,16
	.sym	_PBoolean,0,20,13,16

	.utag	__data_type,32
	.member	_floattype,0,6,11,32
	.member	_inttype,0,4,11,16
	.member	_longtype,0,5,11,32
	.eos
	.sym	_datatype,0,9,13,32,__data_type

	.stag	__value,64
	.member	_paravalue,0,9,8,32,__data_type
	.member	_range,32,9,8,32,__data_type
	.eos
	.sym	_ParaValue,0,8,13,64,__value

	.stag	__XY_Para,128
	.member	_xvalue,0,8,8,64,__value
	.member	_yvalue,64,8,8,64,__value
	.eos
	.sym	_XY_Para,0,8,13,128,__XY_Para
	.sym	_pXY_Para,0,24,13,16,__XY_Para

	.stag	__Blade_Socket_Info,272
	.member	_BladeSocketOffsetXY,0,8,8,128,__XY_Para
	.member	_BladeSocketAngle,128,8,8,64,__value
	.member	_DownSetTime,192,8,8,64,__value
	.member	_Socket_Num_Index,256,4,8,16
	.eos
	.sym	_Blade_Socket_Info,0,8,13,272,__Blade_Socket_Info
	.sym	_pBlade_Socket_Info,0,24,13,16,__Blade_Socket_Info

	.stag	__Blade_Info,400
	.member	_SP_number,0,4,8,16
	.member	_BladeDiameter,16,8,8,64,__value
	.member	_BladeAngle,80,8,8,64,__value
	.member	_DownSet,144,8,8,64,__value
	.member	_UpSet,208,8,8,64,__value
	.member	_UpAngle,272,8,8,64,__value
	.member	_CenterOffset,336,8,8,64,__value
	.eos
	.sym	_Blade__Info,0,8,13,400,__Blade_Info
	.sym	_pBlade_Info,0,24,13,16,__Blade_Info

	.stag	__CutterParaInfo_,2816
	.member	_PenNo,0,8,8,64,__value
	.member	_RollNo,64,8,8,64,__value
	.member	_FlatNo,128,8,8,64,__value
	.member	_TineNo,192,8,8,64,__value
	.member	_RushNo,256,8,8,64,__value
	.member	_Mach_Org,320,8,8,128,__XY_Para
	.member	_XY_Factor,448,8,8,128,__XY_Para
	.member	_MaxVelocityXYPara,576,8,8,128,__XY_Para
	.member	_verticalerror,704,8,8,64,__value
	.member	_vert_duijiao_L_W,768,8,8,128,__XY_Para
	.member	_ClearanceXY1,896,8,8,128,__XY_Para
	.member	_ClearanceXY2,1024,8,8,128,__XY_Para
	.member	_ClearanceZ1,1152,8,8,128,__XY_Para
	.member	_ClearanceZ2,1280,8,8,128,__XY_Para
	.member	_ClearanceZ3,1408,8,8,128,__XY_Para
	.member	_MachineLen,1536,8,8,64,__value
	.member	_MachineWidth,1600,8,8,64,__value
	.member	_Zrotates,1664,8,8,64,__value
	.member	_FlatUpDownSet,1728,8,8,64,__value
	.member	_Blade_number,1792,4,8,16
	.member	_Blade_Socket,1808,56,8,272,__Blade_Socket_Info,1
	.member	_Blade_Info,2080,56,8,400,__Blade_Info,1
	.member	_PenOffsetXY,2480,8,8,128,__XY_Para
	.member	_PenDownT,2608,8,8,64,__value
	.member	_RedLightOffsetXY,2672,8,8,128,__XY_Para
	.member	_bENVMODE,2800,4,8,16
	.eos
	.sym	_BCutterParaInfo,0,8,13,2816,__CutterParaInfo_
	.sym	_pBCutterParaInfo,0,24,13,16,__CutterParaInfo_

	.stag	__CutterInfo,96
	.member	_penno,0,4,8,16
	.member	_XPos,16,5,8,32
	.member	_YPos,48,5,8,32
	.member	_bDown,80,4,8,16
	.eos
	.sym	_CutterInfo,0,8,13,96,__CutterInfo
	.sym	_pCutterInfo,0,24,13,16,__CutterInfo

	.stag	__CutterInfoEx,208
	.member	_penno,0,4,8,16
	.member	_X1Pos,16,5,8,32
	.member	_X2Pos,48,5,8,32
	.member	_YPos,80,5,8,32
	.member	_ZPos,112,5,8,32
	.member	_XoffsetPos,144,5,8,32
	.member	_YoffsetPos,176,5,8,32
	.eos
	.sym	_CutterInfoEx,0,8,13,208,__CutterInfoEx
	.sym	_pCutterInfoEx,0,24,13,16,__CutterInfoEx

	.stag	__MachinePara,816
	.member	_Mach_Org_X,0,5,8,32
	.member	_Mach_Org_Y,32,5,8,32
	.member	_Xfactor,64,6,8,32
	.member	_Yfactor,96,6,8,32
	.member	_Zfactor,128,6,8,32
	.member	_MachineLen,160,5,8,32
	.member	_MachineWide,192,5,8,32
	.member	_MachineTableSize,224,245,8,128,,2,2
	.member	_MachineTableHPGL,352,245,8,128,,2,2
	.member	_verticalerror,480,4,8,16
	.member	_ClearanceX1,496,4,8,16
	.member	_ClearanceX2,512,4,8,16
	.member	_ClearanceY,528,4,8,16
	.member	_ClearanceZ1,544,4,8,16
	.member	_ClearanceZ2,560,4,8,16
	.member	_ClearanceZ3,576,4,8,16
	.member	_ZRotate,592,6,8,32
	.member	_Mach_ROTATEV,624,6,8,32
	.member	_Mach_ROLLMAXV,656,6,8,32
	.member	_Mach_TINEMAXV,688,6,8,32
	.member	_Mach_PENMAXV,720,6,8,32
	.member	_Mach_MAXV,752,6,8,32
	.member	_Mach_MAXCURVEVEL,784,6,8,32
	.eos
	.sym	_MACHINEPARA,0,8,13,816,__MachinePara
	.sym	_PMACHINEPARA,0,8,13,816,__MachinePara

	.stag	__MotionPara,384
	.member	_MaxLineVel,0,6,8,32
	.member	_MaxCurveVel,32,6,8,32
	.member	_MinCurveVel,64,6,8,32
	.member	_MinLineVel,96,6,8,32
	.member	_LineTacc,128,6,8,32
	.member	_LineTdec,160,6,8,32
	.member	_CurveTacc,192,6,8,32
	.member	_CurveTdec,224,6,8,32
	.member	_CurrentMode,256,6,8,32
	.member	_ClearanceX1,288,4,8,16
	.member	_ClearanceX2,304,4,8,16
	.member	_ClearanceY,320,4,8,16
	.member	_ClearanceZ1,336,4,8,16
	.member	_ClearanceZ2,352,4,8,16
	.member	_ClearanceZ3,368,4,8,16
	.eos
	.sym	_MOTIONPARA,0,8,13,384,__MotionPara
	.sym	_PMOTIONPARA,0,24,13,16,__MotionPara

	.stag	__Blade_Socket_Info_,144
	.member	_BladeSocketOffsetX,0,5,8,32
	.member	_BladeSocketOffsetY,32,5,8,32
	.member	_BladeSocketAngle,64,5,8,32
	.member	_DownSetTime,96,5,8,32
	.member	_Socket_Num_Index,128,4,8,16
	.eos
	.sym	_Blade_Socket_Info_,0,8,13,144,__Blade_Socket_Info_
	.sym	_pBlade_Socket_Info_,0,24,13,16,__Blade_Socket_Info_

	.stag	__Blade_Info_,160
	.member	_SP_number,0,14,8,16
	.member	_BladeDiameter,16,4,8,16
	.member	_BladeAngle,32,4,8,16
	.member	_DownSet,48,5,8,32
	.member	_UpSet,80,5,8,32
	.member	_UpAngle,112,4,8,16
	.member	_CenterOffset,128,5,8,32
	.eos
	.sym	_Blade_Info_,0,8,13,160,__Blade_Info_
	.sym	_pBlade_Info_,0,24,13,16,__Blade_Info_

	.stag	__DesignPara,736
	.member	_PenNo,0,4,8,16
	.member	_RollNo,16,4,8,16
	.member	_FlatNo,32,4,8,16
	.member	_TineNo,48,4,8,16
	.member	_RushNo,64,4,8,16
	.member	_Blade_Socket_number,80,62,8,16,,1
	.member	_Blade_Socket,96,56,8,144,__Blade_Socket_Info_,1
	.member	_Blade_Info,240,56,8,160,__Blade_Info_,1
	.member	_PlotLen,400,5,8,32
	.member	_PlotWide,432,5,8,32
	.member	_OrgOffsetX,464,5,8,32
	.member	_OrgOffsetY,496,5,8,32
	.member	_PenOffsetX,528,5,8,32
	.member	_PenOffsetY,560,5,8,32
	.member	_PenDownT,592,5,8,32
	.member	_RedLightOffsetX,624,5,8,32
	.member	_RedLightOffsetY,656,5,8,32
	.member	_FlatUpDownSet,688,5,8,32
	.member	_bENVMODE,720,4,8,16
	.eos
	.sym	_DESIGNPARA,0,8,13,736,__DesignPara
	.sym	_PDESIGNPARA,0,24,13,16,__DesignPara

	.stag	__CutterParaInfo,1936
	.member	_MachinePara,0,8,8,816,__MachinePara
	.member	_MotionPara,816,8,8,384,__MotionPara
	.member	_DesignPara,1200,8,8,736,__DesignPara
	.eos
	.sym	_CutterParaInfo,0,8,13,1936,__CutterParaInfo
	.sym	_pCutterParaInfo,0,24,13,16,__CutterParaInfo

	.stag	_AxisCodePos4,128
	.member	_X1AxisPos,0,5,8,32
	.member	_X2AxisPos,32,5,8,32
	.member	_YAxisPos,64,5,8,32
	.member	_ZAxisPos,96,5,8,32
	.eos
	.sym	_Cutter3DPos,0,8,13,128,_AxisCodePos4
	.sym	_pCutter3DPos,0,24,13,16,_AxisCodePos4

	.stag	_HpglCodePos3,128
	.member	_X,0,5,8,32
	.member	_Y,32,5,8,32
	.member	_Z,64,5,8,32
	.member	_S,96,6,8,32
	.eos
	.sym	_Hpgl3DPos,0,8,13,128,_HpglCodePos3
	.sym	_pHpgl3DPos,0,24,13,16,_HpglCodePos3

	.stag	__Org,128
	.member	_X,0,6,8,32
	.member	_Y,32,6,8,32
	.member	_Z,64,5,8,32
	.member	_S,96,6,8,32
	.eos
	.sym	_Org,0,8,13,128,__Org

	.stag	_HpglCodePosArrary,160
	.member	_Hpgl3DPosAr,0,56,8,128,__Org,1
	.member	_Hpgl3DPos_Len,128,5,8,32
	.eos
	.sym	_Hpgl3DPosArrary,0,8,13,160,_HpglCodePosArrary
	.sym	_pHpgl3DPosArrary,0,24,13,16,_HpglCodePosArrary

	.stag	__MotionVel,128
	.member	_Tacc,0,6,8,32
	.member	_Tdec,32,6,8,32
	.member	_MinVel,64,6,8,32
	.member	_MaxVel,96,6,8,32
	.eos
	.sym	_MotionVel,0,8,13,128,__MotionVel
	.sym	_pMotionVel,0,24,13,16,__MotionVel

	.stag	_KoryCutter2DPos,64
	.member	_LxPos,0,5,8,32
	.member	_LyPos,32,5,8,32
	.eos
	.sym	_Cutter2DPos,0,8,13,64,_KoryCutter2DPos
	.sym	_pCutter2DPos,0,24,13,16,_KoryCutter2DPos

	.stag	_kHpglLine,112
	.member	_nCommandID,0,4,8,16
	.member	_PenNo,16,4,8,16
	.member	_PenSocket,32,4,8,16
	.member	_Pos,48,8,8,64,_KoryCutter2DPos
	.eos
	.sym	_HpglLine,0,8,13,112,_kHpglLine
	.sym	_pHpglLine,0,24,13,16,_kHpglLine

	.stag	__CUTELEMENT,192
	.member	_CutPos,0,8,8,128,_AxisCodePos4
	.member	_MinVel,128,6,8,32
	.member	_MaxVel,160,6,8,32
	.eos
	.sym	_COMMANDELEMENT,0,8,13,192,__CUTELEMENT
	.sym	_PCOMMANDELEMENT,0,24,13,16,__CUTELEMENT

	.stag	.fake0,192
	.member	_CutPos,0,8,8,64,_KoryCutter2DPos
	.member	_sina,64,6,8,32
	.member	_cosa,96,6,8,32
	.member	_Dis,128,6,8,32
	.member	_MaxVel,160,6,8,32
	.eos
	.sym	_PathAndVel,0,8,13,192,.fake0
	.sym	_pPathAndVel,0,24,13,16,.fake0

	.stag	.fake1,288
	.member	_X,0,5,8,32
	.member	_X2,32,5,8,32
	.member	_Y,64,5,8,32
	.member	_ANGLE,96,5,8,32
	.member	_Tacc,128,5,8,32
	.member	_Tdec,160,5,8,32
	.member	_MinVel,192,5,8,32
	.member	_MaxVel,224,5,8,32
	.member	_S,256,5,8,32
	.eos
	.sym	_LINEMOTIONCODE,0,8,13,288,.fake1
	.sym	_PLINEMOTIONCODE,0,24,13,16,.fake1

	.stag	.fake2,32
	.member	_penno,0,4,8,16
	.member	_bDown,16,4,8,16
	.eos
	.sym	_CUTSTOCK,0,8,13,32,.fake2
	.sym	_PCUTSTOCK,0,24,13,16,.fake2

	.stag	.fake3,336
	.member	_classtype,0,4,8,16
	.member	_Line,16,8,8,288,.fake1
	.member	_mStock,304,8,8,32,.fake2
	.eos
	.sym	_KORYMOTION,0,8,13,336,.fake3
	.sym	_PKORYMOTION,0,24,13,16,.fake3

	.stag	.fake4,96
	.member	_X1POS,0,5,8,32
	.member	_X2POS,32,5,8,32
	.member	_YPOS,64,5,8,32
	.eos
	.sym	_CUTTERPOS,0,8,13,96,.fake4
	.sym	_PCUTTERPOS,0,24,13,16,.fake4

	.stag	__papper,128
	.member	_XMIN,0,5,8,32
	.member	_XMAX,32,5,8,32
	.member	_YMIN,64,5,8,32
	.member	_YMAX,96,5,8,32
	.eos
	.sym	_PapperData,0,8,13,128,__papper
	.sym	_pPpapperData,0,24,13,16,__papper

	.stag	__mostatus,432
	.member	_m_CurrentPos,0,8,8,128,_AxisCodePos4
	.member	_m_Point,128,8,8,128,_AxisCodePos4
	.member	_pos,256,8,8,128,_AxisCodePos4
	.member	_m_bXDir,384,4,8,16
	.member	_m_bYDir,400,4,8,16
	.member	_m_bZDir,416,4,8,16
	.eos
	.sym	_Mostatus,0,8,13,432,__mostatus
	.sym	_pMostatus,0,24,13,16,__mostatus

	.stag	__MotionDir,48
	.member	_xdir,0,4,8,16
	.member	_ydir,16,4,8,16
	.member	_zdir,32,4,8,16
	.eos
	.sym	_MotionDir,0,8,13,48,__MotionDir
	.sym	_pMotionDir,0,24,13,16,__MotionDir

	.stag	_m_QFlatPoint_Counter,336
	.member	_m_QFlatPointCounter,0,62,8,32,,2
	.member	_m_QFlatLineCount,32,14,8,16
	.member	_m_QFlatPoint,48,248,8,256,_HpglCodePos3,2,1
	.member	_m_QFlatSort,304,62,8,32,,2
	.eos
	.sym	_m_QFlat_Info,0,8,13,336,_m_QFlatPoint_Counter
	.sym	_m_pQFlat_Info,0,24,13,16,_m_QFlatPoint_Counter

	.stag	__LINEMOTIONCODE,80
	.member	_m_pPos,0,4,8,16
	.member	_m_nMaxElements,16,4,8,16
	.member	_m_pEnd,32,4,8,16
	.member	_m_pHead,48,4,8,16
	.member	_m_pElements,64,24,8,16,.fake1
	.eos
	.sym	_LINEMOTIONCODEQUE,0,8,13,80,__LINEMOTIONCODE
	.sym	_PLINEMOTIONCODEQUE,0,24,13,16,__LINEMOTIONCODE
	.file	"QueueClass.h"
	.globl	_m_pQ_m_Append
	.globl	_m_pQ_InsertHead
	.globl	_m_pQ_Remove
	.globl	_m_pQ_RemoveEnd
	.globl	_m_pQ_Clear
	.globl	_m_pQ_IsEmpty
	.globl	_m_pQ_PreMovePos
	.globl	_m_pQ_MovePos
	.globl	_m_pQ_GetNextID
	.globl	_m_pQ_GetPreID
	.globl	_m_pQ_SetPos
	.globl	_m_pQ_GetQueueLen
	.globl	_m_pQ_GetQueueRemain
	.globl	_m_pQ_GetEndData
	.globl	_m_pQ_GetEndID
	.file	"queueclass.c"
	.globl	_bXRAMHigh
	.globl	_uHPGLPage
	.globl	_MC_SRAMPage
	.globl	_m_pQ_v
	.globl	_QFlat
	.globl	_m_pQ_m_Append
	.globl	_m_pQ_InsertHead
	.globl	_m_pQ_Remove
	.globl	_m_pQ_RemoveEnd
	.globl	_m_pQ_Clear
	.globl	_m_pQ_IsEmpty
	.globl	_m_pQ_PreMovePos
	.globl	_m_pQ_MovePos
	.globl	_m_pQ_GetNextID
	.globl	_m_pQ_GetPreID
	.globl	_m_pQ_SetPos
	.globl	_m_pQ_GetQueueLen
	.globl	_m_pQ_GetQueueRemain
	.globl	_m_pQ_GetEndData
	.globl	_m_pQ_GetEndID

	.sym	_QFlat,_QFlat,8,2,80,__LINEMOTIONCODE
	.globl	_QFlat

	.sym	_m_pQ_v,_m_pQ_v,8,2,80,__LINEMOTIONCODE
	.globl	_m_pQ_v
	.text

	.sym	_m_pQ_m_Append,_m_pQ_m_Append,36,2,0
	.globl	_m_pQ_m_Append

	.func	35
******************************************************
* FUNCTION DEF : _m_pQ_m_Append
******************************************************
_m_pQ_m_Append:

LF1	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,5
	LAR	AR0,*0+
;	<save register vars>
	SAR	AR6,*+,AR2

	.sym	_pElement,-3+LF1,24,9,16,.fake1
	.sym	_m_pQ,-4+LF1,24,9,16,__LINEMOTIONCODE
*
* AR6	assigned to variable  bOk
*
	.sym	_len,1,4,1,16
	.sym	U$5,2,4,1,16
	.sym	_u1,3,14,1,16
	.sym	_bHigh,4,4,1,16
	.line	2
	.line	7
	LARK	AR2,3
	MAR	*0+
	BLKD	#_uHPGLPage,*+
	.line	8
	BLKD	#_bXRAMHigh,* ,AR1
	.line	9
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	10
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	11
	CALL	_MC_SRAMPage
	.line	14
	MAR	* ,AR2
	LARK	AR2,-4+LF1
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	ADRK	2
	LAC	* ,AR2
	ADRK	6-LF1
	SACL	*-,AR3
	MAR	*+
	SUB	* ,AR2
	SACL	* 
	.line	15
	LAC	* 
	BGEZ	L2
	MAR	* ,AR3
	SBRK	2
	ADD	* ,AR2
	SACL	* 
L2:
	.line	16
	SBRK	5-LF1
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	* ,AR2
	ADRK	5-LF1
	SUB	* 
	SACL	* 
	SUBK	2
	BGEZ	L4
	.line	3
	LARK	AR6,0
	B	L8
L4:
	.line	22
	SBRK	4-LF1
	LAR	AR4,* 
	ADRK	5-LF1
	LT	* ,AR3
	MPYK	18
	PAC
	ADRK	3
	ADD	* ,AR0
	SACL	* 
	LAR	AR5,* ,AR4
	LARK	AR3,17
LL3:
	LAC	*+,AR5
	SACL	*+,AR3
	BANZ	LL3,*-,AR4
	.line	25
	MAR	* ,AR2
	SBRK	6-LF1
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	*+
	SUBK	1
	SUB	* 
	BGZ	L6
	.line	26
	LACK	0
	SACL	* 
	B	L7
L6:
	.line	25
	LAC	* 
	ADDK	1
	SACL	* 
L7:
	.line	27
	LARK	AR6,1
L8:
	.line	32
	MAR	* ,AR2
	LARK	AR2,3
	MAR	*0+
	BLDD	*+,#_uHPGLPage
	.line	33
	BLDD	* ,#_bXRAMHigh,AR1
	.line	34
	CALL	_MC_SRAMPage
	.line	37
	MAR	* ,AR0
	SAR	AR6,*
	SSXM
	LAC	* 
EPI0_1:
	.line	38
	MAR	* ,AR1
;	<restore register vars>
	MAR	*-
	LAR	AR6,*
	SBRK	6
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	72,000000040H,5

	.sym	_m_pQ_SetPos,_m_pQ_SetPos,36,2,0
	.globl	_m_pQ_SetPos

	.func	303
******************************************************
* FUNCTION DEF : _m_pQ_SetPos
******************************************************
_m_pQ_SetPos:

LF2	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LAR	AR0,*+,AR2

	.sym	_bHead,-3+LF2,4,9,16
	.sym	_m_pQ,-4+LF2,24,9,16,__LINEMOTIONCODE
	.line	2
	.line	3
	SSXM
	LARK	AR2,-3+LF2
	MAR	*0+
	LAC	* 
	BZ	LL6
	MAR	*-
	LAR	AR3,* ,AR3
	ADRK	3
	LAR	AR5,* ,AR0
	SAR	AR5,*
	LAC	* 
	B	LL7
LL6:
	MAR	*-
	LAR	AR3,* ,AR3
	ADRK	2
	LAR	AR5,* ,AR0
	SAR	AR5,*
	LAC	* 
LL7:
	MAR	* ,AR2
	LAR	AR3,* ,AR3
	SACL	* ,AR0
	SAR	AR5,*
	LAC	* 
EPI0_2:
	.line	6
	MAR	* ,AR1
	SBRK	2
	LAR	AR0,* 
	RET

	.endfunc	308,000000000H,1

	.sym	_m_pQ_RemoveEnd,_m_pQ_RemoveEnd,36,2,0
	.globl	_m_pQ_RemoveEnd

	.func	159
******************************************************
* FUNCTION DEF : _m_pQ_RemoveEnd
******************************************************
_m_pQ_RemoveEnd:

LF3	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,5
	LAR	AR0,*0+
;	<save register vars>
	SAR	AR6,*+,AR2

	.sym	_pElement,-3+LF3,24,9,16,.fake1
	.sym	_m_pQ,-4+LF3,24,9,16,__LINEMOTIONCODE
*
* AR6	assigned to variable  fOk
*
	.sym	_bHigh,1,4,1,16
	.sym	_u1,2,14,1,16
	.sym	_len,3,4,1,16
	.sym	U$5,4,4,1,16
	.line	2
	.line	7
	LARK	AR2,2
	MAR	*0+
	BLKD	#_uHPGLPage,*-
	.line	8
	BLKD	#_bXRAMHigh,* ,AR1
	.line	9
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	10
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	11
	CALL	_MC_SRAMPage
	.line	14
	MAR	* ,AR2
	LARK	AR2,-4+LF3
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	ADRK	2
	LAC	* ,AR2
	ADRK	8-LF3
	SACL	*-,AR3
	MAR	*+
	SUB	* ,AR2
	SACL	* 
	.line	15
	LAC	* 
	BGEZ	L10
	MAR	* ,AR3
	SBRK	2
	ADD	* ,AR2
	SACL	* 
L10:
	.line	17
	LAC	* 
	BGZ	L12
	.line	3
	LARK	AR6,0
	B	L16
L12:
	.line	20
	MAR	*+
	LAC	* 
	BLZ	L14
	.line	21
	SBRK	8-LF3
	LAR	AR3,* ,AR3
	ADRK	2
	LAC	* 
	SUBK	1
	SACL	* ,AR2
	ADRK	8-LF3
	SACL	* 
	B	L15
L14:
	.line	20
	SBRK	8-LF3
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	* ,AR2
	SUBK	1
	ADRK	8-LF3
	SACL	* ,AR3
	MAR	*+
	SACL	* 
L15:
	.line	27
	MAR	* ,AR2
	LT	* ,AR3
	MPYK	18
	PAC
	ADRK	2
	ADD	* ,AR0
	SACL	* 
	LAR	AR4,* ,AR2
	SBRK	7-LF3
	LAR	AR5,* ,AR4
	LARK	AR3,17
LL10:
	LAC	*+,AR5
	SACL	*+,AR3
	BANZ	LL10,*-,AR4
	.line	30
	LARK	AR6,1
L16:
	.line	39
	MAR	* ,AR2
	LARK	AR2,2
	MAR	*0+
	BLDD	*-,#_uHPGLPage
	.line	40
	BLDD	* ,#_bXRAMHigh,AR1
	.line	41
	CALL	_MC_SRAMPage
	.line	44
	MAR	* ,AR0
	SAR	AR6,*
	SSXM
	LAC	* 
EPI0_3:
	.line	46
	MAR	* ,AR1
;	<restore register vars>
	MAR	*-
	LAR	AR6,*
	SBRK	6
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	204,000000040H,5

	.sym	_m_pQ_Remove,_m_pQ_Remove,36,2,0
	.globl	_m_pQ_Remove

	.func	113
******************************************************
* FUNCTION DEF : _m_pQ_Remove
******************************************************
_m_pQ_Remove:

LF4	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,4
	LAR	AR0,*0+
;	<save register vars>
	SAR	AR6,*+,AR2

	.sym	_pElement,-3+LF4,24,9,16,.fake1
	.sym	_m_pQ,-4+LF4,24,9,16,__LINEMOTIONCODE
*
* AR6	assigned to variable  fOk
*
	.sym	_len,1,4,1,16
	.sym	_u1,2,14,1,16
	.sym	_bHigh,3,4,1,16
	.line	2
	.line	4
	LARK	AR2,-4+LF4
	MAR	*0+
	LAR	AR3,* 
	LAR	AR4,* ,AR4
	SSXM
	ADRK	2
	LAC	* ,AR3
	ADRK	3
	SUB	* ,AR2
	ADRK	5-LF4
	SACL	*+
	.line	7
	BLKD	#_uHPGLPage,*+
	.line	8
	BLKD	#_bXRAMHigh,* ,AR1
	.line	9
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	10
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	11
	CALL	_MC_SRAMPage
	.line	14
	SSXM
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	LAC	* 
	BGEZ	L18
	SBRK	5-LF4
	LAR	AR3,* ,AR3
	MAR	*+
	ADD	* ,AR2
	ADRK	5-LF4
	SACL	* 
L18:
	.line	16
	LAC	* 
	BGZ	L20
	.line	3
	LARK	AR6,0
	B	L23
L20:
	.line	23
	SBRK	5-LF4
	LAR	AR3,* ,AR3
	ADRK	3
	LT	*+
	MPYK	18
	PAC
	ADD	* ,AR0
	SACL	* 
	LAR	AR4,* ,AR2
	MAR	*+
	LAR	AR5,* ,AR4
	LARK	AR3,17
LL13:
	LAC	*+,AR5
	SACL	*+,AR3
	BANZ	LL13,*-,AR4
	.line	26
	MAR	* ,AR2
	MAR	*-
	LAR	AR3,* ,AR3
	ADRK	3
	LAC	* 
	ADDK	1
	SACL	* ,AR2
	.line	27
	LAR	AR4,* ,AR4
	ADRK	3
	LAC	* ,AR3
	SBRK	2
	SUB	* 
	BLZ	L22
	LACK	0
	ADRK	2
	SACL	* 
L22:
	.line	28
	LARK	AR6,1
L23:
	.line	38
	MAR	* ,AR2
	LARK	AR2,2
	MAR	*0+
	BLDD	*+,#_uHPGLPage
	.line	39
	BLDD	* ,#_bXRAMHigh,AR1
	.line	40
	CALL	_MC_SRAMPage
	.line	43
	MAR	* ,AR0
	SAR	AR6,*
	SSXM
	LAC	* 
EPI0_4:
	.line	45
	MAR	* ,AR1
;	<restore register vars>
	MAR	*-
	LAR	AR6,*
	SBRK	5
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	157,000000040H,4

	.sym	_m_pQ_PreMovePos,_m_pQ_PreMovePos,36,2,0
	.globl	_m_pQ_PreMovePos

	.func	229
******************************************************
* FUNCTION DEF : _m_pQ_PreMovePos
******************************************************
_m_pQ_PreMovePos:

LF5	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LAR	AR0,*+,AR2

	.sym	_m_pQ,-3+LF5,24,9,16,__LINEMOTIONCODE
	.line	2
	.line	3
	LARK	AR2,-3+LF5
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	LAC	* 
	SUBK	1
	SACL	* 
	.line	4
	LAR	AR5,* ,AR0
	SAR	AR5,*
	LAC	* 
	BGEZ	L25
	MAR	* ,AR3
	MAR	*+
	LAC	*-,AR0
	SUBK	1
	SACL	* 
	LAR	AR5,* ,AR3
	SAR	AR5,* 
L25:
	.line	5
	MAR	* ,AR0
	SAR	AR5,*
	LAC	* 
EPI0_5:
	.line	6
	MAR	* ,AR1
	SBRK	2
	LAR	AR0,* 
	RET

	.endfunc	234,000000000H,1

	.sym	_m_pQ_MovePos,_m_pQ_MovePos,36,2,0
	.globl	_m_pQ_MovePos

	.func	235
******************************************************
* FUNCTION DEF : _m_pQ_MovePos
******************************************************
_m_pQ_MovePos:

LF6	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,2
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF6,24,9,16,__LINEMOTIONCODE
	.sym	U$2,1,4,1,16
	.line	2
	.line	3
	LARK	AR2,-3+LF6
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	LAC	* 
	ADDK	1
	SACL	* 
	.line	4
	LAC	* ,AR2
	ADRK	4-LF6
	SACL	* 
	LAC	* ,AR3
	MAR	*+
	SUB	* 
	BLZ	L27
	LACK	0
	MAR	*-,AR2
	SACL	* ,AR3
	SACL	* 
L27:
	.line	5
	MAR	* ,AR2
	LAC	* 
EPI0_6:
	.line	6
	MAR	* ,AR1
	SBRK	3
	LAR	AR0,* 
	RET

	.endfunc	240,000000000H,2

	.sym	_m_pQ_IsEmpty,_m_pQ_IsEmpty,36,2,0
	.globl	_m_pQ_IsEmpty

	.func	223
******************************************************
* FUNCTION DEF : _m_pQ_IsEmpty
******************************************************
_m_pQ_IsEmpty:

LF7	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LAR	AR0,*+,AR2

	.sym	_m_pQ,-3+LF7,24,9,16,__LINEMOTIONCODE
	.line	2
	.line	3
	LARK	AR2,-3+LF7
	MAR	*0+
	LAR	AR3,* 
	LAR	AR4,* ,AR4
	SSXM
	ADRK	3
	LAC	* ,AR3
	ADRK	2
	SUB	* 
	LARK	AR5,1
	BZ	LL18
	LARK	AR5,0
LL18:
	MAR	* ,AR0
	SAR	AR5,*
	LAC	* 
EPI0_7:
	.line	5
	MAR	* ,AR1
	SBRK	2
	LAR	AR0,* 
	RET

	.endfunc	227,000000000H,1

	.sym	_m_pQ_InsertHead,_m_pQ_InsertHead,36,2,0
	.globl	_m_pQ_InsertHead

	.func	74
******************************************************
* FUNCTION DEF : _m_pQ_InsertHead
******************************************************
_m_pQ_InsertHead:

LF8	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,5
	LAR	AR0,*0+,AR2

	.sym	_pElement,-3+LF8,24,9,16,.fake1
	.sym	_m_pQ,-4+LF8,24,9,16,__LINEMOTIONCODE
	.sym	C$1,1,4,1,16
	.sym	U$5,2,4,1,16
	.sym	_u1,3,14,1,16
	.sym	_bHigh,4,4,1,16
	.line	2
	.line	7
	LARK	AR2,3
	MAR	*0+
	BLKD	#_uHPGLPage,*+
	.line	8
	BLKD	#_bXRAMHigh,* ,AR1
	.line	9
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	10
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	11
	CALL	_MC_SRAMPage
	.line	15
	MAR	* ,AR2
	LARK	AR2,-4+LF8
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	ADRK	3
	LAC	* ,AR2
	ADRK	5-LF8
	SACL	* 
	BLEZ	L29
	.line	19
	SUBK	1
	MAR	*+
	SACL	* ,AR3
	SACL	* 
	B	L30
L29:
	.line	18
	MAR	* ,AR3
	SBRK	2
	LAC	* ,AR2
	SUBK	1
	MAR	*+
	SACL	* ,AR3
	ADRK	2
	SACL	* 
L30:
	.line	24
	MAR	* ,AR2
	SBRK	5-LF8
	LAR	AR4,* 
	ADRK	5-LF8
	LT	* ,AR3
	MPYK	18
	PAC
	MAR	*+
	ADD	* ,AR0
	SACL	* 
	LAR	AR5,* ,AR4
	LARK	AR3,17
LL21:
	LAC	*+,AR5
	SACL	*+,AR3
	BANZ	LL21,*-,AR4
	.line	27
	MAR	* ,AR2
	SBRK	6-LF8
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	*+
	SUBK	1
	SUB	* 
	BGZ	L32
	.line	28
	LACK	0
	SACL	* 
	B	L33
L32:
	.line	27
	LAC	* 
	ADDK	1
	SACL	* 
L33:
	.line	32
	MAR	* ,AR2
	ADRK	7-LF8
	BLDD	*+,#_uHPGLPage
	.line	33
	BLDD	* ,#_bXRAMHigh,AR1
	.line	34
	CALL	_MC_SRAMPage
	.line	37
	LACK	1
EPI0_8:
	.line	38
	SBRK	6
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	111,000000000H,5

	.sym	_m_pQ_GetQueueRemain,_m_pQ_GetQueueRemain,36,2,0
	.globl	_m_pQ_GetQueueRemain

	.func	318
******************************************************
* FUNCTION DEF : _m_pQ_GetQueueRemain
******************************************************
_m_pQ_GetQueueRemain:

LF9	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,2
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF9,24,9,16,__LINEMOTIONCODE
	.sym	_len,1,4,1,16
	.line	2
	.line	4
	LARK	AR2,-3+LF9
	MAR	*0+
	LAR	AR3,* 
	LAR	AR4,* ,AR4
	SSXM
	ADRK	2
	LAC	* ,AR3
	ADRK	3
	SUB	* ,AR2
	ADRK	4-LF9
	SACL	* 
	BGEZ	L35
	.line	5
	MAR	* ,AR3
	SBRK	2
	ADD	* ,AR2
	SACL	* 
L35:
	.line	6
	NEG
	MAR	* ,AR4
	MAR	*-
	ADD	* ,AR2
	SACL	* 
	.line	7
	LAC	* 
EPI0_9:
	.line	8
	MAR	* ,AR1
	SBRK	3
	LAR	AR0,* 
	RET

	.endfunc	325,000000000H,2

	.sym	_m_pQ_GetQueueLen,_m_pQ_GetQueueLen,36,2,0
	.globl	_m_pQ_GetQueueLen

	.func	310
******************************************************
* FUNCTION DEF : _m_pQ_GetQueueLen
******************************************************
_m_pQ_GetQueueLen:

LF10	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,2
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF10,24,9,16,__LINEMOTIONCODE
	.sym	_len,1,4,1,16
	.line	2
	.line	4
	LARK	AR2,-3+LF10
	MAR	*0+
	LAR	AR3,* 
	LAR	AR4,* ,AR4
	SSXM
	ADRK	2
	LAC	* ,AR3
	ADRK	3
	SUB	* ,AR2
	ADRK	4-LF10
	SACL	* 
	BGEZ	L37
	.line	5
	MAR	* ,AR3
	SBRK	2
	ADD	* ,AR2
	SACL	* 
L37:
	.line	6
	LAC	* 
EPI0_10:
	.line	7
	MAR	* ,AR1
	SBRK	3
	LAR	AR0,* 
	RET

	.endfunc	316,000000000H,2

	.sym	_m_pQ_GetPreID,_m_pQ_GetPreID,104,2,0,.fake1
	.globl	_m_pQ_GetPreID

	.func	272
******************************************************
* FUNCTION DEF : _m_pQ_GetPreID
******************************************************
_m_pQ_GetPreID:

LF11	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,4
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF11,24,9,16,__LINEMOTIONCODE
	.sym	_sg,1,24,1,16,.fake1
	.sym	_u1,2,14,1,16
	.sym	_bHigh,3,4,1,16
	.line	2
	.line	6
	LARK	AR2,2
	MAR	*0+
	BLKD	#_uHPGLPage,*+
	.line	7
	BLKD	#_bXRAMHigh,* ,AR1
	.line	8
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	9
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	10
	CALL	_MC_SRAMPage
	.line	16
	MAR	* ,AR2
	LARK	AR2,-3+LF11
	MAR	*0+
	LAR	AR3,* ,AR3
	LAC	* 
	SUBK	1
	SACL	* ,AR0
	ADDK	1
	SACL	* 
	LT	* ,AR3
	MPYK	18
	PAC
	ADRK	4
	ADD	* ,AR2
	ADRK	4-LF11
	SACL	* ,AR3
	.line	19
	SSXM
	SBRK	4
	LAC	* 
	BGEZ	L39
	MAR	*+
	LAC	*-
	SUBK	1
	SACL	* 
L39:
	.line	23
	MAR	* ,AR2
	MAR	*+
	BLDD	*+,#_uHPGLPage
	.line	24
	BLDD	* ,#_bXRAMHigh,AR1
	.line	25
	CALL	_MC_SRAMPage
	.line	28
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	ZALS	* 
EPI0_11:
	.line	29
	MAR	* ,AR1
	SBRK	5
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	300,000000000H,4

	.sym	_m_pQ_GetNextID,_m_pQ_GetNextID,104,2,0,.fake1
	.globl	_m_pQ_GetNextID

	.func	242
******************************************************
* FUNCTION DEF : _m_pQ_GetNextID
******************************************************
_m_pQ_GetNextID:

LF12	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,4
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF12,24,9,16,__LINEMOTIONCODE
	.sym	_sg,1,24,1,16,.fake1
	.sym	_u1,2,14,1,16
	.sym	_bHigh,3,4,1,16
	.line	2
	.line	6
	LARK	AR2,2
	MAR	*0+
	BLKD	#_uHPGLPage,*+
	.line	7
	BLKD	#_bXRAMHigh,* ,AR1
	.line	8
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	9
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	10
	CALL	_MC_SRAMPage
	.line	16
	MAR	* ,AR2
	LARK	AR2,-3+LF12
	MAR	*0+
	LAR	AR3,* ,AR3
	LAC	* 
	ADDK	1
	SACL	* ,AR0
	SUBK	1
	SACL	* 
	LT	* ,AR3
	MPYK	18
	PAC
	ADRK	4
	ADD	* ,AR2
	ADRK	4-LF12
	SACL	* 
	.line	19
	SBRK	4-LF12
	LAR	AR4,* ,AR4
	SSXM
	LAC	* ,AR3
	SBRK	3
	SUB	* 
	BLZ	L41
	LACK	0
	MAR	* ,AR4
	SACL	* 
L41:
	.line	23
	MAR	* ,AR2
	ADRK	5-LF12
	BLDD	*+,#_uHPGLPage
	.line	24
	BLDD	* ,#_bXRAMHigh,AR1
	.line	25
	CALL	_MC_SRAMPage
	.line	28
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	ZALS	* 
EPI0_12:
	.line	29
	MAR	* ,AR1
	SBRK	5
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	270,000000000H,4

	.sym	_m_pQ_GetEndID,_m_pQ_GetEndID,104,2,0,.fake1
	.globl	_m_pQ_GetEndID

	.func	356
******************************************************
* FUNCTION DEF : _m_pQ_GetEndID
******************************************************
_m_pQ_GetEndID:

LF13	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,5
	LAR	AR0,*0+,AR2

	.sym	_m_pQ,-3+LF13,24,9,16,__LINEMOTIONCODE
	.sym	_sindex,1,4,1,16
	.sym	_sg,2,24,1,16,.fake1
	.sym	_u1,3,14,1,16
	.sym	_bHigh,4,4,1,16
	.line	2
	.line	4
	LARK	AR2,-3+LF13
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	ADRK	2
	LAC	* ,AR2
	ADRK	4-LF13
	SACL	* 
	.line	7
	ADRK	2
	BLKD	#_uHPGLPage,*+
	.line	8
	BLKD	#_bXRAMHigh,* ,AR1
	.line	9
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	10
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	11
	CALL	_MC_SRAMPage
	.line	14
	SSXM
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	LAC	* 
	SUBK	1
	SACL	* 
	BGEZ	L43
	.line	15
	SBRK	4-LF13
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	* ,AR2
	SUBK	1
	ADRK	4-LF13
	SACL	* 
L43:
	.line	20
	LT	* 
	MPYK	18
	SBRK	4-LF13
	LAR	AR3,* ,AR3
	PAC
	ADRK	4
	ADD	* ,AR2
	ADRK	5-LF13
	SACL	*+
	.line	25
	BLDD	*+,#_uHPGLPage
	.line	26
	BLDD	* ,#_bXRAMHigh,AR1
	.line	27
	CALL	_MC_SRAMPage
	.line	30
	MAR	* ,AR2
	LARK	AR2,2
	MAR	*0+
	ZALS	* 
EPI0_13:
	.line	31
	MAR	* ,AR1
	SBRK	6
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	386,000000000H,5

	.sym	_m_pQ_GetEndData,_m_pQ_GetEndData,36,2,0
	.globl	_m_pQ_GetEndData

	.func	326
******************************************************
* FUNCTION DEF : _m_pQ_GetEndData
******************************************************
_m_pQ_GetEndData:

LF14	.set	0

	POPD	*+
	SAR	AR0,*+
	SAR	AR1,*
	LARK	AR0,4
	LAR	AR0,*0+,AR2

	.sym	_dat,-3+LF14,24,9,16,.fake1
	.sym	_m_pQ,-4+LF14,24,9,16,__LINEMOTIONCODE
	.sym	_sindex,1,4,1,16
	.sym	_u1,2,14,1,16
	.sym	_bHigh,3,4,1,16
	.line	2
	.line	3
	LARK	AR2,-4+LF14
	MAR	*0+
	LAR	AR3,* ,AR3
	SSXM
	ADRK	2
	LAC	* ,AR2
	ADRK	5-LF14
	SACL	*+
	.line	6
	BLKD	#_uHPGLPage,*+
	.line	7
	BLKD	#_bXRAMHigh,* ,AR1
	.line	8
	LACK	0
	LDPK	_uHPGLPage
	SACL	_uHPGLPage
	.line	9
	LDPK	_bXRAMHigh
	SACL	_bXRAMHigh
	.line	10
	CALL	_MC_SRAMPage
	.line	13
	SSXM
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	LAC	* 
	SUBK	1
	SACL	* 
	BGEZ	L45
	.line	14
	SBRK	5-LF14
	LAR	AR3,* ,AR3
	MAR	*+
	LAC	* ,AR2
	SUBK	1
	ADRK	5-LF14
	SACL	* 
L45:
	.line	19
	LT	* 
	MPYK	18
	SBRK	5-LF14
	LAR	AR3,* ,AR3
	PAC
	ADRK	4
	ADD	* ,AR0
	SACL	* 
	LAR	AR4,* ,AR2
	MAR	*+
	LAR	AR5,* ,AR4
	LARK	AR3,17
LL29:
	LAC	*+,AR5
	SACL	*+,AR3
	BANZ	LL29,*-,AR4
	.line	24
	MAR	* ,AR2
	ADRK	5-LF14
	BLDD	*+,#_uHPGLPage
	.line	25
	BLDD	* ,#_bXRAMHigh,AR1
	.line	26
	CALL	_MC_SRAMPage
	.line	29
	SSXM
	MAR	* ,AR2
	LARK	AR2,1
	MAR	*0+
	LAC	* 
EPI0_14:
	.line	30
	MAR	* ,AR1
	SBRK	5
	LAR	AR0,*-
	PSHD	*
	RET

	.endfunc	355,000000000H,4

	.sym	_m_pQ_Clear,_m_pQ_Clear,32,2,0
	.globl	_m_pQ_Clear

	.func	207
******************************************************
* FUNCTION DEF : _m_pQ_Clear
******************************************************
_m_pQ_Clear:

LF15	.set	1

	SAR	AR0,*+
	SAR	AR1,*
	LAR	AR0,*+,AR2

	.sym	_m_pQ,-3+LF15,24,9,16,__LINEMOTIONCODE
	.line	2
	.line	3
	LARK	AR2,-3+LF15
	MAR	*0+
	LAR	AR3,* ,AR3
	LACK	0
	SACL	*+
	.line	4
	SPLK	#14996,*+
	.line	5
	SACL	*+
	.line	6
	SACL	*+
	.line	11
	SPLK	#48428,* 
EPI0_15:
	.line	13
	MAR	* ,AR1
	SBRK	2
	LAR	AR0,* 
	RET

	.endfunc	219,000000000H,1
	.end
