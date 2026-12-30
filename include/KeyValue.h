
//////////////////////////////////////////////////////////
// KeyValue.h
// 2007.10.24  wyj 编写
////////////////老面膜机器键盘值//////////////////////

// #define KEYPEN				0XE7	//笔
// #define KEYROLLBLADE		0XEB	//轮刀
// #define KEYTINEBLADE		0XB7	//尖刀
// #define KEYRUSHBLADE		0XBB	//冲孔
// #define KEYFLATBLADE		0XBD	//平刀(刀眼)
// #define KEYONLINEOFFLINE	0XED	//连机脱机
// #define KEYREDPOINT			0XEE	//红光定位
// #define KEYPAUSE			0XD8	//暂停
// #define KEYDIGITIAL			0XDB	//数字化仪
// #define KEYCHANGETABLE		0XD7	//A键
// #define KEYCLEAR			0XDD	//B键
// #define KEYORIGIN			0XBE	//原点
// #define KEYSTART			0X77	//开始
// #define KEYCANCEL			0X7B	//取消
// #define KEYENTER			0X7D	//取点
// 

//////////////代理用////////////////
// 换床	E7H
// 换刀	EBH
// TOOL4	EDH
// TOOL2	EEH
// 原点	D7H
// 相对原点	DBH
// TOOL3	DDH
// TOOL1	DEH
// 清屏	B7H
// A	BBH
// B	BDH
// 笔	BEH
// 确定	77H
// 取消	7BH
// 预览	7DH
// 开始	7EH
#define HANDLEKEY           0X99   //手柄键，SK专用
#define MOVEXY              66    //SK  X\Y是ASCII码的形式X,Y
#define READXY              67    //////读取机头位置,返回值X Y 单位0.01mm//SK
#define HMMOVEXY            71    //高精度  X\Y是ASCII码的形式X,Y
#define HMREADXY            72    /////读取机头位置,返回值X Y 单位0.01mm//SK
#define SKMICROHIGHSIZE     73

//-------------------------------------------
#define KEYPEN				0XBE	//0X7D	//笔
#define TOOL1		        0XDE	//0X7B	//轮刀 KEYROLLBLADE
#define TOOL2		        0XEE	//0X77	//尖刀    KEYTINEBLADE
#define TOOL3         		0XDD	//0XBB	//冲孔  KEYRUSHBLADE
#define TOOL4		        0XB7	//平刀(刀眼)KEYFLATBLADE
//#define OK              	0XEE	//确定
#define PUMP                0X4b
#define KEYREDPOINT			0X7D	//0XBE	//红光定位,预览
#define KEYPAUSE			0XD8	//暂停
#define KEYCHANGETABLE		0XE7	//速度切换 换床
//#define KEYCLEAR			0XED	//清屏	
#define KEYCHANGENIFE		0XEB	//0XD7	//换刀
#define KEYORIGIN			0XD7	//0XEB	//原点
#define KEYOFFSETORG		0XDB	//相对原点
#define KEYSTART			0X7E	//开始
#define KEYCANCEL			0X7B	//0XDE	//取消
#define KEYENTER			0X77	//0XEE	//取点

//----------------GLK_MACHINE----------------------------------
#define KEYGLKVIBRATION		0x39	// 开/关 GLK 振 动 刀 
#define KEYGLKMODAO			0x3A 	//  磨 刀 
#define KEYGLKENALLIO		0x3b	// 使 能 GLK 周 边 设 备 
//#define KEYGLKGUOCUANG		0x3c	// 过 窗 
#define KEYGLK_CLEAR_KI		0x3d	// 刀 智 能 设 置 0 点 
#define FCPUMPON			0x42	// 开 反 吹 
#define FCPUMPOFF			0x43	// 关 反 吹
#define TOOL5				0x44	//抬落刀5
#define TOOL6				0x45	//抬落刀6


//--------------- the end ----------------
