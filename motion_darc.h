//Motion_Darc.h

#ifndef _MOTION_DARC_H_
#define _MOTION_DARC_H_


//#define  MAXROTATEVEL  	250000		//最大转刀速度250k
#define DECVELOCITY 	1			//减速
#define INCVELOCITY 	0  			//加速
#define YUNVELOCITY		2			//匀速
#define MAXMOTION_R		1000000.0f	// 弧的最大 模长 半径 R, 1625000.0f  //21bits , 实测得到
#define MAXCIRCLE_r 	1000000.0f	// 当为 r=500k~4000k时, 由 MAXMOTION_R 限为 直线运动, 以保证精度.  模长需 * 4,  1625000.0f  //21bits , 实测得到
#define MINCIRCLE_r		20.0f		// 10.0f		//最小半径10pulse
#define MINARCS			30.0F		// 最小 弧长
#define ENABLEPAUSE 	1			//允放暂停
#define ENABLECANCEL	1			//
#define NOPAUSE			0			//不允暂停
#define NOCANCEL		0
#define LOADSPEED		1			//调入速度
#define SACCMODE		1		    //s加速方式
#define TACCMODE		0			//T加速方式
#define POSITIVE		1			//正方向
#define NEGATIVE		0			//负方向
#define ISARC			1
#define NOARC			0


#endif

