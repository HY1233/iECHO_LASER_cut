//#include "ErrorMessage.h"
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "XintForspi.h"
//#include "type_def.h"
#include "ShowMessage.h"
#include "cutter.h"
#include "kory_COMMAND.h"
#include "CutIOdef.h"

//-------------------RAM_CHK_ERROR--------------
extern void ShowError(unsigned int Sort,unsigned int no);
extern void DELAY_US(unsigned long us);
extern void ResetXintf(void);
extern void init_zone7(void);
extern void ResetDsp(void);
//---------------------------------
unsigned long  ramcheck[3]={0L,0L,0L};
//ramcheck[0] --------address
//ramcheck[1] --------data, H16---read data, L16---origin data
//return error address and data,no error then return 0

void XintfSetChk(int bFlash)  // XINTF 设 置 是 否 成 功 检 测 , 不 成 功 则 复 位 
{  
	unsigned int  *pst1,*pst2;
	int cnt;
	int i;

	pst1 = (unsigned int*)0x200001; // addr1;
	pst2 = (unsigned int*)0x200000;	// addr2;
	//------写 内 存 ------------
	do
	{
		*pst1 = 1;
		*pst2 = 2;
	   	asm(" RPT #21 || NOP");  // 8 nop 
		cnt = XintfRegs.XINTCNF2.bit.WLEVEL;
		if(cnt )
		{ 
		  	long timex;
			timex = 200000l;
			if(bFlash)	//闪
			{
				for(i=0;i<4;i++)  // 测 试 用 , 用 后 删 除 
				{
					GREENSTATUSLEDCLR;  //状 还未有 os , 可用 
					US_DELAY(timex);	//0.2S
					GREENSTATUSLEDSET;  //还未有 os , 可用 
					US_DELAY(timex);	//0.2S
				}
			}
			ResetDsp();  // 复 位 dsp 
		}
	}while(cnt);
}

//extern unsigned int EEpromTemp[600];
unsigned long RamCrcCheck(void)
{
	unsigned int  *pRam0; // 指向 Sram
	unsigned long addr,maxcnt;	//addr1,addr2;//addr3;
	unsigned long ret;
	unsigned int  rd0,d0;

	//--------- 初 始 化,  一页 512  ----------------
	ret = 0;
	pRam0 = (unsigned int*)0x200000;
	GREENSTATUSLEDCLR; // 绿灯, No OS, can used 

	//-------------------------------
	addr = 0L;
	maxcnt = 0x80000; // 524288 
	while(1)
	{	
		//---- 读 并 写 反 码 ------	
		d0 = *pRam0; // 读原码adr0-- pd0--d0
		rd0 = ~d0;	// 上次 反码
		*pRam0 = rd0;	// 写反码 *prd0
		addr++;	 		// 移 地 址  
		if(addr % 10000 == 0) GREENSTATUSLEDTOG;	//needed, because no os, 绿灯闪 
		//--- 再 读 出 判 断 -----
		d0 = *pRam0;  // 本次 ,pRam0 中为反码 
		if(rd0 != d0)
		{
			ret = addr-1;
			ramcheck[0] = (unsigned long)pRam0;	// 地址 32bit
			ramcheck[1] = (((unsigned long)(d0) << 16)|rd0); // 读取数据 + 原始数据, 两数据 		// 数据 16bit
			ramcheck[2] = 51;  // 51 读数 有问题   
			break;	// 退出 
		}
		// -- 指 向 下 一 单 元 ------- 
		if(addr >=maxcnt) break; // 检测完毕 
		pRam0++;	// 下一单元 	
	}

	return ret;
}

unsigned long* ramchk(void)
{
	unsigned int  *pst1,*pst2;
	unsigned long addr;	//addr1,addr2;//addr3;
	int i;
	unsigned int data1,data2;//data3 ;

	ramcheck[0] = 0; //--------address
	ramcheck[1] = 0; //--------data, H16---read data, L16---origin data
	ramcheck[2] = 0;
	//-------------------
	data1 = 0x5a5a;  //检测数据线粘连,若有则一定不为5a5a或a5a5
	data2 = 0xa5a5;

	//first address
	addr = 1L;

	XintfSetChk(1);	// 检 测 XRam 是 否 设 置 成 功 , 不 成 功 则 复 位 

	pst1 = (unsigned int*)0x200001; // addr1;
	pst2 = (unsigned int*)0x200000;	// addr2;
	//------写 内 存 ------------
	*pst1 = data1;
	*pst2 = data2;

	//GREENSTATUSLEDSET;   // 测 试 用 , 用 后 删 除
	if(*pst1 != data1) //检测地址线短路或开路,若有则值一定为a5a5
	{ //there is error
		ramcheck[0]  = (unsigned long)pst1; // addr
		ramcheck[1] = (((unsigned long)(*pst1) << 16)|data1);
		ramcheck[2] = 41;  // a5a5  地址线 
		return ramcheck;	
	}	
	

	if(*pst2 != data2)
	{ //there is error
		ramcheck[0]  = (unsigned long)pst2;
		ramcheck[1] = (((unsigned long)(*pst2) << 16)|data2);
		ramcheck[2] = 42;  // a5a5  数据 线 
		return ramcheck;	
	}

	//the next 18 addr pin
	for(i = 0; i < 18; i++)
	{
		addr <<= 1;
		pst1 = (unsigned int *)(0x200000 + addr);
		pst2 = (unsigned int *)0x200000;	// + ((~addr)&0x07FFFF);
		*pst1 = data1;
		*pst2 = data2;
   		//asm(" RPT #7 || NOP");  // 8 nop
		//pst[addr3 + 0x200000l] = data3;
		if(*pst1 != data1) 
		{ //there is error
			ramcheck[0]  = (unsigned long)pst1; // addr
			ramcheck[1] = (((unsigned long)(*pst1) << 16)|data1);  // 两数据 
			ramcheck[2] = i;  // 0 ~ 17  地址 脚  
			return ramcheck;	
		}	
		if(*pst2 != data2)
		{ //there is error
			ramcheck[0]  = (unsigned long)pst2;
			ramcheck[1] = (((unsigned long)(*pst2) << 16)|data2); // 两数据 
			ramcheck[2] = i+18;  // 18 ~ 35  地址 脚  
			return ramcheck;	
		}
	}
	//------- 内存内容严格检测 , 返回 出错单元地址  --------
	//ramcheck[2] = 
		RamCrcCheck();

	return ramcheck;	

}


int RamCheck(void)
{
	unsigned long* ret;
	//int i;
	int nRet;


	nRet = SUCCEED;
	ret = ramcheck;	// 内存已 检测 , 结果在 ramcheck 中 
	if(ret[0] != 0 || ret[1] != 0 || ret[2] != 0)	
	{
		//i = 0;
		ShowError(RAM_CHK_ERROR,ret[2]);
		DELAY_US(100000);	//100ms
		nRet = XRAMERROR;
	}
	
	return nRet;
	
}


