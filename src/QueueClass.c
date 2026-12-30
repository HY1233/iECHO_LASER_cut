/////////////////////////////////////////////////////////////////////////
// QueueClass.h
// 队列模板类
// 2007.11.20 wyj 创建
//////////////////////////////////////////////////////////////////////////
#include "QueueClass.h"
#include "string.h"
//#include "include\Type_def.h"
//#include "typedef_file.h"
//#include "include\extern_virtual_main.h"
#include "KoryHPGL.H"
#include "DSP28x_Project.h"     // Device Headerfile and Include File

//2006年5月29 WYJ建
//////////////////////////////////////////////////////////////////////////
#ifndef NULL
#define NULL 0
#endif


//--------------HPGL解码区------------------------

//------------------------------------------------

//LINEMOTIONCODEQUE m_pQ_v,QFlat;  //HPGL命令缓存

//----------new---------
//#pragma CODE_SECTION(Curve_pQ_GetNextID,"RamFuncs");
#pragma CODE_SECTION(Curve_pQ_Remove,"RamFuncs");
#pragma CODE_SECTION(Get_pQ_Next,"RamFuncs");

#pragma CODE_SECTION(MoveQUEDataP,"RamFuncs");	// scia 接收中断子程序
//#pragma CODE_SECTION(SetQUEDataLen,"RamFuncs");
#pragma CODE_SECTION(Curve_pQ_GetQueueLen,"RamFuncs");	// 队列长度
//#pragma CODE_SECTION(GetQUEEndDataLen,"RamFuncs");
//#pragma CODE_SECTION(ReadWriteEndQUEData,"RamFuncs");
#pragma CODE_SECTION(GetQueueEndPoint,"RamFuncs");



//--------------------------------------------------
#pragma DATA_SECTION(HpglCurve,"HpglCommandCode");
//#pragma DATA_SECTION(HpglCurveVel,"HpglCommandCode2");  // 保 存 速 度 pHpglCommandCode

//--------------------------------------------------
#define HPGLMAXSRAMSIZE_LARGE   1100 //540	//720	//560	//494	//504	//530	//440	//200	//180	//200
#define HPGLMAXSRAMSIZE     	HPGLMAXSRAMSIZE_LARGE-5	//500	//440	//200	//180	//200	
#define INSERTMAXSIZE			1	//160	// 可插入的最大点数 , 按最大每点分4点, 160/4 = 40 点

//----------- EEpromTemp 与 pHpglCurve 共用体----------
	sHpglLine   HpglCurve[HPGLMAXSRAMSIZE_LARGE]; // 540 点 Hpgl file 解码队列
	unsigned int *pEEpromTemp = (unsigned int *)HpglCurve ;	//[600];//600
	
	//----- 使用 ram2 -----------------
//	psHpglLine  pHpglCurve[HPGLMAXSRAMSIZE_LARGE+1]; // 全局 变量 内存中, 指 针 , 合 并 小 线 段  专 用


//-----------------------------------------------
//F32			HpglCurveVel[HPGLMAXSRAMSIZE_LARGE+1]; //在 SARAM 中 速度
HpglLine	FirstCurveLine;	// 用 于 保 存 曲 线 首 点, 直 线 运 动 时 用
HPGLLINECURVE Curve_pQ_v;		//hpgl queue
//sHpglLineA pxline;	// 带速度
//-----------------local function-------------------
void key_QUE_put(Keyrecqueue * queue,ELEMENT e);
ELEMENT key_QUE_get(Keyrecqueue * queue);
bool IsKeyQueueEmpty(Keyrecqueue * queue);
void key_QUE_CLS(Keyrecqueue * queue);

//int MoveQUEDataP(receivebufferqueue * queue,int *pOld);




