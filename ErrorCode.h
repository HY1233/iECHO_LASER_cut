
#ifndef __ERRORCODE_H
#define __ERRORCODE_H


//----- 定义------出错码---------
#define SUCCEED  			0		//切割完成
#define PAUSE				1		//暂停
#define QUEUEOVER 			2		//写FPGA队列溢出
#define CANCEL				3		//取消与暂停同3		//取消
#define FAILPARAMETERS		4		// 半径太小
#define FAILED				0x0A 	//失败
#define NOREACH				0x0B	//高度复位到不了位
#define RESETDSPFAIL		0x0C	//重新复位DSP失败
#define ALMOREMEGENCY   	0x0D	//PLC 显示 电机 报警或急停
#define EEPROMINIERROR  	0x0E	//EEPROM 初始化出错 ,显示eeprom 没初始化, 以默认参数运行, 直到按取消键
#define FPGAINIERROR		0x0F  	//FPGA 初始化出错
#define XRAMERROR			0x10  	//xram 错误
#define ERRORLOOP1			0x11	//程序进入用户陷阱
#define ERRORLOOP2			0x12	//程序进入非法指令陷阱
#define DIRECTWRITFPGAERR	0x13	//直接写FPGA出错
#define RESETFPGAERR		0x14	//恢复不了FPGA
#define ILLEGALISR			0x15	//非法指令
#define OTHERISR			0x16	//其它非法中断
#define INTERRUPTFPGAERR1 	0x17  //中断中写FPGA出错1, 写 FPGA 出错
#define INTERRUPTFPGAERR2 	0x18  //中断中写FPGA出错2
#define INTERRUPTFPGAERR3 	0x19  //中断中写FPGA出错3
#define INTERRUPTFPGAERR4 	0x1A  //中断中写FPGA出错4
#define NOFPGAINTERRUPT1S 	0x1B  //0.5s无FPGA中断
#define NOFPGAINTERRUPT1S1 	0x1C  //1s无FPGA中断
#define NOFPGAINTERRUPT1S10 0x1D  //10s无FPGA中断
#define INTERRUPTRECALCRC 	0x1E	 //纠错,重新计算crc
#define READCMDERR		  	0x24	//读数写不进读命令
#define READCRCERR		  	0x25  	//读数CRC出错
#define FUNCCALLERROR	  	0x26	//函数调错误(调用不当函数 或 调用参数未正确)
//--传 输 文 件 出错号-------------操作码----------------
#define  FILECANTINI		0x28	//正在切割,不能执行文件初始化
#define  FILECANTINI2		0x29	//报警状态不能执行
#define	 FRAMENOERR			0x2A	//文件帧号不对,并将已接收的帧号放在内容中
#define  LASTFILEUNCOMP		0x2B	//上次文件发送未完成
#define	 RAMFULL			0x2C	//内存不够
#define  DSPRANGEOVER		0x2D	//超出切割范围
#define  FILENEEDINIFIRST	0x2E	//发送文件时未初始化
#define  DSPBUSY			0x2F	//dsp忙
#define  WRITEPARANEEDINI	0x30	//写参数未初始化
#define  PARAUNSAVE			0x31	//上次参数未保存
//---其它出错号------------------------------------------
#define	 HIGHRESETERROR		0x32	//高度不能复位
#define  ROTATERESETERROR   0x33	//方向不能复位
#define  INDEX_SAME 		0x34  	//blade 序号相同
#define  SP_SAME			0x35	//SP号相同
#define  OVERMAXOFFSET		0x37	//正向 超出最大机座偏移量
#define  OVERMINOFFSET		0x38	//反向 超出最大机座偏移量
#define  OVERHIGH			0x3A	//高度设置有问题
#define  OVERHIGH1			0x3B	//高度最大深度有问题
#define  UNADJUSTED			0x3C	//不能调整高度(高度未改)
#define  Mach_OrgOrMachineLenOVER 0x3D // 幅宽超出总长宽
#define  Mach_OrgOVER		0x3E	//原点为太大的负数 ( err <-5cm)
#define  NEEDREPEATCUTTING	0x3F	//需初始化,重新切割 先按 cancel 清除错误
#define  NEEDREPEATSENDFILE 0x40	//数据
#define  TRANSMATERIAL		0x41	//正在送料
#define  TRANSMATERIALFINISH 0x42	//送料完成
#define  DSPBARRIER			0x44	//有障碍物
#define  FPGAREADERROR		0x45  	//FPGA 读数出错
#define  MOTOR1ALM			0x46	//电机1 报警  X  X1
#define  MOTOR2ALM			0x47	//电机2 报警 Y
#define  LIMITALM1			0x48	//极限 1
#define  LIMITALM2			0x49	//极限 2
#define  EMGALM				0x4A	//急停
#define  MOTOR3ALM			0x4B	//旋转 1 , 电机 3 旋转电 机 75
#define  MOTOR4ALM			0x4C	//高度 1 , 电机 4 高度电 机 76
#define  NOMACHINEHEAD		0x4D	//机头信号显示无机头, 机头报警信号将补忽略 ,Z,U 复位不成功也同样切割
#define  UNSETMACHINEMODEL	0x4E	//未设置机型
//------------发送座标+ 状态--与送出错码为统一编码------------
#define  SENDSTATUSANDCOOR  0x4F	//发送座标+ 状态
//-----------------------------------------------------------
//-----------气域通信故障------------------------------------
#define  CBAOARCOMMERROR	0x51	//c board 气域通信故障
#define  COMMSEND10ERROR    0x52	//10 times is bad, c board 其它故障,可能命令错,或 mcu程序不对或 没铣刀
#define  MILLINGERROR		0x53	//铣刀出错
#define  CBOARDOTHERERROR	0x55	//C 板 其它错误 , 见 "CutIOdef.h" C板详细出错码
//------------------------------------------------------
#define  NOCUTTINGDATA		0x57	//无切割数据
#define  UNKNOWF_AA			0x58	//不能识别弧指令
#define  UNKNOWF_CI			0x59	//不能识别圆指令
#define  VIBRATIONERROR		0x5C	//振动刀不振动
#define  MILLINGSPEEDERROR	0x5D	//铣刀转速 出错
#define  NOCBOARD			0x5F	//无 C 板
#define	 CBOARDINIFOERROR	0x60	//C 板 初始化出错,  需重新上电
#define  NOMILLINGFUNCTION  0x61	//无铣刀功能
#define  BLADEISNOTMOTORCTR 0x62	//当前刀具不是电机控制,不能调整高度
//------------------------------------------------------
#define  PUNCHFORMATERROR	0x63	//冲孔格式错误
#define  NOAUTOHIGHFUNCTION 0x64	//无自动对刀功能 , 请手动对刀
#define  UNAUTOHIGHFUNCTION 0x65	//不能自动对刀  	非电机落刀
#define  REACHMAXHIGH		0x66	// 到最大值找不到 对刀器的反应
#define  MICROADJUSTERROR	0x67	// 对 刀 微 调 时 出 错
#define  GETUPHIGHCHECHER	0x68	// 请拿起对刀器
#define  PLACEHIGHCHECKER	0x69	// 请放好对刀器
#define  HIGHADJUSTPOINTTOOSMALLX 0x6B //对刀点X 太小
#define  HIGHADJUSTPOINTTOOSMALLY 0x6C //对刀点Y 太小
//-------------------------------------------------------
#define  MOTOR5ALM			0x70	//旋转 2 , 电机 5 EK x2 电 机 , 台达BKL2---旋转2
#define  MOTOR6ALM			0x71	//高度 2 , 台达BKL2---- 高 度  , GLK --- 过 窗 电 机 出 错
#define  FPGAVERSIONERROR	0x72	//FPGA 版 本 号 太 低
#define  MILLCANTSTART		0x74	// 铣 刀 不 能 启 动
#define  MILLCANTSTOP		0x75	// 铣 刀 不 能 停 止
//--------------------------------------------------------
#define  MANUALPADBREAK		0x77	//  手 操 器 断 线
#define  MANUALPADVERERROR  0x79	//  手 操 器 版 本 太 低, 请 换 成 多 裁 的 手 操 器 版 本
#define  PANNELCOMBREAK		0x7A	// 面 板 操 控 器 传 输 中 断, 刀 智 能, 气 压 检 测 无 法 进 行 , 请 检 测 通 信 线
#define  GLKFUNSET_ERR		0x7B	// 设 置 功 能 出 错 , 请 查 键 通 信 线 是 否 松 脱
#define  PRESSSTARTKEY		0x7C	// GLK: 请 按 下 使 能 键, 其它: 请 按 下 确 定 键
#define  VACPRESSERROR		0x7D	// 气 压 过 低 警 报
#define  PANNELHAVEERROR	0x7E	// 操 作 面 板 警 报  标 志 指 示 有 错 误 存 在 ,请 先 处 理 好 面 板 错 误
//----------------------------------------------------------
#define PENUNREACHDOWNPOS	0x7F	// 刀 0 落 不 到 位
#define PENUNREACHUPPOS		0x80	// 刀 0 抬 不 到 位
#define UNREACHVACERROR		0x82	// 负气压达不到
#define MOTOR7ALM			0x85	//旋转 3 ,  电机7故障, 即机头3旋转电机有故障
#define MOTOR8ALM			0x86	//高度 3 ,  电机8故障, 即机头3高度电机有故障
#define ROTATEOPPOSITE		0x87	// 旋转电机方向反向
//---------喷墨时,喷墨主板请求停止---------------
#define UNKNOWHEAD			0x89	// 不 能 识 别 的 机 头
#define UNKNOWMOTIONCMD		0x8A	// 不 能 识 别 的 运 动 指 令
#define PLEASRESETPOWER		0x8B	// 请重新上电,(如写特殊参数后,会自动进入到该状态)
#define BLADE0MUSTBEEOT		0x8C	// 请将刀0(裁刀)设为EOT振动刀
#define EOTBREAKSTOP		0x8D	// 刀方向严重不正确 终止切割, 请手动复位刀方向后再切割.
//--------- 2015.4.16 加入警报码 -------------
#define DRILL1ALARMBREAK	0x8E	// GLK 钻 孔1 出 错
#define DRILL2ALARMBREAK	0x8F	// GLK 钻 孔2 出 错
#define BLADEWIDTHTOONARROW 0x90	// 刀宽太窄 , 清换刀
#define PRESSURETOOHIGH		0x91	// 负 气 压 太 高, 不 能 送 料
//--------------2015.7.6  加 入 警 报 码 -----------------------------------
#define PENUNREACHDOWNPOS1	0x92	// 刀 1 (GLK为钻孔1)落 不 到 位
#define PENUNREACHUPPOS1	0x93	// 刀 1 (GLK为钻孔1)抬 不 到 位
#define PENUNREACHDOWNPOS2	0x94	// 刀 2 (GLK为钻孔2)落 不 到 位
#define PENUNREACHUPPOS2	0x95	// 刀 2 (GLK为钻孔2)抬 不 到 位
#define PENUNREACHDOWNPOS3	0x96	// 刀 3 (GLK为钻孔3)落 不 到 位
#define PENUNREACHUPPOS3	0x97	// 刀 3 (GLK为钻孔3)抬 不 到 位
//-------------------------------------------------------
#define BKMOFFSETISNEG		0x99	// BKM 两托板相对量为负数, 存在座标出错
#define DSPREFUSEWRITE		0x9A	// DSP  拒绝写 外部数据
#define ROTATEENCODERERROR	0x9C	// 方向复位时 编码器数据 出错
#define MOTIONEXCEPTION		0x9D	// 手动移动机器时 或 手动对刀时 按下了暂停键
//------------------- 双横梁使用 ------------
#define AZONETOOSMALL		0x9E	// 独立区太小, 小于 15cm
#define AandCLargeLENGTH	0x9F	// 双横梁 的 A+C 区 大于 整机长度
#define DUALMACHINESYNERR	0xA0	// (断 线 或 短路 ) 双横梁 同步未成功
#define MUTEXSINGLEERR		0xA1	// (断 线 或 短路 )互斥线本身问题,未准备好
#define MUTEXOTHERMACHINE	0xA2	// 到区域最大值 或 两横梁 靠得太近 互斥错误
#define MUTEXSYNBREAKORSHORT	0xA3	// 同步线断开 或短路 , 请先连接好 .bMutexActive = 0
#define MUTEXERRORTOLARGE	0xA4	// PC 与 DSP 接收的交汇区 相差太大

