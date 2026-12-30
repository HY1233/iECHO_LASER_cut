#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"



#include "uCOS_Display.h"


#include  <bsp.h>
#include  <os.h>

//------------------------------
#include "ParaSet1.h"
#include "panel.h"

//--------------------------  
#ifndef NULL
#define NULL 0
#endif

//----------------------------
extern OS_FLAG_GRP *Sem_Flg;

//----------------------------

const char* Get_OSErrorStr(int errno)	// 取 errno 对应码的 字符串
{
	switch(errno)
	{
		/*
		case OS_ERR_NONE				   : return "OS_ERR_NONE";
		case OS_ERR_EVENT_TYPE             : return "OS_ERR_EVENT_TYPE     " ;
		case OS_ERR_PEND_ISR               : return "OS_ERR_PEND_ISR       " ;
		case OS_ERR_POST_NULL_PTR          : return "OS_ERR_POST_NULL_PTR  " ;
		case OS_ERR_PEVENT_NULL            : return "OS_ERR_PEVENT_NULL    " ;
		case OS_ERR_POST_ISR               : return "OS_ERR_POST_ISR       " ;
		case OS_ERR_QUERY_ISR              : return "OS_ERR_QUERY_ISR      " ;
		case OS_ERR_INVALID_OPT            : return "OS_ERR_INVALID_OPT    " ;
		case OS_ERR_ID_INVALID             : return "OS_ERR_ID_INVALID     " ;
		case OS_ERR_PDATA_NULL             : return "OS_ERR_PDATA_NULL     " ;

		case OS_ERR_EVENT_NAME_TOO_LONG    : return "OS_ERR_EVENT_NAME_TOO_LONG" ;
		case OS_ERR_PNAME_NULL             : return "OS_ERR_PNAME_NULL     " ;
		case OS_ERR_PEND_LOCKED            : return "OS_ERR_PEND_LOCKED    " ;
		case OS_ERR_PEND_ABORT             : return "OS_ERR_PEND_ABORT     " ;
		case OS_ERR_DEL_ISR                : return "OS_ERR_DEL_ISR        " ;
		case OS_ERR_CREATE_ISR             : return "OS_ERR_CREATE_ISR     " ;
		case OS_ERR_NAME_GET_ISR           : return "OS_ERR_NAME_GET_ISR   " ;
		case OS_ERR_NAME_SET_ISR           : return "OS_ERR_NAME_SET_ISR   " ;
		case OS_ERR_ILLEGAL_CREATE_RUN_TIME: return "OS_ERR_ILLEGAL_CREATE_RUN_TIME" ;
		*/
		case OS_ERR_TIMEOUT                : return "OS_ERR_TIMEOUT        " ;
		case OS_ERR_MBOX_FULL              : return "OS_ERR_MBOX_FULL        " ;

		case OS_ERR_Q_FULL                 : return "OS_ERR_Q_FULL           " ;
		case OS_ERR_Q_EMPTY                : return "OS_ERR_Q_EMPTY          " ;

		case OS_ERR_PRIO_EXIST             : return "OS_ERR_PRIO_EXIST       " ;
		case OS_ERR_PRIO                   : return "OS_ERR_PRIO             " ;
		case OS_ERR_PRIO_INVALID           : return "OS_ERR_PRIO_INVALID     " ;

		case OS_ERR_SCHED_LOCKED           : return "OS_ERR_SCHED_LOCKED     " ;
		case OS_ERR_SEM_OVF                : return "OS_ERR_SEM_OVF          " ;
		/*
		case OS_ERR_TASK_CREATE_ISR        : return "OS_ERR_TASK_CREATE_ISR   " ;
		case OS_ERR_TASK_DEL               : return "OS_ERR_TASK_DEL          " ;
		case OS_ERR_TASK_DEL_IDLE          : return "OS_ERR_TASK_DEL_IDLE     " ;
		case OS_ERR_TASK_DEL_REQ           : return "OS_ERR_TASK_DEL_REQ      " ;
		case OS_ERR_TASK_DEL_ISR           : return "OS_ERR_TASK_DEL_ISR      " ;
		case OS_ERR_TASK_NAME_TOO_LONG     : return "OS_ERR_TASK_NAME_TOO_LONG" ;
		case OS_ERR_TASK_NO_MORE_TCB       : return "OS_ERR_TASK_NO_MORE_TCB  " ;
		case OS_ERR_TASK_NOT_EXIST         : return "OS_ERR_TASK_NOT_EXIST    " ;
		case OS_ERR_TASK_NOT_SUSPENDED     : return "OS_ERR_TASK_NOT_SUSPENDED" ;
		case OS_ERR_TASK_OPT               : return "OS_ERR_TASK_OPT          " ;
		case OS_ERR_TASK_RESUME_PRIO       : return "OS_ERR_TASK_RESUME_PRIO  " ;
		case OS_ERR_TASK_SUSPEND_IDLE      : return "OS_ERR_TASK_SUSPEND_IDLE " ;
		case OS_ERR_TASK_SUSPEND_PRIO      : return "OS_ERR_TASK_SUSPEND_PRIO " ;
		case OS_ERR_TASK_WAITING           : return "OS_ERR_TASK_WAITING      " ;
		
		case OS_ERR_TIME_NOT_DLY           : return "OS_ERR_TIME_NOT_DLY      " ;
		case OS_ERR_TIME_INVALID_MINUTES   : return "OS_ERR_TIME_INVALID_MINUTES   " ;
		case OS_ERR_TIME_INVALID_SECONDS   : return "OS_ERR_TIME_INVALID_SECONDS   " ;
		case OS_ERR_TIME_INVALID_MS        : return "OS_ERR_TIME_INVALID_MS  " ;
		case OS_ERR_TIME_ZERO_DLY          : return "OS_ERR_TIME_ZERO_DLY    " ;
		case OS_ERR_TIME_DLY_ISR           : return "OS_ERR_TIME_DLY_ISR     " ;
		
		case OS_ERR_MEM_INVALID_PART       : return "OS_ERR_MEM_INVALID_PART  " ;
		case OS_ERR_MEM_INVALID_BLKS       : return "OS_ERR_MEM_INVALID_BLKS  " ;
		case OS_ERR_MEM_INVALID_SIZE       : return "OS_ERR_MEM_INVALID_SIZE  " ;
		case OS_ERR_MEM_NO_FREE_BLKS       : return "OS_ERR_MEM_NO_FREE_BLKS  " ;
		case OS_ERR_MEM_FULL               : return "OS_ERR_MEM_FULL          " ;
		case OS_ERR_MEM_INVALID_PBLK       : return "OS_ERR_MEM_INVALID_PBLK  " ;
		case OS_ERR_MEM_INVALID_PMEM       : return "OS_ERR_MEM_INVALID_PMEM  " ;
		case OS_ERR_MEM_INVALID_PDATA      : return "OS_ERR_MEM_INVALID_PDATA " ;
		case OS_ERR_MEM_INVALID_ADDR       : return "OS_ERR_MEM_INVALID_ADDR  " ;
		case OS_ERR_MEM_NAME_TOO_LONG      : return "OS_ERR_MEM_NAME_TOO_LONG " ;

		case OS_ERR_NOT_MUTEX_OWNER        : return "OS_ERR_NOT_MUTEX_OWNER   " ;
		*/
		case OS_ERR_FLAG_INVALID_PGRP      : return "OS_ERR_FLAG_INVALID_PGRP " ;
		case OS_ERR_FLAG_WAIT_TYPE         : return "OS_ERR_FLAG_WAIT_TYPE    " ;
		case OS_ERR_FLAG_NOT_RDY           : return "OS_ERR_FLAG_NOT_RDY      " ;
		case OS_ERR_FLAG_INVALID_OPT       : return "OS_ERR_FLAG_INVALID_OPT  " ;
		case OS_ERR_FLAG_GRP_DEPLETED      : return "OS_ERR_FLAG_GRP_DEPLETED " ;
		case OS_ERR_FLAG_NAME_TOO_LONG     : return "OS_ERR_FLAG_NAME_TOO_LONG" ;
		/*
		case OS_ERR_PCP_LOWER              : return "OS_ERR_PCP_LOWER         " ;
		case OS_ERR_TMR_INVALID_DLY        : return "OS_ERR_TMR_INVALID_DLY   " ;
		case OS_ERR_TMR_INVALID_PERIOD     : return "OS_ERR_TMR_INVALID_PERIOD" ;
		case OS_ERR_TMR_INVALID_OPT        : return "OS_ERR_TMR_INVALID_OPT   " ;
		case OS_ERR_TMR_INVALID_NAME       : return "OS_ERR_TMR_INVALID_NAME  " ;
		case OS_ERR_TMR_NON_AVAIL          : return "OS_ERR_TMR_NON_AVAIL     " ;
		case OS_ERR_TMR_INACTIVE           : return "OS_ERR_TMR_INACTIVE      " ;
		case OS_ERR_TMR_INVALID_DEST       : return "OS_ERR_TMR_INVALID_DEST  " ;
		case OS_ERR_TMR_INVALID_TYPE       : return "OS_ERR_TMR_INVALID_TYPE  " ;
		case OS_ERR_TMR_INVALID            : return "OS_ERR_TMR_INVALID       " ;
		case OS_ERR_TMR_ISR                : return "OS_ERR_TMR_ISR           " ;
		case OS_ERR_TMR_NAME_TOO_LONG      : return "OS_ERR_TMR_NAME_TOO_LONG " ;
		case OS_ERR_TMR_INVALID_STATE      : return "OS_ERR_TMR_INVALID_STATE " ;
		case OS_ERR_TMR_STOPPED            : return "OS_ERR_TMR_STOPPED       " ;
		case OS_ERR_TMR_NO_CALLBACK        : return "OS_ERR_TMR_NO_CALLBACK   " ;

		case OS_ERR_NO_MORE_ID_AVAIL       : return "OS_ERR_NO_MORE_ID_AVAIL " ;

		case OS_ERR_TLS_NO_MORE_AVAIL      : return "OS_ERR_TLS_NO_MORE_AVAIL" ;
		case OS_ERR_TLS_ID_INVALID         : return "OS_ERR_TLS_ID_INVALID   " ;
		case OS_ERR_TLS_NOT_EN             : return "OS_ERR_TLS_NOT_EN       " ;
		case OS_ERR_TLS_DESTRUCT_ASSIGNED  : return "OS_ERR_TLS_DESTRUCT_ASSIGNED  " ;
		case OS_ERR_OS_NOT_RUNNING 		   : return "OS_ERR_OS_NOT_RUNNING         " ;
		*/
		default: return "OS_ERR_UN_KNOWN ";
	}        
}

void OS_Err_Display(int os_err)
{
	const char *pStr = Get_OSErrorStr(os_err);
	printf(pStr);
}

void OSprintf(const char *str,int os_err  )	// 码字符串 
{
	const char *pStr = Get_OSErrorStr(os_err);
	ESTOP0;
	ssprintf("%s%s",str,pStr);	
}

void ErrorMessage(const char *str)	//中断中使用, 仅限内存溢出时使用, 禁止其它函数调用,  使用, 无完整性 限止, 显示出错 , 最多 25 字符
{
//	int i=0;
	CPU_SR_ALLOC();
	CPU_CRITICAL_ENTER();
	ScibSendDataInInterrupt(str);	
	CPU_CRITICAL_EXIT();	
}

//----------    The End -----------------
//----------    The End -----------------


//----------    The End -----------------
//----------    The End -----------------

