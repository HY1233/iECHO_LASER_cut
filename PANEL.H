/*********************************************************************
*
*	AtuoPaper 1510切割机源程序 
*   文件名: panel.h    
*   功能：控制面板头文件                                               
*   最后更新日期：2006.10.25
*   加入了新面板命令
*********************************************************************/

#include "newdisp.h"

/*********************************************************************
*
*	iEchoTech1510切割机源程序 
*   文件名: panel.h    
*   功能：控制面板头文件                                               
*   最后更新日期：2004.1.6
*
*********************************************************************/


//#define KEY_END_FRAME           0x00ED//帧尾
//#define KEY_BEGIN_FRAME         0x0068//帧头 
/*命令字：1个字节。定义如下：
	Bit7	传输方向，0为主机到从机，1为从机到主机
	Bit6    从机到主机时的校验和状态，0为正确，1为校验和错误
	               主机到从机时始终为0
	Bit5    从机到主机时表示显示数据状态，0为正确，1为显示数据长度错误
	               主机到从机时始终为0
	Bit4	0=不回应，1=回应
	Bit3-0  		1：正常显示第1行
	                    2：正常显示第二行
						3：正常显示第三行
						4：正常显示第四行
	                    5：清屏
						6：发键值
						7：锁定气泵开关
						8：解除锁定气泵开关
						9：反显第一行
						A：反显第二行
						B：反显第三行
						C：反显第四行
						D: 
						0，E，F：保留，
*/


//定义字符串



//菜单项定义如下：
#define M_VELOCITY			1//切割速度
#define M_TOOLASSIGN		2//刀具指定
#define M_COMMUNICATION		3//通信端口
#define M_TEST				4//测试图形
#define M_MANUAL			5//手动切割
#define M_SYSTEM			6//参数设置
#define M_MAIN1				7//主菜单1
#define M_MAIN2				8//主菜单2
#define M_TOOL              9//刀具设置
#define M_CUTTERRANGE       10//切割范围调整
#define M_PRECISION			11//进度补偿
#define M_CUTTERMODE        12//切割模式
#define M_KNIFEPENSET       13//刀笔SP号指定
//#define M_AUTOCUTSET        14
//#define M_TEST2				13 //切割图2, 重复切割



//字符串定义如下：
#define S_VELOCITY   1//'    切割速度'
#define S_HIGH       2//'切割速度: 高速'
#define S_MEDIUM     4//'切割速度: 中速'
#define S_LOW        5//'切割速度: 慢速'
#define S_TOOLASSIGN 7//'刀具指定'
#define	S_LPT_S		 8 //SPP通信
#define S_COMMUNICATION 10//'通信端口'
#define S_LPT_E        11//'通信端口: 并口'
#define S_COM		 12//'通信端口: 串口'
#define S_TEST       13//'    图形测试'
#define S_MANUAL     14//'    手动切割'
#define S_SYSTEM     15//'    参数设置'
#define S_TOOL       16//'    刀具切换'
#define S_CUTTER     17//'当前刀具: 刀'
#define S_PEN        18//'当前刀具: 笔'
#define S_PAUSE      19//'    暂停切割'
#define S_PEN_SET    20//'    笔:SP'
#define S_CUT_SET    29//'    刀:SP'
#define S_CUT1_SET   30//'   刀1:SP' 表示半刀 

#define S_TEST1		 6  //图形测试1
#define S_TEST2		 9  //图形测试2				


#define S_XRANGE      21//'X=150X.Xmm'
#define S_YRANGE      22//'Y=100X.Xmm'
#define S_XRANGE_     23//反显'X=150X.Xmm'
#define S_YRANGE_     24//反显'Y=100X.Xmm'
   

//界面定义如下：
#define S_WAITFORCOMMUNICATION 31//等待通信
#define S_EMERGENCY            32//急停界面
#define S_CUTTING			   33//正在切割界面
#define S_COMMUNICATING        34//正在通信界面
#define S_OUTRANGE   		   35//'    切割范围'
#define S_ORIGINREDEF		   36//原点定位
#define S_CUTTERMODE		   37//
#define S_MODE1				   38//切割模式1
#define S_MODE2				   39 //切割模式2
#define S_MODE3				   42 //切割模式3

#define S_NEXT_PG              43//连续切割
#define S_PEN_CUT_SELECT       44//刀笔选择
#define S_AUTO_CUT_SELECT      45//最后切割最后一道线设置
#define S_COMMUNICATION_ZHEN        46 //正在通信
//#define S_AUTOCUT_SET_VALUE_Y  46//选自动刀割
//#define S_AUTOCUT_SET_VALUE_N  47//不选自动刀割
//#define	PAPER_LEN				

#define	S_MODEL		 40	//机型
#define S_FACTOR	 41	//带轮比

////*********************************************

//**************************************************
#define S_COM9600    	55
#define S_COM4800   	56
#define S_COM2400   	57
#define S_XSTEPGENE 	58
#define S_YSTEPGENE 	59
/////////////////////////////////////////////////////////
//同步带间距显示
#define S_CLEARANCEX	60
#define S_CLEARANCEY	61
//刀压值显示
#define S_PRESSURE_ONLINE2      62 //online 时刀压值显示第2行
#define S_PRESSURE				63		//显示刀压
#define S_PRESSURE_OFFLINE2     64 //offline时刀压值显示第2行
#define S_XTOOLPREC 	65
#define S_YTOOLPREC 	66
#define S_VERTICALITY  	67
#define S_COMPENSATE	68

#define S_XTOOL2PREC 	25	//半刀用
#define S_YTOOL2PREC 	26
#define S_SINGLE		27	//单刀头
#define S_CUTTER1     	28  //半刀(刀1)

#define NEW_DISPCOMM	80	//新显示命令,直接显示字符串




