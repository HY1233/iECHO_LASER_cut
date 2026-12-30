
#ifndef _H_CUTTER_STR_H
#define _H_CUTTER_STR_H

#include "type_def.h"

void InsertCharToScibTxBuf(char cc);  // 中断程序使用 , 内在溢出时使用, 直接写显示缓存, 无完整限止  use in interrupt, 覆盖以前的 
int 	IntConvertToStr(char *str,int crcx);  // use in interrupt
int 	StrCompare(char* str1,char* str2);  // use in main
void 	ErrorMessage(const char *str);	// 无完整性 限止, 显示出错 , 最多 25 字符
void 	DNYMem_FULL_Err(int bmem30);	// 动态内存 满 显示 
void 	OSQPost_Err();	// 使用队列时出错 
char * GetFpgaEncodeStr();  // 取 FPGA 编码器值 
char * GetReadErrCodeStr();
char * GetDspreadStr(int bManual);	// 取 Dspread 命令 响应 字符串

void 	ShowMachineMessageToScib();	// 显示机器信息 
void 	WritePortSCIB(char *data,int lenx); // use in main
void 	WritePortSCIC(char *data,int lenx);
void 	eMBWritePortSCIC(char *data,int lenx); // 485 方式 写 scic 
int 	sprintf(char *buf, const char *fmt, ...);  // 一次最多格式化 120 字符 
void 	printf(const char * str);// printf Line 向监视口显示信息,1次最多200字符
int 	GetHexIntData(char* str,int *data);
int 	GetFloatData(char* str,float *data);
void 	ScibSendDataInInterrupt(const char *data);
void 	printfB(unsigned int value);  //1 byte 字符 Hex
int 	GetCharAsicII(char *tmpc,unsigned int opera); // 2 位 16 进 制 的 Asic
int 	GetLongAsicII(char *tmpc,unsigned long opera); // 8 位 16 进 制 的 Asic
int 	GetIntStr(char *pc,int x);
int 	GetByteStr(char *str,U16 value);
//----------------------------------------
int 	GetAsicIIValue(char * buf,unsigned long * pvalue ); // ascii 2 HEX 的数 
int  	GetAsicIIStr(char *tmpc,float oper);	// hex 2 ascii
int 	FloatConvertToStr(char *str1,float cz);
int 	InsertDataToStr(char *pc,unsigned int data,int format);  // 最多 9 位

//---------LCD , SCIB -----------------------------
void 	ShowMessage(unsigned char *str);
void 	ShowMessageA(char * ps);
void 	printfB_Dec(U16 value);
void 	SendCommandToPannel(int cmd,char *pStr,int len); 	// 向 LCD 送命令 , 为 保证数据完整性, 采用 信号量
void 	LCDStrDisplay(char* str,int LineNo,BOOL bShadow);
void 	ShowKeyToSCIB(ELEMENT* pKey,int Port);
//void 	ShowKeyToSCIC(ELEMENT* pKey,bool bSCIC);

//---------- 系统显示 函数 , SCIB 口 -------------
void SemPrintf(const char *fmt, ...);
void Serial_Display(char *pStr);	// 只能 显示 任务 调用, 其它 任务则出错, 注: pStr 一定是 动态 内存 30 , 否则 出错

//---------- 简易 scib 显示 程序 --------
void ssprintf(const char *fmt, ...);
void printf2B(U16 value,int format);

//-------------------------------------
int DispMachineModel();  // 机型显示 
//void printftopc_onlypc(int errorcode);
//void printftopc(int errorcode);

void ShowError(unsigned int Sort,unsigned int no);
void ShowMessageTip( char * message,int sort);
//-------- 格式转换 --------------------

int GetLongStr(long xl, char *tmc);

//------- 系统出错码显示 ----------
void OS_Err_Display(int os_err);
void OSprintf(const char *str,int os_err  );	// 显示 系统出错 码字符串 
//void SemOSprintf(const char *str,int os_err  );	// 显示 系统出错 码字符串 
const char* Get_OSErrorStr(int errno);	// 取 errno 对应码的 字符串






#endif
//------- The End -------------
//------- The End -------------
