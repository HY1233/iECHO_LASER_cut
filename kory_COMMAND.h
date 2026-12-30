#ifndef __COMMAND_H
#define __COMMAND_H

//-------------------------------
#define NO_SAME   	SUCCEED  //相同检测用


//-------------------------------
#define OSCILLOSCOPE	  1   // AD 值
#define OSCGLSCREALDATA	  2		// GLSC 实时数据

// 功 能 码
//------------命令码集-----------------------------------
//-------文件传输---------------------------
#define  RECEIVER_INIT		0x02 //文件长宽,起始座标 +初始化接收端
#define  RECV_FILE		    0x03 //传输文件
#define  TRANS_COMPLETE     0x04 //PC文件传输完毕
#define  SENDER_CANCEL      0x05  //PC文件发送者取消
#define  UNRESPON_PC   		0x06 //状态被锁，不能响应 PC任何数据与命令
#define  RECEIVER_PAUSE     0x07 //DSP 文件接受者请求暂停
#define  RECEIVER_CONTINUE  0x08  //DSP 或 PC 文件接受者请求继续(文件)
#define  EXPAND_CMD_PC	    0x09 //dsp 请求命令, 向 DSP 发送命令
#define  RECEIVE_ACK		0x0A //确认, 以内容 F 表示为文件的应答
#define  RECEIVE_NAK		0x0B //不成功(无内容) CRC 出错
#define  CASE_ACK	    	0x0C //确认,操作码表示确认的内容
#define  CASE_NAK			0x0D //不成功,操作码表示不成功的原因
#define  GALVO_PARA			0x43	// 振镜8450个补偿参数的传送命令
#define  GALVO_CUT			0x44 // 激光切割命令
//--------显示信息---------------------------
#define  SHOW_CONTENT       0x0E	//主机: 操作码 = 数字化仪键值,无内容
#define  SHOW_CONTENT1      0x0F	//主机:根据操作码提示(出错码),无内容
//-------状态查询---------------------------
#define  QUERY_STATUS       0x10	//状态查询,操作码=状态值, 内容 = 状态详细值 .
#define  REALDATACONVERT	0x11	// 转换 实时数据内容
//--------PC 键-值---------------------------
#define	 ARROWKEY			0x12	//操作码为具体的键值(分高低速)
#define  OTHERPCKEY			0x13	// 操 作 码 为 具 体 的 键 值
#define  ADJUSTKEY			0x14	//高度微调(上下键调整,键值在操作码中0x03--慢抬,0x07--快抬,0x04--慢落,0x08--快落, 0x28---过窗(联横)	)
																			
//--------写-参数----------------------------
#define  QUERYWRITEPARA		0x15	//pc请求写参数
#define  WRITEPARA 			0x16	//pc写参数 ,操作码(1-8)
		// 1,2,3--除刀具外的所有参数值, 4--刀12, 5--刀34, 6--刀56,7-刀78, 8-其它参数, 9-扩展,其它无效
#define  WRITEPARAFINISH	0x17	//写参数完成
#define  WRITEPARACANCEL	0x18	//取消写参数
#define  WRITE_TO_EEPROM	0x19	//// 向 eeprom 写入 8bytes 字节, 写8字节数据到DSP的EEPROM, DSP忙时拒绝写, 帧号表示存贮地址,一个 8bytes
									// 帧号: 1~145, 200~300 每帧写 240 个字符串
#define  READ_FROM_EEPROM	0x1A	// 从DSP的EEPROM 读8字节,
#define  SAVEASDEFAULT		0x1B	// 保存为 默认参数 (当修改机型自动改为原始参数)
#define  READSVSTATE		0x1C	// 读 16 电机 出错码
#define  SETBAUD			0x1E	// 设置通信波特 率
#define  SETDOBULM			0x1F	// 设置双机型
#define	 WRITE_HIGHMAP		0x2C	// 写高度巡航数据
#define  READ_HIGHMAP		0x2D	// 读高度巡航数据

#define  UNREADSVSTATE		0X9C	//
#define  UNSETBAUD			0X9E	//
#define  UNSETDOBULM		0X9F	//

//---------读 参 数 ----------------------
#define  QUERYREADPARA		0x20	//read parameters from buffer, pc请求读参数,操作码为需要的参数帧号(1-8)
		// 1,2,3--除刀具外的所有参数值, 4--刀12, 5--刀34, 6--刀56,7-刀78, 8-其它参数, 9-扩展,10-扩展2, 其它无效
