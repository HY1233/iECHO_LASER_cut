//////////////////////////////////////////////////////////
// Koryqueue.h
// 通用队列头文件
// 2007.11.20  wyj 创建
///////////////////////////////////////////////////////////
#ifndef KoryQueue_H
#define KoryQueue_H

#ifdef __cplusplus
extern "C" {
#endif

#include "QueueClass.h"

//classtype: 1--直线,2--曲线,3--刀笔
//用于Motion Code
#define		LINEARTYPE  1  //抬着刀或落着刀运动
#define		CURVETYPE	2  //曲线运动
#define		STOCKTYPE	3  //落刀或笔
#define		LINEARTYPE1  4 //落着刀运动
#define		LINEARTYPE2  5 //KORYMOTION直线运动
//#define		CURVETYPE1	5  //曲线运动
#define     WAITTYPE	6  //等待100ms
#define		TURNTYPE	7	//无条件转刀

//typedef QueueClass<COMMANDELEMENT,4000> CommandQueue,*pCommandQueue;	//命令队列
//typedef QueueClass<LINEMOTIONCODE,1500> CommandQueue,*pCommandQueue;	//命令队列
//typedef QueueClass<PathAndVel,100> PathQueue,*pPathQueue;		//路径速度队列

//typedef QueueClass<LINEMOTIONCODE,10> CommandQueueFlat,*pCommandQueueFlat;	//命令队列 

#ifdef __cplusplus
}
#endif /* extern "C" */

#endif 
