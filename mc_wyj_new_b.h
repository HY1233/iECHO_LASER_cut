
//mc_wyj_new.c的函数原形及外部函


//数据




//本地函数
unsigned int MC_Retreat(void);
unsigned int MC_Manual(void);
unsigned int MC_HPGL(bool btest);
unsigned int MC_ReadHPGL1();
bool addline_chk(long x, long y,long xe, long ye);
float CurveEnd_Chk(float s0,float s1);	
//void WriteV(int addr, long ve);
//long ReadV(int addr);
void GetOverCoorAdd(long x, long y, float sina, float cosa,long *x1,long *y1);
void 	GetOverCoorDec(long x, long y, float sina, float cosa, long *x1, long *y1,float zg);//取得补偿后的座标(前移)




//外部数据
//*************************************************************************
extern	volatile unsigned char c_data;  //所读或需写的字节
extern 	struct 	command_regs WriteData;
//防启不动
extern	bool bProgram_Start;//防启不动
/******************************************************************************/
extern volatile unsigned int  uStatus1;	//暂停与取消用
extern volatile bool RESET_OR_NOT;         //是否键响应标志(暂停与取消)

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
/*************************************************************
****************************************************************/	
extern	volatile float TOOLOFFSET;  		//X方向刀与笔的距离，单位：mm
extern	volatile float TOOLOFFSETY;  		//Y方向刀与笔的距离
extern	volatile float TOOLOFFSET2;  		//X方向半刀与笔的距离，单位：mm
extern	volatile float TOOLOFFSETY2;  		//Y方向半刀与笔的距离
extern	volatile float XSTEP;				// X轴每一脉冲的步长，单位：mm
extern	volatile float YSTEP;				// Y轴每一脉冲的步长，单位：mm
extern	volatile float XSTEPFACTOR;			// X轴步长因子(即0.025mm所需的的电机步数)
extern	volatile float YSTEPFACTOR;			// Y轴步长因子(即0.025mm所需的的电机步数)
extern	volatile float XYWARP;     			//垂直度参数
extern	volatile float CUTTEROVER; 			//刀补偿长度
extern	volatile int   VerticaReg; 			//垂直度
extern	volatile int   XToolOffsetReg;		//
extern	volatile int   YToolOffsetReg;		//刀笔重合度
extern	volatile int   XSTEPReg,YSTEPReg;	//步长
extern	volatile unsigned int CutteroverReg;// 刀具补偿的长度

/******************************************************************************
  关于电机运动的全局变量
*******************************************************************************/
//#ifdef	_DEBUG
//extern volatile unsigned int  	LP_Postion;			//曲线区数据读数位置
//extern volatile 		  int 	CurvePosBuffer_Count; //曲线区数据个数值
//#endif
extern volatile bool 			bChangeTool;  				//刀/笔更改标志
extern volatile bool 			bCommaEnd;            		//pd命令','号标志
extern volatile unsigned int 	LastValue;			//记录上次hpgl(PD,PU)命令
extern volatile long 			XPosition,YPosition;
extern volatile long 			lXPosition,lYPosition;//X轴和Y轴当前坐标位置
extern volatile int			lZPosition;
extern volatile long 			lXP0,lYP0,lXP1,lYP1;	//线位置
extern 	 float			lp0sin,lp0cos,lp1sin,lp1cos; //线方向与上点的方向
extern volatile long 			lXHPGL,lYHPGL;//解读HPGL指令得到的目标位置

