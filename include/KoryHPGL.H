
////////////////////////////////////////////////////////
//文件名:  KoryHPGL.H
//2007.10.26 wyj 创建
////////////////////////////////////////////////////////


#ifndef _KORYHPGLH_
#define _KORYHPGLH_
 
  

//********************************************************   
//					函数返回值定义*
//********************************************************
#define F_FAILURE   	 	0	//函数执行失败
#define F_UNKNOW		 	0	//未定义

#define F_SUCCESS   	 	1	//函数成功返回
#define F_CANCEL		 	2
#define F_PAUSE			 	3	//暂停

#define F_AA			 	4	// 弧
#define F_CI			 	6	// 圆
#define F_PU			 	7	// 抬
#define F_PD			 	9	// 落
#define F_PH			 	10	//行扫功率
#define F_PW			 	11	//功率频率设置
#define F_PY			 	12  //(Poly)转角延迟
#define F_PR			 	13	// 功率梯度
#define F_SCA			 	14	// 比例
//---------------------------------------------
#define F_SINGLECOMMAND	 	15	//不带数据命令
#define F_MUTIPLCOMMAND	 	16  //带数据命令
#define F_SCX			 	17	//X行扫描，扫描过程中，y1为Y终点，X座标保持不变
#define F_SCY			 	18	//Y行扫描，扫描过程中，x1为X终点，Y座标保持不变。 单位：文件单位
#define F_MK			 	19	//为标刻延迟命令字，tx为延迟时间
#define F_VSA			 	20	// VSA设置速度命令字，vx为速度值，单位：mm/s
#define F_VSB				21  // 设置速度命令字，vx为千分比，单位：无
#define F_VR			 	22	//速度梯度，多个VR组合可实现连续减速的功能
#define F_JM                23	//(Jump)空笔跳转延迟
#define F_KT			 	24	//保持时间（等待时间）
#define F_LS			 	25	// 开激光
#define F_LF			 	26	// 关激光
#define F_LM			 	27	// 激光模式

//---------new hpgl command----------
#define F_WD			  	28	// 设置等待长度，并清0 送料长度
#define F_WF			  	29	// 等待长度信号（软件触发）
#define ENDCODE 		  	30	//0x001E	//结束符
#define FILEEMPTY		  	31	//0x001F	//文件已完成,但未检测到结束符
#define F_FORMATERR		  	32	//格式错误
#define F_NOCOOR		  	33  //无座标
#define F_NEWCOMMAND	  	34	//没有解码代码
#define F_IN			  	35	//x 机头 联不联
#define F_NO			  	36	//X 机头 源点重定位
#define F_WH				37  // 等待射标信号（硬件信号，硬件触发）
#define F_PS				38  // 可变打标指令
#define F_PO				39	// 序号打标基线
#define F_TS				40	// 时间打标
#define F_WSF				41  // 循环开始点
#define F_WSH				42	// 循环触发

#define FILECHAR		  	48	//0x0030
#define F_IP			  	49	//
#define F_VSC				50	// 空走速度
#define F_LI			 	51	// 条件开 激光， （后面有图形才会出光）
#define F_LG				52  // 启动内置逻辑分析仪, 进行数据捕捉
#define F_PL			  	53	// 刀 序 号





#define F_START				0x70 //开始读文件的状态标志



//////////////////////////////////////////////////////////////////
//数据值定义
///////////////////////////////////////////////////////////////////
//#define	MINDISTANCE		10	//小地10的值定义同一点

//////////////////////////////////////////////////////////////////

#endif