//-----------------------------------------
void Curve_pQ_ini(PHPGLLINECURVE m_pQ)
{
	m_pQ->m_pPos=1;
	m_pQ->m_nMaxElements=HPGLMAXSRAMSIZE; //535
	m_pQ->m_pEnd=1;    
	m_pQ->m_pHead=1;
	m_pQ->m_pElements=HpglCurve;	//取曲线起始点
}
//psHpglLine GetCurve1HeadAddress(void) // 取空块的首地址
//{
//	return HpglCurve1;
//}
int GetCurve1MaxLen(void)
{
	return INSERTMAXSIZE;
}
int GetQueueBlockEmptyLen(PHPGLLINECURVE m_pQ)	// 取队列块空下长度
{
	return (HPGLMAXSRAMSIZE_LARGE - m_pQ->m_pEnd); //返回 空块长度
}
psHpglLine GetQueueBlockEmptyHeadID(PHPGLLINECURVE m_pQ) // 取空块的首地址
{
	psHpglLine sg;
	 sg=&(m_pQ->m_pElements[m_pQ->m_pEnd]);
	return sg;
}
//psHpglLine GetQueueBlockEndID(PHPGLLINECURVE m_pQ)  // 取 数 据 尾 地 址
//{
//	psHpglLine sg;
//	 sg=&(m_pQ->m_pElements[m_pQ->m_pEnd-1]);
//	return sg;
//}

psHpglLine GetQueueBlockHeadID(PHPGLLINECURVE m_pQ) // 取块的首地址
{
	psHpglLine sg;
	 sg=&(m_pQ->m_pElements[m_pQ->m_pHead]);
	return sg;
}
psHpglLine GetQueueBlockZeroHeadID(PHPGLLINECURVE m_pQ) // 取 绝对首地址 ( 0 地 址)
{
	psHpglLine sg;
	 sg=&(m_pQ->m_pElements[0]);
	return sg;
}
//----------------非队列-----------------------------
extern 	HpglLine F_PFPos;	// 刀眼座标
int lineAllcnt = 0;	//MaxMotionCodeNo;
BOOL Curve_pQ_m_Append(pHpglLine  pElement,PHPGLLINECURVE m_pQ, int linecnt) //含圆弧 F_AA, 注: pHpglLine 一定不能为 psHpglLine
{
		//pHpglLine  pElement1;
		//int bPF;

		//--------------------------------
		if(lineAllcnt >= MaxMotionCodeNo )	return  FALSE;	// 无内存直接返回
		if(m_pQ->m_pEnd >= m_pQ->m_nMaxElements) return FALSE;	// 无内存直接返回

		//-------- 加入 ---------
		lineAllcnt += linecnt;  // 解码后需要的内存
		//bPF = 0;
		//----- 首点 只 Pos 有意义, 其它无效 -----------------
		if(m_pQ->m_pEnd == m_pQ->m_pHead )	//空 首点 只 Pos 有意义, 其它无效
		{
			lineAllcnt += 4;		// 首点多加 4 点, 预留分线空间
			m_pQ->m_pElements[m_pQ->m_pEnd].nCommandID 	= pElement->nCommandID;
			m_pQ->m_pElements[m_pQ->m_pEnd].SpNum 		= pElement->SpNum;
			m_pQ->m_pElements[m_pQ->m_pEnd].Pos	 		= pElement->lastPos;	//effect 首点
			m_pQ->m_pElements[m_pQ->m_pEnd].anglet	 	= pElement->angle0;		//effect 首角
			//m_pQ->m_pElements[m_pQ->m_pEnd].Axis3Vel 	= pElement->vel;		//以 r 用作速度 effect
			m_pQ->m_pElements[m_pQ->m_pEnd].r	 		= pElement->r;	 // r 用作速度
			m_pQ->m_pElements[m_pQ->m_pEnd].angle	 	= pElement->angle; //方向 角
			m_pQ->m_pElements[m_pQ->m_pEnd].arcs	 	= pElement->arcs;	// 长度,
			m_pQ->m_pElements[m_pQ->m_pEnd].laserPwr	= pElement->laserPwr;
			m_pQ->m_pElements[m_pQ->m_pEnd].Fun_V		= 0;	//pElement->dv;
		
			m_pQ->Hpglacc = pElement->acc;		//effect
			m_pQ->Hpglvel = pElement->vel;		//effect
			FirstCurveLine	= *pElement;		//保存首点
			m_pQ->m_pEnd++;
		}
		//------- 本线终点 , 含 刀眼 -----------------
		m_pQ->m_pElements[m_pQ->m_pEnd].nCommandID 	= pElement->nCommandID;
		m_pQ->m_pElements[m_pQ->m_pEnd].SpNum 		= pElement->SpNum;
		m_pQ->m_pElements[m_pQ->m_pEnd].Pos	 		= pElement->Pos;	
		m_pQ->m_pElements[m_pQ->m_pEnd].anglet	 	= pElement->anglet;
		m_pQ->m_pElements[m_pQ->m_pEnd].r	 		= pElement->r;	// r 用作速度
		m_pQ->m_pElements[m_pQ->m_pEnd].angle	 	= pElement->angle; // 圆心角 + 方向
		m_pQ->m_pElements[m_pQ->m_pEnd].arcs	 	= pElement->arcs;	// 长度, F_CA 表示周长
		m_pQ->m_pElements[m_pQ->m_pEnd].laserPwr	= pElement->laserPwr;
		m_pQ->m_pElements[m_pQ->m_pEnd].Fun_V		= pElement->funpara; // 功能值
		//------- 弧圆 终点 -----------------------------------

		m_pQ->m_pEnd++;


		return TRUE; 
}
//int Filed2mm = 80;	// 80 个 0.025mm
extern f32 GetCutDirectionA(F32 dx,F32 dy,F32 *psxy);
//当 bLineAdd = 1 时, 加入到上一线段(线段长度相加)
//只能是直线,是圆弧则出错
BOOL Curve_pQ_m_AppendA(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int  linecnt) // 插入首点。  注: pHpglLine 一定不能为 psHpglLine
{
	lineAllcnt = 0;

	if(pElement->nCommandID == F_AA)
	{
		linecnt = 5;	//  弧 则设为最大
	}
	return (Curve_pQ_m_Append(pElement,m_pQ,linecnt));
}
// 取合 并 点 上 点 的 座标 点 及 anglet 到 pLine 的 lastPos 及 angle0 中
BOOL FetchCurve_binLastPoint(pHpglLine  pLine,PHPGLLINECURVE m_pQ) //注: pHpglLine 一定不能为 psHpglLine
{
		int bFlag = TRUE;
		if(m_pQ->m_pEnd < 3) { ESTOP0; m_pQ->m_pEnd = 3; bFlag = FALSE; }	// 出错 ERROR

		//-------- 其它 线 ------------------
		pLine->lastPos = m_pQ->m_pElements[m_pQ->m_pEnd-2].Pos;
		if(m_pQ->m_pEnd == 3) 	//首 点 角 空走 到位
			pLine->angle0  = m_pQ->m_pElements[m_pQ->m_pEnd-1].anglet;  // 取  上 点 角 即可 ，首 点 角 空走 到位
		else
			pLine->angle0  = m_pQ->m_pElements[m_pQ->m_pEnd-2].anglet; // 取 合 并 前 的 点 角
			
		
		return bFlag;
}


