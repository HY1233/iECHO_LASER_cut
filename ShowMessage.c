//
//////////////////////////////////////////////////////////////////////

//#include "stdafx.h"
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\cutter.h"
#include "ShowMessage.h"
#include "include\extern_virtual_main.h"
#include "BOOL.h"
#include "kory_COMMAND.h"
//#include "ErrorMessage.h"
#include "math.h"
#include "CutIOdef.h"

#include "Display_cut.h"
//--------------------------------------
extern int ctrbit[];
extern float Precision;

//-----------extern function-------added by wuyj-------
extern int GetGLKMachineModel();
extern void WritePortSCIB(char *data,int lenx);
extern void WritePortSCIC(char *data,int lenx);
extern char* LongConvertToStr(unsigned long crcx);
extern char* IntConvertToStr(unsigned int crcx);
extern unsigned int ReadLastErrCode(void);
extern unsigned int ReadFirstErrCode(void);
extern unsigned int GetErrorLength(void);
extern void ScibSendDataInInterrupt(const char *data);
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void ShowMessageA(char *str);
extern 	int ShowPauseCase(void); //显示暂停原因
extern bool SetSvon(int nMotornumber,bool bSVON);
extern BOOL GetCBoardErrMark(U16 cmd,U16 *pmark);
extern void ShowMessageB(char *pc,int value);	//显示数据
extern void ShowDspMessage(char *pS);
extern int GetLongStr(long xl, char *tmc); // tmc 需 10 位, 否则出错
extern void SendCommandToPannel(int cmd,char *str,int len);

//-------------
extern int ErrPageNo;
//---------added by wuyj---------------------------
extern SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数
extern int  bReadFirstErrCode,bReadErrCode ;
extern int bFPGAShow,bEncoderShow;
extern volatile struct FPGADATA_var  FpgaDataBlock;
extern int DintCnt;	//interrupt count
//extern int	bShowCoor, bPrintCoor;
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern int 	bManual;	//手柄中
extern int bDspread;	//读步长因子
extern int bPreView;
extern volatile int dspstatus;
extern const char VersionNum[10];	//版本号

extern int  AlarmStatus;	//报警记录
extern U16 CBoardMark;
//extern 	int CutterModel,CutterModel_bak;	//切割机模式
extern char ScibRxDispBuf[10]; // 74 //命令
extern int bMutexActive ;	// 互斥信号激活标志

//--------------extern variable----------------------
extern int  ScibReceivePtr;
//extern char ScibTxBuf[SCIBTXBUFSIZE];
extern volatile char ScibRxBuf[30];  //命令
extern int  bShowInfo;		//b口交互命令显示标志
extern int 	bModeSet,bModeRead,bManualNamed ;  //命令设定标志
extern int bCls;  //清屏指令
extern int	bShowKey; //显示键值
extern unsigned long  ramcheck[3];
extern volatile struct FPGADATA_var FpgaDataBlock;  //编码器数据及FPGA出错码,FPGA送回的数据
//--------------LOCAL FUNCTION--------------------
//SCIC口将双字符转为单字节字符,并将字符对中
void ChangeToCharStr_PortC(unsigned int *message,unsigned char* str6);
void LCDLineDisplay(int LineNo,BOOL bShadow,unsigned char *pStr); // 向C口送显示数
void LCDStrDisplay(char* str,int LineNo,BOOL bShadow);
void ShowKeyToSCIB(ELEMENT* pKey,bool bSCIC);
//void ShowKeyToSCIC(ELEMENT* pKey,bool bSCIC);
void printf(const char * str);//向监视口显示信息,1次最多200字符
int GetByteStr_Dec(char *str,I16 value); // < 256 ,否 则 出 错, 十 进 制 显 示 8 位 , str 只少 5 位
//void StringChangeToScreen(unsigned int *message,unsigned char *pTargStr); // 转到 temp_SCIC 中
//-----------------------------------------------------
ELEMENT 		LastKeyValue_show; //上次键值,显示测试用
char 			Displaycontents[DISPLAYSTACKLEN][DISPLAYCONTENTSLEN];
int				pDisplaycontents=0;
//----显示座标用,不用初始化------------
long lastAbsx,lastAbsy;
int *TabChineseTo;
//char*	temp_TabChinese=("   iEcho    Cutter   ");


//-----------------------SCI BUFFER--------------------------------------
#define SCIBTXMAINBUFSIZE 180
#pragma DATA_SECTION(DispTable,"OPT_DATA1");
const unsigned char 	DispTable[]={0x11,0x12,0x13,0x14,0x19,0x1a,0x1b,0x1c};//显示命令
char*			temp_table=(" T");		//scic显示用

//-----------------------------------------------------------------------
#pragma DATA_SECTION(temp_str7,"OPT_DATA1");
const unsigned char 	temp_str7[]={0x20,0x20,0x02,0x03,0x04,0x0C9,0x0A7,0x7,0x8,0x09,0x0a}; //柯瑞自动化有限公司


#pragma DATA_SECTION(ChineseTab,"OPT_DATA1");
const unsigned char ChineseTab[]= {"    高速自    裁割机  设备 "};	// {"    高速自    裁割机  设备没发现轴序列错转刀失败直线加速度太小减大曲时间短长最  低  偿隙  能为负值两差超  未抬起请检查笔落下打开文件相同号初始化无效工作程空压机忙找原点写参数置合理已入需幅于宽解码误出切割范围运动法端口配置联禁止该操修改读监听关闭服务器接收脱正在复位红光定取初据电尺寸"};
const unsigned char *	TabChinese= ChineseTab; //该中文表针对sc的液晶显示器

//对应的LCD内部码
#pragma DATA_SECTION(Tab_Screen,"OPT_DATA1");
const unsigned char Tab_Screen[]={
    0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F,

	0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1A, 0x1B, 0x1C, 0x1D, 0x1E, 0x1F,

	0x80, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87, 0x88, 0x89, 0x8A, 0x8B, 0x8C, 0x8D, 0x8E, 0x8F,

	0x90, 0x91, 0x92, 0x93, 0x94, 0x95, 0x96, 0x97, 0x98, 0x99, 0x9A, 0x9B, 0x9C, 0x9D, 0x9E, 0x9F,

	0x0A0, 0x0A1, 0x0A2, 0x0A3, 0x0A4, 0x0A5, 0x0A6, 0x0A7, 0x0A8, 0x0A9, 0x0AA, 0x0AB, 0x0AC, 0x0AD, 0x0AE, 0x0AF, 

	0x0B0, 0x0B1, 0x0B2, 0x0B3, 0x0B4, 0x0B5, 0x0B6, 0x0B7, 0x0B8, 0x0B9, 0x0BA, 0x0BB, 0x0BC, 0x0BD, 0x0BE, 0x0BF, 

	0x0C0, 0x0C1, 0x0C2, 0x0C3, 0x0C4, 0x0C5, 0x0C6, 0x0C7, 0x0C8, 0x0C9, 0x0CA, 0x0CB, 0x0CC, 0x0CD, 0x0CE, 0x0CF,

	0x0D0, 0x0D1, 0x0D2, 0x0D3, 0x0D4, 0x0D5, 0x0D6, 0x0D7, 0x0D8, 0x0D9, 0x0DA, 0x0DB, 0x0DC, 0x0DD, 0x0DE, 0x0DF,

	0x0E0, 0x0E1, 0x0E2, 0x0E3, 0x0E4, 0x0E5, 0x0E6, 0x0E7, 0x0E8, 0x0E9, 0x0EA, 0x0EB, 0x0EC, 0x0ED, 0x0EE, 0x0EF,

	0x0F0, 0x0F1, 0x0F2, 0x0F3, 0x0F4, 0x0F5, 0x0F6, 0x0F7, 0x0F8, 0x0F9, 0x0FA, 0x0FB, 0x0FC, 0x0FD, 0x0FE, 0x0FF
};