#define FILEENDCODE			0xA6	// 文 件 切 割 完 成
//------------ BKM 相撞 风险 ---------
#define CRASH_ERR			0xA7	// BKM 相撞 风险
//------------- 双横梁 ----------
#define DOUBLEBEAMLENERR	0xA8	// 双横梁的 机器长度 lenX 与 数据 长度 不一致, 非同一机器数据
#define CZONETOOSMALL   	0xA9	//    交汇区 太小, < 急停区
#define CENTERANGLETOOBIG	0xAA	// 圆心角太大
//---------- 出错码------------
#define DIRCHANGEERROR		0xAB	// 切割时改变刀具方向属性,导致数据破坏, 需重新发送数据.
#define PATHINVOKEERROR		0xAC	// 调试程序专用错误码. ArcPathTo_A 有错误
#define TOOLARGECIRCLE		0xAD	// 圆半径 > 11m 则出错 , 内存放不下, 否则无高度巡航
//----- 原点光电 损坏 出错码 ---------
#define PHOTOELECTBAD		0xAE	// 对刀 传感失录  , 或 光电输出  反相
#define NOSWEEPBLADE		0xAF	// 无自动 换功能
#define DLBHIGHHEADERR		0xB0	//BKM1 不能 配 双高度 机头
#define SOCKETLIPUNREACH	0xB1	// 换刀槽 盖 抬起未到位
#define SOCKETLIPUNCLOSED	0xB2	// 换刀槽 盖 不能关闭
#define PHOTOELECTBAD1		0xB3	// 对刀 传感 光电输出  反相 或 光 被挡住
//------铣刀 出错 码 ------------
#define MILLCOMTIMEROVER	0xB4	// 铣刀 通信 超时
#define SOCKETBODYUNREACH	0xB5	// 换刀槽 身 抬起未到位
#define SOCKETBODYUNCLOSED	0xB6	// 换刀槽 身 不能关闭
#define TOOLBIGTORQUE		0xB7	// 下落时 力矩 过大
//----- 断刀检测 基于自动 对刀 -----
//#define BLADEBROKEERR		0xB8	// 断刀
#define BLADEDULLERR		0xB9	// 刀变钝 , 需换刀