//BOOL Curve_pQ_InsertHead(psHpglLine pElement,PHPGLLINECURVE m_pQ)
//{		
//	if(m_pQ->m_pHead < 1) return FALSE;
//	m_pQ->m_pElements[m_pQ->m_pHead--]= *pElement;
//	return TRUE;
//}

//BOOL Curve_pQ_HeadDec(PLINEMOTIONCODEQUE m_pQ)
//{
//	if(m_pQ->m_pHead < 1) return FALSE;
//	m_pQ->m_pHead--;
//	return TRUE;
//}

//取数值,非循环队列

sHpglLine *Curve_pQ_Remove(PHPGLLINECURVE m_pQ)
{
	sHpglLine  *pElement = 0L;
	if(m_pQ->m_pEnd == m_pQ->m_pHead) { return pElement;}
	//pxline.hpglvel = HpglCurveVel[m_pQ->m_pHead];
	pElement = &m_pQ->m_pElements[m_pQ->m_pHead++];
	m_pQ->m_pPos = m_pQ->m_pHead;
	// *pxline.pLine = pElement;
	return pElement;
}


//void Curve_pQ_RemoveA(PHPGLLINECURVE m_pQ) // 取对应的 hpgl限速点
//{
//	psHpglLine  pElement;
//	if(m_pQ->m_pEnd == m_pQ->m_pHead) {*pxline.pLine = 0;}
//	pxline.hpglvel = HpglCurveVel[m_pQ->m_pHead]; // 取本点的限速
//	pElement = &m_pQ->m_pElements[m_pQ->m_pHead++];  // 取 本 点 座标
//	m_pQ->m_pPos = m_pQ->m_pHead;
//	*pxline.pLine = pElement;
//}