//---------------------------------------------------------------------------
//         函数
//---------------------------------------------------------------------------


//---------------local function-------------------------------
//
//---------------------------------------------------------------
//向SCIx串口显示str,在LineNo行,
void LCDStrDisplay(char* str,int LineNo,BOOL bShadow)
{
	#define LCDTXBUFSIZE 40  // 不能 小于 24 , 否则出错
	unsigned char tempstr[LCDTXBUFSIZE+1];		// 最多 40 字符
	unsigned int  temp_str1[LCDTXBUFSIZE+1];		//显示缓存
	ChangeCharToUnicode(str,temp_str1);	 // 将非ASCii转为 16bits 表示 , 并放入 tempstr1 中
	StringChangeToScreen(temp_str1,tempstr);	//中对齐  将 16bits 值转为 LCD 8bits 内码 , 并放在 tempstr 中
	LCDLineDisplay(LineNo,bShadow,tempstr); 
}

/////////////////
//清屏命令
//////////////////
void CLS()
{
	unsigned char cc=0x16;
	SendStringToC(&cc,1);	// 有完整保护
	
	//SendCommandToPannel(0x16,&cc,1);	//LCD 显示, 发送命令 , 会保证数据完整性

}


/////////////////////////////////////////////////////////////////////////////
//在lineNo行显示pstr中length个字符,bShadow确定是否反向显示
//c口为整行显示
/////////////////////////////////////////////////////////////////////////////
void LCDLineDisplay(int LineNo,BOOL bShadow,unsigned char *pStr) // 向C口送显示数
{
    
	int tabno;
	unsigned char DispCommand;
	int num=0;

	unsigned char str[SCICRXMAINBUFSIZE+10];
	
	
	//--------根据行取相应命令---向C口送显示数-------------sc-------
	if(LineNo<=0)	LineNo=1;
	else if(LineNo>4)	LineNo=4;
	tabno=LineNo-1;
	if(bShadow!=0)     tabno+=4;
	DispCommand=DispTable[tabno]; //取命令

	//------ 合成 LCD 命令 ---------
	str[0]=DispCommand;
	num = 24;
	memcpy(&str[1],pStr,num); // main
	num++;

	//------- 发送 --------------
	SendStringToC(str,num);	// 有完整保护


}

extern int bManualPannel ;
//-------显示信息-----------------------------------
void ShowMessageTip( char * message,int low)
{ 
	if(!bManualPannel)  // 485 通信
	{
		return;	// 485 通信 则返回
	}
	//------ 手操器 LCD 显示 ------------
	switch(low)
	{
	case SECONDSHOW:
		LCDStrDisplay( (char*)message,ROW2,NOSHADOW);	//正在复位
		break;
	case THIRDSHOW:
		LCDStrDisplay( (char*)message,ROW3,NOSHADOW);
		break;
	case FOURTHSHOW:
		LCDStrDisplay( (char*)message,ROW4,NOSHADOW); 
		break;
	default: //3 
		LCDStrDisplay( (char*)message,ROW3,NOSHADOW);
		break;
	}
			
}

//将双字节字符转换为单字节字符, SCIC口将字符对中, SCIB保持原
void StringChangeToScreen(unsigned int *message,unsigned char *pTargStr) // 转到 temp_SCIC 中
{
	int start,i,totalleng,leng; //一行12个汉字，24个字符
	//unsigned char temp;
	char strx[24];


	for(i=0;i<24;i++) pTargStr[i]=0x20;  // temp _SCIC 清 0
	totalleng = 0;
	//------------------scic,scib-------------------------
	for (i=0;i<24;i++)  // 先取 24 位
 	{
 		 if (0 == (message[i] & 0x0FF00)) //高位为0则 直接送入, 非 汉 字
 		 {
 		 	strx[i] = message[i]; 
 		 	totalleng++;
 		 } 
 		 else 	   // 双字节 , 转换为单字节
 		 {
 		 	strx[i] = ChangeToScreen(message[i]); // 汉 字 码 表 转 换
 		 	totalleng+=2;
 		 } 

		 if( message[i] == 0 )  break;// 0结尾符  退出
		 if(totalleng >=24)  break;	 	
	} 

	//------------------for scic- 中间对齐 -----------------------
	leng=i;  //双字节数
	if(!DisplayModel) //中间 对齐 24 字符
	{
		start=(24-totalleng)/2;  	//totalleng为字节总数
	}
	else
	{
		if(totalleng >= 16) start = 0;
		else	start=(16-totalleng)/2;  	//totalleng为字节总数
	}
	if ((start%2)!=0) start--;  //定start为偶数,定起始号
	//------- 转移 --------------
	for (i=0;i<leng;i++)// 最 多 24 字 符
	{
		if(LCDTXBUFSIZE > (i+start))
		{
			pTargStr[i+start] = strx[i];
		}
		else break;
	}
	pTargStr[LCDTXBUFSIZE] = 0;	// 字符尾
}