#define  LOADDEFAULTPARA	0x21	//使用默认参数, 操作码无效
#define  DIRPOINTTO			0x22	// 带方向 的 点到点 单轴 运动
#define  LASERPOINTTO		0x23	// 激光出光移动

//---------关闭手操器----------------
#define	 CLOSEMANUALPAD		0x24   //开关手操器,操作码 0---close, 1---open

//-----------点动移动--------------------------
#define  POINTTOPOINT		0x25	//点动移动.操作码无效,移动距离 内容中, (x,y)头号分隔,long型 ,分正负.units: 0.01mm

//-----------仿真切割------激光切割--------------------
#define  SIMULATECUT		0x26	//以红光方式切割

//-------读 座 标 --读 序 列 号 -----版本号----读DSP的文件--------------------------
#define  READ_COOR			0x27	//读座标, 操作码 1--(x,y),2--Rotate,3--High,4--x,y,z,u,other32 座标放在内容中
									//other32: bit0--bit3:CurrentDownGrade bit4-bit7: CurrentSocketNo ; bit8-bit15: PageNo; bit16:bPumpOn;  bit17:bDigital; bit18:bManualPad; bit 19,20,21,22,23----dsp状态值,bit 24~31---事件码
#define  READ_ENCODER		0x28	//读编码器值, 操作码 1-x,2-y,3-z,4-u,5-v,6-w,7--x,y,z,u.8--x,y,z,u,v,w ,放在内容中
#define  READ_FPGADATABLOCK 0x29	//读FPGA状态值 操作码 1-FpgaErr,2-Motor12,34,56,3-EmgOlsPaus,4-EndoerConfigX2U,5-FpgaIOStatus,6--Fpga版本号  所有电机状态及报警
#define  RESETTUWENDIR		0x2A	//  图文刀方向 清 0
#define  EXITSYNWAIT		0x2B	// 退出 PL 同步 等待

#define  READ_MEMVAR		0x2E	//读取序号对应16bits变量值,Opera==1:对应
//															Bit0:CLROUT4-PWM输出,砂轮压力
//															Bit1:SP2OUT4值，砂轮旋转.0-关
//															Bit2:SP2OUT6-PWM输出，砂轮转速
//															Bit3:CLROUT5,磨振动刀上/下。0-上
//															Bit4:IOOUT10裁刀振动，1振，0关
//															Bit5:IOOUT5 压料盘，0-抬，1-落
//															Bit6:CLROUT6砂轮方向控制
//															Bit7:IOOUT1 砂轮靠近
//															Opera: 2~255未定义

#define  READ_SERIAL		0x2F	//读 序 列 号或版本号,操作码1---序列号,2---DSP版本号,3---Pannel 版本号, 4---c 板版本号  序号放在内容中 14
#define  READ_DSPFILE		0x30	//读DSP文件,操作码-->数据属性0--5: MotionVarBlock ,6--15: 最近数据,每次200, 其它:读地址对应后200个数据, 内容-->所读数据的起始地址(16位无符号数)
#define  READ_PENPRESSURE	0x31	//读笔压,操作码为相应的笔号1,2,3,4,5,内容为压力值 5--表示所有笔压
//---------------------------------------------------------------------------
#define  WRITE_PENPRESSURE  0x32	//写笔压,操作码为相应的笔号1,2,3,4,5,内容为压力值 5--表示所有笔压
#define  SAVE_BUFFERPARA	0x33	//保存缓存中所有参数
#define  QUERYSOCKETNO		0x34	//查询当前刀座号,操作码是刀座号
//--------保存分类保存--------------------------
#define  PARASAVE			0x35	//保存高度值及最大值,分类保存, 操作码为分类号, 1--高度(当前高度为落刀深度)

//--------进入数字化仪状态-----------------------
#define  ENTERANCE_DIGITAL  0x36	//进入/退出 数字化仪状态 , 操作码 0--退出, 1--进入

//--------气域调整-----------------------------
#define  QIYUADJUSTKEY		0x37	//进入/退出 气域调整 操作码 0--退出, 1--进入气域调整,2--气域设置,3--设定气域位置, 4---块状气域控制
#define  READCBOARDINFO		0x38	//查询C板信息 操作码: 0---版本号, 1---气域范围 AD ,2---气域当前值 AD, 3---C板功能控制字, 值放在 内容中,内容以"QIYU"为标志