psHpglLine Curve_pQ_RemoveHead(PHPGLLINECURVE m_pQ) // 取对应的 hpgl限速点
{
	psHpglLine  pElement = 0L;
	if(m_pQ->m_pEnd == m_pQ->m_pHead) { return pElement; }
	//pxline.hpglvel = 0.0;
	pElement = &m_pQ->m_pElements[m_pQ->m_pHead++];
	m_pQ->m_pPos = m_pQ->m_pHead;
	// *pxline.pLine = pElement;
	return pElement;
}


psHpglLine Curve_pQ_Insert(PHPGLLINECURVE m_pQ, psHpglLine pp) // 在 线 尾 加 入 一 点
{
	psHpglLine  pElement;
	pElement = &m_pQ->m_pElements[m_pQ->m_pEnd++];
	*pElement = *pp;  //save

	return pElement;
}


psHpglLine Curve_pQ_InsertHead(PHPGLLINECURVE m_pQ, psHpglLine pp) // 在 线 首 加 入 一 点
{		
	psHpglLine  pElement;
	if(m_pQ->m_pHead > 0) m_pQ->m_pHead--;
	pElement = &m_pQ->m_pElements[m_pQ->m_pHead];
	*pElement = *pp;  //save
	return pElement;
}

//取数值,非循环队列
//取数值 , 取下一数据 ,不移指针
psHpglLine Get_pQ_Next(PHPGLLINECURVE m_pQ)
{
	psHpglLine  pElement;
	if(m_pQ->m_pEnd == m_pQ->m_pHead) return 0;
	pElement = &m_pQ->m_pElements[m_pQ->m_pHead];
	return pElement;
}


//BOOL Curve_pQ_RemoveEnd(psHpglLine  pElement,PHPGLLINECURVE m_pQ)
//{
//	if(m_pQ->m_pEnd == m_pQ->m_pHead) return FALSE;
//	
//	*pElement = m_pQ->m_pElements[m_pQ->m_pEnd--];
//	return TRUE;
//
//}

//清空队列
void Curve_pQ_Clear(PHPGLLINECURVE m_pQ)
{
	m_pQ->m_pPos=1;
	m_pQ->m_pEnd=1;    
	m_pQ->m_pHead=1;
	m_pQ->m_pElements=HpglCurve;	//取曲线起始点
	lineAllcnt  = 0;	// 长度清 0
}

////////////////////////////////////
//操作修改函数
////////////////////////////////////
BOOL Curve_pQ_IsEmpty(PHPGLLINECURVE m_pQ)
{
	if(m_pQ->m_pHead==m_pQ->m_pEnd)	return TRUE;
	else				return FALSE;
}

//int Curve_pQ_PreMovePos(PHPGLLINECURVE m_pQ)	//反向移动指针
//{ 		
//	if(m_pQ->m_pPos > m_pQ->m_pHead)
//		m_pQ->m_pPos--;
//	else
//		m_pQ->m_pPos = m_pQ->m_pHead;
//	return m_pQ->m_pPos;
//}

//int Curve_pQ_MovePos(PHPGLLINECURVE m_pQ)		//移动指针
//{
//	if(m_pQ->m_pPos < m_pQ->m_pEnd)
//		m_pQ->m_pPos++;
//	else
//		m_pQ->m_pPos = m_pQ->m_pEnd;
//	return m_pQ->m_pPos;
//}

psHpglLine Curve_pQ_GetNextID(PHPGLLINECURVE m_pQ)				//取当前指针,并序号加1
{
      psHpglLine sg;

	sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);
	if(m_pQ->m_pPos < m_pQ->m_pEnd)
		m_pQ->m_pPos++;
	else
		m_pQ->m_pPos = m_pQ->m_pEnd;
	return	sg;
}