//中文则高低字节交换,英文则高位清0
void ChangeCharToUnicode(char * source,unsigned int * dest)  //LCD , SCIC  最多 200 bytes
{

	int i,j;
	unsigned int temp1,temp2;

	j = 0;
	for(i=0 ; i < LCDTXBUFSIZE; i++ )  // 40 字符
	{
	  if(source[i] == 0) break;  // 尾则退出
	  temp1=(unsigned int)source[i]&0x00ff;
	  if(temp1 <31 || temp1 > 127)	//中文 // 化为双字节
	  {
		temp2=(unsigned int)source[i+1]&0x00ff;
		dest[j++] = (int)((temp2<<8) | temp1);  // 16 位
		i++;  // 需 2 位
	  }
	  else  // 单字节
	  { 
	    dest[j++] = temp1;
	  }
	}
	dest[j++]=0;	
}
//找LCD内码
unsigned char ChangeToScreen(int t)  // 只汉字使用 , 速度可慢
{
   unsigned char ScreenText = ' ' ;
  
   int i=0,temp,j=0;
   
   while (TabChinese[i]!=0)  // 没找到则显示空格
   {
	   if(i > 26) break;
	   // 从 TabChinese 中 16 bits 值
	   temp=(unsigned int)TabChinese[i+1];
       temp=(temp<<8)&0x0ff00;
	   temp=temp|((unsigned int)TabChinese[i]&0x00ff);			
		//--------- 比 较 --------
	   if(temp==t) //找到则 化为 8 位码 ,  t为 16 位
	   { 
		 ScreenText = Tab_Screen[j]; // 化为 8 位码
	   	 break;
	   }

	   i+=2; j++;
	}

   return ScreenText;

}
void showMachineName()
{
	char dispstr[32] = "iECHO      cutter";
	char *str;
    if(bAREAWIND) return;  //气域控制则返回
     
	if(bDisplayManualName)  //按自定义名称显示
	{
		SpecialPara.MachineName[16] = 0; 
		str = SpecialPara.MachineName;
	}
	else	//按机器型号显示
	{
		int nRet;
		char *pstr = &dispstr[6];
		if(MachineModel == SK_MACHINE) 		 {pstr[0]='S';pstr[1]='K'; 				} 		//{temp_TabChinese="iEcho SK Cutter";}//"柯瑞自动化有限公司";
		else if(MachineModel == SC_MACHINE)  {pstr[0]='S';pstr[1]='C'; 				} 		//{temp_TabChinese="iEcho SC Cutter";}//"柯瑞自动化有限公司";
		else if(MachineModel == BK_MACHINE)  {pstr[0]='B';pstr[1]='K'; 				} 		//{temp_TabChinese="iEcho BK Cutter";}
		else if(MachineModel == PK2_MACHINE) {pstr[0]='P';pstr[1]='K'; 				} 		//{temp_TabChinese="iEcho PK2 Cutter";}
		else if(MachineModel == BKM_MACHINE) {pstr[0]='B';pstr[1]='K'; pstr[2]='M'; } 		//{temp_TabChinese="iEcho BKM Cutter";}
		else if(MachineModel == TK_MACHINE)  {pstr[0]='T';pstr[1]='K'; 				} 		//{temp_TabChinese="iEcho TK Cutter";}
		else if(MachineModel == GLK_MACHINE) {pstr[0]='G';pstr[1]='L'; pstr[2]='K';     	//{temp_TabChinese="iEcho GLK Cutter"; }
		  	 nRet = GetGLKMachineModel();
		  	 	 	 	 if(nRet == 3)		 {pstr[2]='S';  pstr[3]='C'; }					//{temp_TabChinese="iEcho GLSC Cutter"; }
		  	 	 	 	 else if(nRet == 2)  {pstr[2]='S';  pstr[3]='A'; }					//{temp_TabChinese="iEcho GLSA Cutter"; }
		}
		else    							 {pstr[0]='S';pstr[1]='C'; pstr[2]='T'; } 		//{temp_TabChinese="iEcho SCT Cutter";}
		str = dispstr;
	}
	//temp_TabChinese = dispstr;
	ShowMessageTip(str,SECONDSHOW);
}

////转换为带小数的10进制
int InsertFloatToStr(char *pc,float data)
{
	int len = sprintf(pc,"%-5.4f",data);
	return len;
}

//将数据插入字符串
int InsertDataToStr(char *pc,unsigned int data,int format)  // 最多 7 位
{
	int i,j;
	if(format == DECFORMAT)
	{
		j = sprintf(pc,"%d",data);
	}
	else  //HEX , 只取 2 位数 ---4 位
	{
		j = 0;
		temp_table = IntConvertToStr(data);
		for(i=0;i<4;i++)
		{
			if(temp_table[i] == 0) break;
				pc[j++] = temp_table[i];

		}
	}
	return j;
}

int InsertErrCodeToStr(unsigned int *pc,unsigned int errcode)  //  2 位, 无逗号
{
	int i;
	int j = 0;
	temp_table = IntConvertToStr(errcode);
	for(i=0;i<2;i++)
	{
		pc[j++] = temp_table[i+2];
	}
	return j;
}

//---------------------------------------------------------------
//效互命令
//-------------------------Send to scib--------------------------
char * GetMachineModel_str(int Machine_model)  // 必须为 6 字符, 否则出错
{
	char *p;
	switch(Machine_model)
	{
		case SC_MACHINE:
			p = "  SC  ";
			break;
		case SK_MACHINE:
			p = "  SK  ";
			break;
		case BK_MACHINE:
			p = "  BK  ";
			break;
		case PK2_MACHINE:
			p = "  PK2 ";
			break;
		case BKM_MACHINE:
			p = "  BKM ";
			break;
		case TK_MACHINE:
			p = "  TK  ";
			break;
		case GLK_MACHINE:
		{	int ret = GetGLKMachineModel();
			if(ret == 3)		p = " GLSC ";
			else if(ret == 2)	p = " GLSA ";
			else				p = " GLK  ";
		}
			break;
		case SC_TMACHINE:
			p = " SCT  ";
			break;
	//	case EK_MACHINE:
	//		p = " EK  ";
	//		break;
//		case MANUALMODEL_MACHINE:
//			p = SpecialPara.MachineName;
//			break;
		default:
			p = "UNKNOW";
			break;
	}
	return p;
}

#pragma DATA_SECTION(InieepromStr,"OPT_DATA1");
#pragma DATA_SECTION(IniSysStr,"OPT_DATA1");
#pragma DATA_SECTION(IniramStr,"OPT_DATA1");
const char InieepromStr[] 	= "Initialize EEPROM\0" ;
const char IniSysStr[]		= "Initialize system Parameters\0" ;
const char IniramStr[] 		= "Initialize XRAM\0";
const char * GetMachineStatus_str(int status)
{
	const char *p;
	switch(status)
	{
		case DSPPOWERUP			:
			p = "Power Up\0";
			break;
		case STARTFPGA			:
			p = "Start FPGA\0";
			break;
		case INIEEPROM			:
			p = InieepromStr;	//"Initialize EEPROM\0";
			break;
		case INIXRAM			:
			p = IniramStr;	//"Initialize XRAM\0";
			break;
		case INISYSPARA  		:
			p = IniSysStr;	//"Initialize system Parameters\0";
			break;
		case DSPFINDHOME 		:
			p = "Find Home\0";
			break;
		case DSPIDLE 			:
			p = "DSP IDLE";
			break;
		//case DSPPAUSE			:
		//	p = "DSP PAUSE";
		//	break;
		case DSPALARM			:
			p = "DSP ALARM";
			break;
		case DSPCUTTING  		:
			p = "CUTTING";
			break;
		case DSPMANUALMOVE		:
			p = "MANUAL MOVE";
			break;
		case DSPTRANSMATERIAL	:
			p = "Trans material";
			break;
		case DSPPREVIEW			:
			p = "Preview";
			break;
		case AUTOSWEEPBLADE:	// 自动换刀
			p = "Auto sweep blade";
			break;
		case DSPOTHERMOVE:
			p = "Other move";
		case AUTOADJUSTHIGH:
			p= "Auto adjust deep";
		default:
		{
			static char str[7]; 
			//GetByteStr_Dec(str,status); //取8bit字符
			sprintf(str,"%-5hd",status);
			p = str;
		}
		//	p = "UNKNOW";
			break;
	}
	return p;
}

