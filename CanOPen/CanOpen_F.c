// TI File $Revision: /main/8 $
// Checkin $Date: June 25, 2008   15:19:07 $
//###########################################################################
//
// FILE:	CanOpen_F.c
//
// TITLE:	DSP2833x Enhanced CAN Initialization & Support Functions, CanOpen Functions
//			
//###########################################################################
// $TI Release: DSP2833x/DSP2823x C/C++ Header Files V1.31 $
// $Release Date: August 4, 2009 $
//###########################################################################

#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"

#include "filecom.h"
#include "kory_COMMAND.h"

//----------------------------
#include "Display_cut.h"
#include "timer.h"
#include "data.h"
#include "can_f28335f1.h"
//-----------------------------
#include  <os.h>
#include "uCOS_Display.h"
#include <bsp.h>

//-------------------------------------------
//extern int DintCnt;	//interrupt count
extern OS_FLAG_GRP *Sem_Flg;
//extern OS_FLAG_GRP *Sem_Flg_1;
extern CO_Data ObjDict_Data;	// Canb 字典 , 伺服电用

//----------------------------------
extern void ShowMessageInterrupt(char * str);
extern void canRxDealHandler(int canport); // CanOpen  接收 处理
extern INT8U SetSem_Flg(U32 flagbit);


//------- CAN 读取 程序, 中断专用 -----------
//---------------------
//#pragma DATA_SECTION(CanaRxBuf,"ExpandConstRam"); // Cana 采用 Xram 缓存
//#pragma DATA_SECTION(CanbRxBuf,"ExpandConstRam"); // Canb 采用 Sram, 内部 缓存, 驱动器需要快
#pragma DATA_SECTION(CanaObjDict_Data,"ExpandConstRam"); // 硬件参数 缓存
#pragma DATA_SECTION(ObjDict_Data,"ExpandConstRam"); // 硬件参数 缓存

CanRxBuf_t  CanaRxBuf;
CanRxBuf_t	CanbRxBuf;
//int bTransATimeOver = 0;	// cana 发送超时标志
//int bTransBTimeOver = 0;	// canb 发送超时标志

CO_Data CanaObjDict_Data;
CO_Data ObjDict_Data;	// = CANOPEN_NODE_DATA_INITIALIZER(ObjDict);
//-------------------------------------
void CAN_Receive(volatile struct MBOX *pBox, CanRxBuf_t* RxMessage,char *dispStr); 


//------ 清 CAN MSGID 邮箱 ----------------------
// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
void ClrEcanMSGID(int bCANa)		// 所有邮箱清 地址  0 , 在 TS=1 设置前调用
{
// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
	if(bCANa){
    // Mailboxs can be written to 16-bits or 32-bits at a time
    // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15
    ECanaMboxes.MBOX0.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX1.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX2.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX3.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX4.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX5.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX6.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX7.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX8.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX9.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX10.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX11.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX12.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX13.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX14.MSGID.all = 0x00000000; //
    ECanaMboxes.MBOX15.MSGID.all = 0x00000000; //

    // Write to the MSGID field of RECEIVE mailboxes MBOX16 - 31
    ECanaMboxes.MBOX16.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX17.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX18.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX19.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX20.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX21.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX22.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX23.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX24.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX25.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX26.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX27.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX28.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX29.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX30.MSGID.all = 0x00000000;
    ECanaMboxes.MBOX31.MSGID.all = 0x00000000;
	}else{
    // Mailboxs can be written to 16-bits or 32-bits at a time
    // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15
    ECanbMboxes.MBOX0.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX1.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX2.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX3.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX4.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX5.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX6.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX7.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX8.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX9.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX10.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX11.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX12.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX13.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX14.MSGID.all = 0x00000000; //
    ECanbMboxes.MBOX15.MSGID.all = 0x00000000; //

    // Write to the MSGID field of RECEIVE mailboxes MBOX16 - 31
    ECanbMboxes.MBOX16.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX17.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX18.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX19.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX20.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX21.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX22.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX23.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX24.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX25.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX26.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX27.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX28.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX29.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX30.MSGID.all = 0x00000000;
    ECanbMboxes.MBOX31.MSGID.all = 0x00000000;
	}

}

void SetMOTOTime(int bCANa) // 初始化超时为最大值
{
// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
	if(bCANa){
		ECanaMOTORegs.MOTO0 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO1 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO2 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO3 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO4 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO5 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO6 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO7 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO8 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO9 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO10 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO11 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO12 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO13 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO14 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO15 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO16 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO17 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO18 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO19 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO20 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO21 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO22 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO23 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO24 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO25 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO26 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO27 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO28 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO29 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO30 = 0xFFFFFFFF;
		ECanaMOTORegs.MOTO31 = 0xFFFFFFFF;
	}else{
		ECanbMOTORegs.MOTO0 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO1 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO2 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO3 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO4 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO5 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO6 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO7 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO8 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO9 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO10 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO11 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO12 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO13 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO14 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO15 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO16 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO17 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO18 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO19 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO20 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO21 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO22 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO23 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO24 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO25 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO26 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO27 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO28 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO29 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO30 = 0xFFFFFFFF;
		ECanbMOTORegs.MOTO31 = 0xFFFFFFFF;
	}
}

