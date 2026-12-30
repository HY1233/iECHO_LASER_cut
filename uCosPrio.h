
#ifndef _UCOSPRIO_H
#define _UCOSPRIO_H
  

#define START_WFPGA_PRIO		2  			// 启动 及 wrFpga 优先级

#define CANOPENPRIO				4			// canopen

#define WR485BUSPRIO			6  			// PC 请求读 485  优先级
#define SCIAANDKEYREPPRIO		7			// SCIA 键扫描 ,文件接收, 键响应

#define KSCN_TIMEDISPATCH_PRIO 	8 			// 分发优先级，定时时钟. 键扫描 超时分发 (闪灯)
#define PATHMOTIONPRIO 			9  			// 解码运动 优先级

#define READCBOARDPRIO			10			// 读 CBoard 优先级 
#define HPGLENCODEPRIO			11			// 文件 切割 优先级 

#define SCIBDISPPRIO			12			// 交互显示
#define MAINAPPPRIO	   			13  		// 主线程 优先级
//#define LINMOVEPRIO				13			// 直线 移动 级 , 最低  

//#define OS_LOWEST_PRIO        15u 			// 已有 
//#define  OS_TASK_IDLE_PRIO  (OS_LOWEST_PRIO)  // 已有 IDLE      task priority       


#endif

//----------------------------------
//----------------------------------
//----------------------------------
//----------------------------------
//--------------Q--------------------
//----------------------------------