// 取自定义机型名称的长度
int GetManualMachineNameLength(void)
{
	int i;
	for(i=0;i<17;i++)
	{
		if(SpecialPara.MachineName[i] == 0) break;
	}
	return i;
}

int InsertScibBufStr(char *pSource,char * pTargetStr,char *pStartAddress,unsigned int len) // 向 SCIB buf 送数
{
	//int i=0;
	int llen = 0;
	int Len = pTargetStr - pStartAddress;  // 
	if(Len < 0) Len = 0;  // 已有长度
	//剩余长度
	llen = SCIBTXMAINBUFSIZE - Len;
	if(llen <= 0) return 0;	// 返回 0
	if(llen > len)  // 够空间
	{
		memcpy(pTargetStr,pSource,len); //main 拷贝
		return len;
	}
	else  // 不够空间
	{
		memcpy(pTargetStr,pSource,llen);// main // 拷贝
		return llen;
	}
}
//显示机器信息(只有
void ShowMachineMessageToScib()
{

	char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200 
	char *temp_table,*pStr,*pStr1;



	pStr = temp_SCIB;	//OSMemGet(pMem150,&os_err);
	pStr1 = pStr;	// 保存
	pStr++ ;	// 跳过长度
	*pStr++ = 150;	//  正确



	// 机器名称
	temp_table = GetMachineModel_str(SpecialPara.Machine_model);
	//---机器名称 ---- 机器长度 --- 机器宽度 -----
	pStr += sprintf(pStr,"Machine:%s,Longth:%-2.1f,Width:%-2.1f\n",temp_table,SpecialPara.MachineMaxLongth,SpecialPara.MachineMaxWidth);
	//---机头型号 --------
	pStr += sprintf(pStr,"Head:%hu\n",SpecialPara.Head_model);
	//---机器控制字,机器控制字1,机器控制字2 --
	pStr += sprintf(pStr,"FunCtrl:0x%hX,0x%hX,0x%hX\n",SpecialPara.FunControlWord,SpecialPara.FunControlWord1,SpecialPara.FunControlWord2);
	// DSP 机器版, Fpga  版本号
	pStr += sprintf(pStr,"DSPver:%s,   FPGA:%hu\n",VersionNum,FpgaDataBlock.Version); // 序号, 版本号
	//------ 输出 -------------------
	*pStr = '\0'; *pStr1 = pStr - pStr1-2;	// 尾与长度
	WritePortSCIB(pStr1+2,*pStr1); // 显示

	pStr = pStr1+2;	// 下一段
	//------扩展 机器控制字 扩展 机器控制字1 扩展 机器控制字2,结束符 ---------
	pStr += sprintf(pStr,"Fun1~3:0x%hX,0x%hX,0x%hX\n",SpecialPara.funcword1,SpecialPara.funcword2,SpecialPara.funcword3);
	//-- 机器人工命名 , 机器 序号 ----
	SpecialPara.MachineName[16] = 0;	//  人 命 名 尾
	SpecialPara.version[14] = '\0';	// 序号 尾
	pStr += sprintf(pStr,"Named:%s,serial=%s,\n",SpecialPara.MachineName,SpecialPara.version);

	//------ 输出 -------------------
	*pStr = '\0'; *pStr1 = pStr - pStr1-2;	// 尾与长度
	WritePortSCIB(pStr1+2,*pStr1); // 显示

}

extern int GetCurrentErrPageNo(); // 取当前出错码页码

int bStackshow = 0;
void display_scib()
{

	CPU_SR_ALLOC();
	char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200
	char *temp_table,*pStr;
	char tmpstr[15];

	int i,j;
	int len,bSet ;

		bSet = bModeSet;
		if(!bShowInfo) return;  //不需显示则返回
		DisableInterrupt;
		bShowInfo = 0;
		bModeSet = 0;
		EnableInterrupt;
		pStr = temp_SCIB;
		if(bCls)
		{
			DisableInterrupt;
			bCls = 0;
			EnableInterrupt;
			CLS();
		}
		else
		{
			temp_table = "T_SUCCEED! "; //"传送成功!"; //对中
			pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_table 的字符, 有边界检测
			i = 0;
			tmpstr[i++] = 0x0d;  // 回车
			tmpstr[i++] = 0x0a;
			pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保 temp_table 的字符, 有边界检测

			if(bSet)  //命令设定标志 , 显示重启生效
			{
				if(bManualNamed)
				{
					temp_table="Name:"; //对中
					pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,5); // 保存 temp_table 的字符, 有边界检测

					len = GetManualMachineNameLength();
					temp_table = SpecialPara.MachineName;
					bManualNamed = 0;
					pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,len); // 保存 temp_table 的字符, 有边界检测
				}
				temp_table = ",REPWR.";
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_table 的字符, 有边界检测
				i = 0;
				tmpstr[i++] = 0x0d;  // 回车
				tmpstr[i++] = 0x0a;
				tmpstr[i++] = 0;
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测

				WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); // 显示 传送成功!  ",重启生效."
				ShowMachineMessageToScib();	//显示  // 机器名称// 机器长度// 机器宽度//---机头型号//---机器控制字//--机器版本号 // 机器 序号//Fpga  版本号
				return;
			}
			else if(bModeRead)	//读
			{
				bModeRead = 0;
				ShowMachineMessageToScib();	//显示  // 机器名称// 机器长度// 机器宽度//---机头型号//---机器控制字//--机器版本号 // 机器 序号//Fpga  版本号
				return;
			}
			else if(bDspread)	//读dsp 状态
			{
				int cc;
				bDspread = 0;
				bStackshow = 1; //显示 堆栈//	DisplayTaskStack ();
				temp_table="bManual:"; //
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,8); // 保存 temp_table 的字符, 有边界检测
				// 手动标志
				cc = bManual; //手动标志
				i = InsertDataToStr(tmpstr,(unsigned int)cc,DECFORMAT); //手动标志
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测

				temp_table=", Status:"; //
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,9); // 保存 temp_table 的字符, 有边界检测
				//----------dsp 状态------------
				temp_table = (char *)GetMachineStatus_str(dspstatus);
				for(i=0;i<30;i++)
				{
					if(temp_table[i] == 0) break;
					pStr += InsertScibBufStr(&temp_table[i],pStr,temp_SCIB,1); // 保存 temp_table 的字符, 有边界检测
				}
				//----------精度-----------------
				temp_table=",Precision="; //精度
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,11); // 保存 temp_table 的字符, 有边界检测
				i = InsertFloatToStr(tmpstr,Precision); //精度
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
				//--------步长因子---------------
				temp_table=",Filefactor="; //步长因子
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,12); // 保存 temp_table 的字符, 有边界检测
				i = InsertFloatToStr(tmpstr,Filefactor); //步长因子
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测

				//--------相对原点-------------
				temp_table=",Offset_ORG:"; // 相对原点X
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_table 的字符, 有边界检测
				i = InsertFloatToStr(tmpstr,OffsetX); //相对原点X
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测
				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
				i = InsertFloatToStr(tmpstr,OffsetY); ////相对原点Y
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测
				//------- funcword1, funcword2, funcword3---
				temp_table = ",funcword1,2,3= ";
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,15); // 保存 temp_table 的字符, 有边界检测
				i = InsertDataToStr(tmpstr,SpecialPara.funcword1,HEXFORMAT); // HEX 码
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测
				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
				i = InsertDataToStr(tmpstr,SpecialPara.funcword2,HEXFORMAT); // HEX 码
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测
				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
				i = InsertDataToStr(tmpstr,SpecialPara.funcword3,HEXFORMAT); // HEX 码
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  的字符, 有边界检测
				//-----------------------------------
				i = 0;
				tmpstr[i++] = 0x0d;  // 回车
				tmpstr[i++] = 0x0a;
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
			}
			else if(bReadErrCode || bReadFirstErrCode)	//read last error 读出错码 或 读最近的出错码
			{
				int cc,pageno,len;
				bReadErrCode = 0;
				if(bReadFirstErrCode) 	cc = ReadFirstErrCode(); // 需从 头读
				temp_table="Total Err:"; //
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_table 的字符, 有边界检测
				len = GetErrorLength()/3;
				i = InsertDataToStr(tmpstr,(unsigned int)len,DECFORMAT); //长度
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
				temp_table=", Page"; //
				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,6); // 保存 temp_table 的字符, 有边界检测
				pageno = GetCurrentErrPageNo();	// 取页码
				pStr += sprintf(pStr,"%-5hd",pageno);
				//pStr += GetByteStr_Dec(pStr,pageno);  pStr--;	// 去掉空格
				if(len > 10) len = 10;
				for(i= 0; i< len; i++)
				{
					pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
					cc = ReadLastErrCode(); // 状态码
					j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码
					pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table 的字符, 有边界检测
					cc = ReadLastErrCode(); // 功能码
					j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码
					pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table 的字符, 有边界检测
					cc = ReadLastErrCode(); // 出错码
					j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码
					pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table 的字符, 有边界检测
				}
				ErrPageNo++; i = 0;
				tmpstr[i++] = 0x0d;  // 回车
				tmpstr[i++] = 0x0a;
				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
			}
