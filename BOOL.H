/*********************************************************************
*
*	布尔变量头文件
*   文件名: bool.h 
*   功能：定义布尔变量                                    
*   最后更新日期：2004.1.6
*
*********************************************************************/
#ifdef __cplusplus
extern "C" {
#endif

#ifndef _BOOL_
#define _BOOL_
#endif

#ifndef bool
#define bool int
#endif

#ifndef true
#define true (1==1)
#endif

#ifndef false
#define false !true
#endif

#ifndef BOOL
#define BOOL int
#endif

#ifndef TRUE
#define TRUE (1==1)
#endif

#ifndef  FALSE
#define FALSE !true
#endif

#ifdef __cplusplus
}
#endif /* extern "C" */

//#endif  // end of DSP2833x_I2C_H definition