//------ 机型不支持 ------------
#define NOSUPPORTMODE		0xBA	// 软件 不 支持 该机型
//----- 送料暂停 --------------------
#define TRANSPAUSEWARN		0xBB	// 送料暂停

//---- 485 通信 出错码 ----------
#define NO485COMBUS			0xBC	// ExpandPara[202] 参数设置错误, 无 485 功能
#define SV485PRESETERR		0xBD	// 伺服 485 通信 时出错
#define SETMODBUSORGERR		0xBE	// 设置 Modbus 原点时出错 , 快速切换 将无作用
#define MODBUSADDRERR		0xBF	//  Modbus 地址错 或 脉冲有干扰 ,x,y,z1,u1,z2,u2,z3,u3:0x31,32,33,34,35,36,37,38
//---------------------------------------
#define HEADTOOLUNMATCH		0xC0	// 机头与刀具不 配
#define HEADLEADCHGWARN		0xC1 	// 高度 导程 改 度, 落刀深度需重新对刀

#define UNMOTIONCURVEDATA	0xC2	// 不知 如何 运动 的曲线轨迹
#define ILLEGALHEADPARA		0xC3 	// 非法的机 头参 数
//------------PLC 485 ----------------------------
#define SETPLCERROR 		0xC4	// 写 PLC 出错
#define READPLCERROR		0xC5	// 读 PLC 出错
#define RAISPLATFORMALARM	0xC6	// 升降台电机告警
#define MATERIALTOOHIGH		0xC7	// 物料过高告警
#define LESSMATERIALALARM	0xC8	// 无料告警  // EMGALM
#define WAITPLCRDY			0xC9	// 等待 PLC 就绪
//--------------------------------------------
#define CREATPATHMOVEERROR	0xCA	// 建运动 线程失败
#define READPLC_CRCERROR	0xCB	// 读 PLC 时 485 CRC 出错
#define TIMEOVERFLOW		0xCC	// 时间 到 , 等待超时 检测
#define SHALUNKAOJINGERROR	0xCD	// 砂轮 靠在刀锋上，无法转刀