//			else if(bFPGAShow)	//读FPGA 数据
//			{
//				long cc;
//				bFPGAShow = 0;
//				temp_table="Encoder:"; //
//				pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,8); // 保存 temp_table 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode1Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode2Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode3Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode4Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode5Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				cc = FpgaDataBlock.Value.Encode6Value.all;
//				i = GetLongStr(cc,tmpstr);
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的字符, 有边界检测
//				pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符, 有边界检测
//				i = 0;
//				tmpstr[i++] = 0x0d;  // 回车
//				tmpstr[i++] = 0x0a;
//				pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
//			}
			pStr[pStr-temp_SCIB] = 0;
			WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); //交互显示
		}

}


//显示 ,步长因子
void ShowPrecision(void)
{
	char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200 
	char *temp_table,*pStr;
	char tmpstr[15];

	int i;

	pStr = temp_SCIB;
	temp_table="wantlen="; //预定长度
	pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,8); // 保存 temp_table 的字符, 有边界检测
	i = InsertFloatToStr(tmpstr,CutterValue_fix.XY_Factor.xvalue.range.floattype); //预定长度
	pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的字符, 有边界检测
	temp_table=",reallen="; //实测长度
	pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,9); // 保存 temp_table 的字符, 有边界检测
	i = InsertFloatToStr(tmpstr,CutterValue_fix.XY_Factor.xvalue.paravalue.floattype); //挡獬
	pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的字符, 有边界检测
	temp_table=",Precision="; //精度
	pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,11); // 保存 temp_table 的字符, 有边界检测
	i = InsertFloatToStr(tmpstr,Precision); //精度
	pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的字符, 有边界检测
	temp_table=",Filefactor="; //步长因子
	pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,12); // 保存 temp_table 的字符, 有边界检测
	i = InsertFloatToStr(tmpstr,Filefactor); //步长因子
	pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的字, 有边缂觳�

	i = 0;
    tmpstr[i++] = 0x0d;  // 回车
	tmpstr[i++] = 0x0a;
	tmpstr[i++] = 0;
	pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table 的字符, 有边界检测
	WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); //交互显示
}

//从B口显示�
//	px = IntConvertToStr(crc_fifo);	//转换为`16进制ASCII
void ShowKeyToSCIB(ELEMENT* pKey,int Port)
{
	char* sp;
	bool bKeyShow,bHandleShow;
	//char str[2];
	bKeyShow = 0;
	bHandleShow = 0;
	if(LastKeyValue_show.keyvalue != pKey->keyvalue) 
	{
		LastKeyValue_show.keyvalue = pKey->keyvalue; 
		bKeyShow = 1;
	}
	if(labs(LastKeyValue_show.handlex - pKey->handlex)>15 ) //x手柄
	{
		LastKeyValue_show.handlex = pKey->handlex;
		bHandleShow = 1;
	}
	if(labs(LastKeyValue_show.handley - pKey->handley)>15 ) //Y手柄
	{
		LastKeyValue_show.handley = pKey->handley;
		bHandleShow = 1;
	}
	//-------------------display-----used in SCIB----------------------
	if(bKeyShow || bHandleShow)
	{
		if(Port == SERIAL_C) 		sp = "C:";
		else if(Port == SERIAL_A)  	sp = "A:";
		else						sp = "B:";
		WritePortSCIB(sp,2); //交互显示
		if(bKeyShow)
		{
			ssprintf("key:%hX",pKey->keyvalue);
		}
		else
		{
			ssprintf("key:    ");
		}
		if(bHandleShow)
		{
			ssprintf(";x=%hX,y=%hX",pKey->handlex,pKey->handley);
		}
	}
	//-------------换行-----------------
	if(bKeyShow || bHandleShow) 
	{
		ssprintf("\n");
	}

	
}


void errorshow_SCIC(char* stx,unsigned int no) // 原始调用
{
	int i;
	char str[28];
	char *sp;
	
	if(!bManualPannel)  // 485 通信
	{
		return;	// 485 通信 则返回
	}
	for(i=0;i<20;i++)
	{
		str[i] = stx[i];
		if(str[i] == 0) break;
	}
	sp = IntConvertToStr(no);
	str[i++] = sp[0];
	str[i++] = sp[1];
	str[i++] = sp[2];
	str[i++] = sp[3];
	str[i] = 0;
	LCDStrDisplay(str,ROW3,NOSHADOW);	//

}

void errorshow_SCIB(char* sp,unsigned int no)
{
	
	ssprintf("%s%hX\n",sp,no);
}

