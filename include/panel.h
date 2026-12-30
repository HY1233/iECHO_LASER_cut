//////////////////////////////////////////////////////
//panel.h
//2007.10.22 wyj 著作
///////////////////////////////////////////////////////

//面板命令定义
#define HANDLESTOP				0x41    // 手柄停止 
#define HANDLEVAL				0x42	// 手柄值 
#define ANSWER					0x23	//应答命令
#define KEYVALUE				0x5A	//键值命令
//#define IOSTATUSE	0x32	//IO状态命令
//#define RECNOERROR	0x5A	//正确(应答用)
//#define RECERROR    0xA5	//接收不正确(应答用)
//#define RedLightOn  0x71	//红光开
//#define RedLightOff 0x70	//红光关
// mcu ---> dsp
#define INTERACTIVE 			0x22
#define INACTIVE    			0x24
#define READMCUVERSION			0x52	// 读 MCU 版 本 号 
#define DSPSTATUSANDCUTMODEL 	0x53	// 送 dsp 状 态 + 模 式 
#define SENSORVALUE 			0x25	// 多 裁 长 格 式 值 , 刀 智 能 AD + 真 空 度 + 8位外部工作单元状态+8极限状态   
#define ISSETVALUE				0x26	// 查 询 由 0x36 设 定 的 13 个值
#define ISSETVALUE1				0x27	// 查 询 由 0x38 设 定 的 12 个值

//----dsp ---> mcu---
#define GLKIODISABLE			0x30	// GLK IO 禁 止
#define GLKIOENABLE				0x31	// GLK IO 使 能 ( 操 作 面 板 未 开 议 放 该 功 能 )
#define GLKMOVINGENABLE			0x32	// 过 床 使 能 
#define GLKMOVINGDISABLE		0x33 	// 过 床 禁 止 
#define GLKSTOPSHOULIAO			0x34	//停 止 收 料 
#define GLKSTARTSHOULIAO		0x35	// 启 动 收 料
#define GLKVALUESET				0x36	// 设 定 裁 床 负 压 值 + 收料速度 +钻孔速度1+ 钻孔速度2 + 预留1+预留2+预留3+预留4
#define QUERYSETVALUE			0x37	// 查 询 0x36 设 定 的 值
#define GLKVALUESET1			0x38	// 设定 12 个参数
#define QUERYSETVALUE1			0x39	// 查询 由 0x38 设定的值


