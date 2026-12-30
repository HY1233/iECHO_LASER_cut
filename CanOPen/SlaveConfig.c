

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 
//#define DEBUG_ERR_CONSOLE_ON  // 需要,  MSG_ERR 大量 引用 

//#include <stdlib.h>
#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"

#include "filecom.h"
#include "kory_COMMAND.h"

//----------------------------
#include "Display_cut.h"

#include "canfestival.h"
#include "sysdep.h"

//--------------------------
#include "CanaObjDict.h"


//----------------------------
extern volatile struct Motionvar_block	MotionVarBlock;
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern float Precision;

//----------------------------------
I32 lastXCoor,lastYCoor;
//--------------------------------
//unsigned char digital_input_handler(CO_Data* d, unsigned char *newInput, unsigned char size)
void XYChange_handler(void) // XY 座标 改变后 向 CAN 设备 发送
{
  unsigned char transmission = 0;
  CO_Data* d = &CanaObjDict_Data;
  
  if (lastXCoor != Absx_val ||
	  lastYCoor != Absy )
  	{
        transmission = 1;
  	}
  	// update object dict
	if (transmission)
   	{
		XCoor = lastXCoor = Absx_val;
		YCoor = lastYCoor = Absy;
		XCoor = (F32)XCoor * Precision * 100.0; // pps-->0.01mm
		YCoor = (F32)YCoor * Precision * 100.0; // pps->mm
     	/* force emission of PDO by artificially changing last emitted*/
     	d->PDO_status[0].last_message.cob_id = 0;
    	sendPDOevent(d);
   	}	 
}






//---------- the end -----------------
//---------- the end -----------------
//---------- the end -----------------
//---------- the end -----------------