psHpglLine Curve_pQ_GetPreID(PHPGLLINECURVE m_pQ)
{
	psHpglLine sg;
		
	sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);
	if(m_pQ->m_pPos > m_pQ->m_pHead)
		m_pQ->m_pPos--;
	else
		m_pQ->m_pPos = m_pQ->m_pHead;
	return	sg;
}

	
int  Curve_pQ_SetPos(BOOL bHead,PHPGLLINECURVE m_pQ)			//设置操作指针赶
{
	if(bHead) m_pQ->m_pPos=m_pQ->m_pHead;
	else	  m_pQ->m_pPos=m_pQ->m_pEnd;
	return	m_pQ->m_pPos;				//返回当前指针
}
// 非 循 环 队 列
int  Curve_pQ_GetQueueLen(PHPGLLINECURVE m_pQ)	//取已插入的个数
{
	int len;		
	len=m_pQ->m_pEnd-m_pQ->m_pHead;
	//if(len<0) len = 0;	// 
	return len;
}

//int  Curve_pQ_GetQueueRemain(PHPGLLINECURVE m_pQ)	//取剩余资源
//{
//	int len;		
//	len=m_pQ->m_pEnd-m_pQ->m_pHead;
//	if(len<0) len+=m_pQ->m_nMaxElements; 
//	len=m_pQ->m_nMaxElements-len;
//	return len;
//}

//int Curve_pQ_GetEndData(psHpglLine dat,PHPGLLINECURVE m_pQ)	//取尾数据
//{
//	int sindex=m_pQ->m_pEnd;
//		
//	if(sindex > 0) sindex--; 
//		 *dat=m_pQ->m_pElements[sindex];
//	return sindex;		//返回位置
//}

psHpglLine Curve_pQ_GetEndID(PHPGLLINECURVE m_pQ)
{
	psHpglLine sg;
	int sindex=m_pQ->m_pEnd;

	if(sindex > 0) sindex--; 
		 sg=&(m_pQ->m_pElements[sindex]);
	return sg;
}


//------------------------------------------
//use for baiyan gongkong
//----------合用部分-----------------------
//void m_pQ_ini(PLINEMOTIONCODEQUE m_pQ)
//{
//	m_pQ->m_pPos=0;
//	m_pQ->m_nMaxElements=HPGLMAXSRAMSIZE;
//	m_pQ->m_pEnd=0;    
//	m_pQ->m_pHead=0;
//	m_pQ->m_pElements=HpglCommand;	//取曲线起始点
//}

//----------------非队列-----------------------------
//BOOL m_pQ_m_Append(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ)
//{
//		BOOL bOk=FALSE;
//		if(m_pQ->m_pEnd < m_pQ->m_nMaxElements )	//队列绰�
//		{
//			m_pQ->m_pElements[m_pQ->m_pEnd] = *pElement;
//			m_pQ->m_pEnd++;
//			bOk=TRUE;
//		}	
//		return bOk;
//}

//BOOL m_pQ_InsertHead(PLINEMOTIONCODE pElement,PLINEMOTIONCODEQUE m_pQ)
//{		
//	if(m_pQ->m_pHead < 1) return FALSE;
//	m_pQ->m_pElements[m_pQ->m_pHead--]= *pElement;
//	return TRUE;
//}

//BOOL m_pQ_HeadDec(PLINEMOTIONCODEQUE m_pQ)
//{
//	if(m_pQ->m_pHead < 1) return FALSE;
//	m_pQ->m_pHead--;
//	return TRUE;
//}

//取数值
//BOOL m_pQ_Remove(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ)
//{
//	if(m_pQ->m_pEnd == m_pQ->m_pHead) return FALSE;
//	
//	*pElement = m_pQ->m_pElements[m_pQ->m_pHead++];
//	m_pQ->m_pPos = m_pQ->m_pHead;
//	return TRUE;
//}

//BOOL m_pQ_RemoveEnd(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ)
//{
//	if(m_pQ->m_pEnd == m_pQ->m_pHead) return FALSE;
//	
//	*pElement = m_pQ->m_pElements[m_pQ->m_pEnd--];
//	return TRUE;
//
//}

//清空队列
//void m_pQ_Clear(PLINEMOTIONCODEQUE m_pQ)
//{
//	m_pQ->m_pPos=0;
//	m_pQ->m_pEnd=0;    
//	m_pQ->m_pHead=0;
//	m_pQ->m_pElements=HpglCommand;	//取曲线起始�
//}

