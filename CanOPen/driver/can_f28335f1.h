/*
This file is part of CanFestival, a library implementing CanOpen Stack.

Copyright (C): Edouard TISSERANT and Francis DUPIN
AVR Port: Andreas GLAUSER and Peter CHRISTEN

See COPYING file for copyrights details.

This library is free software; you can redistribute it and/or
modify it under the terms of the GNU Lesser General Public
License as published by the Free Software Foundation; either
version 2.1 of the License, or (at your option) any later version.

This library is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Lesser General Public License for more details.

You should have received a copy of the GNU Lesser General Public
License along with this library; if not, write to the Free Software
Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
*/

#ifndef __can_f28335f1__
#define __can_f28335f1__


#include "applicfg.h"

#include "config.h"
// Canfestivals includes
#include "can.h"
#include "canfestival.h"

//-----------------------------
#define CANRX_BUFFER_SIZE 16
typedef struct  
{  // CanRxMsg size = 5*32 = 10*16, 即 10 bytes(16bit)
    CanRxMsg Buf[CANRX_BUFFER_SIZE]; /*  16 * 10 */
    CanRxMsg *readp;
    CanRxMsg *writep;
} CanRxBuf_t;

//------------来自 stm32 头文件 -------------------
typedef enum {RESET = 0, SET = !RESET} FlagStatus, ITStatus;

typedef enum {DISABLE = 0, ENABLE = !DISABLE} FunctionalState;
#define IS_FUNCTIONAL_STATE(STATE) (((STATE) == DISABLE) || ((STATE) == ENABLE))

typedef enum {ERROR = 0, SUCCESS = !ERROR} ErrorStatus;

#define CAN_IT_TME                  ((uint32_t)0x00000001) /*!< Transmit mailbox empty Interrupt*/

/* Receive Interrupts */
#define CAN_IT_FMP0                 ((uint32_t)0x00000002) /*!< FIFO 0 message pending Interrupt*/

//-------------------------------
// CAN bus defines for STM32F103

//#define CAN_CLK                    RCC_APB1Periph_CAN1
//#define CAN_RX_PIN                 GPIO_Pin_8
//#define CAN_TX_PIN                 GPIO_Pin_9
//#define CAN_GPIO_PORT              GPIOB
//#define CAN_GPIO_CLK               RCC_APB2Periph_GPIOB


/*   FORM F28335	 */
void canTxHandler(int bCana);	// 0~9 can 发送中断 , 访问邮箱的 2 种方法, 1, 中断法, 2, CDR 法, 快速修改邮箱, 需使用 TRR, TRS 

void canopeninit(uint32_t bitrate,unsigned char canAnodeid,unsigned char canBnodeid);
//void Getinandout(void);

void initTimer(int bCana);
void clearTimer(void);
void canClose(void);
void disable_it(void);
void enable_it(void);

#endif