//向监视口显示信息
//1次最多200字符
//在主程序中使用
void printf(const char * str)// printf Line 向监视口显示信息,1次最多100字符
{
	ssprintf(str);
}

int GetByteStr(char *str,U16 value) // Hex 
{
	int i;
	int hv,lv;


	i = 0;
	hv = ((value >> 4)&0x0F);
	lv = (value & 0x0F);
	if(hv > 9)	hv += '7';
	else		hv += '0';
	if(lv > 9)	lv += '7';
	else		lv += '0';
	str[i++] = hv;
	str[i++] = lv;
	//str[i++] = ' ';
	str[i] = 0;
	return i;
}


//将一数组转换成以","分隔的字符串
int GetBytesToStr(char * target_str , U16 *pValue,int cnt) //将一数组转换成以","分隔的字符串
{
	int i,j;
	j = 0;
	for(i=0;i<cnt;i++)
	{
		j += GetByteStr( &target_str[j] , pValue[i]); //pvalue[i] 转为 字符 Hex
		target_str[j++] = ',' ;
	}
	return j;
}
int GetWordsToStr(char * target_str , U16 *pValue,int cnt) //将一数组转换成以","分隔的字符串
{
	int i,j;
	int data;
	j = 0;
	for(i=0;i<cnt;i++)
	{
		data = ((pValue[i] >> 8) & 0x0FF); 	// Hi byte
		j += GetByteStr( &target_str[j] , data); //pvalue[i] 转为 字符 Hex
		target_str[j++] = ',' ;
		data = (pValue[i]  & 0x0FF); 	// Lo byte
		j += GetByteStr( &target_str[j] , data); //pvalue[i] 转为 字符 Hex
		target_str[j++] = ',' ;
	}
	return j;
}


int GetInt16Str(char *str,I16 value,int format)
{
	int j = 0;
	U16 tmp1 = ((value >> 8) & 0x0FF);
	if(format == DECFORMAT)
	{
		j = sprintf(str,"%d",value);
	}
	else  // HEXFORMAT 
	{
		GetByteStr(str,tmp1); // Hex 取8bit字符
		GetByteStr(&str[2],value); // Hex 取8bit字符
		j = 4;
	}
	return j;
}

void printfB_Dec(I16 value)
{
	ssprintf("%-5hd",value);
}

void printfB(I16 value)  //1 byte 字符 Hex
{
	char str[6]; 
	GetByteStr(str,value); //Hex 取8bit字符

	printf(str);
}

void printf2B(I16 value,int format) //2 bytes
{
	char str[9]; 
	GetInt16Str(str,value,format);
	printf(str);
}

void printf2C(I16 value,int format)
{
	printf2B(value,format);
}

// 在 中 断 中 使 用
void ShowMessageInterrupt(char * str)	//cnt<15 在中断中显示信息,
{
	ScibSendDataInInterrupt(str);
}

// use in main program
void ShowError(unsigned int Sort,unsigned int no)
{
	char* DwrtError = "FPA DWRT ERR,No:";
	char* DwrtExit =  "FPA DWRT EXIT,NO:";
	char* Qtimetoolong = "QUEUE TIME TOO LONG,TIMEs(ms):";
	char* QwrtError = "FPA QWRT ERR,No:";
	char* QwrtExit = "FPA QWRT EXIT,No:";
	char* EepromIni_Flase = "EEPROM INI FLASE,No:";
	char* RamErr = "Ram Err:";
	//char temp[2];
	
	//口

	
	switch(Sort)   // LCD 口, SCIC
	{
		case FPGA_DIRECT_ERROR:
			errorshow_SCIC(DwrtError,no);
			break;
		case FPGA_DIRECT_EXIT:
			errorshow_SCIC(DwrtExit,no);
			break;
		case QUEUETIMEOVER:
			errorshow_SCIC(Qtimetoolong,no);
			break;
		case WRTQUEUE_ERROR:
			errorshow_SCIC(QwrtError,no);
			break;
		case WRTQUEUE_EXIT:
			errorshow_SCIC(QwrtExit,no);
			break;
		case EEPROM_INI_ERROR:
			errorshow_SCIC(EepromIni_Flase,no);
			break;
		case RAM_CHK_ERROR:  // LCD 

			errorshow_SCIC(RamErr,XRAMERROR);  // 内存出错码
		default:
			break;
	}
	
	switch(Sort)
	{
		case FPGA_DIRECT_ERROR:
			errorshow_SCIB(DwrtError,no);
			break;
		case FPGA_DIRECT_EXIT:
			errorshow_SCIB(DwrtExit,no);
			break;
		case QUEUETIMEOVER:
			errorshow_SCIB(Qtimetoolong,no);
			break;
		case WRTQUEUE_ERROR:
			errorshow_SCIB(QwrtError,no);
			break;
		case WRTQUEUE_EXIT:
			errorshow_SCIB(QwrtExit,no);
			break;
		case EEPROM_INI_ERROR:
			errorshow_SCIB(EepromIni_Flase,no);
			break;
		case RAM_CHK_ERROR:  // PC 机 显示 ram 出错 信息
			ssprintf("Ram Err:%-ld,%-ld,no:%-ld",ramcheck[0],ramcheck[1],ramcheck[2]);
			break;
		default:
			break;
	}
	//#endif
}

//----------------------------------------------------
//出错显示函数
BOOL ErrorHandler(int nRet)  // 只显示 8 位
{
	char * ErrCode;
	char tmp[30];
	int i,j;
	char *pstr;
	
	ErrCode=IntConvertToStr(nRet);
	pstr ="Err-- ";
	i=0;
	while(pstr[i]!=0)
	{
		tmp[i]=pstr[i];
		i++;
	}

	for(j=0;ErrCode[j]!='\0';j++)
	{
	    tmp[i++]=ErrCode[j];

	}
	tmp[i]=0;

    ShowMessageTip(tmp,THIRDSHOW);  // 3 行

	
	return  TRUE;
}


//显示信息,一行
void ShowMessage(unsigned char *str) // 3 
{
	ssprintf(" %s ",str);
    ShowMessageTip((char *)str,THIRDSHOW);	//3 向手操器显示
}


//------------------------------------------
//void ShowDigitalPoint(f32 LxPos,f32 LyPos)
//{
//	float  fx,fy;
//	char    temp[60]; //="123456781234567812345678";
//
//	sprintf(temp,"%8.2f,%-7.2f",fx,fy); //16 位
//
//	ShowMessageTip(temp,FOURTHSHOW); //  4 行.  LCD
//}

//void LCDShowCoor()
//{
//	 char    temp[50]; //="123456781234567812345678";
//	 F32 x = Absx;
//	 F32 y = Absy;
//	 lastAbsx = x;
//	 lastAbsy = y;
//	 x *= Precision;  // mm
//	 y *= Precision;
//
//	 sprintf(temp,"%8.2f,%-7.2f",x,y); //16 位
//	 ShowMessageTip(temp,FOURTHSHOW); //  4 行.  LCD
//
//
//}