//------只使用参数,但不存入 EEPROM 中-------
#define  ONLYUSEPARA		0x39	//Only use parameters, but not to eeprom
#define  LOADEEPROMTOBUFFER 0x3a	//load buffer contents to buffer, 这样读出的参数便是 eeprom中的参数

//-------进入摄像调整状态------------------------
#define CAMERAADJUST		0x3b	//进入/退出 摄 像 调 整 状态 ,操作码 0--退出摄像状态, 1--进入摄像状态
									// 2---退出喷墨, 3---进入喷墨状态

//------铣刀速度调整-----不存 eeprom 中-------------
#define MILLINGSPEEDADJUST  0x3c	//操作码 铣刀速度 (8bits)

//---------开关铣刀, 气动振动刀,红光 --------------------
#define OPENADDITIONALFUN	0x3d	//开启 , 操作码: 1--start POT 2---stop POT
									//3---start MILLING 4---stop MILLING
									//5---start REDLIGHT 6---stop REDLIGHT 红光
									//7---start EOT		8---stop EOT
									//9---start DRT    10---stop DRT
									//11---start MILLING1  12---start MILLING2
									//13---start MILLING3
//------------U 轴点动命令--------------------------
#define UPOINTTOPOINT		0x3e    //0x3E. U ,Z 轴 点动 , 操作码暂时无效, 内容: U 绝对座标 units: 0.01mm  U >= 0, Z units: 0.1度

//----------预览范围---------------------------------
#define FILERANGECOOR		0x3f	//文件的最小座标 + 最大座标(预览用), 操作码无效, 内容:minx,miny,maxx,maxy
//------PC-DSP扩展命令 -------------
#define	OPENADDITIONALFUN1	0x40	//
//-------- 手 动 送 料 命 令 ---------
#define PCTRANSFERMATERIAL  0x41    // 操作码 2: 设置交汇区. 操作码 1: 手动送料命令, 内容: "送料长度asiic码"+";"+"夹料点X"


//-------- dsp 鍗囩骇 鍛戒护 ------------
#define DSP_UPDATE          0x42

//------------操作码集---------------------------------------

//--------其它 pc key------------------------
#define PCKEYCANCEL			KEYCANCEL		//esc	取消切割
#define PCKEYSTART			KEYSTART   		//s	    开始切割
#define PCKEYENTER			KEYENTER		//enter	确定
#define PCKEYPEN			KEYPEN			//抬落笔
#define PCTOOL1		 		TOOL1			//抬落刀1
#define PCTOOL2		 		TOOL2			//抬落刀2
#define PCTOOL3       		TOOL3       	//抬落刀3
#define PCTOOL4		 		TOOL4			//抬落刀4
#define PCPUMP          	PUMP        	//开关气泵
#define PCKEYREDPOINT		KEYREDPOINT		//红光定位
#define PCKEYPAUSE			KEYPAUSE		//暂停切割
#define PCKEYCHANGETABLE 	KEYCHANGETABLE	//换床
#define PCKEYCHANGENIFE		KEYCHANGENIFE	//换刀
#define PCKEYORIGIN			KEYORIGIN		//回原点
#define PCKEYOFFSETORG		KEYOFFSETORG	//回相对原点
#define PCHEADREBOOT		0x19			//机头复位
#define PCSELECTSOCKET1		0x20			//选择刀座1
#define PCSELECTSOCKET2		0x21			//选择刀座2
#define PCSELECTSOCKET3		0x22			//选择刀座3
#define PCSELECTSOCKET4		0x23			//选择刀座4
#define PCHIGHSLOWUPKEY		0x24			//微调慢速抬高  手柄值
#define PCHIGHSPEEDUPKEY	0x25			//微调高速抬高  手柄值
#define PCHIGHSLOWDOWNKEY	0x26			//微调慢速落低  手柄值
#define PCHIGHSPEEDDOWNKEY	0x27			//微调高速落低  手柄值
#define PCGUAOCHUANGKEY		0x28			// 过窗键 手柄值 , 可以与命令值或键值相同
//手柄值 Handler used 0xFF 0xE2,0xE0 0xBE,0xC0 0xA0,0x99 0x75,0x80
//手柄值		    //0x60,0x4F 0x40,0x2B 0x27,0x26,0x25,0x24 0x20,0x1D 0x01
#define PCUPALLPEN			0x28			//抬所有刀笔
#define PCREPEATCUT			0x29			//重新切割(以现有数据切割)
#define PCTRANSMATERIAL		0x2A			//送料键
#define PCAUTOADJUSTHIGH	0x2B			//自动调整落刀高度(自动对刀)
//----------开关 红光,铣刀,气动振动刀,电振动刀----------
#define STARTREDLIGHTKEY	0x2C
#define STOPREDLIGHTKEY		0x2D
#define STARTEOTKEY			0x2E
#define STOPEOTKEY			0x2F
#define STARTPOTKEY			0x30
#define STOPPOTKEY			0x31
#define STARTMILLINGKEY		0x32
#define STOPMILLINGKEY		0x33

