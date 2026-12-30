
//2010年8月13 WYJ建
#include "type_def.h"
#include "wyj_queue.h"
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "CutIOdef.h" 
#include "BOOL.h"

//------------added 2012.06.21 by wuyj-----------------------
extern int DintCnt;	//interrupt count


//-------------------------------------
void ClearCmd(struct command_regs *word);
extern void convert(struct command_regs1* pSource,struct command_regs* pTarget);
extern F32	MotionTime;	//运动时间

extern void SaveTestData_in(const struct command_regs1 *p);
extern void Resumetestdata_in(void);
extern bool DirectionCommand(unsigned int *data);	//use main
extern bool DirectionCommandA(unsigned int *data); //only used in interrupt
extern void ScibSendDataInInterrupt(const char *data);


//---------------------------------------------
#pragma DATA_SECTION(QueueBlock,"QueueBlock_Ram");  // 保 存 速 度 pHpglCommandCode
//#pragma DATA_SECTION(Undef,"Undef_Ram");  // HpglBuf 解码缓存 
//volatile U16 Undef[0x110];

volatile struct queue_vars  QueueBlock;  //40
//---------------------------------------------
#pragma CODE_SECTION(IsEmpty,"RamFuncs"); 
#pragma CODE_SECTION(MoveQueueP,"RamFuncs");
#pragma CODE_SECTION(GetpHead,"RamFuncs");
//#pragma CODE_SECTION(WriteIn,"RamFuncs");
//#pragma CODE_SECTION(WriteInA,"RamFuncs");
//#pragma CODE_SECTION(WriteIn_Muti,"RamFuncs");

//--------------------------------------
//struct command_regs*  GetQueueHead(void);
bool MoveQueueP(void); //  移 动 指 针 

//-------------------------------------
struct command_regs* QueueP;


//------------------------------

void Queue_init(void)
{
	int i; 
	struct command_regs* Temp;

	QueueBlock.nLength=Qsize;
	QueueBlock.pHead = (struct command_regs *)QueueBlock.com_queue;
	QueueBlock.pEnd  = (struct command_regs *)QueueBlock.com_queue;
	for(i=0;i<Qsize;i++)	
	{	
//		ClearCmd((struct command_regs*)(&QueueBlock.com_queue[i]));
        Temp=(struct command_regs *)(&QueueBlock.com_queue[i]);
	    Temp->data[0]= 0 ;
	    Temp->data[1]= 0 ;
   	    Temp->data[2]= 0 ;
    	Temp->data[3]= 0 ;
		Temp->data[4]= 0 ;
		Temp->data[5]= 0 ;
		Temp->data[6]= 0 ;
		Temp->data[7]= 0 ;
	}
	QueueBlock.nLength = 0;	//sizeof(struct command_regs);
}
//*
//取队列长度
int_16 GetQueueLength()
{
	return QueueBlock.nLength;
}
//移动指针
void MovepEnd(void)
{
	if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.com_queue+(Qsize-1)*sizeof(struct command_regs)))
	  QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;
	else
	  QueueBlock.pEnd++;
}

struct command_regs* GetpHead(void)
{
	return QueueBlock.pHead;
}
void RestorepHead(struct command_regs* p,int len)
{
	QueueBlock.pHead = p;
	QueueBlock.nLength = len;
}

//写数


bool WriteInA(struct command_regs1 *word1)  // only use in interrupt 
{
	int_16 length;
	struct command_regs word;
	convert(word1,&word);
	word.data[7] = 0;	// bEnKiReal;	// 存入允许刀智能标志, 刀智能用 

	length= QueueBlock.nLength;	// GetQueueLength();
	if(length>Qsize-2)	return 0; 	//不能写,返回失败  
	QueueBlock.nLength++;
	*(QueueBlock.pEnd) = word;
	//MovepEnd();						//移动指针
	if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.com_queue+(Qsize-1)*sizeof(struct command_regs)))
	  QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;
	else
	  QueueBlock.pEnd++;

	return 1;						//返回成功
}

extern F32 MotionDistance;
extern I32 PenDown_Distance ;
//写数
//int bEnKiReal = 0;	// 实时刀智能 
//int bEnKi_Real = 0;  // 刀智能实时补偿 ( 慢速补偿) 
//int bEnKi_pre = 0;	// 刀智能前级补偿 ( 自适应)
bool WriteIn(struct command_regs1 *word1)  // only use in main 
{
	int_16 length;
	struct command_regs word;
	CPU_SR_ALLOC();

	convert(word1,&word);
	//word.data[7] = 0;	// 滞留脉冲 	// 存入允许刀智能标志, 刀智能用 
	DisableInterrupt;	
	length= QueueBlock.nLength;	// GetQueueLength();
	if(length>Qsize-4)	{ EnableInterrupt;	return 0; }	//不能写,返回失败  
	QueueBlock.nLength++;
	*(QueueBlock.pEnd) = word;
	//MovepEnd();						//移动指针
	if(QueueBlock.pEnd>=&QueueBlock.com_queue[Qsize-1]) //; // (QueueBlock.com_queue+(Qsize-1)*sizeof(struct command_regs)))
	  QueueBlock.pEnd=(struct command_regs *)QueueBlock.com_queue;
	else
	  QueueBlock.pEnd++;
	MotionTime +=  word1->dt ; 
	MotionDistance += word1->savepps;

	EnableInterrupt;
	return 1;						//返回成功
}