//-------- 再 利用 出错 码 --------------
#define OVERMAXFORMVALUE		5		// 高度巡航 帧 号超 出最大 帧号   		FAILPARAMETERS1		5	// 参数错误,如圆弧点不在圆弧上等
#define HIGHMAPFORMLENERROR 	6		// 高度巡航 帧 长度 不是 60 个 数，出错 。 FAILPARAMETERS2		6	// Sacc参数错误,如加速度值为负值等
#define LASERHEADNOERROR		7		// 激光头位置 设置 出错，激光头只能设为第一机头。 // FPGANOINI	7	//FPGA 未初始化
#define GLKGLSCNOMATCHERROR		8		//GLSC与 EXPANDPARA[149]设置不一至出错// old 。 伺服电机报警
#define HIGHVOTAGEERROR			0x1F 	// 激光高压报警//INTERRUPTRECALCRC2 	0x1F	//纠错,重新计算crc
#define HIGHTEMPERATUREERROR 	0x20 	// 水冷 或  激光温度 太高报警 //INTERRUPTRECALCRC3 	0x20 //纠错,重新计算crc
#define CURRENTBLADEUNSPORTERROR 0x21   // 当前刀具 不支持 该功能  // INTERRUPTRECALCRC4 	0x21	 //纠错,重新计算crc
#define PRIONIZATIONERROR       0x22	//激光预电离报警  //  RESETDSPSUCCEED   	0x22  	//成功复位DSP , 未用
#define ZIPFIRSTFRAMESHORT	  	0x23	// ZIP 初始化时长度太短 (Len<500 或 不够解码)，产生不了 Huffman表。    //以前： 直接读数 crc不对或写不进读命令)
#define ZIPYOUBAIOTOOLONGERROR	0x27	// ZIP 游标 超 过 6k 出错。	//圆弧算法错误
//#define  RESETPARA			0x36	//参 数 不对,重新调入默认参数
//#define  THEREISNODIR		0x39		//手动复位配置不需要方向刀具的刀座时返回该值 Head reset need not direction
//#define  DSPINALARM			0x43	//dsp 正在报警
//#define  SENDFILEOVERTIME	0x50		//发送文件超时,中断发送
//#define  WINDINGAREAERROR	0x54		//气域电位器坏
//#define  QIFAERROR			0x56	//气阀错误
//#define	 QIYUADJUSTING		0x5A	//正在气域调整
//#define  NOQIYUFUNCTION		0x5B	//无气域调整功能
//#define  CAMERAADJUSTING	0x5E	//正在摄像调整
//#define  ZCOORDINATEERROR	0x6A	//Z 方向发现出错, 已自动纠正
//#define  VCUTFORMATERROR	0x6D	//2017.8.5 不用 由于改参数,vcut 切割时进入到曲线程序, 切割终止,可以重新开始 (或抬刀角不为0)
//#define  UNFINDEDVCUT		0x6E	//2017.8.5 不用  未找到斜刀
//#define  CANTARC			0x6F	//2017.8.5 不用  不能有圆弧指令
//#define  QIYUMOTORERROR		0x73	// 气 域 电 机 故 障
//#define  QIYUMOTORDIRERR	0x76	// 气 域 电 机 方 向 反
//#define  GLKKIZEROERROR		0x78	// 刀 智 能 传 感 零 点 出 错 , 请 将 零 点 调 到 95~160 之 间
//#define SPICOMMERROR		0x81	// SPI 通 信 错 误
//#define PPTBLADEINDEXSAME   0x83    // PPT 机头 两刀序号相同
//#define HEADMODELTOOSMALL   0x84    // 机头型号版本太低,需要使用新CutterSever重设机头型号
//#define PLOTTINGSTOP		0x88	// 喷墨主板请求停止 (非错误码)
//#define PARAMETERSALLZERO   0x98		// 参数为0 , 不能写
//#define WRITEPARAPSTATUS    0x9B 	// 参数重新设置, 需重新启动
//#define OTHERMUTEXCUTTING	0xA5	// 取消, 可做它用, 另一台机器在切割 , 本机不能移动
//------------------------------------------------
#define PKMATERIALSETERROR  0xCD	// PK送料模式设置错误或PLC送料传感器出错
#define NOHIGHMAPDATA_ERROR 0xCE	// 无高度巡航数据 ， 请禁止高度巡航或 输入巡航数据 。
//------- 激光 -------------------------
#define FPGASERIALTOOLOW	0xCF	// FPGA版本太低，振动激光：2.0.0以上。BK4激光需1.4.0或以上才行,GLSC需 1.4.2或以上才行,边走边裁需 1.4.5. bk4为 LASERFUNCCANTUSED
#define ZIPENCODE_ERR		0xD0	// ZIP 解码 CCL,CL1,CL2 时出错
#define PERIPHERAL_ERR		0xD1	// 外围设备警报，具体什么警报 需查看所接的外围设备所报警
//#define SAFTYPROTECT		0xD2	// 不能磨刀，可能刀已落下，或当前刀不是裁刀。或有其它部件 初始 状态不正确
//#define SHAPENEEDCHANGE		0xD3	// 砂皮寿命已到，请更换砂皮，
//#define INTELLIGENCEUNSTABLE	0xD4	// 刀智能的 零点 不稳定 或 刀具太松
#define INTELLIGENCEBAD		0xD5	//  刀智能 传感器损坏或 装配 不正确
//#define REDFINEPN			0xD6	//  边走边裁指令后 紧跟 PN 指令
#define DSPSTATUSERR		0xD7	// DSP 状态出错
#define LASERCOMERR			0xD8	// 激光通信出错

