/**************2005.9.12 wyj 生成 ******************************** 
 定义程序转向量
******************************************************************/

//#define NEW_FPGA      //x,y独立响应的FPGA程序,不定义时与旧FPGA程序配套

//#define   _NEW_FACTOR_X_    //步长因子(新旧机不同)
//#define   _NEW_FACTOR_Y_
//   #define   _DEBUG   


//#define  _1510_
//#define  _1209_
//#define  _0906_

//#define  _S_ACCE_CURVE

//************************常量定义*******************************
#define TMS    0.0020f	//加速常数,0.002s,一步加速时间
#define V_MAX    	(float)(450*133.3*TMS) 	//最大速度,450转 
#define V_MAX1    	(float)(300*133.3*TMS) 	//刀割最大速度,300转 
#define CURVEMAX_V 	(float)(350*133.3*TMS) 	//曲线最大速度250
#define CURVEMAX_V1 (float)(280*133.3*TMS) 	//刀割曲线最大速度250
#define MANUALMAXVELOCITY   (long)(120.0f*133.3f*TMS)	//手动最大速度600000
#define MAXRESETVELOCITY    (long)(170.0f*133.3f*TMS)   //复位最大速度1700000
#define BIAS_ACC			0.75			//斜线加速度

#define MC_V2  (float)(250*133.3*TMS)	//250转	0.88
#define MC_V3  (float)(300*133.3*TMS)	//300转	0.74
#define MC_V4  (float)(350*133.3*TMS)	//350转 0.6 
#define MC_V5  (float)(400*133.3*TMS)	//400转 0.47
#define FPGA_TMS 0.2			//0.2us
#define FPGA_1US 	(float)(1000000/FPGA_TMS) 
#define START_V  	(float)(4.0*133.3*TMS) 		//起跳速度为5.0转/分
#define START_T  	(int)(60000/FPGA_TMS/8/4.0)  //由转/分变为FPGA时间



#define Rotate_L 			40				//旋转长
#define MINSTEP				0//20				//20步(此为取点最大密度值)
#define CurveAcc			0.30f			//曲线加是直线加速的x倍
#define line_rk	  			3.0f			//转角时插线分母
#define Lowspeed			4				//注:此值必须<MC_V1,低速段(转角用)

//#define BASE_TMS	0.002f
#define CURVEROTATE_V1  2.5f	//(float)(2.5f*TMS/BASE_TMS)
#define CURVEROTATE_V2 	2.5f	//2.2f	//(float)(2.2f*TMS/BASE_TMS)

//曲线速度段(速度分配用)
/*
#define GV11 0
#define GV12 12
#define GV21 10
#define GV22 30
#define GV31 20
#define GV32 50
#define GV41 35
#define GV42 70
#define GV51 50
#define GV52 90
#define GV61 65
#define GV62 800
*/

