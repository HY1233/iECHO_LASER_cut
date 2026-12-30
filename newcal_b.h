//文件名: newcalculator_b.h
//功能:   newcalculator.c所有用到的函数及数据的声明

#include "BOOL.H"
#include "newqueue.h"

extern bool WriteIn(struct command_regs *word);

//本地函数
bool IsInvariablene(float v0);//加速是否恒定检测
//float CalculateVelocity(float v0, long step, float a, bool add_f);	//step<=60;step>0;
//float CalculateVelocity1(float v0, long step1, bool add_f); //step>0;
//void XYCommandGenerator(float acc,float *fx,float *fy,int stepx,int stepy,bool add_f,float fmax_min,struct command_regs *pComm);
//void MC_Movement(float acc,int s_x, int s_y,float vmax_min,bool add_f);
//void MC_Set_Direction(long x, long y);
//void ZCommandGenerator(bool zdir,int stepz,struct command_regs *pComm );
//void StopMovement(struct command_regs *pComm);
//unsigned int MC_UpTools_(void);
//unsigned int MC_DownTool_(void);
//int MC_MoveTo(long x, long y);
//int MC_LineTo(long x, long y, float ve);
unsigned int MC_PreLine(long *x1, long *y1);
int MC_Line1(long x, long y, float ve);
bool SetLineDirection(long x, long y);
//long MC_LINEINITIAL(long dtl,float line_k);
long MC_ADD_V1(long dtl, float k, float vmax);
long MC_DEC_V1(long dtl, float k, float vmin);
long CalculateS_DEC(float v0,float ve1,long s,float *vmid) ;
long CalculateDistance(float v0,float ve,long s);
long MC_PAUSE_CANCEL_V(long dtl,float k);
void init_movementstate(void);
void Reset_Move(int Axis,int Queue_MaxLen,float vmax,int xystep,int bAdd);
unsigned int MC_AxisReset(unsigned int Axis);
void Manual_Move(int x_pos,int y_pos);
//加速度微调
float AdjustAcc(long s_dec,float ve2,float ve1);
unsigned int MC_SoftDown(void);

//外部数据
//////////////////////////////////////////////////////////////////
//extern	volatile bool			bCurveMove;			//曲线运动标志
extern float 					mode_a;				//模式加速度
extern float					line_cosa;			//直线全余弦值(斜度加速度调整)
//extern	float   BIAS_ACC;		          
extern bool					bSP4PD;				//重负载标志
extern volatile bool			bXDire,bYDire,bZDire;	//运动方向标志
extern volatile long 			lXPosition,lYPosition;//X轴和Y轴当前坐标位置
extern volatile bool			bReferencex;		//x为主轴标志
extern float 			v0x,v0y,v0z;	//当前电机速度
extern float   CURVEMAX_V; 		          
extern float   CURVEMAX_V1; 	          
extern float   V_MAX;    		          
extern float   V_MAX1;    		          
extern float   START_V;  		          
extern volatile bool RESET_OR_NOT;         //是否键响应标志(暂停与取消)
extern	volatile unsigned int uKey;		//按键值，uKey=KEY_NONE:空键或发送数据错误
extern	volatile unsigned int uTimer;	//定时器1延迟标志
extern volatile unsigned int  uStatus1;	//暂停与取消用
extern	volatile unsigned int flagTool;	//当前刀具状态0xFF00-抬刀笔 0xFF11-落刀 0xFF22-落笔
extern 	volatile unsigned int flagDisplay;//显示状态字
extern volatile bool			bCurveReady;		//曲线区有数据标志
extern	volatile float XSTEP;				// X轴每一脉冲的步长，单位：mm
extern	volatile float YSTEP;				// Y轴每一脉冲的步长，单位：mm

/****************************************************************************
 			显示屏通讯命令字表
****************************************************************************/
extern 	unsigned int Tab_EnPump[5];//={0x0068,0x0008,0x0000,0x0008,0x00ed};
extern	unsigned int Tab_DisPump[5];//={0x0068,0x0007,0x0000,0x0007,0x00ed};
extern volatile float 	cuttercosa,cuttersina; //保存抬刀时的方向
extern volatile long	lastpx,lastpy;  	//已绘点座标
extern volatile float	lastsina,lastcosa;	//已绘点方向
extern volatile int		lxover,lyover;		//补偿常量
extern volatile bool	bCompensate; 		//上次补偿标志
extern volatile long 	XPosition,YPosition;
extern volatile bool 	bChangeTool;  				//刀/笔更改标志
extern volatile bool 	bCommaEnd;            		//pd命令','号标志
extern volatile int		lZPosition;
extern volatile long 	lXP0,lYP0,lXP1,lYP1;	//线位置
extern 	 float			lp0sin,lp0cos,lp1sin,lp1cos; //线方向与上点的方向
//extern 	volatile unsigned int uCurrentTool;		//当前刀具
extern 	volatile unsigned int flagDisplay;//显示状态字
///*******************************************************************************
//		合并机型变量及函数
//********************************************************************************
//单位毫米
extern int model_no;							//型号
extern int XRANGE	;							//X范围
extern int YRANGE	;							//Y范围
//带轮
extern int factor_no;							//带轮型号
//带轮参数
extern float   V_MAX;    		          
extern float   V_MAX1;    		          
extern float   CURVEMAX_V; 		          
extern float   CURVEMAX_V1; 	          
extern long    MANUALMAXVELOCITY;         
extern long    MAXRESETVELOCITY;                                       
extern float   START_V;  		          
extern int		uCheckSum;		//校验和




//外部函数
//////////////////////////////////////////////////////////////////


extern int GetQueueLength();

//****************关于曲线区缓存函数及运动函数************************
extern void 	GetOverCoorAdd(long x, long y, float sina, float cosa,long *x1,long *y1);//取得补偿后的座标(后移)
extern void 	GetOverCoorDec(long x, long y, float sina, float cosa, long *x1, long *y1,float zg);//取得补偿后的座标(前移)
//***********************************************************************
//显示用
//***********************************************************************
extern	void MC_DisplayPressure(void);
extern 	void MC_WrCommSix(unsigned int *);
extern 	void 	MC_Key(void);//按键查询
//extern  void 	MC_Delay(unsigned long uTime);//延迟程序
//防启不动
extern	bool bProgram_Start;//防启不动