//检测座标是否相同 再显示 到 SCIC
//void LCDShowOffset()   // 数字化仪用  display to LCD
//{
//	 if( (lastAbsx != Absx || lastAbsy != Absy))
//	 {
//		LCDShowCoor();
//	 }
//}


//有障碍显示
void ShowBarrierStopMessage(void)
{
	if((MachineModel == SC_MACHINE) || (MachineModel == SC_TMACHINE) || (MachineModel == GLK_MACHINE))
			ShowMessageA("Knocked stop"); //撞停
	else	ShowMessageA("Barrier stop"); //有障碍物
}

//extern void printfMutex();
//void printfMutexInfo()  // 只 向 监 视 口 显 示 数 据
//{
//	printf("\r\n Error:");
//	printfMutex();
//}
void ShowErrorMessage(int ErrorCode) //显示出错信息
{
	//char str[3];
	switch(ErrorCode)	//根据返回值显示
	{
		case SUCCEED:	//无警报 ,直通
			 //ShowMessageA("DSP in alarm!"); //dsp 状态 出错
			 break;
		case PAUSE:		//不可能出错
		case CANCEL:
			AlarmStatus = ShowPauseCase();	//显示暂停原因
			if(AlarmStatus == SUCCEED) AlarmStatus = PAUSE;
			break;
		case QUEUEOVER:	//队列溢出
			SetSvon(ALLMOTOR,0);	//断开所有电机
			ShowMessageA("Queue over flow");	//
			break;
		//--GLK  EOT 刀方向不正确 -----------
		case EOTBREAKSTOP:
			ShowMessageA("Pleas Rerotate");	// 
			break;
		//--GLK  钻 孔 1  不 正 确 -----------
		case DRILL1ALARMBREAK:
			ShowMessageA("Drill1 error!");	// 
			break;
		//--GLK  钻 孔 2 不 -----------
		case DRILL2ALARMBREAK:
			ShowMessageA("Drill2 error!");	// 
			break;

		//----------请将刀0设为EOT振动刀---------
		case BLADE0MUSTBEEOT:		
			ShowMessageA("Knife1 is EOT ");	//
			break;
	//--------------请重新上电--------------------
		case PLEASRESETPOWER:
			ShowMessageA("Pleas reset power");	// 
			break;
	//---------------只保存状态, 不需要显示-----自动切割后已显示 --------------
		case DSPRANGEOVER:	  //超范围 , 允许从头切割
			ShowMessageA("Range Over");
			break;
		case CRASH_ERR:
			ShowMessageA("Crash alarm!");
			break;
			
		case HIGHRESETERROR:	//high can't reset
			ShowMessageA("high reset error!");
			break;
		case ROTATERESETERROR:  //Rotate reset error!
			ShowMessageA("Rotate reset err!");
			break;
		case NEEDREPEATCUTTING:	//需初始化,重新切割 先按 cancel 清除错误
			ShowMessageA("Press CANCEL clr! ");
			break;
		case NEEDREPEATSENDFILE:	//数据已破坏需要重发文件
			ShowMessageA("Need send file!");
			break;
		case DSPBARRIER:
			ShowBarrierStopMessage(); //有障碍物
			//ShowMessageA("Barrier stop!");	//有障碍物
			break;
	//---------Fpga 读写报警----------------------
		case READCRCERR 		:  //读数CRC出错
			ShowMessageA(" CRC error!");	//
			break;
		case INTERRUPTFPGAERR1	:	//Fpga 不能写
			ShowMessageA("Fpga Write error!");	// 
			break;
	//-------电机报警--------------------------------------
		//case ALMOREMEGENCY:	//报警  (分电机与极限 )
		//	//设 4电机 的复位标志
		//	ShowMessageA(" DSP alarm " );
		//	break;
		case MOTOR1ALM:
			if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))
				ShowMessageA("X1 axis alarm!");	// 
			else
				ShowMessageA("X axis alarm!");	// 
			break;	
		case MOTOR2ALM:	
			ShowMessageA("Y axis alarm!");	// 
			break;
		case LIMITALM1:	
			ShowMessageA("L limit alarm!");	// 
			break;
		case LIMITALM2:	
			ShowMessageA("Y limit alarm!");	// 
			break;
		case EMGALM:
			SetSvon(ALLMOTOR,0);	//
			ShowMessageA("EMG alarm!");	// 
			break;
		case	MOTOR3ALM:		//旋转警报
			ShowMessageA("Rotate axis alarm!");	// 			
			break;
		case	MOTOR4ALM:		//高度警报
			if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))
				ShowMessageA("X2 axis alarm!");	// 
			else
				ShowMessageA("High axis alarm!");	// 			
			break;
		case 	MOTOR5ALM:		//EK X2 电机报警 , 台达 BKL2 旋转
			//if(MachineModel == EK_MACHINE)	//EK X2
			//	ShowMessageA("X2 axis alarm!");	//
			//else 
			if(SpecialPara.Head_model == DELTAMOTOR2)
				ShowMessageA("Rota2 axis alarm!");	// 	
			else
				ShowMessageA("V axis alarm!");	//
			break;
		case   MOTOR6ALM:	//
			if(SpecialPara.Head_model == DELTAMOTOR2)  
				ShowMessageA("High2 axis alarm!");	// 	
			else
				ShowMessageA("W axis alarm!");	//
			break;
	//--------C board alarm----------------------
		case  CBAOARCOMMERROR:	 //c board 气域通信故障
			ShowMessageA("CPCB comm alarm!");	// 			
			
			break;
		case  COMMSEND10ERROR:	 //10 times is bad, c board 其它故障,可能命令错,或 mcu程序不对或 没铣刀
			ShowMessageA("Com 10 times err!");	// 			
			break;
		case  MILLINGERROR:		   //铣刀出错
			ShowMessageA("Milling alarm!");	// 			
			break;
		//case  WINDINGAREAERROR:	//气域电机坏或电位器坏,或继电器跳开
		//	ShowMessageA("C Motor DWQ err");	//
		//	break;
		//case QIYUMOTORERROR:	// 气 域 电 机 故 障
		//	ShowMessageA("C Motor error");	//
		//	break;
		//case QIYUMOTORDIRERR:
		//	ShowMessageA("QiYu Dir err");	//  气 域 电 机 方 向 反
		//	break;
		case MILLCANTSTART:
			ShowMessageA("Mill can't start");	// 			
			break;
		case MILLCANTSTOP:
			ShowMessageA("Mill can't stop");	// 			
			break;
			
		case  CBOARDOTHERERROR:	//C 板 查询状态
		{
//			U16 CPCBErrorCode;
//			int nRet;
//			nRet = GetCBoardErrMark(GETCBOARDERRMARK,&CPCBErrorCode);	//取 出错 码
//			if(nRet != SUCCEED)		ShowMessageA("CPCB err!");	// 	显示 C 板出错码
//			else	ShowMessageB("CPCB err:",CBoardMark);	//	显示 C 板出错码
			break;
		}
		case NOMILLINGFUNCTION:
			ShowMessageA("There's no milling");
			break;	//无铣刀
		//case  QIFAERROR:			//气阀错误
		//	ErrorHandler(ErrorCode);	//显示出错号
		//	//ShowMessageA("C PCB alarm!");	//
		//	break;
	//----------- 刀 智 能 报 警 -----------------------
		case  MANUALPADBREAK:	//  手 操 器 断 线
			ShowMessageA("Manual pad break");
			break;
		//case  GLKKIZEROERROR:	// 刀 智 能 传 感 零 点 出 错 , 请 将 零 点 调 到 95~160 之 间
		//	ShowMessageA("Ki sensor error");
		//	break;
		case  MANUALPADVERERROR:	//  手 操 器 版 本 不 对, 请 换 成 多 裁 的 手 操 器 版 本
			ShowMessageA("Pad version error");
			break;
		case PANNELCOMBREAK: // 面 板 操 控 器 传 输 中 断, 刀 智 能, 气 压 检 测 无 � 进 行 , 请 检 测 � 信 线
			ShowMessageA("Sensor com break");
			break;
		case PRESSURETOOHIGH:	//		0x91	// 负 气 压 太 高, 不 能 送 料
			ShowMessageA("Neg Pressure too high");
			break;
		//case INISYSTEMTOBOOT:
		//	ShowMessageA("INI,Please reboot");	// 系 统 初 始 化 , 请 重 开 机
		//	break;
		//---------GLK 显 示 ----------
		case GLKFUNSET_ERR:		// 多 裁 功 能 设 置 不 成 功
			ShowMessageA("FUNC set error");
			break;		
		case PRESSSTARTKEY:		//  请 按 下 GLK " 使 能 " 键 , 其 它 : 请 按 " 确 定 " 键
			if(MachineModel == GLK_MACHINE)	ShowMessageA("Press ENABLE key");
			else	ShowMessageA("press ENTER key");	
			break;
		case VACPRESSERROR:		// 气 压 太 低
			ShowMessageA("Pressure error!");			
			break;
		case PANNELHAVEERROR:	// 操 作 面 板 警 报  标 志 指 示 有 错 误 存 在
			ShowMessageA("Pannel is EMG !");
			break;
		case PENUNREACHDOWNPOS:
			ShowMessageA("Pen0 down unreach");
			break;
		case PENUNREACHUPPOS:
			ShowMessageA("Pen0 up unreach");
			break;
		case PENUNREACHDOWNPOS1:
			ShowMessageA("Pen1 down unreach");
			break;
		case PENUNREACHUPPOS1:
			ShowMessageA("Pen1 up unreach");
			break;
		case PENUNREACHDOWNPOS2:
			ShowMessageA("Pen2 down unreach");
			break;
		case PENUNREACHUPPOS2:
			ShowMessageA("Pen2 up unreach");
			break;
		case PENUNREACHDOWNPOS3:
			ShowMessageA("Pen3 down unreach");
			break;
		case PENUNREACHUPPOS3:
			ShowMessageA("Pen3 up unreach");
			break;
				
	//----------- 兼 容 错 误 ---------------------------
  		case UNKNOWF_AA:	//不能识别弧指令
			ShowMessageA("Unknow F_AA!");	// 			
			break;
  		case UNKNOWF_CI:	// 不 能 识 别 圆 指 令
			ShowMessageA("Unknow F_CI!");	// 			
			break;
		case MOTIONEXCEPTION:
			ShowMessageA("Pause in Manual!");	// 	手动按了暂停键
			break;	
		//--------- 双横梁 -------------