//写数 use in interrupt, only used in FpgaReadable_chk()
bool WriteIn_Fpga_DirectA(struct command_regs1 *word1) //only used in FpgaReadable_chk(),0---FAIL
{
	unsigned int data[16];
	int iRet;
	struct command_regs word;

	//ESTOP0;

	for(iRet = 0; iRet < 16; iRet++)
	{
		data[iRet] = 0;
	}
	convert(word1,&word);
	for(iRet = 0; iRet < 7; iRet++)
	{
		data[iRet] = word.data[iRet];
	}

	iRet = DirectionCommandA(data);   //only use in interrupt,0---FAIL

	//ESTOP0;
	return iRet;						//返回成功
}

//写数
bool WriteIn_Fpga_Direct(struct command_regs1 *word1) // 返回 0, 1,  only used in WriteFpgaCmd
{
	unsigned int data[16];
	int iRet;
	struct command_regs word;
	CPU_SR_ALLOC();

	for(iRet = 0; iRet < 16; iRet++)
	{
		data[iRet] = 0;
	}
	DisableInterrupt;
	convert(word1,&word);
	for(iRet = 0; iRet < 7; iRet++)
	{
		data[iRet] = word.data[iRet];
	}
	EnableInterrupt;

	iRet = DirectionCommand(data); //0--FAIL , 会关中断 

	return iRet;						//返回成功
}

//struct command_regs*  GetQueueHead(void)
//{
//	return QueueBlock.pHead;
//}
bool MoveQueueP(void) //  移 动 指 针 
{
	if(QueueP == QueueBlock.pEnd) return 0;
	//移动指针
	if(QueueP >= &QueueBlock.com_queue[Qsize-1]) //(QueueBlock.com_queue+(Qsize-1)*sizeof(struct command_regs)))
	  QueueP = (struct command_regs *)QueueBlock.com_queue;
	else
	  QueueP++; 	   //移动指针
	return 1;					//返回成功

}

extern U16 bLineWangZhen;
//中断只用该函数
bool ReadOut(struct command_regs* word)
{
	//CPU_SR_ALLOC();

	if(QueueBlock.pEnd == QueueBlock.pHead) 
	{
		QueueBlock.nLength = 0;
		if(fabs(MotionTime) < 0.001)
			MotionTime = 0.0; 
	    if(MotionDistance != 0.0)
	    	MotionDistance = 0.0;  // 滞留脉冲 
		if(MotionTime != 0.0)	
			MotionTime = 0.0;	//清0
		return 0;	//无数据,返回失败
	}
	*word = *(QueueBlock.pHead);   //取指针
	if(word->data[0] == 0xFFFF ){
		//ESTOP0;
		bLineWangZhen = 0;
	}
	QueueBlock.nLength--;
	MotionTime -= QueueBlock.pHead->dt; //MotionDistance -= QueueBlock.pHead->data[7];	// 需验证 dtat[7] = savepps // 时间及滞留脉冲
	//PenDown_Distance += QueueBlock.pHead->data[7];
	//移动指针
	if(QueueBlock.pHead>=&QueueBlock.com_queue[Qsize-1]) //(QueueBlock.com_queue+(Qsize-1)*sizeof(struct command_regs)))
	  QueueBlock.pHead=(struct command_regs *)QueueBlock.com_queue;
	else
	  QueueBlock.pHead++; 	   //移动指针
	return 1;					//返回成功
}

//取空吗？
bool IsEmpty(void)
{
	if(QueueBlock.pEnd == QueueBlock.pHead) return 1;	//
	else 									return 0;	
}


void ClearCmd2(struct command_regs1 *word)
{
	word->CmdorOther.all= 0 ;
	word->data1.all = 0L; 
	word->data2.all = 0L;
}


void ClearCmd(struct command_regs *word)
{
	word->data[0]= 0 ;
	word->data[1]= 0 ;
	word->data[2]= 0 ;
	word->data[3]= 0 ;
	word->data[4]= 0 ;
	word->data[5]= 0 ;
	word->data[6]= 0 ;
	word->data[7]= 0 ;
}

//----------- the end ------------
//----------- the end ------------
