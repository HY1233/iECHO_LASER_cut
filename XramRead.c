/*-------------------------------------------------------------------------
 * Filename:      XramRead.c
 * Version:       $Id: xmodem.c,v 1.0 2011/09/18 19:02:29 erikm Exp $
 * Copyright:     Copyright (C) 2011, iecho technology Company
 * Author:        wuyj
 * Description:   xmodem functionality for sram read
 * Created at:    Thu Sept 16 01:58:08 PST 2011
 *-----------------------------------------------------------------------*/
 #include "..\include\F28335_cutter.h"
 #include "DSP28x_Project.h"     // Device Headerfile and Include File
 #include "filecom.h"
 #include "..\include\KoryHPGL.H"	//解码函数返回值定义
 #include "type_def.h"
 #include "kory_COMMAND.h"


//-----------------------------------------------------
 #pragma CODE_SECTION(GetCharFromBuff_Q, "RamFuncs")

//-----------------extern function ----------------
//extern Incp SelectIncDataPoint(char **data,int len);
//extern void IncDataPoint_Q(char **p);
extern void IncDataPoint_Page(unsigned char **p);
//extern long GetDataLen(void);
extern void DELAY_US(unsigned long us);
extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void printf(const char * str);
extern long GalvoX,GalvoW,GalvoBoth;

//---------------local function----------------------
//int FetchDataFromSram(void);



//------added 2012.06.21----------
extern int FileReceivestart;
extern unsigned char * DataEnd;
extern unsigned char * DataHead;
//extern char * SimulatePos; //红光仿真位置 
extern int DintCnt;	//interrupt count

//--------------local variable----------------------- 
//#define SRAMREADBUFFSIZE  200
#define GETCHARTIMEOUT	  300	//300 * 10ms, 3.0s



//---------------program ---------------------
extern int GetCharTimer ;
//void GetCharBufIni(void)
//{
//	//ReadCharP = SramReadBuf;
//	//DataReadBufLen = 0;
//	GetCharTimer = 0;
//}
// sram data to buf, return data len, p is DataHead's value,but DataHead is not change
//int FetchDataFromSram(void)
//{	
//	char *p;
//	int i;
//	long len;
//	Incp ReadIncp;
//
//	p = DataHead;
//	ReadIncp = SelectIncDataPoint(&p,(SRAMREADBUFFSIZE+2)); // 确定指针移动方法  SRAMREADBUFFSIZE = 200 
//	len = GetDataLen(); // 取 数 据 长 度  
//	if(len > (long)(SRAMREADBUFFSIZE)) len = (long)(SRAMREADBUFFSIZE);
//	if(len == 0)	return 0; // 无 数 据 
//	//----- 有数据 --------- 
//	for(i = 0; i < (int)len ; i++)
//	{
//		SramReadBuf[i] = *p;
//		ReadIncp(&p);	//address add 1(queue)
//	}
//	ReadCharP = SramReadBuf;  //start address
//	DataHead = p;	//地址前移
//	
//	return len;
//}
//char HpglBuf[10];
//int BufIndex = 10;
extern unsigned char PlotFileBuf[];
extern I32 Maxcharaddr;
extern int KorymodemStart;
char endcc = 0;	// 最尾一个字符 
extern int bFilehigh_read;
void ReadRamChar(unsigned char *p)
{
	if(bFilehigh_read) {
		*p = (*DataHead >> 8);	// 取高 8 位
		if((long)DataHead != Maxcharaddr )	DataHead++;
		else								DataHead = PlotFileBuf;
		//IncDataPoint_Page(&DataHead);	// 指针加 1 , DataHead 加 1
	}else{	// 取低 8 位
		*p = (*DataHead & 0x0FF);	// 取低  8 位
	}
	bFilehigh_read = !bFilehigh_read;	// 位标志取反
}
int GetCharFromBuff_Q(unsigned char *p) // 有数时的取法
{
	if(DataEnd != DataHead)	// 有数据   (DataReadBufLen == 0) 
	{
		ReadRamChar(p);
		return 	FILECHAR;	//there is a char 有字符
	}
	else 
		return FILEEMPTY;	// 无 数 据 	
}

