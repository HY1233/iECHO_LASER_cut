/*
 * FreeModbus Libary: MSP430 Port
 * Copyright (C) 2006 Christian Walter <wolti@sil.at>
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with this library; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
 *
 * File: $Id: portserial.c,v 1.3 2006/11/19 03:57:49 wolti Exp $
 */

//------------------------------------------
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "type_def.h"
#include "KoryComm.h"		// 定时函数 


/* ----------------------- Platform includes --------------------------------*/
#include "port.h"

/* ----------------------- Modbus includes ----------------------------------*/
#include "mb.h"
#include "mbport.h"



/* ----------------------- Defines ------------------------------------------*/
//#define U0_CHAR                 ( 0x10 )        /* Data 0:7-bits / 1:8-bits */
//
//#define DEBUG_PERFORMANCE       ( 1 )
//
//#if DEBUG_PERFORMANCE == 1
//#define DEBUG_PIN_RX            ( 0 )
//#define DEBUG_PIN_TX            ( 1 )
//#define DEBUG_PORT_DIR          ( P1DIR )
//#define DEBUG_PORT_OUT          ( P1OUT )
//#define DEBUG_INIT( )           \
//  do \
//  { \
//    DEBUG_PORT_DIR |= ( 1 << DEBUG_PIN_RX ) | ( 1 << DEBUG_PIN_TX ); \
//    DEBUG_PORT_OUT &= ~( ( 1 << DEBUG_PIN_RX ) | ( 1 << DEBUG_PIN_TX ) ); \
//  } while( 0 ); 
//#define DEBUG_TOGGLE_RX( ) DEBUG_PORT_OUT ^= ( 1 << DEBUG_PIN_RX )
//#define DEBUG_TOGGLE_TX( ) DEBUG_PORT_OUT ^= ( 1 << DEBUG_PIN_TX )

//#else
//
//#define DEBUG_INIT( )
//#define DEBUG_TOGGLE_RX( )
//#define DEBUG_TOGGLE_TX( )
//#endif

/* ----------------------- Static variables ---------------------------------*/
//UCHAR           ucGIEWasEnabled = FALSE;
//UCHAR           ucCriticalNesting = 0x00;
//int ModbusDataTimer = -1;
/* ----------------------- Start implementation -----------------------------*/
//void
//vMBPortSerialEnable( BOOL xRxEnable, BOOL xTxEnable )
//{
//}



#undef CPU_FREQ
#undef LSPCLK_FREQ
#define CPU_FREQ 	 150E6
#define LSPCLK_FREQ  CPU_FREQ/4
extern F32 FtoINT(F32 x);
BOOL xMBPortSerialInit( UCHAR ucPort, ULONG ulBaudRate, UCHAR ucDataBits, eMBParity eParity )//sc显示串口
{
	CPU_SR_ALLOC();
    BOOL            bInitialized = TRUE;

	// 根据 位 数  确定 是否重设 
    switch ( ucDataBits )
    {
    case 8:
        break;
    case 7:
        break;
    default:
        bInitialized = FALSE;
    }
	//------ 重设置 SCIC ----------
    if( bInitialized )
	{
		CPU_CRITICAL_ENTER();
   		ScicRegs.SCICTL1.bit.SWRESET = 0;	//enable sciC, 重设 
	    ScicRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback
	                                   // No parity,8 char bits,
	                                   // async mode, idle-line protocol
		ScicRegs.SCICCR.bit.STOPBITS = 1; // 2 stop bit;
	   // 奇偶校验 
	    switch ( eParity )
	    {
	    case MB_PAR_NONE:
	   		ScicRegs.SCICCR.bit.PARITYENA = 0; // 无奇偶 校验 
	        break;
	    case MB_PAR_ODD: // ODD 奇校验
		   ScicRegs.SCICCR.bit.PARITY = 0;		//ODD parity 奇校验
		   ScicRegs.SCICCR.bit.PARITYENA = 1;
	        break;
	    case MB_PAR_EVEN: // EVEN 偶校验
		   ScicRegs.SCICCR.bit.PARITY = 1;		//even parity 偶校验
		   ScicRegs.SCICCR.bit.PARITYENA = 1;
	        break;
	    }
		// 波特 率 设置 
	   ScicRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,
	                                   // Disable RX ERR interrupt, SLEEP, TXWAKE
	   ScicRegs.SCICTL1.bit.RXERRINTENA = 1;	//Enable Rx ERR interrupt;
	   ScicRegs.SCICTL2.bit.TXINTENA =0;
	   ScicRegs.SCICTL2.bit.RXBKINTENA =1;
	   ScicRegs.SCIHBAUD    =0x0000;
	   ScicRegs.SCILBAUD    = FtoINT(((F32)LSPCLK_FREQ/((F32)ulBaudRate*8)))-1; //  SCIC_PRD;
	   //ScicRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back
	   ScicRegs.SCIFFTX.bit.SCIRST = 0;	//clear txfifo
	   ScicRegs.SCIFFTX.all=0xC028;  //TXFFINT enable 
	   ScicRegs.SCIFFTX.bit.TXFFIENA = 0;	// 先禁 止 TXFFINT
	   ScicRegs.SCIFFRX.all=0x002a;  //1ms 4 字符, 0x002a = receive 10 bytes
	   ScicRegs.SCIFFCT.all=0x0000;
	   //ScicRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset
	   ScicRegs.SCICTL1.bit.SWRESET = 1;	//enable scib
	   ScicRegs.SCIFFTX.bit.TXFIFOXRESET=1;
	   ScicRegs.SCIFFRX.bit.RXFIFORESET=1;

	}

	CPU_CRITICAL_EXIT();

    return bInitialized;
}

//BOOL
//xMBPortSerialPutByte( CHAR ucByte )
//{
//    TXBUF0 = ucByte;
//    return TRUE;
//}

//BOOL
//xMBPortSerialGetByte( CHAR * pucByte )
//{
//    *pucByte = RXBUF0;
//    return TRUE;
//}

//#if defined (__GNUC__)
//interrupt (USART0RX_VECTOR) prvvMBSerialRXIRQHandler( void )
//#else
//void
//prvvMBSerialRXIRQHandler( void ) __interrupt[USART0RX_VECTOR]
//#endif
//{
//    DEBUG_TOGGLE_RX( );
//    pxMBFrameCBByteReceived(  ); // sci 接收中断调用 
//}

//#if defined (__GNUC__)
//interrupt (USART0TX_VECTOR) prvvMBSerialTXIRQHandler( void ) // 发送中断 
//#else
//void
//prvvMBSerialTXIRQHandler( void ) __interrupt[USART0TX_VECTOR]
//#endif
//{
//    DEBUG_TOGGLE_TX( );
//    pxMBFrameCBTransmitterEmpty(  ); // 发送一个字节 , 空时 会中断 
//}

//void
//EnterCriticalSection( void )
//{
//    USHORT usOldSR;
//    if( ucCriticalNesting == 0 )
//    {
//#if defined (__GNUC__)
//        usOldSR = READ_SR;
//        _DINT( );
//#else
//        usOldSR = _DINT( );
//#endif
//        ucGIEWasEnabled = usOldSR & GIE ? TRUE : FALSE;
//    }
//    ucCriticalNesting++;
//}

//void
//ExitCriticalSection( void )
//{
//    ucCriticalNesting--;
//    if( ucCriticalNesting == 0 )
//    {
//        if( ucGIEWasEnabled )
//        {
//            _EINT(  );
//        }
//    }
//}