//------xk 新增键 -----------------------
#define READDSPSTATUS		0x34	//mcu 读 dsp 状态 + 模式值
#define SERIALNO			0x35	//送 mcu 的 版本号
#define STARTCAMERA			0x36
//#define MANULAMODEL		0x36	//设置为手动模式
//#define STOPMODEL			0x37	// 设置为停模式
//#define AUTOMODEL			0x38	//设置为自动模式
#define KEY_SHOULIAO		0x3e
//-----------------------------------------------
#define ONOFFCOLDAIRGUNKEY	0x41	// 开 关 冷 气 枪
#define PCSELECTSOCKET5     0x46	//选择刀座5
#define PCSELECTSOCKET6     0x47    //选择刀座5
#define STARTDRTKEY			0x48	// 开 DRT 转动刀
#define STOPDRTKEY			0x49
#define PRESSZFM			0x4a	// 压下再覆膜
#define UPZFM				0x4c	// 抬起再覆膜
//-------------BKM 键-----------------------
//  抬刀选中
#define SELHEAD1			0x4d	// 选 中 机头 1
#define SELHEAD2			0x4e	// 选 中 机头 2
#define SELHEAD3			0x4f	// 选 中 机头 3
#define SELHEAD4			0x50	// 选 中 机头 4
#define ALLHEADCONNECT		0x51	// 所有机头联动
//------------非抬刀选中--------
#define SSELHEAD1			0x52	// 选 中 机头 1
#define SSELHEAD2			0x53	// 选 中 机头 2
#define SSELHEAD3			0x54	// 选 中 机头 3
#define SSELHEAD4			0x55	// 选 中 机头 4
#define SALLHEADCONNECT		0x56	// 所有机头联动
#define SSALLHEADCONNECT	0x57	// 手 动 对 刀 所 有 机 头 联 动  开始
#define SSSALLHEADCONNECT	0x58	// 手 动 对 刀 所 有 机 头 联 动  结束
//----------- 压 料 气 缸 控 制 -----------
#define YALIAODOWN			0x59	// 压 料 气 缸 落 下
#define YALIAOUP			0x5a	// 压 料 气 缸 抬 起
//---------- 双横梁 交汇 区 确 认键 ----------
#define MUTEXENTER			0x5b	// 双 横梁 交汇 区 确 认键
//------换刀键 ----------
#define ENTERSWEEPBLADE		0x5c	// 进入换刀状态
#define LOCKDRILL			0x5d	// 锁紧 钻头
#define UNLOCKDRILL			0x5e	// 松开 钻头
#define EXITSWEEPBLADE		0x5f	// 退出换刀状态
#define MANUALADJUSTSTART	0x60	// 手动 对刀  , 毛刷 落下
#define MANUALADJUSTEND		0x61	// 手动 对刀  , 毛刷 抬起
#define PCAUTOADJUSTHIGH2	0x62	//自动调整落刀高度(自动对刀)
#define PCAUTOADJUSTHIGH_CLR 0x63	// 清除 自动对刀器 检测
#define MANUALWASHKEY		0x64	// 手动 铣刀 清洗
#define SWEEPBLADECHK		0x65	// 毛刷下降 3cm , 为 自动对刀 检测 准备
#define SWEEPSOCKETUP		0x66	// 换刀槽升起
#define SWEEPSOCKETCLOSE	0x67	// 换刀槽关闭
#define FINDTHICKNESS		0x68	// 找材料厚度
#define CHKQUERYCMD			0x69	// 检测 查询命令
//#define STARTREALPAUSE		0x6A	// 启用"实时数据切割暂停标志位", Other32的bit3,bit2 实时推送"切割暂停"标志位到PC
#define	SETAKIZERO			0x6B	// 重定位 刀智能零点