extern float 			v0x,v0y,v0z;	//当前电机速度
extern volatile long			lastpx,lastpy;  	//已绘点座标
extern volatile float			lastsina,lastcosa;	//已绘点方向
extern volatile int			lxover,lyover;		//补偿常量
extern volatile bool 			bNODirection;    	//强制方向设置标志
extern volatile bool			bCompensate; 		//上次补偿标志
extern volatile bool			bCurveReady;		//曲线区有数据标志
extern volatile bool			bReferencex;		//x为主轴标志
extern volatile bool			bXDire,bYDire,bZDire;	//运动方向标志
//extern volatile bool			bCurveMove;			//曲线运动标志
extern int						stepbuff[4];		//分步缓存(分步子程序专用)
extern int						superstep[6];		//大步缓存区
extern float					line_cosa;			//直线全余弦值(斜度加速度调整)
extern bool					bSP4PD;				//重负载标志
extern float 					vb;					//查表速度
extern char  					datastr[12];		//数据转换用
extern float 					test_ra;	//测试用
extern volatile float 					curve_sina1,curve_cosa1,fSd1;		//仅插线用(由GetCurveCoorDec产生)为加快计算速度
extern volatile float 					curve_sina2,curve_cosa2,fSd2;		//仅插线用(由GetCurveCoorDec产生)为加快计算速度
extern bool					bcurvedata2_ture;
extern volatile unsigned int 	uCurrentMode;
extern float 					mode_a;				//模式加速度
extern long nXOrigin,nYOrigin;

/****************************************************************************
 			显示屏通讯命令字表
****************************************************************************/
////////////////////////////////////////////////////////////////////////////////
extern  volatile unsigned int uCutterPressure;	//刀压值，共7级
extern  volatile unsigned int uCutterPressure1;
//extern 	volatile unsigned int uCurrentTool;		//当前刀具
extern	volatile unsigned int flagTool;	//当前刀具状态0xFF00-抬刀笔 0xFF11-落刀 0xFF22-落笔
extern	volatile unsigned int uMenuItem;//当前菜单项
extern	volatile unsigned int uKey;		//按键值，uKey=KEY_NONE:空键或发送数据错误
extern	volatile unsigned int uTimer;	//定时器1延迟标志
extern 	volatile unsigned int flagDisplay;//显示状态字

//外部函数
//*************************************************************************
//extern 	int 	MC_MoveTo(long x, long y);		//抬刀笔到(x,y)处
extern 	void Queue_init(void);
//extern	unsigned int MC_UpTools_(void);		//抬刀笔
//extern 	unsigned int MC_DownTool_(void);//落刀或笔
extern	volatile unsigned int sta_range;		//超出边界用
//**************************************************************
//函数
extern void GetWL(int x_no);		//由型号定幅宽,W为width,L为long	
extern void GetFactor(int f_no);	//由带轮型号初始化	比列因子、加速度A及最高速度
extern void MC_WrSCIBuff1(unsigned int *str,int num);	//向面板发送写入num个数
//***********************************************************************
//显示用
//***********************************************************************
extern	void MC_DisplayPressure(void);
extern 	void MC_WrCommSix(unsigned int *);
//************************************************************************

//***********************************************************************
//延时
//extern void MC_Delay_us(unsigned long us);//
extern 	void 	MC_Key(void);//按键查询
extern	void 	MC_EnWriteEEPROM(void);
extern	void 	MC_SaveParameters(void);//保留系统参数

//*****************************************************

extern 	int ltoa(long,char *);
extern 	bool WriteIn(struct command_regs *word);
extern 	void 	Manual_Move(int x_pos,int y_pos);	//手动运动
extern	unsigned int MC_AxisReset(unsigned int Axis);
//extern	bool store_sram(unsigned char * Dt,int * pt);			//向内存存入一个数据
extern	int MC_Line1(long x, long y, float ve);
extern 	unsigned int MC_HPGL_SP(void);	//解读HPGL-SP指令
extern  BOOL MC_HPGL_SingleData(long* px);
//extern	unsigned int MC_HPGL_PU(void);	//解读HPGL-PU（PA）指令
//extern	int MC_LineTo(long x, long y, float ve);
//extern	float CalculateVelocity(float v0, long step, float a, bool add_f);
//extern  float CalculateVelocity1(float v0, long step1, bool add_f);
//extern  U32   CalArcVel(F32 r,I32 X0,I32 Y0,I32 arcx0,I32 arcy0,I32 arcxe,I32 arcye,U32 vx,bool bPos);
//////////////////////////////////////////////////////
extern  float GetAcc(float v0);	//计算加速度acc






