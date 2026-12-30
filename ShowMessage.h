//ass.
//
//////////////////////////////////////////////////////////////////////
#ifndef ShowMessage_H
#define ShowMessage_H


//------------ERROR MESSAGE------------------------
#define FPGA_DIRECT_ERROR  	1
#define QUEUETIMEOVER   	2
#define WRTQUEUE_ERROR		3
#define WRTQUEUE_EXIT		4
#define FPGA_DIRECT_EXIT	5
#define EEPROM_INI_ERROR	6
#define RAM_CHK_ERROR		7
#define RAM_CHK_ERROR1		8
#define RAM_CHK_ERROR2		9
#define RAM_CHK_ERROR3		10
#define RAM_CHK_ERROR4		11
#define RAM_CHK_ERROR5		12




#define  SECONDSHOW       2  //在液晶屏显示第二行正在进行的操作信息
#define  THIRDSHOW        3  //显示出错信息并返回最初始界面
#define  FOURTHSHOW       4  //在第四行显示轮刀已经切割的路径长度
//#define  TIPCHANGETABLE   0  //显示换床提示


#include "BOOL.h"

	void StringChangeToScreen(unsigned int *message,unsigned char *pTargStr); // 转到 temp_SCIC 中 
	unsigned char ChangeToScreen(int t);
	void showMachineName();
	void showtable(int sort,unsigned int* showinfo,bool question);


#endif 

