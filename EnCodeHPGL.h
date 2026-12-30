
//////////////////////////////////////////////////////////////////////
//程序名: // EnCodeHPGL.h: interface for the EnCodeHPGL class.
//类型:   HPGL 解码类  
//时间:   2007.11.16 wyj 创建
/////////////////////////////////////////////////////////////////////
#ifndef EnCodeHPGL_H
#define EnCodeHPGL_H

#include "..\include\Type_def.h"
#include "include\KoryHPGL.H"	//解码函数返回值定义
#include "math.h"


int EnCodeHPGL_MKCutterPenNo(int *penno,int *pensocket);
//BOOL SaveDesignPara(PDESIGNPARA pPara);

unsigned int EnCodeHPGL_MC_ReadHPGL(HpglLine *lPos);

BOOL EndEnCode(void);
//BOOL HPGL_InitializeCutFile(void);
BOOL HPGL_Initialize(void); // 不删 HpglEncode 线程 


#endif