//---------------------------------------------------------
//#define CANWAITNODID_ERR	0xD9	// can 等待的 对方ID 不存在
//#define REMOTEALARM_ERR		0xDA	// can 远程警报
//#define REMOTE_FREE_ERR		0xDB	// 远程机 是 停止 运动， 等不到同步
//#define CANLINEBUS_ERR		0xDC	// can 总线 故障， 或系统中无主机
//#define CANBUSUNCONNECT		0xDD	// CAN 	总线未边接
//#define REMOTECANENABLE_ERR 0xDE	// 与其相连的 DSP 未打开 ExpandPara[202], Can 允许 标志。
//#define MAINBOARDNOCAN_ERR	0xDF	// DSP 板不是2.2.1版，无CAN功能， CAN同步不能正常工作。请换主板2.2.1板

#define GALVOFORMATECOMMAERR		0xD9   	// 振镜参数分隔符不是 逗号
#define GALVOFORMATESIMCOLONERR		0xDA	// 振镜参数结尾符不是 分号
#define FLYCUTPARAERROR				0xDB	// 飞行切割参数错误

//------------------------------------------------------
#define ZHUGUANG_ERROR				0xDC	// 追光 出错

typedef struct _ErrorCode_struct{
	int bUsed;
	unsigned int ncode;
	unsigned int FunCode;
	unsigned int ErrCode;
}ErrorCodeSturct;


#endif
//-----------------------------------------
//-----------------------------------------
//-----------------------------------------
//-----------------------------------------
//-----------------------------------------
//-----------------------------------------
//-------------W-------------------------
