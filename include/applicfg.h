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

#ifndef __APPLICFG_AVR__
#define __APPLICFG_AVR__

#include "Display_cut.h"
//#include <stdio.h>
//#include <stdint.h>
#include <string.h>


  /* Integers */
//#define INTEGER8 int8_t
//#define INTEGER16 int16_t
//#define INTEGER24 int32_t
//#define INTEGER32 int32_t
//#define INTEGER40 int64_t
//#define INTEGER48 int64_t
//#define INTEGER56 int64_t
//#define INTEGER64 int64_t

/* Unsigned integers */
//#define UNS8   uint8_t
//#define UNS16  uint16_t
//#define UNS32  uint32_t
//#define UNS24  uint32_t
//#define UNS40  uint64_t
//#define UNS48  uint64_t
//#define UNS56  uint64_t
//#define UNS64  uint64_t

/* Reals */
//#define REAL32	float
//#define REAL64 double

  /* Integers */
#define int8_t		char 		
#define int16_t		int  		
#define int32_t		long	 	
#define int32_t		long 	 	
#define int64_t		long long 	
#define int64_t		long long 	
#define int64_t		long long 	
#define int64_t		long long 	

/* Unsigned integers */
#define uint8_t		unsigned char   	
#define uint16_t	unsigned int  		
#define uint32_t	unsigned long  		
#define uint32_t	unsigned long  		
#define uint64_t	unsigned long long  
#define uint64_t	unsigned long long  
#define uint64_t	unsigned long long  
#define uint64_t	unsigned long long  

/* Reals */
#define REAL32	float
#define REAL64 double

  /* Integers */
#define INTEGER8  char 	
#define INTEGER16 int 
#define INTEGER24 long	
#define INTEGER32 long 	
#define INTEGER40 long long	
#define INTEGER48 long long
#define INTEGER56 long long 
#define INTEGER64 long long

/* Unsigned integers */
#define UNS8   unsigned char 
#define UNS16  unsigned int
#define UNS32  unsigned long
#define UNS24  unsigned long
#define UNS40  unsigned long long 
#define UNS48  unsigned long long
#define UNS56  unsigned long long
#define UNS64  unsigned long long

/* Reals */
#define REAL32	float
#define REAL64 	double



/* Definition of error and warning macros */
/* -------------------------------------- */
//#	define MSG(...) ssprintf (__VA_ARGS__)
//#	define MSG ssprintf

//#define MSG(...) \
//  do{ssprintf( __ARGS__);}while(0)


#define CANFESTIVAL_DEBUG_MSG(num, str, val)\
  {\
   ssprintf("%s,%d : 0x%hX %s 0x%hX \n",__FILE__, __LINE__,num, str, val);/* MSG */\
   }

#define CANFESTIVAL_ERR_MSG1(num, str, val)\
  {\
   ssprintf("0x%hX %s 0x%hX \n",num, str, val);/* MSG */\
   }

#define CANFESTIVAL_ERR_MSG(num, str, val)\
  {\
   ssprintf(" ERR_0x%hX\n",num);/* MSG */\
   }

#define MSG_DISP(num, str, val)   ssprintf("0x%hX %s 0x%hX \n",num, str, val)

/* Definition of MSG_ERR */
/* --------------------- */

#ifdef DEBUG_ERR_CONSOLE_ON
#    define MSG_ERR(num, str, val)       CANFESTIVAL_ERR_MSG(num,str,val);
     //     MSG("%s,%d : 0X%x %s 0X%x \n",__FILE__, __LINE__,num, str, val);
#else
#    define MSG_ERR(num, str, val)
#endif

/* Definition of MSG_WAR */
/* --------------------- */
#ifdef DEBUG_WAR_CONSOLE_ON
#    define MSG_WAR(num, str, val)       CANFESTIVAL_DEBUG_MSG(num,str,val);
     //     MSG("%s,%d : 0X%x %s 0X%x \n",__FILE__, __LINE__,num, str, val);
#else
#    define MSG_WAR(num, str, val) 
#endif

typedef void* CAN_HANDLE;

//typedef void* CAN_PORT;
typedef unsigned int CAN_PORT;

#endif


