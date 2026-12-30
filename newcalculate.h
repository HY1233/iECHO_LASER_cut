//文件名:newcalculate.h
//Date: 2006.5.30

/////////////////////////////////////////////////////////////////
/******************************************************************************
	FPGA定义刀笔控制命令
	FPGA定义脉冲控制命令字
*******************************************************************************/
//*
//命令字
#define	downpen_c		0x02	//落笔
#define	uppen_c			0x03	//抬笔
#define	updowncutter_c  0x04	//抬落刀(电机落刀)
//#define	penpressure		0x05	//笔压(用作刀压)
#define	cutterpressure	0x06	//刀压(暂时未用)
#define	delay1ms		0x07	//延时1ms命令
#define downcutter_c	0x08	//落刀(电磁落刀)
#define uphalfcutter_c  0x09	//全刀刀压减半(电磁转刀用)
#define downhalfcutter_c 0x0a   //全刀刀压(电磁转刀用)
#define halfcutter_c	0x0b	//半刀落
//*/

#define upcutter   		0
#define downcutter 		1
#define PEN		   		2		//笔
#define CUTTER	   		3		//刀
#define HALF_CUTTER 	4		//半刀
//默认值
#define fullcutterA		1700 	//离底0.02763R mm(R=5mm,0.13815),2000步=90度
#define halfcutterA  	1550	//离底0.061809R mm (R=5mm,0.309)
#define MAXCUTTER		2000	//最大行程
////////////////////////////////////////////////////////////////////////

//常量定义1
//#define Rotate_L 		30		//旋转长40
#define CurveAcc		0.30	//0.30f	//0.28	//0.30f	//曲线加是直线加速的x倍
#define line_rk	  		3.0f	//转角时插线分母


//常量定义2
#define R_K		  		1.3f	//刀长系数(必须>1.2,此值不需修改)
#define LINE_ACC		0.8		//刀割直线时的加速度
#define step_L 			8		//起始步长

#define MC_DEC  		0		//减
#define MC_ADD  		1		//加

#define	STANDSTEP		60		//标准步长
#define SMALLSTEP		40		//变加速步长