//-----手操器-转换后的数字化仪键值-----非手柄值-------------------------
#define DIGITALKEY0			0x81	//0
#define DIGITALKEY1			0x82	//1
#define DIGITALKEY2			0x83	//2
#define DIGITALKEY3			0x84	//3
#define DIGITALKEY4			0x85	//4
#define DIGITALKEY5			0x86	//5
#define DIGITALKEY6			0x87	//6 无
#define DIGITALKEY7			0x88	//7	//退出数字化仪状态
#define DIGITALKEY8			0x89	//8
#define DIGITALENTERANCE	0x8a	//进入数字化仪状态

//-----手操器未进入数字化仪键值的转换---------------------------
#define DIGITALSTART		KEYSTART 		//KEY0
#define DIGITALENTER		KEYENTER		//KEY2
#define DIGITALPEN			KEYPEN			//KEY3 updown  抬落
#define DIGITALTOOL1		TOOL1			//KEY3 UPDOWN
#define DIGITALTOOL2		TOOL2			//KEY3 UPDOWN
#define DIGITALTOOL3		TOOL3			//KEY3 UPDOWN
#define DIGITALTOOL4		TOOL4			//KEY3 UPDOWN
#define DIGITALOFFSETORG	KEYOFFSETORG	//KEY5	相对原点
#define DIGITALORIGIN		KEYORIGIN		//KEY6	原点
#define DIGITALREDPOINT		KEYREDPOINT		//KEY7  预览 (退出数字化仪)
#define DIGITALCHANGENIFE	KEYCHANGENIFE 	//KEY8  换刀


//---数字化仪键---手柄发过来---键值冲突, 经转换才可使用------------
#define PCKEY0				0xBD	//无		//0
#define PCKEY1				0xBB	//选刀		//1
#define PCKEY2				0xB7	//TOOL4		//2
#define PCKEY3				0xE8	//无		//3
#define PCKEY4				0xE7	//换床		//4
#define PCKEY5				0xBE	//PEN		//5
#define PCKEY6				0x7D	//预览		//6
#define PCKEY7				0xDB	//相对原点	//7
#define PCKEY8				KEYCHANGENIFE //换刀 = 8  //0x7B = 取消		//8
#define PCKEYDOWN			0xEE	//TOOL2		//up
#define PCKEYUP				0xDE	//TOOL1		//down
#define PCKEYLEFT			0xDD	//TOOL3		//left
#define PCKEYRIGHT			0xED	//无		//right

/*
//------KevValue.h定义-----OtherKey-----------------
#define KEYCANCEL			0X7B	//取消
#define KEYSTART			0X7E	//开始
#define KEYENTER			0X77	//确定, 取点
#define KEYPEN				0XBE	//笔
#define TOOL1		        0XDE	//轮刀 KEYROLLBLADE
#define TOOL2		        0XEE	//尖刀    KEYTINEBLA
#define TOOL3         		0XDD	//冲孔  KEYRUSHBLADE
#define TOOL4		        0XB7	//平刀(刀眼)KEYFLATBLADE
#define PUMP                0X4b
#define KEYREDPOINT			0X7D	//红光定位,预览
#define KEYPAUSE			0XD8	//暂停
#define KEYCHANGETABLE		0XE7	//速度切换 换床
#define KEYCLEAR			0XED	//清屏
#define KEYCHANGENIFE		0XEB	//换刀
#define KEYORIGIN			0XD7	//原点
#define KEYOFFSETORG		0XDB	//相对原点

*/

//-------方向键键值------操作码中--PC, 只能是 4bits-----------
#define STOPARROW				0x00
#define SLOWLEFTARROW			0x01
#define SLOWRIGHTARROW			0x02
#define SLOWUPARROW				0x03
#define SLOWDOWNARROW			0x04
#define HIGHLEFTARROW			0x05
#define HIGHRIGHTARROW			0x06
#define HIGHUPARROW				0x07
#define HIGHDOWNARROW			0x08
#define CAIDUANLINE				0x09
// 超切割范围 移动机头 命令
#define RANGELEFTARROW			0x0A
#define RANGERIGHTARROW			0x0B
#define RANGEUPARROW			0x0C
#define RANGEDOWNARROW			0x0D