////////////////////////////////////
//操作修改函数
////////////////////////////////////
//BOOL m_pQ_IsEmpty(PLINEMOTIONCODEQUE m_pQ)
//{
//	if(m_pQ->m_pHead==m_pQ->m_pEnd)	return TRUE;
//	else				return FALSE;
//}

//int m_pQ_PreMovePos(PLINEMOTIONCODEQUE m_pQ)	//反向移动指针
//{ 		
//	if(m_pQ->m_pPos > m_pQ->m_pHead)
//		m_pQ->m_pPos--;
//	else
//		m_pQ->m_pPos = m_pQ->m_pHead;
//	return m_pQ->m_pPos;
//}

//int m_pQ_MovePos(PLINEMOTIONCODEQUE m_pQ)		//移动指针
//{
//	if(m_pQ->m_pPos < m_pQ->m_pEnd)
//		m_pQ->m_pPos++;
//	else
//		m_pQ->m_pPos = m_pQ->m_pEnd;
//	return m_pQ->m_pPos;
//}

//PLINEMOTIONCODE m_pQ_GetNextID(PLINEMOTIONCODEQUE m_pQ)				//取当前指针,并序号加1
//{
//      PLINEMOTIONCODE sg;
//
//	sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);
//	if(m_pQ->m_pPos < m_pQ->m_pEnd)
//		m_pQ->m_pPos++;
//	else
//		m_pQ->m_pPos = m_pQ->m_pEnd;
//	return	sg;
//}

//PLINEMOTIONCODE m_pQ_GetPreID(PLINEMOTIONCODEQUE m_pQ)
//{
//	PLINEMOTIONCODE sg;
//		
//	sg=&(m_pQ->m_pElements[m_pQ->m_pPos]);
//	if(m_pQ->m_pPos > m_pQ->m_pHead)
//		m_pQ->m_pPos--;
//	else
//		m_pQ->m_pPos = m_pQ->m_pHead;
//	return	sg;
//}

	
//int  m_pQ_SetPos(BOOL bHead,PLINEMOTIONCODEQUE m_pQ)			//设置操作指针指向首或尾
//{
//	if(bHead) m_pQ->m_pPos=m_pQ->m_pHead;
//	else	  m_pQ->m_pPos=m_pQ->m_pEnd;
//	return	m_pQ->m_pPos;				//返回当前指针
//}
	
//int  m_pQ_GetQueueLen(PLINEMOTIONCODEQUE m_pQ)	//取已插入的个数
//{
//	int len;		
//	len=m_pQ->m_pEnd-m_pQ->m_pHead;
//	if(len<0) len+=m_pQ->m_nMaxElements; 
//	return len;
//}

//int  m_pQ_GetQueueRemain(PLINEMOTIONCODEQUE m_pQ)	//取剩余资源
//{
//	int len;		
//	len=m_pQ->m_pEnd-m_pQ->m_pHead;
//	if(len<0) len+=m_pQ->m_nMaxElements; 
//	len=m_pQ->m_nMaxElements-len;
//	return len;
//}

//int m_pQ_GetEndData(PLINEMOTIONCODE dat,PLINEMOTIONCODEQUE m_pQ)	//取尾数据
//{
//	int sindex=m_pQ->m_pEnd;
//		
//	if(sindex > 0) sindex--; 
//		 *dat=m_pQ->m_pElements[sindex];
//	return sindex;		//返回位置
//}

//PLINEMOTIONCODE m_pQ_GetEndID(PLINEMOTIONCODEQUE m_pQ)
//{
//	PLINEMOTIONCODE sg;
//	int sindex=m_pQ->m_pEnd;
//
//	if(sindex > 0) sindex--; 
//		 sg=&(m_pQ->m_pElements[sindex]);
//	return sg;
//}



//------------键响应----------------------------------------------

void key_QUE_CLS(Keyrecqueue * queue)
{
	CPU_SR_ALLOC();

	DisableInterrupt;
  	queue->pHead = queue->pEnd =0 ;
	EnableInterrupt;
}

bool IsKeyQueueEmpty(Keyrecqueue * queue)
{
   if(queue->pHead == queue->pEnd ) 
   {
       return true;
   }
   else 
   {
      return false;
   }
}
//--------------sc------------------------------
extern U16 SetSem_Flg(U32 flagbit);
//取出键值
ELEMENT key_QUE_get(Keyrecqueue * queue)
{
   ELEMENT e;

   e=queue->value[queue->pHead++];
   queue->pHead=queue->pHead%MAXKEYSIZE; 

   return e;

}