//		case CZONETOOSMALL:
//			printfMutexInfo();	// 显示 pcAZone,ioAZone,CZone, PlotLength
//			ShowMessageA("CZone<5cm ");	// C 区太小, 小于 5cm
//			break;
//		case AZONETOOSMALL:  //9E
//			printfMutexInfo();	// 显示 pcAZone,ioAZone,CZone, PlotLength
//			ShowMessageA("AZone<15cm + E144!");	// 独立区太小, 小于 10cm
//			break;
//		case AandCLargeLENGTH: // 9F 双横梁 的 A+C 区 大于 整机长度
//			printfMutexInfo();	// 显示 pcAZone,ioAZone,CZone, PlotLength
//			ShowMessageA("A+C > length!");	// 独立区太小, 小于 10cm
//			break;
//		case DUALMACHINESYNERR: // A0 详细信息在产生时已显示	// (断 线 或 短路 ) 双横梁 同步未成功
//			ShowMessageA("Mutex SYN fail!");
//			break;
//		case MUTEXSINGLEERR:	// A1 互 斥 线 本 身 断 线 或 短路
//			ShowMessageA("Mutex break or short");
//			break;
//		case MUTEXOTHERMACHINE:		 // A2 另一台机器在交汇区
//			ShowMessageA("Other be in C!");
//			break;
//		case MUTEXSYNBREAKORSHORT:	//A3  同步线断开 , 请先连接好 .
//			printf("\n:Err--A3,bMutexActive=0, Mutex break or short, ");
//		//	if(!bMutexActive) 	printf("or short! bMutexActive=0!");
//		//	else				printf("bMutexActive=1");
//		//	ShowMessageA("MutiSYN Bread or Short!");	//
//			break;
//		case MUTEXERRORTOLARGE:	//A4  DSP 与 PC 的交汇区不一致 .
//			printfMutexInfo();	// 显示 pcAZone,ioAZone,CZone, PlotLength
//			ShowMessageA("Mutex area error!");	//
//			break;
//		case DOUBLEBEAMLENERR:	// 双横梁的 机器长度 lenX 与 数据 长度 不一致, 非同一机器数据    .
//			ShowMessageA("Max lenX error!");	//
//			break;
//		case PHOTOELECTBAD: // 对刀光电损坏
//			ShowMessageA("Photoelectric bad!");	//
//			break;


	//------------其它报警状态------------------------------------------
		default:
			ErrorHandler(ErrorCode);	//显示出错号
			//ShowMessageA("Unknow error!");	//有障碍物
			break;
	}

}

U16 GetBitValues(U32 *ucWord,int bitno,int cnt) // 0<=bitno< 31, 1<= cnt <8
{
	U16 xi;
	U32 value;
	U32 maskval;
	switch(cnt)	// 浣嶆暟
	{
		//case 0:	maskval = 0; break;
		case 1: maskval = 1; break;
		case 2: maskval = 3; break;
		case 3: maskval = 7; break;
		case 4: maskval = 0x0F; break;
		case 5: maskval = 0x1F; break;
		case 6: maskval = 0x3F; break;
		case 7: maskval = 0x7F; break;
		case 8: maskval = 0xFF; break;
		default: maskval = 0x0F; break;
	}
	value = *ucWord;
	xi = (value>>bitno) & maskval; // 取值
	return xi;
}


////----------------- the end ----------------------
//----------------- the end ----------------------
//----------------- the end ----------------------
//----------------- the end ----------------------
//----------------- the end ----------------------
//----------------- the end ----------------------
//----------------- the end ----------------------
