

//**************2006.2.18 wyj 生成 ******************************** 
//常量定义
#define old_factor			0		//老带轮
#define	new_factor			1		//新带轮

#define  _1509_				2
#define  _1209_				1
#define  _0906_				0

#define FPGA_TMS 			0.2			//0.2us
#define FPGA_1US 			(float)(1000000/FPGA_TMS) 
#define START_T  			(int)(60000/FPGA_TMS/8/4.0)  //由转/分变为FPGA时间
//************************新带轮常量定义*******************************
#define TMS_new    				0.0020f						//加速常数,0.002s,一步加速时间
#define V_MAX_new    			(float)(450*133.3*TMS_new) 	//最大速度,450转 
#define V_MAX1_new    			(float)(300*133.3*TMS_new) 	//刀割最大速度,300转 
#define CURVEMAX_V_new 			(float)(350*133.3*TMS_new) 	//曲线最大速度250
#define CURVEMAX_V1_new 		(float)(280*133.3*TMS_new) 	//刀割曲线最大速度250
#define MANUALMAXVELOCITY_new   (long)(120.0f*133.3f*TMS_new)	//手动最大速度600000
#define MAXRESETVELOCITY_new    (long)(170.0f*133.3f*TMS_new)   //复位最大速度1700000
#define BIAS_ACC_new			0.75f			//斜线加速度

#define MC_V2_new  				(float)(250*133.3*TMS_new)	//250转	0.88
#define MC_V3_new  				(float)(300*133.3*TMS_new)	//300转	0.74
#define MC_V4_new  				(float)(350*133.3*TMS_new)	//350转 0.6 
#define MC_V5_new  				(float)(400*133.3*TMS_new)	//400转 0.47
#define START_V_new  			(float)(4.0*133.3*TMS_new) 		//起跳速度为5.0转/分
//************************旧带轮常量定义*******************************
#define TMS_old    				0.0025f						//加速常数,0.002s,一步加速时间
#define V_MAX_old    			(float)(300*133.3*TMS_old) 	//最大速度,450转 
#define V_MAX1_old    			(float)(220*133.3*TMS_old) 	//刀割最大速度,300转 
#define CURVEMAX_V_old 			(float)(200*133.3*TMS_old) 	//曲线最大速度250
#define CURVEMAX_V1_old 		(float)(180*133.3*TMS_old) 	//刀割曲线最大速度250
#define MANUALMAXVELOCITY_old   (long)(100.0f*133.3f*TMS_old)	//手动最大速度600000
#define MAXRESETVELOCITY_old    (long)(150.0f*133.3f*TMS_old)   //复位最大速度1700000
#define BIAS_ACC_old			0.60			//斜线加速度

#define MC_V2_old  				(float)(250*133.3*TMS_old)	//250转	0.88
#define MC_V3_old  				(float)(300*133.3*TMS_old)	//300转	0.74
#define MC_V4_old  				(float)(350*133.3*TMS_old)	//350转 0.6 
#define MC_V5_old  				(float)(400*133.3*TMS_old)	//400转 0.47
#define START_V_old  			(float)(4.0*133.3*TMS_old) 	//起跳速度为5.0转/分