int OnlyGetCharFromBuff(unsigned char *p,int index) // 只 读 指定 位置 的字符 串
{
	int i;
	unsigned char *px = DataHead;
	int bReadflag = bFilehigh_read;

	if(DataEnd == px && ( KorymodemStart == 1) )	{ DELAY_US(1000000);}	// 无 数 据 且还 在 接 收,等1s
	for(i=0;i<index;i++)
	{
		if(DataEnd == px)	return FILEEMPTY;	// 无 数 据
		if(bReadflag) // 高位
		{
			if((long)px != Maxcharaddr )	px++;
			else							px = PlotFileBuf;
		}
		bReadflag = !bReadflag;
	}	
	// 取数据
	if(bReadflag)	*p = (*px >> 8);	// 取高 8 位
	else			*p = (*px & 0x0FF);	// 取低  8 位
	return 	FILECHAR;	//there is a char 有字符
}

extern I32 GetCurrentFpgaAbsx();
int IsNextF_Px(unsigned char x) // 下一条 还是 PD 吗
{
	unsigned char cc1,cc2;
	int ret1,ret2;
	int index = 0;
	//ESTOP0;
	ret1 = OnlyGetCharFromBuff((unsigned char *)&cc1,index++);
	ret2 = OnlyGetCharFromBuff((unsigned char *)&cc2,index++);
	if(ret1 != FILECHAR || ret2 != FILECHAR) return FALSE; // 取字符 不成功 
	if(cc1 == 'P' && cc2 == x)  return TRUE; // 是 PD 则返回 成功 
	return FALSE;	
}
int IsNextF_PD() // 下一条 还是 PD 吗
{
	return IsNextF_Px('D');
}
int IsNextF_PH() // 下一条 还是 PH 吗
{
	return IsNextF_Px('H');
}

int IsNextF_PN() // 下一条 还是 PN 吗 
{
	return IsNextF_Px('N');
}

extern void TransJianShuSet(int VelClass); // 送料 减速调整
int GetCharFromBuff(unsigned char *p)  //无数据时 的取数法,  将 File 数 据 从 sram 调 入 到 缓 存 中
{
	I32 fpgax;
	CPU_SR_ALLOC();
	// buf have no data then fetch data from sram
	if(DataEnd != DataHead)	// 有数据   (DataReadBufLen == 0) 
	{
		ReadRamChar(p);
		return 	FILECHAR;	//there is a char 有字符
	}
	else if( KorymodemStart == 1) // 还 在 接 收 
	{
		//------ 降 送料 速度 -----
		fpgax = GalvoBoth; //GetCurrentFpgaAbsx(); // 取当前 FPGA 座标
		if(fpgax > 49152) { printf("\n F_Vel4 "); TransJianShuSet(0); } //0 表示  送料速度 1/4
		DisableInterrupt;
		GetCharTimer = GETCHARTIMEOUT;  //3s
		EnableInterrupt;
		do
		{
			SendDatasToSCIA_2(RECEIVER_CONTINUE,0,0,0);	//请求继续发送文件
			DELAY_US(100000);	//delay 100ms
			if(GetCharTimer == 0) 
			{
				printf("\n Receiver Abnorm,Cutting break. "); // 接收异常, 切割 中止 
				endcc = FILEEMPTY; // 0x1F, US文件空标志 

				return FILEEMPTY;	//return file empty
			}
		}while(DataEnd == DataHead);   //无数据则 直到超时 退出 
		//TransJianShuSet(2); //2 表示 恢复正常 送料速度

		//----- 等 到 数 据 -------
		endcc = 0; // 文件空标志 清 0 
		ReadRamChar(p);
		return 	FILECHAR;	//there is a char 有字符

	}
	else  	// 无 数 据 
	{
		endcc = FILEEMPTY; //0x1F, US 文件空标志 

		return FILEEMPTY;	// 无 数 据 
	}	

}