//#define QIYUUPARROW				0x09	//气域扩大键 ,弹起时发 STOPARROW 键
//#define QIYUDOWNARROW			0x0a	//气域缩小键

//----------------------------------
//----- 定义------出错码---------
#include "ErrorCode.h"

//------ 功能码 --- 查错用 ------------
#define FUNCIDLE			0x0FF		// 空闲 功能 码
#define POWERUP				0x0FE		// 上电 功能
#define FUNCCUTTING 		0x0FD		// 切割 功能
#define FZ1DATASET  		0x0FC		// Fz1 set, 辅助 板 参数设置
#define MANULARESETHEAD 	0x0FB 		// 手动 复位 机头
#define MANULAMANBITE 		0x0FA		// 手动 过窗
#define MANUALTRANSMATERIAL 0x0F9		// 手动 送料
#define PREVIEWMOVE			0x0F8		// 预览 功能
#define MANUALMOVE			0x0F7		// 手动移动
#define MANUALHIGHSET		0x0F6		// 手动调刀
#define MANUALMOVEMATERIAL	0x0F5		// 手动 拖料
#define HIGHPOINTMOVE		0x0F4		// 高度点动
#define XYPOINTMOVE			0x0F3		// xy 点动
#define ORIGNMOVE			0x0F2		// 原点运动
#define FUNCCAMERAADJUST 	0x0F1		//
#define PLOTTINGMODEL		0x0F0		// 喷墨 模式
#define CHANGESOCKET		0x0EF		// 切换刀具
#define MANULAFILECUTTING	0x0EE		// 自定义 切割 XK
#define FUNCPENUP			0x0ED		// 抬刀
#define FUNCPENDOWN			0x0EC		// 落刀
#define PENUPDOWNDUPLICATE  0x0EB		// 重复抬落刀
#define AUTOADJUSTKNIFE		0x0EA		// 自动对刀
#define FUNCHIGHRESET		0x0E9		// 高度复位
#define FUNCROTATERESET		0x0E8		// 旋转复位
#define FUNCUTEXITTING		0x0E7		// 切割退出
#define	KEYFUNCREP			0x0E6		//
//工作状态含5种状态,分别是: 0x17---自动对刀状态, 0x19---切割, 0x1b--送料,0x1c--预览,0x1f--数字化仪状态
//报警状态: 0x18
// 其它状态: 略
//------切割状态----操作码(状态查询)---只用 5bit-----
// 只用 5 bit  < 0x20
#define DSPPOWERUP			0x10	//上电
#define STARTFPGA			0x11	//启动FPGA
#define INIEEPROM			0x12	//初始化eeprom
#define INIXRAM				0x13 	//初始化ram
#define INISYSPARA  		0x14	//初始系统参数
#define DSPFINDHOME 		0x15	//找原点
#define DSPIDLE 			0x16	//就绪  22
#define AUTOADJUSTHIGH		0x17	// 自动对刀状态 23
#define DSPALARM			0x18	//报警 24
#define DSPCUTTING  		0x19	//切割
#define DSPMANUALMOVE		0x1a	//手柄移动
#define DSPTRANSMATERIAL	0x1b	//送料
#define DSPPREVIEW			0x1c	//预览
#define POWERUPSELFCHECK	0x1d	//上
#define MANUALRESETHEAD		0x1e	//手动复位机头 状态
#define DIGITIALSTATUS		0x1f	//数字化仪状态 (红光对准原点)
#define QIYUSTATUS			0x00	//气域
#define DSPOTHERMOVE		0x01	// 切割其它运动
/* 还有 02,03,04---0F */
#define DSPCARMERA			0x02	// 摄 像  状 态
#define DSPMANBITE			0x03	// 过 窗 状 态
//#define PUMPBLOCKCONTROL	0x04	// 块 状 气 控 制 状 态
//#define DSPPLOTTING		0x05	// 未用  DSP 绘图状态
#define DSPMACHINEMODELSET  0x06	// DSP 设置 机器型号
#define MANUALSWEEPBLADE	0x07	// 手动 换刀状态 (含 卸刀 / 装刀)
#define AUTOSWEEPBLADE		0x08	// 自动 换刀状态





//------------未用的定义-------------------------------


     
#endif