//存入键值
void key_QUE_put(Keyrecqueue * queue,ELEMENT e)
{
	
   queue->value[queue->pEnd++]=e;
   queue->pEnd=queue->pEnd%MAXKEYSIZE;
   if(queue->pHead == queue->pEnd )   
   {
     queue->pHead++;
     queue->pHead=queue->pHead%MAXKEYSIZE; 
   }
   //------- 设置 键 标志 ----------
   SetSem_Flg(0x0800); //Sem_Flg 0x0800
}
//---------------------------------------
//     文件发送
//////////////////////////////////////
extern unsigned char SciaRxBlock_Expand[ ];	//QSCIARXBUFSIZE QSCIARXBUFSIZE
extern unsigned char SciaReceiveDataBuf1[];
extern unsigned char SciaReceiveDataBuf2[];
extern unsigned char SciaReceiveDataBuf3[];
extern bufferqueue  SciaRx_NotFile_cmd;
void Data_QUE_new(receivebufferqueue * queue)  // scia 文件接收区 清 0
{
   //int i; //j;
	CPU_SR_ALLOC();

	DisableInterrupt;
   queue->receiveBuf[0].bExpand = 0;
   queue->pHead = queue->pEnd =0;
   queue->receiveBuf[0].Data_l = 0;
   queue->receiveBuf[0].len = 0;
   queue->receiveBuf[0].RecBuf = SciaReceiveDataBuf1;
   memset(queue->receiveBuf[0].RecBuf,0,SCIARXBUFSIZE);
   queue->receiveBuf[0].pExtraStr = 0;

   queue->receiveBuf[1].bExpand = 0;
   queue->receiveBuf[1].Data_l = 0;
   queue->receiveBuf[1].len = 0;
   queue->receiveBuf[1].RecBuf = SciaReceiveDataBuf2;
   memset(queue->receiveBuf[1].RecBuf,0,SCIARXBUFSIZE);
   queue->receiveBuf[1].pExtraStr = 0;

   SciaRx_NotFile_cmd.bExpand = 1;
   SciaRx_NotFile_cmd.pExtraStr = (unsigned char *)0;
   SciaRx_NotFile_cmd.RecBuf = SciaReceiveDataBuf3;  //2500 SciaRx_NotFile_cmd

   EnableInterrupt;
}

//------------------------------------------------
//no use 
//bool IsQueueEmpty(receivebufferqueue * queue)
//{
//   if(queue->pHead == queue->pEnd )
//   {
//       return true;
//   }
//   else
//   {
//      return false;
//   }
//}

bufferqueue * GetDataFrame(receivebufferqueue * queue)  // 不移指针
{
	bufferqueue *pbuf =  &queue->receiveBuf[queue->pHead];

	if(pbuf->pExtraStr != (unsigned char *)0 && SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0  ) // 两个都不为
	{
		ESTOP0;	// 两个都不为 0， 可能有错误
		//printf(" RecBuf_Both_Full Err. ");
		return  pbuf;
	}
	else if(pbuf->pExtraStr != (unsigned char *)0)
	{
		return pbuf;
	}
	else if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0 )
	{
		return &SciaRx_NotFile_cmd;
	}else{
		return (bufferqueue *)0;
	}
}


bufferqueue *GetQueueEndPoint(receivebufferqueue * queue)  // 不移指针
{
	return &queue->receiveBuf[queue->pEnd];
}


//移动指针, 保存已接收的数据
// use 移动尾指针, 若满则 丢掉以前的
int MoveQUEDataP(receivebufferqueue * queue,int *pOld)
{
   *pOld = queue->pEnd;
   queue->pEnd++;
   queue->pEnd=queue->pEnd%DATAMAXKEYSIZE;

   	if(queue->pHead == queue->pEnd )   
   	{
		queue->pEnd = *pOld; // 恢复
   		return FALSE;// 无空间则覆盖以前数据
	}
   else		  return TRUE;
}

//void ResetQUEDataP(receivebufferqueue * queue,int PointOld)
//{
//   queue->pEnd = PointOld;
//}
