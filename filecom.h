#include "KoryHPGL.h"

#ifndef _XMODEMH_
#define _XMODEMH_

//#define	UART_RD_TMOUT	300000
#define TIMEOUT 		2	//2	//5*20ms
#define MAXERRORS		20	//5
#define SOH  0x01 //(Start of Header)发送开始	Ctrl+A
#define STX  0x02  //(Start of Text)报文开始	Ctrl+B
#define ETX  0x03  //(End of Text)报文结束	Ctrl+C
#define EOT  0x04  //(End of Transmission)通信中断	Ctrl+D
#define XACK  0x06
#define BS   0x08
#define XON  0x11  //通信开始	Ctrl+Q
#define XOFF 0x13  //通信暂停	Ctrl+S
#define NAK  0x15
#define CAN  0x18



//-----------------------------
#define NOTPARA  		0
#define ISPARA   		1
//-----------------------------------------------------------------
#define FROMRAM  		1
#define TORAM    		1
#define TOEEPROM 		0
#define FROMEEPROM 		0
#define NOTADD0D0A		0
#define ADD0D0A			1
#define CONTINUEWRITE 	1
#define NOTCONTINUEWRITE 0

	typedef void (* Incp)(char **p);





#endif