void SetEcanMSGID(int bCANa) //NMT,SYN,SDO,LSS 占用 31,30,29,28 邮箱 , 心跳, PDO, 时间戳 等报文 占用 其它邮箱
{
// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
	#define NMTDATA   	0L //网络服务 nmt 网络
	#define SYNDATA   	1L //同步 或紧急 报文 ,同步 信号 , 或紧急 报文
	#define MSTDATA   	2L // 时间戳 报文
	#define TPDO1DATA 	3L //
	#define RPDO1DATA 	4L //
	#define TPDO2DATA 	5L //
	#define RPDO2DATA 	6L //
	#define TPDO3DATA  	7L //
	#define RPDO3DATA  	8L //
	#define TPDO7DATA  	9L //
	#define RPDO8DATA  	10L //
	#define SDOTXDATA   11L //1011b SDO 一对一应答
	#define SDORXDATA 	12L //1100b
	#define NOUSEDATA	13L // 未用
	#define GUARDDATA	14L //1110b  0x0E, 心跳, 节点保护(主机发的 远程), 网络错误 控制 报文
	#define LSSDATA  	15L //1111b , LSS LSS 自动节点分配
	if(bCANa){
		//----cana server, 4 个 接收 功能 固定 位置,  LSS 暂时 不 支持 -------
	    ECanaMboxes.MBOX31.MSGID.all = 0xC0000000+(NMTDATA  <<25);	// 网络服务 	// IDE(bit31)=1,AME(bit30)=1;.
	    ECanaMboxes.MBOX30.MSGID.all = 0xC0000000+(SYNDATA  <<25);	// 同步 或紧急 报文		// 在接收邮箱中, IDE 无关, 被接收写覆盖
	    ECanaMboxes.MBOX29.MSGID.all = 0xC0000000+(SDORXDATA<<25);	// SDO 600 (client use 600 ask, sver rev 600) 一对一应答
	    ECanaMboxes.MBOX28.MSGID.all = 0xC0000000+(SDOTXDATA<<25);	// SDO 580 (server use 580 answer, client rev 580)
	 
		//-----心跳, PDO, 时间戳 等报文  接收 块 --------
	    ECanaMboxes.MBOX27.MSGID.all = 0xC0000000+(NOUSEDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX26.MSGID.all = 0xC0000000+(GUARDDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX25.MSGID.all = 0xC0000000+(NOUSEDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX24.MSGID.all = 0xC0000000+(MSTDATA  <<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX23.MSGID.all = 0xC0000000+(TPDO1DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX22.MSGID.all = 0xC0000000+(RPDO1DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX21.MSGID.all = 0xC0000000+(TPDO2DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX20.MSGID.all = 0xC0000000+(RPDO2DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX19.MSGID.all = 0xC0000000+(TPDO3DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX18.MSGID.all = 0xC0000000+(RPDO3DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX17.MSGID.all = 0xC0000000+(TPDO7DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanaMboxes.MBOX16.MSGID.all = 0xC0000000+(RPDO8DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	}else{
		//-canb client--- 4 个 接收 功能 固定 位置,  LSS 暂时 不 支持 -------
	    ECanbMboxes.MBOX31.MSGID.all = 0xC0000000+(NMTDATA  <<25);	// 网络服务 	// IDE(bit31)=1,AME(bit30)=1;.
	    ECanbMboxes.MBOX30.MSGID.all = 0xC0000000+(SYNDATA  <<25);	// 同步 或紧急 报文		// 在接收邮箱中, IDE 无关, 被接收写覆盖
	    ECanbMboxes.MBOX29.MSGID.all = 0xC0000000+(SDORXDATA<<25);	// SDO 600 (client use 600 ask, sver rev 600) 一对一应答
	    ECanbMboxes.MBOX28.MSGID.all = 0xC0000000+(SDOTXDATA<<25);	// SDO 580 (server use 580 answer, client rev 580)
	 
		//-----心跳, PDO, 时间戳 等报文  接收 块 --------
	    ECanbMboxes.MBOX27.MSGID.all = 0xC0000000+(NOUSEDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX26.MSGID.all = 0xC0000000+(GUARDDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX25.MSGID.all = 0xC0000000+(NOUSEDATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX24.MSGID.all = 0xC0000000+(MSTDATA  <<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX23.MSGID.all = 0xC0000000+(TPDO1DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX22.MSGID.all = 0xC0000000+(RPDO1DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX21.MSGID.all = 0xC0000000+(TPDO2DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX20.MSGID.all = 0xC0000000+(RPDO2DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX19.MSGID.all = 0xC0000000+(TPDO3DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX18.MSGID.all = 0xC0000000+(RPDO3DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX17.MSGID.all = 0xC0000000+(TPDO7DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	    ECanbMboxes.MBOX16.MSGID.all = 0xC0000000+(RPDO8DATA<<25);	// IDE(bit31)=1,AME(bit30)=1;0xC0000000;
	}
}

// 邮箱 31,30,29,28 功能 相同 才接收 , 其它 通用
void SetCanLAMRegs(int bCANa) // 邮箱 31,30,29,28 功能 相同 才接收 , 其它 通用
{
	if(bCANa){
		//---bit31 --> LAMI 本地屏蔽 --接收 屏蔽 位设置 低6位不会,扩展不理会 28~18 --------------------------
		// bit28,27,26,25 设为0,  按 16 个功能码接收 , 功能码 完全 匹配 才接收
		ECanaLAMRegs.LAM31.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM30.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM29.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM28.all = 0xE1FFFFFF ;  //功能码 完全  扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		//------- 任意 功能都可 -----------
		ECanaLAMRegs.LAM27.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM26.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM25.all = 0xFFFFFFFF ;  //功能码 不需 匹配, 扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM24.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		ECanaLAMRegs.LAM23.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM22.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM21.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示理会
		ECanaLAMRegs.LAM20.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		ECanaLAMRegs.LAM19.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM18.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM17.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanaLAMRegs.LAM16.all = 0xFFFFFFFF ;  //功能码 不需 匹配 比较(地址) ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
	}else{
		//---bit31 --> LAMI 本地屏蔽 --接收 屏蔽 位设置 低6位不会,扩展不理会 28~18 --------------------------
		// bit28,27,26,25 设为0,  按 16 个功能码接收 , 功能码 完全 匹配 才接收
		ECanbLAMRegs.LAM31.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM30.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM29.all = 0xE1FFFFFF ;  //功能码 完全 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM28.all = 0xE1FFFFFF ;  //功能码 完全 ヅ�,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		//------- 任意 功能都可 -----------
		ECanbLAMRegs.LAM27.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM26.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM25.all = 0xFFFFFFFF ;  //功能码 不需 匹配, 扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM24.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		ECanbLAMRegs.LAM23.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM22.all = 0xFFFFFFFF ;  //       不需 匹配 ,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM21.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示理会
		ECanbLAMRegs.LAM20.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
		ECanbLAMRegs.LAM19.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM18.all = 0xFFFFFFFF ;  //功能码 不需 匹配 ,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM17.all = 0xFFFFFFFF ;  //功能码 不需 匹配,扩展不理会 1--表示不理会
		ECanbLAMRegs.LAM16.all = 0xFFFFFFFF ;  //功能码 不需 匹配 比较(地址) ,扩展不理会 1--表示不理会 接收 任何数, LAMI = 1(bit31) 屏蔽扩展位,rever(bit30~bit29)=0, bit28~0 屏蔽位 ;
	}
}



void ECanComSet(int bCana)
{
  	volatile struct ECAN_REGS *pCan;
	struct ECAN_REGS ECanShadow;
	//volatile struct ECAN_MBOXES *pCanBox;
	//volatile struct LAM_REGS  *pCanLAM;
	//volatile struct MOTO_REGS *pCanMoto;

	//--- 定指针 -------------
	if(bCana){
		pCan 	= &ECanaRegs;
	}else{
		pCan 	= &ECanbRegs;
	}

// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
	//------ 复位 所有 发送 寄存器 ------
	if(pCan->CANTRS.all != 0x0)	// 有数据 发送
	{
		pCan->CANTRR.all = 0xFFFFFFFF;	// 复位 传送寄存器
		ECanShadow.CANTRS.all = pCan->CANTRS.all;
		// 等到 复位 成功
		do{
			ECanShadow.CANTRS.all = pCan->CANTRS.all;
		}while(ECanShadow.CANTRS.all != 0x0);
	}		
	//------ 禁止所有 邮箱 , 因为需修改 MSGID , 所以要 要禁用 才能改 -------------
    // Mailboxs can be written to 16-bits or 32-bits at a time
    // Write to the MSGID field of TRANSMIT mailboxes MBOX0 - 15
	pCan->CANME.all = 0;		// 先禁止邮箱

	//  计时器 清 0
	EALLOW;
	pCan->CANTSC = 0x00000000;	// 计数器 清 0 ,  60ms 超时
	EDIS;

	//--------- 所有 邮箱 先 清 0 ----------
	ClrEcanMSGID(bCana); // 内容先清 0

	//------ MBOX 设置 超时 功能 -------
	SetMOTOTime(bCana); // 初始化 超时值 为最大值


	//----- 开启 超时 比较 -------
	pCan->CANTOC.all = 0x00000000;	// 超时全关, 使用时会设置 0x0000FFFF;	// 接嵋 超时 比较 全关, 发送 超时 全开

	//---AMI(bit31)=1,允许 接收IDE 标志 , 过虑 适用 ---- SCC (stand CAN control) 时使用 , bit31--AMI (接收 屏蔽 标志 扩展位),--
	pCan->CANGAM.all = 0xFFFFFFFF;  // 全可接收

	//------- 设置 邮箱 屏蔽 位 ,31,30,29,28 功能 相同 才接收 , 其它 通用-------------
	SetCanLAMRegs(bCana); //邮箱  31,30,29,28 功能 相同 才接收 , 其它 通用


	//----box16 不 使 用, 暂时禁止, 有其它用.--设置 接收邮箱 屏蔽位-----IDE=1扩展符,AME=1(bit30)屏蔽使能,AAM=0 自动应答,bit28=0 标识符(bit28~18) -------
    // NMT,SYN,SDO,LSS 占用 31,30,29,28 邮箱 , 心跳, PDO, 时间戳 等报文 占用 其它邮箱
	SetEcanMSGID(bCana);//NMT,SYN,SDO,LSS 占用 31,30,29,28 邮箱 , 心跳, PDO, 时间戳 等报文 占用 其它邮箱


	//------- 定义 接收 邮箱 16~31 接收 ------------
    // Configure Mailboxes 0-15 as Tx, 16-31 as Rx
    // Since this write is to the entire register (instead of a bit
    // field) a shadow register is not required.
    pCan->CANMD.all = 0xFFFF0000; // 0~15 发送, 16~31 接收

	//------ 设置 接收 方向 ----Bit18,19.20,21,22,23,24,25,26,27,28,29,30,31 设为 不能写覆盖, 其它 覆盖 -----------------
	pCan->CANOPC.all = 0xFFFE0000;	//31~18 不能写写覆盖, 16 写覆盖


	//-----CAN 邮箱 中断 发送 GIF0, 接收 GIF1 ---------32bit 访问--------
// 注: CANMC , CANBTC, CANGIM, MIM ,TSC, IOCONT1[3], IOCONT3[3] 受 EALLOW 保护
	EALLOW;
	pCan->CANMIL.all = 0xFFFF0000;		//  发送中断 GIF0(ECANINT0), 接收中断 GIF1(ECANINT1)

	// 0 禁止 邮箱中断, 1 允许 邮箱中断 , bit0 发送中断 , bit16,bit22 接收中断,
	pCan->CANMIM.all = (1L<<31)|(1L<<30)|(1L<<29)|(1L<<28)|(1L<<22)|(1L<<16)|(1L<<0);	// 0 做发送,1~15 发送 无中断, EALLOW 保护,  邮箱中断  屏蔽 位,   接收 box22,16 可中断,  0x00410001; 发送 box0	可 中断	// 开启 发送 邮箱 1 中断 , 接收箱 16,22 中断

	//------CAN 系统 中断---标志 AAIM，WDIM，WUIM，(RMLIM),BOIM，EPIM，和 WLIM (GIM.14-9) 应一直被设置（启用这些中断）--------
	/* 所有邮箱中断放置在线路 1 上，将所有系统中断放置在线路 0 ,因此，CPU 可以处理所有具有高优先级的系统中断（重要中断）,
	，和具有较低优先级的邮箱中断。 所有具有高优先级的消息也可以定向到中断线路 0*/
	ECanShadow.CANGIM.all = pCan->CANGIM.all;
	ECanShadow.CANGIM.bit.MTOM = 1;	// 1 启用	// MTOM 邮箱超时中断
	ECanShadow.CANGIM.bit.TCOM = 1;	// 1 启用	// TCOM 时间计时溢出
	ECanShadow.CANGIM.bit.AAIM = 1;	// 中止 确认 中断--全局 1
	ECanShadow.CANGIM.bit.WDIM = 1;	// 拒绝 写入 中断--全局 2
	ECanShadow.CANGIM.bit.WUIM = 1;	// 唤醒 中断 --全局 3
	ECanShadow.CANGIM.bit.RMLIM = 1;// 帧丢失 中断 (过载 用)--全局 4
	ECanShadow.CANGIM.bit.BOIM = 1;	// 总线 关闭 中断 --全局 5
	ECanShadow.CANGIM.bit.EPIM = 1; // 被动 错误 中断 --全局 6
	ECanShadow.CANGIM.bit.WLIM = 1;	// 警 告 级别 中断 --全局 7 , TCOM 未用8
	ECanShadow.CANGIM.bit.GIL = 0;	// 所有全局中断 影射 到 GIF0中,  TCOF, WDIF, WUIF, BOIF, EPIF, RMLIF, AAIF and WLIF  采用 GIF0,全局 中断
	ECanShadow.CANGIM.bit.I1EN = 1;	// 允许 GIF1 中断
	ECanShadow.CANGIM.bit.I0EN = 1;	// 允许 GIF0 中断
	pCan->CANGIM.all = ECanShadow.CANGIM.all;
	EDIS;
    // Enable all Mailboxes */
    // Since this write is to the entire register (instead of a bit
    // field) a shadow register is not required.
    pCan->CANME.all = 0xFFFF0FFF;	// 12,13,14,15 邮箱未用, 其中 10,11 开通但 使用, 可用作 接收 // 允许 所有邮箱 收发
}


//--------------------------
extern void 	InitializeMessBuf(); // can 消息队列 清 0 , 指向 初始位
#define CANA 1
#define CANB 0

extern CanbObjDictIni();
extern CanaObjDictIni();
// need added to ObjDict 文件 中, 取代 以前 变量取 值 宏
// void CanbObjDictIni(void) // Canb 对象 字典 初始化
// {
// 	CANOPEN_NODE_DATA_INITIALIZER_VAR(ObjDict_Data,ObjDict);
// }
// void CanaObjDictIni(void) // Cana 对象 字典 初始化
// {
// 	CANOPEN_NODE_DATA_INITIALIZER_VAR(CanaObjDict_Data,CanaObjDict);
// }

//---- CAN 通信 初始化 ---------
void InitialCanCom(void)	// 初始 CANA,CANB 的通信字典.硬件设置,cana,canb 消息指向
{
	CPU_SR_ALLOC();

	//------ 设置 CANA, CANB 邮箱 的收发,除 box16 所有 邮箱 已开启  --------------
	CanaObjDictIni(); //CanaObjDict_Data  	
	CanbObjDictIni(); //ObjDict_Data 	  
	CanaObjDict_Data.canHandle = (CAN_PORT)CANA;	// 1 指定 CAN 通道
	ObjDict_Data.canHandle = (CAN_PORT)CANB;		// 0 指定 CAN 通道
	ECanComSet(CANA);	// 初始化 CANA	 // ObjDict_Data
	ECanComSet(CANB);	// 初始化 CANB

	//---- 初始化 接收 缓存 messBuf--------
	InitializeMessBuf(); // cana, canb 消息队列 清 0 , 指向 初始位


	//-------- 开中断 --------------
	DisableInterrupt;
	PieCtrlRegs.PIEIER9.bit.INTx5 = 1;	// CANA INT0
	PieCtrlRegs.PIEIER9.bit.INTx6 = 1;	// CANA INT1
	PieCtrlRegs.PIEIER9.bit.INTx7 = 1;	// CANB INT0
	PieCtrlRegs.PIEIER9.bit.INTx8 = 1;	// CANB INT1
	EnableInterrupt;		// 开中断


}


//------ 取 CANA 缓存  --------
//Uint32 *GetCanaRevBuf()
//{
//  Uint32 *pRev;
//  pRev = CanaReceive[CanaHead];
//  // 移动指针
//  CanaEnd++;
//  if(CanaEnd >= CANASIZE)	CanaEnd = 0;	// 循环 队列
//  if(CanaHead == CanaEnd)  // 覆盖 头
//  {
//  	CanaHead++;
//	if(CanaHead >=CANASIZE ) CanaHead = 0;
//  }
//  return pRev;
//}

//------ CANB 缓存  --------
//Uint32 *GetCanbRevBuf()
//{
//  Uint32 *pRev;
//  pRev = CanbReceive[CanaHead];
//  // 移动指针
//  CanbEnd++;
//  if(CanbEnd >= CANBSIZE)	CanbEnd = 0;	// 循环 队列
//  if(CanbHead == CanbEnd)  // 覆盖 头
//  {
//  	CanbHead++;
//	if(CanbHead >=CANBSIZE ) CanbHead = 0;
//  }
//  return pRev;
//}

// box31~17 的读取, 从 CAN 中取数 , 返回  字数 (U32 的字数)
int  FetchCanData(int bCANa)	//   volatile struct ECAN_MBOXES *pCanBox, box31~17 的读取, 从 CAN 中取数 , 返回 bit32 质�
{
  volatile struct ECAN_REGS *pCan;
  volatile struct ECAN_MBOXES *pCanBox;
  union CANRMP_REG  RMPShadow;
  CanRxBuf_t  *pRevBuf;
  int i;
  static char stra[] = "canA_rec_over ";
  static char strb[] = "canB_rec_over ";
  char *pStr;

  //-------------------------------
	if(bCANa)
	{
		pCan 		= &ECanaRegs;
	  	pCanBox 	= &ECanaMboxes;
		pRevBuf 	= &CanaRxBuf; pStr = stra;
	}
	else
	{
		pCan 		= &ECanbRegs;
	  	pCanBox 	= &ECanbMboxes;
		pRevBuf 	= &CanbRxBuf; pStr = strb;
	}
	RMPShadow.all = pCan->CANRMP.all;

	//----------最高位 bit31, 最先读 清空, 防止顺序不对 ------------------
    i = 0;
	if(RMPShadow.bit.RMP27)	 //31,30,29,28 非PDO, PDO 在 27 以下
	{ CAN_Receive(&pCanBox->MBOX27,pRevBuf,pStr); i++; pCan->CANRMP.all = 0x08000000;  }		// 邮箱 31
	
	//------ 其它 位 -----------
	RMPShadow.all = (pCan->CANRMP.all & 0xF7FFFFFF); // bit27 清 0
	if(!RMPShadow.all)	return i;	// 无其它位 则返回 i

	//------ 31,30,29,28  检测 NMT,SYN,SDO,LSS ----------
	if(RMPShadow.bit.RMP31)	
	{CAN_Receive(&pCanBox->MBOX31,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP30)	
	{CAN_Receive(&pCanBox->MBOX30,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP29)	
	{CAN_Receive(&pCanBox->MBOX29,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP28)	
	{CAN_Receive(&pCanBox->MBOX28,pRevBuf,pStr); i++; }			// 邮箱

	//if(RMPShadow.bit.RMP27)	
	//{CAN_Receive(&pCanBox->MBOX27,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP26)	
	{CAN_Receive(&pCanBox->MBOX26,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP25)	
	{CAN_Receive(&pCanBox->MBOX25,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP24)	
	{CAN_Receive(&pCanBox->MBOX24,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP23)	
	{CAN_Receive(&pCanBox->MBOX23,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP22)	
	{CAN_Receive(&pCanBox->MBOX22,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP21)		// 21 有中断
	{CAN_Receive(&pCanBox->MBOX21,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP20)	
	{CAN_Receive(&pCanBox->MBOX20,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP19)	
	{CAN_Receive(&pCanBox->MBOX19,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP18)	
	{CAN_Receive(&pCanBox->MBOX18,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP17)	
	{CAN_Receive(&pCanBox->MBOX17,pRevBuf,pStr); i++;  }		// 邮箱
	if(RMPShadow.bit.RMP16)	// 有中断
	{CAN_Receive(&pCanBox->MBOX16,pRevBuf,pStr); i++;  }		// 邮箱
	//------ 清除 RMP -----------
	pCan->CANRMP.all = RMPShadow.all;  // 注 RMP27 已屏蔽, 不影响 27 的重新接收
	return i;  
}

int canRxHandler(int bCana)  //FetchCanRevData Only use in interrupt; 只 能 中断 调用 , 中断必须 OSIntEnter 否则出错
{
	int i;
	union CANRMP_REG  RMPShadow;
 	

	if(bCana)
 	 	RMPShadow.all	= ECanaRegs.CANRMP.all;
	else
		RMPShadow.all	= ECanbRegs.CANRMP.all;

	if(!RMPShadow.all)	return 0;

	i = 0;		
	// 接收数据 22 中断 , NMT,SYN,SDO,LSS 点用 31,30,29,28 , 27 为 PDO,
	{
		i = FetchCanData(bCana);	// 取数 , 在读取时 接收的数据 留到 下一次 取数
		if(i)	// i 不为 0
		{
			CPU_INT08U err;
			if(bCana)	// cana
				err = SetSem_Flg(0x01);	//Sem_Flg 0x0001, OSFlagPost( Sem_Flg, (OS_FLAGS)0x01, OS_FLAG_SET,  &err ); //bit0, CANa 接收 触发
			else		// canb
				err = SetSem_Flg(0x10);	//Sem_Flg 0x0010, OSFlagPost( Sem_Flg, (OS_FLAGS)0x10, OS_FLAG_SET,  &err ); //bit4, CANb 接收 触发
			if(err != OS_ERR_NONE)
			{
				if(bCana) ErrorMessage("\n CANa_REV ");  // 应急发 送, 无完整性 限止
				else	  ErrorMessage("\n CANb_REV "); 	
			}
		}
	}
	return i;
}

//------------- CAN 中断 ---------------
int bTxaOv=0,bTxbOv = 0;
void repeatSetTxOVTime(int bCana,U32 data,U32 timeUs) // 重设发送超时值 , 0.1s 后报警
{
  	volatile struct ECAN_REGS *pCan;
	volatile struct MOTO_REGS *pMoto;
	if(bCana)
	{
		pCan 	= &ECanaRegs;
		pMoto 	= &ECanaMOTORegs;
	}
	else
	{
		pCan 	= &ECanbRegs;
		pMoto 	= &ECanbMOTORegs;
	}
	//--- 发送只用了 10 个 邮, 10,11 开通 但未用, 12,13,14,15  未开通--
	if((data &(1L<<0)))	// bit0 超时
		pMoto->MOTO0 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<1)))	// bit1 超时
		pMoto->MOTO1 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<2)))	// bit2 超时
		pMoto->MOTO2 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<3)))	// bit3 超时
		pMoto->MOTO3 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<4)))	// bit4 超时
		pMoto->MOTO4 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<5)))	// bit5 超时
		pMoto->MOTO5 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<6)))	// bit6 超时
		pMoto->MOTO6 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<7)))	// bit7 超时
		pMoto->MOTO7 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<8)))	// bit8 超时
		pMoto->MOTO8 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
	if((data &(1L<<9)))	// bit9 超时
		pMoto->MOTO9 = pCan->CANTSC + timeUs;	// 0.1s 后再检测
}

// INT9.5 , 出错 中断
interrupt void ECanaINT0_Isr(void)  // CANA 发送 + 系统 中断 eCAN-A , 采用 10ms MBox0 固定超时
{
    //CPU_INT32U  vector;
    CPU_SR_ALLOC();
	int boxno;
	long data;
  	volatile struct ECAN_REGS ECanShadow;
	CPU_INT08U err;

    CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 嵌套 计数 */
    CPU_CRITICAL_EXIT();
	BSP_IntEn(BSP_INT_ID_INT9);
	// 1. 出错 需 清除 , 否则 总线错误 导致 通信 中断, 无法再 联

	ECanShadow.CANGIF0.all = ECanaRegs.CANGIF0.all;
	if(ECanShadow.CANGIF0.all == 0L)  
	{
		//GIF0Int_Cnt++;
		goto GIF0OUT;
	}
	//bASend = 0;
	// TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除
	// MOTOF(邮箱起时),TCOF(时间戳 计时器 溢出),GMIF (邮箱),AAIF, WDIF (写拒绝), WUIF (唤醒)
	// RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
  if(ECanShadow.CANGIF0.bit.GMIF0)	// BOX0, BOX16 发送完成时会产生中断, 其它邮箱无发送中断, 发送 中断 ,
  {	
	boxno = ECanShadow.CANGIF0.bit.MIV0;
	data = ECanaRegs.CANTA.all;	// 取已发送标志
	ECanaRegs.CANTA.all = data;	// 清除 , 为下一次发送准备
	bTxaOv = 0;
	if(boxno <= 9)	// 0~9 普通 发送
		canTxHandler(CANa); // 只使用 0~9 mailbox
	else	//10~15 其它专用 发送, 未使用 , 将来扩展用
	{
		#warn "10~15 其它 发送, 未使用"
	}
  }
  else if(ECanShadow.CANGIF0.bit.MTOF0)	// 发送超 时 , 由 MIL 配到 INT0 中
  {	
	data = (ECanaRegs.CANTOS.all & 0x0FF); // 取 低 16 位 , 发送位
	repeatSetTxOVTime(CANa,data,100000L);  //重设发送超时值 , 0.1s 后报警
	ECanaRegs.CANTOS.all = data;	// 写 1 清除 超时 标志
	//---- 重新设置 发送超时 , 清除时间, 重设时间 --------
	err = SetSem_Flg(0x08);	//Sem_Flg 0x0008, OSFlagPost( Sem_Flg, (OS_FLAGS)0x08, OS_FLAG_SET,  &err ); // 转  发送超时 主程序段
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage(" canA_TX_OV ");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}
  }
  else if(ECanShadow.CANGIF0.bit.TCOF0) // 计时溢出  TCOF 写 1 清 0 ,计时器最高位溢出
  {	
	//  计时器 MSB 清 0 , 需 整理 alarm 的计时
	EALLOW;  // 计数器 清 0 ,  60ms 超时
	ECanShadow.CANMC.all = ECanaRegs.CANMC.all;
	ECanShadow.CANMC.bit.TCC = 1;	//CANTSC msb 清 0
	ECanaRegs.CANMC.all = ECanShadow.CANMC.all;
	EDIS;
  	ECanaRegs.CANGIF0.all = (1L<<16); // 清除 TCOF
	//------ 处理 发送 超时 时间 ----------
	data = ECanaRegs.CANTRS.all;
	repeatSetTxOVTime(CANa,data,0x80000000L);  // 清除最高位

	//------------------------------------------------
	err = SetSem_Flg(0x02);	//Sem_Flg 0x0002 ,OSFlagPost( Sem_Flg, (OS_FLAGS)0x02, OS_FLAG_SET,  &err ); //bit1, CANa TC 溢出 触发
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage("\n canA_TC_OV");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}

  }  
  else if(ECanShadow.CANGIF0.bit.AAIF0)	// 由 GIL 定, 信息传输被中,  Abort-acknowledge interrupt
  {	
	//boxno = ECanShadow.CANGIF0.bit.MIV0;
	//data = (1L<<boxno);
	data = ECanaRegs.CANAA.all;
	ECanaRegs.CANAA.all = data;	//  写 1 清除 传送中断 标志

  }
  else if(ECanShadow.CANGIF0.bit.RMLIF0)	// 由 GIL 定,  丢失帧 ,Receive-message-lost
  {
	//boxno = ECanShadow.CANGIF0.bit.MIV0;
	//data = (1L<<boxno);
	data = ECanaRegs.CANRMP.all;
	ECanaRegs.CANRMP.all = data;	// 写 1 清 除  RMLIF
	ECanaRegs.CANGIF0.all = (1L<<11);	// 清 bit11
  }
  else	// 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写拒绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式),WLIF (8警告级别)
  {	// FE 格式错误,BE 位错误,SA1 停在显性 ,CRCE,SE 填充错误, ACKE 确认错误,BO,EP 错误被动,
    // EC 出错达 96,SMA 等待 确认, CCE , PDA  断电 ,RM,TM
	// TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除
	data = 0;
	if(ECanShadow.CANGIF0.bit.TCOF0)	{	data |= (1L<<16);} //  TCOF 写 1 清 0 ,计时器最高位溢出
	if(ECanShadow.CANGIF0.bit.WDIF0)	{	data |= (1L<<13);}	// WDIF 写 1 清 0 , 拒绝 写
	if(ECanShadow.CANGIF0.bit.WUIF0)	{	data |= (1L<<12);}	// WUIF 写 1 清 0 , 唤醒
	if(ECanShadow.CANGIF0.bit.BOIF0)	{	data |= (1L<<10);}	// BOIF 写 1 清 0 ,	 总线关闭 中断 CCE=1
	if(ECanShadow.CANGIF0.bit.EPIF0)	{	data |= (1L<<9);}	// EPIF 写 1 清 0 , 错误被动模式
	if(ECanShadow.CANGIF0.bit.WLIF0)	{	data |= (1L<<8);}	// WLIF 写 1 清 0 , 警告
	ECanaRegs.CANGIF0.all = data;		// 写 1 清除
  }

GIF0OUT:
  // To receive more interrupts from this PIE group, acknowledge this interrupt
  PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;
	//----- 重开组中断, 防 本组 中断丢失 --------
    //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /* Get Vector Table Address. Mask LSB                   */
    //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get Byte offset from start of table.                 */
    //vector >>= 1;                /* 取中断 ID */                /* Get interrupt source ID.                              */
    //BSP_IntAck((CPU_DATA)vector);		 /* PIEACK 写1 清除, � IER 组中断(1~12),非 PIE 中断 则 直接 返回 */

    OSIntExit();	/* 中断后任务切换, 任务运行后才有效, */


}


// INT9.6 , 发送/ 接收 中断
interrupt void ECanaINT1_Isr(void)  // Cana 接收 中断 ,  CANA 邮箱 中断 eCAN-A
{
	CPU_SR_ALLOC();
    int boxno;
    long data;
    //volatile struct ECAN_REGS *pCan;
	CPU_INT08U err;
  	volatile struct ECAN_REGS ECanShadow;


    CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 嵌套 计数 */
    CPU_CRITICAL_EXIT();
	BSP_IntEn(BSP_INT_ID_INT9);

  	ECanShadow.CANGIF1.all	= ECanaRegs.CANGIF1.all;
  //pCanBox 	= &ECanaMboxes;
  //bASend = 0;

	// MOTOF(邮箱起时),TCOF(时间戳溢出),GMIF (邮箱),AAIF, WDIF (写拒绝), WUIF (唤醒)
	// RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
  if(ECanShadow.CANGIF1.bit.GMIF1)	//  接收 中断
  {
	boxno = ECanShadow.CANGIF1.bit.MIV1;
	data = (1L<<boxno);
	if(boxno <= 15)	ECanaRegs.CANTA.all 	= data; // 写 1 清除 发送 中断标志
	else		// 接收
	{
		canRxHandler(CANA);	// 取数据
	}
  }
  else if(ECanShadow.CANGIF1.bit.MTOF1)	// 接收超时  , 被 MIL 配到 INT1 中
  {
	//boxno = ECanShadow.CANGIF1.bit.MIV1;
	//data = ECanaRegs.CANTOS.all;	//(1L<<boxno);
	//if(data != (1L<<16))	// box16 超时溢出
	//ECanaRegs.CANTOS.all = data;		// 写 1 清时间 溢出标志
	data = ECanaRegs.CANTOC.all;
	data &= ~(1L<<16);	// 清 bit16
	ECanaRegs.CANTOC.all = data;	// 清 TOC16, 同时 自动 清除 TOS16
	err = SetSem_Flg(0x04);	//Sem_Flg 0x0004 OSFlagPost( Sem_Flg, (OS_FLAGS)0x04, OS_FLAG_SET,  &err ); //bit2, CANa MTOF 溢出 触发
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage("\n canA_MT_OV");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}
  }
  else if(ECanShadow.CANGIF1.bit.AAIF1)	// 信息中断, 由 GIL 定到 INT0 中, 到此 有错误
  {  
	//boxno = ECanShadow.CANGIF1.bit.MIV1;
	//data = (1L<<boxno);
	data = ECanaRegs.CANAA.all;
	ECanaRegs.CANAA.all = data;	//  写 1 清除 传送中断 标志
  }
  else if(ECanShadow.CANGIF1.bit.RMLIF1)	// 丢失数据 , 由 GIL 定到 INT0 中, 到此 有错误
  {
	//boxno = ECanShadow.CANGIF1.bit.MIV1;
	//data = (1L<<boxno);
	data = ECanaRegs.CANRMP.all;
	ECanaRegs.CANRMP.all = data;	// 写 1 清 除  RMLIF
	ECanaRegs.CANGIF1.all = (1L<<11);	// 清 	bit11
  }
  else	// 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写拒绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式),WLIF (8警告级别)
  {	 //程序 到 此 出 错 , 因为配置到 canINT0 中
	// TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除
	data = 0;
	if(ECanShadow.CANGIF1.bit.TCOF1)	{	data |= (1L<<16);} //  TCOF 写 1 清 0 ,计时器最高位溢出
	if(ECanShadow.CANGIF1.bit.WDIF1)	{	data |= (1L<<13);}	// WDIF 写 1 清 0 , 拒绝 写
	if(ECanShadow.CANGIF1.bit.WUIF1)	{	data |= (1L<<12);}	// WUIF 写 1 清 0 , 唤醒
	if(ECanShadow.CANGIF1.bit.BOIF1)	{	data |= (1L<<10);}	// BOIF 写 1 清 0 ,	 总线关闭 中断 CCE=1
	if(ECanShadow.CANGIF1.bit.EPIF1)	{	data |= (1L<<9);}	// EPIF 写 1 清 0 , 错误被动模式
	if(ECanShadow.CANGIF1.bit.WLIF1)	{	data |= (1L<<8);}	// WLIF 写 1 清 0 , 警告
	ECanaRegs.CANGIF0.all = data;		// 写 1 清除

  }

  // To receive more interrupts from this PIE group, acknowledge this interrupt
  PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;
	//----- 重开组中断, 防 本组 中断丢失 --------
    //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /* Get Vector Table Address. Mask LSB                   */
    //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get Byte offset from start of table.                 */
    //vector >>= 1;                /* 取中断 ID */                /* Get interrupt source ID.                              */
    //BSP_IntAck((CPU_DATA)vector);		 /* PIEACK 写1 清除, 开启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */

    OSIntExit();	/* 中断后任务切换, 任务运行后才有效, */

}

// INT9.7
interrupt void ECanbINT0_Isr(void)  // eCAN-B 发送+ 系统 中断 , 出错专用
{
	CPU_SR_ALLOC();
	int boxno;
	long data;
  	//volatile struct ECAN_REGS *pCan;
  	//volatile struct ECAN_REGS CanRegShadow;
	CPU_INT08U err;
	struct ECAN_REGS ECanShadow;




 

    CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 嵌套 计数 */
    CPU_CRITICAL_EXIT();
	BSP_IntEn(BSP_INT_ID_INT9);

	ECanShadow.CANGIF0.all = ECanbRegs.CANGIF0.all;
	//bBSend = 0;
	// MOTOF(邮箱起时),TCOF(时间戳 计时器 溢出),GMIF (邮箱),AAIF, WDIF (写拒绝), WUIF (唤醒)
	// RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
  if(ECanShadow.CANGIF0.bit.GMIF0)	//  发送 中断 , 在此 则出错 ,除 GMIF 外 , 其它全是 全局中断
  {	
	boxno = ECanShadow.CANGIF0.bit.MIV0;
	data = ECanbRegs.CANTA.all;	// 取已发送标志
	ECanbRegs.CANTA.all = data;	// 清除 , 为下一次发送准备
	bTxbOv = 0;	// 超时清 0
	if(boxno <= 9)	// 0~9 普通 发送
		canTxHandler(CANb); // 只使用 0~9 mailbox
	else	//10~15 其它专用 发送, 未使用 , 将来扩展用
	{
		#warn "10~15 其它 发送, 未使用"
	}
  }
  else if(ECanShadow.CANGIF0.bit.MTOF0)	// 发送 超时
  {	
	data = ECanbRegs.CANTOS.all;
	repeatSetTxOVTime(CANb,data,100000L);  //重设发送超时值 , 0.1s 后报警

	ECanbRegs.CANTOS.all = data;	// 写 1 清除 超时 标志
	err = SetSem_Flg(0x80 );	//Sem_Flg 0x0080 OSFlagPost( Sem_Flg, (OS_FLAGS)0x80, OS_FLAG_SET,  &err ); //bit3,  发送超时
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage("\n canB_TX_OV ");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}

  }
  else if(ECanShadow.CANGIF0.bit.TCOF0) // 计时溢出  TCOF 写 1 清 0 ,计时器最高位溢出
  {	
	//  计时器 MSB 清 0 , 需 整理 alarm 的计时
	EALLOW;  // 计数器 清 0 ,  60ms 超时
	ECanShadow.CANMC.all = ECanbRegs.CANMC.all;
	ECanShadow.CANMC.bit.TCC = 1;	// msb 清 0
	ECanbRegs.CANMC.all = ECanShadow.CANMC.all;
	EDIS;
  	ECanbRegs.CANGIF0.all = (1L<<16); // 清除 TCOF
	//------ 处理 发送 超时 时间 ----------
	data = ECanbRegs.CANTRS.all;
	repeatSetTxOVTime(CANb,data,0x80000000L);  // 清除最高位

	//------------------------------------------------
	err = SetSem_Flg(0x20);	//Sem_Flg 0x0020 OSFlagPost( Sem_Flg, (OS_FLAGS)0x20, OS_FLAG_SET,  &err ); //bit5, CANb TC 溢出 触发
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage("\n canB_TC_OV");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}
  }  
  else if(ECanShadow.CANGIF0.bit.AAIF0)	// 信息传输被中断, GIL 定, Abort-acknowledge interrupt
  {	
	//boxno = ECanShadow.CANGIF0.bit.MIV0;
	//data = (1L<<boxno);
	data = ECanbRegs.CANAA.all;
	ECanbRegs.CANAA.all = data;			//  写 1 清除 传送中断 标志
  }
  else if(ECanShadow.CANGIF0.bit.RMLIF0)	// 丢失数据 , GIL 定, Receive-message-lost
  {
	//boxno = ECanShadow.CANGIF0.bit.MIV0;
	//data = (1L<<boxno);
	data = ECanbRegs.CANRMP.all;
	ECanbRegs.CANRMP.all = data;	// 写 1 清 除  RMLIF
	ECanbRegs.CANGIF0.all = (1L<<11);	// 清 	(bit11)
  }
  else	// 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写拒绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被动模式),WLIF (8警告级别)
  {
	data = 0L;
	if(ECanShadow.CANGIF0.bit.TCOF0)	{	data |= (1L<<16);} // 计时器最高位溢出
	if(ECanShadow.CANGIF0.bit.WDIF0)	{	data |= (1L<<13);}	// 拒绝 写
	if(ECanShadow.CANGIF0.bit.WUIF0)	{	data |= (1L<<12);}	// 唤醒
	if(ECanShadow.CANGIF0.bit.BOIF0)	{	data |= (1L<<10);}	// 总线关闭
	if(ECanShadow.CANGIF0.bit.EPIF0)	{	data |= (1L<<9);}	// 错误被动模式
	if(ECanShadow.CANGIF0.bit.WLIF0)	{	data |= (1L<<8);}	// 警告
	ECanbRegs.CANGIF0.all = data;		// 写 1 清除
  }

  // To receive more interrupts from this PIE group, acknowledge this interrupt
  PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;
	//----- 重开组中断, 防 本组 中断丢失 --------
    //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /* Get Vector Table Address. Mask LSB                   */
    //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get Byte offset from start of table.                 */
    //vector >>= 1;                /* 取中断 ID */                /* Get interrupt source ID.                              */
    //BSP_IntAck((CPU_DATA)vector);		 /* PIEACK 写1 清除, 开启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */

    OSIntExit();	/* 中断后任务切换, 任务运行后才有效, */

}

// INT9.8
interrupt void ECanbINT1_Isr(void)  // Canb 接收 中断 , eCAN-B 邮箱中 断
{
	CPU_SR_ALLOC();
   	int boxno;
  	long data;
	CPU_INT08U err;
	struct ECAN_REGS ECanShadow;



    CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 短� 计数 */
    CPU_CRITICAL_EXIT();
	BSP_IntEn(BSP_INT_ID_INT9);

	ECanShadow.CANGIF1.all = ECanbRegs.CANGIF1.all;
  

   //bBSend = 0;
	// MOTOF(邮箱起时),TCOF(时间戳溢出),GMIF (邮箱),AAIF, WDIF (写拒绝), WUIF (唤醒)
	// RMLIF (丢失数据) ,BOIF (总线关闭) ,EPIF,WLIF (警告级别).
  if(ECanShadow.CANGIF1.bit.GMIF1)	// 邮箱 接收 中断
  {
	boxno = ECanShadow.CANGIF1.bit.MIV1;
	data = (1L<<boxno);
	if(boxno <= 15)	ECanbRegs.CANTA.all 	= data; // 写 1 清除 发送 中断标志
	else		// 接收
	{
		canRxHandler(CANB);	// 取数据
	}
  }
  else if(ECanShadow.CANGIF1.bit.MTOF1)	// 接收 超时 , 被 MIL 配到 INT1 中
  {
	data = ECanbRegs.CANTOC.all;
	data &= ~(1L<<16);	// 清 bit16
	ECanbRegs.CANTOC.all = data;	// 清 TOC16, 同时 会 自动 清除 TOS16
	err = SetSem_Flg(0x40);	//Sem_Flg 0x0040 OSFlagPost( Sem_Flg, (OS_FLAGS)0x40, OS_FLAG_SET,  &err ); //bit6, CANb MTOF 溢出 触发
	if(err != OS_ERR_NONE)
	{
		//const char *ps = Get_OSErrorStr(err);
		ErrorMessage("\n canB_MT_OV ");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}
  }
  else if(ECanShadow.CANGIF1.bit.AAIF1)	// 中止确认 ,不会在此出现, 因为 由 GIL 定到 INT0
  {  
	//boxno = ECanShadow.CANGIF1.bit.MIV1;
	//data = (1L<<boxno);
	data = ECanbRegs.CANAA.all;
	ECanbRegs.CANAA.all = data;	//  写 1 清除 中止 中断 标志
  }
  else if(ECanShadow.CANGIF1.bit.RMLIF1)	// 丢失数据 ,不会在此出现, 因为 由 GIL 定到 INT0
  {	
	//boxno = ECanShadow.CANGIF1.bit.MIV1;
	//data = (1L<<boxno);
	data = ECanbRegs.CANRMP.all;
	ECanbRegs.CANRMP.all = data;	// 写 1 清 除  RMLIF
	ECanbRegs.CANGIF1.all = (1L<<11);	// 清 	(bit11)	// 清
  }
  else	// 系统中断,TCOF(16,时间戳 计时器 溢出),WDIF (13写拒绝), WUIF (12唤醒),BOIF (10总线关闭) ,EPIF(9错误被模式),WLIF (8警告级别)
  {	 //程序 到 此 出 错 , 因为配置到 canINT0 中
	// TCOFn，WDIFn，WUIFn，BOIFn，EPIFn，WLIFn 写 1 清除
	data = 0;
	if(ECanShadow.CANGIF1.bit.TCOF1)	{	data |= (1L<<16);} //  TCOF 写 1 清 0 ,计时器最高位溢出
	if(ECanShadow.CANGIF1.bit.WDIF1)	{	data |= (1L<<13);}	// WDIF 写 1 清 0 , 拒绝 写
	if(ECanShadow.CANGIF1.bit.WUIF1)	{	data |= (1L<<12);}	// WUIF 写 1 清 0 , 唤醒
	if(ECanShadow.CANGIF1.bit.BOIF1)	{	data |= (1L<<10);}	// BOIF 写 1 清 0 ,	 总线关闭 中断 CCE=1
	if(ECanShadow.CANGIF1.bit.EPIF1)	{	data |= (1L<<9);}	// EPIF 写 1 清 0 , 错误被动模式
	if(ECanShadow.CANGIF1.bit.WLIF1)	{	data |= (1L<<8);}	// WLIF 写 1 清 0 , 警告
	ECanbRegs.CANGIF1.all = data;		// 写 1 清除
  }

  // To receive more interrupts from this PIE group, acknowledge this interrupt
  PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;
	//----- 重开组中断, 防 本组 中断丢失 --------
    //vector   = BSP_PIE_CTRL & ~0x1;   /* 取向量地址 */          /* Get Vector Table Address. Mask LSB                   */
    //vector  -= (CPU_INT32U)__BSP_VectorTable;                   /* Get Byte offset from start of table.                 */
    //vector >>= 1;                /* 取中断 ID */                /* Get interrupt source ID.                              */
    //BSP_IntAck((CPU_DATA)vector);		 /* PIEACK 写1 清除, 开启 IER 组中断(1~12),非 PIE 中断 则 直接 返回 */

    OSIntExit();	/* 中断后任务切换, 任务运行后才有效, */

}
void ClrTxOvFlag(CO_Data * d,U32 id)	// 清除 发送 超时
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	if(d->canHandle)	// cana
		bTxaOv = 0;
	else
		bTxbOv = 0;
	EnableInterrupt;
}
//int canat = 0,canbt=0;
extern int bCanOpenStart;
//--------- CanOpen 线程 ------------
void App_CanOPenRep(OS_FLAGS Flags_rdy)  // 接收 与超时 处理 线程,   5 级
{
		//---- CANa 数据处理 ,bit0--------------
		//i = Flags_rdy&0x01;
		if(Flags_rdy&0x01)	//Sem_Flg bit0 CANa 接收 处理
		{
			canRxDealHandler(CANa); // can 接收数据 处理
		}  
		//---- CANa TCS   溢出 或超 4ms  bit1 --------------
		//i = Flags_rdy&0x02;
		if(Flags_rdy&0x02)	//Sem_Flg bit1 CANa TC 溢出
		{
			timeDispatch(CANa,1);	// CANa 暂无 代码
		}

		//---- CANa MTO   溢出 或超 4ms  bit2 --------------
		if(Flags_rdy&0x04)	//Sem_Flg bit2 CANa 超时, 不需要修改时间
		{
			timeDispatch(CANa,0);	// CANa 暂无 代码
		}

		//---- CANa TX OV   溢出  bit3 --------------
		if(Flags_rdy&0x08)	//Sem_Flg bit3 CANa TX OV , 清除, 超超时 时间
		{ 
			if(!bTxaOv)	
				printf("\n Err:canA_Tx_OV "); // 显示
			bTxaOv = 1;  // 设 清除 发送 超时标志 的时间
			CanaObjDict_Data.sendTimer = DelAlarm(CanaObjDict_Data.sendTimer,CANa);
			CanaObjDict_Data.sendTimer = SetAlarm(&CanaObjDict_Data,0,&ClrTxOvFlag,200000L,0); // 设 200ms 后清除 发送 超时标志
		}

		//---- CANb 数据处理, bit4 --------------
		//i = Flags_rdy&0x10;
		if(Flags_rdy&0x10)	//Sem_Flg bit4, CANb 接收 处理
		{
			canRxDealHandler(CANb); // can 接收数据 处理
		}  

		//---- CANb TCS   溢出 或超 4ms bit5 --------------
		//i = Flags_rdy&0x20;
		if(Flags_rdy&0x20)	//Sem_Flg bit5, CANb TC 溢出, 修改时间
		{
			timeDispatch(CANb,1);	// CANa 暂无 代码
		}
		//---- CANb MTO   溢出 或超 4ms  bit6 --------------
		//i = Flags_rdy&0x40;
		if(Flags_rdy&0x40)	//Sem_Flg bit6, CANb 超时, 不需要修改时间
		{
			timeDispatch(CANb,0);	// CANa 暂无 代码
		}
		//---- CANb TX OV   溢出  bit7 --------------
		if(Flags_rdy&0x80)	//Sem_Flg bit7 CANb TX OV 
		{
			if(!bTxbOv)	
				ssprintf("\n Err:canB_Tx_OV ");	// 显示
			bTxbOv = 1;  // 设 清除 发送 超时标志 的时间
			ObjDict_Data.sendTimer = DelAlarm(ObjDict_Data.sendTimer,CANb);
			ObjDict_Data.sendTimer = SetAlarm(&ObjDict_Data,0,&ClrTxOvFlag,200000L,0); // 设 200ms 后清除 发送 超时标志
		}
		
	
} 






//---------------------------------------------------------------------------
// CanOpen 解码
//---------------------------------------------------------------------------
//根据功能码设波特率
//u32 birate_from_MW(u8 MW)  // MW 为频率 档
//{
//	if(MW == 0X01)
//		return 10000;  // 10k
//	if(MW == 0X02)
//		return 50000;	// 50k
//	if(MW == 0X03)
//		return 125000;	// 125k
//	if(MW == 0X04)
//		return 250000;	// 250k
//	if(MW == 0X05)
//		return 500000;	// 500k
//	if(MW == 0X06)
//		return 1000000;	// 1000k
//	return 500000;
//}
//
//// The driver send a CAN message passed from the CANopen stack
//// 从 Canopen 发送一帧 can 帧
//






/*
Note: Bit timing parameters must be chosen based on the network parameters such
as the sampling point desired and the propagation delay of the network.
The propagation delay is a function of length of the cable, delay introduced by
the transceivers and opto/galvanic-isolators (if any).

The parameters used in this file must be changed taking into account the above
mentioned factors in order to arrive at the bit-timing parameters suitable
for a network.

*/
