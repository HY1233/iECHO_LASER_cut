/*
This file is part of CanFestival, a library implementing CanOpen Stack. 

Copyright (C): Edouard TISSERANT and Francis DUPIN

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

#ifndef __data_h__
#define __data_h__

#ifdef __cplusplus
extern "C" {
#endif

void OthertoCharCpy(int BytesCnt,void * pTarget,void * pSource,int dataType); // 其它类型 数据 转换到 字符 型 拷贝
void ChartoOtherCpy(int BytesCnt,void * pTarget,void * pSource,int dataType); //  字符 转换到 其它类型数据  拷贝


/* declaration of CO_Data type let us include all necessary headers
 struct struct_CO_Data can then be defined later
 */
typedef struct struct_CO_Data CO_Data;

#include "applicfg.h"
#include "def.h"
#include "can.h"
#include "objdictdef.h"
#include "objacces.h"
#include "sdo.h"
#include "pdo.h"
#include "states.h"
#include "lifegrd.h"
#include "sync.h"
#include "nmtSlave.h"
#include "nmtMaster.h"
#include "emcy.h"
#ifdef CO_ENABLE_LSS
#include "lss.h"
#endif

/**
 * @ingroup od
 * @brief This structure contains all necessary informations to define a CANOpen node 
 */
struct struct_CO_Data {
	/* Object dictionary */
	UNS8 *bDeviceNodeId;
	const indextable *objdict;
	s_PDO_status *PDO_status;  //  发送 PDO 用.  保存 时钟号,  只用于 删除 超时 警报 时钟 
	TIMER_HANDLE *RxPDO_EventTimers; // 用于 删除 超时 警报 时钟 
	void (*RxPDO_EventTimers_Handler)(CO_Data*, UNS32); //RxPDO 超时后 的回调函数
	TIMER_HANDLE sendTimer;			// 发送超时 用 
	const quick_index *firstIndex;
	const quick_index *lastIndex;
	const UNS16 *ObjdictSize;
	const UNS8 *iam_a_slave;
	valueRangeTest_t valueRangeTest;
	
	/* SDO */
	s_transfer transfers[SDO_MAX_SIMULTANEOUS_TRANSFERS];
	/* s_sdo_parameter *sdo_parameters; */

	/* State machine */
	e_nodeState nodeState;
	s_state_communication CurrentCommunicationState;
	initialisation_t initialisation;
	preOperational_t preOperational;
	operational_t operational;
	stopped_t stopped;
     void (*NMT_Slave_Node_Reset_Callback)(CO_Data*);
     void (*NMT_Slave_Communications_Reset_Callback)(CO_Data*);
     
	/* NMT-heartbeat */
	UNS8 *ConsumerHeartbeatCount;
	UNS32 *ConsumerHeartbeatEntries;
	TIMER_HANDLE *ConsumerHeartBeatTimers;
	UNS16 *ProducerHeartBeatTime;
	TIMER_HANDLE ProducerHeartBeatTimer;
	heartbeatError_t heartbeatError;
	
	e_nodeState NMTable[NMT_MAX_NODE_ID]; 
	UNS8		NMTNodeIniStep[NMT_MAX_NODE_ID];	// 初始化步骤 

	/* NMT-nodeguarding */
	TIMER_HANDLE GuardTimeTimer;
	TIMER_HANDLE LifeTimeTimer;
	nodeguardError_t nodeguardError;
	UNS16 *GuardTime;
	UNS8 *LifeTimeFactor;
	UNS8 nodeGuardStatus[NMT_MAX_NODE_ID];

	/* SYNC */
	TIMER_HANDLE syncTimer;
	UNS32 *COB_ID_Sync;
	UNS32 *Sync_Cycle_Period;
	/*UNS32 *Sync_window_length;;*/
	post_sync_t post_sync;
	post_TPDO_t post_TPDO;
	post_SlaveBootup_t post_SlaveBootup;
    post_SlaveStateChange_t post_SlaveStateChange;
	
	/* General */
	UNS8 toggle;
	CAN_PORT canHandle;	
	scanIndexOD_t scanIndexOD;
	storeODSubIndex_t storeODSubIndex; 
	
	/* DCF concise */
    const indextable* dcf_odentry;
	UNS8* dcf_cursor;
	UNS32 dcf_entries_count;
	UNS8 dcf_status;
    UNS32 dcf_size;
    UNS8* dcf_data;
	
	/* EMCY */
	e_errorState error_state;
	UNS8 error_history_size;
	UNS8* error_number;
	UNS32* error_first_element;
	UNS8* error_register;
    UNS32* error_cobid;
	s_errors error_data[EMCY_MAX_ERRORS];
	post_emcy_t post_emcy;
	
#ifdef CO_ENABLE_LSS
	/* LSS */
	lss_transfer_t lss_transfer;
	lss_StoreConfiguration_t lss_StoreConfiguration;
#endif	
};

#define NMTable_Initializer Unknown_state,
#define nodeGuardStatus_Initializer 0x00,

//#warn "SDO_DYNAMIC_BUFFER_ALLOCATION 已删除 , 2018.7.16"

#define s_transfer_Initializer {\
		0,          /* nodeId */\
		0,          /* wohami */\
		SDO_RESET,  /* state */\
		0,          /* toggle */\
		0,          /* abortCode */\
		0,          /* index */\
		0,          /* subIndex */\
		0,          /* count */\
		0,          /* offset */\
		{0},        /* data (static use, so that all the table is initialize at 0)*/\
		0,          /* peerCRCsupport */\
		0,          /* blksize */\
		0,          /* ackseq */\
		0,          /* objsize */\
		0,          /* lastblockoffset */\
		0,          /* seqno */\
		0,          /* endfield */\
		RXSTEP_INIT,/* rxstep */\
		{0},        /* tmpData */\
		0,          /*  */\
		-1,         /*  */\
		NULL        /*  */\
	  },


#define ERROR_DATA_INITIALIZER \
	{\
	0, /* errCode */\
	0, /* errRegMask */\
	0 /* active */\
	},
	
#ifdef CO_ENABLE_LSS

#ifdef CO_ENABLE_LSS_FS	
	#define lss_fs_Initializer \
		,0,						/* IDNumber */\
  		128, 					/* BitChecked */\
  		0,						/* LSSSub */\
  		0, 						/* LSSNext */\
  		0, 						/* LSSPos */\
  		LSS_FS_RESET,			/* FastScan_SM */\
  		-1,						/* timerFS */\
  		{{0,0,0,0},{0,0,0,0}}   /* lss_fs_transfer */
	#else
	#define lss_fs_Initializer
	#endif		

	#define lss_Initializer {\
		LSS_RESET,  			/* state */\
		0,						/* command */\
		LSS_WAITING_MODE, 		/* mode */\
		0,						/* dat1 */\
		0,						/* dat2 */\
		0,          			/* NodeID */\
		0,          			/* addr_sel_match */\
		0,          			/* addr_ident_match */\
		"none",         		/* BaudRate */\
		0,          			/* SwitchDelay */\
		SDELAY_OFF,   			/* SwitchDelayState */\
		NULL,					/* canHandle_t */\
		-1,						/* TimerMSG */\
		-1,          			/* TimerSDELAY */\
		NULL,        			/* Callback */\
		0						/* LSSanswer */\
		lss_fs_Initializer		/*FastScan service initialization */\
	  },\
	  NULL 	/* _lss_StoreConfiguration*/
#else
#define lss_Initializer
#endif


/* A macro to initialize the data in client app.*/
/* CO_Data structure */
#define CANOPEN_NODE_DATA_INITIALIZER(NODE_PREFIX) {\
	/* Object dictionary*/\
	& NODE_PREFIX ## _bDeviceNodeId,     /* bDeviceNodeId */\
	NODE_PREFIX ## _objdict,             /* objdict  */\
	NODE_PREFIX ## _PDO_status,          /* PDO_status */\
	NULL,                                /* RPDO 无接收超时, RxPDO_EventTimers */\
	_RxPDO_EventTimers_Handler,          /* RxPDO_EventTimers_Handler */\
	TIMER_NONE, 						 /* sendTimer */\
	& NODE_PREFIX ## _firstIndex,        /* firstIndex */\
	& NODE_PREFIX ## _lastIndex,         /* lastIndex */\
	& NODE_PREFIX ## _ObjdictSize,       /* ObjdictSize */\
	& NODE_PREFIX ## _iam_a_slave,       /* iam_a_slave */\
	NODE_PREFIX ## _valueRangeTest,      /* valueRangeTest */\
	\
	/* SDO, structure s_transfer */\
	{\
          REPEAT_SDO_MAX_SIMULTANEOUS_TRANSFERS_TIMES(s_transfer_Initializer)/* transfers[SDO_MAX_SIMULTANEOUS_TRANSFERS] */\
	},\
	\
	/* State machine*/\
	Unknown_state,      /* nodeState */\
	/* structure s_state_communication */\
	{\
		0,          /* csBoot_Up */\
		0,          /* csSDO */\
		0,          /* csEmergency */\
		0,          /* csSYNC */\
		0,          /* csHeartbeat */\
		0,           /* csPDO */\
		0           /* csLSS */\
	},\
	_initialisation,     /* initialisation */\
	_preOperational,     /* preOperational */\
	_operational,        /* operational */\
	_stopped,            /* stopped */\
	NULL,                /* NMT node reset callback */\
	NULL,                /* NMT communications reset callback */\
	\
	/* NMT-heartbeat */\
	& NODE_PREFIX ## _highestSubIndex_obj1016, /* ConsumerHeartbeatCount */\
	NODE_PREFIX ## _obj1016,                   /* ConsumerHeartbeatEntries */\
	NODE_PREFIX ## _heartBeatTimers,           /* ConsumerHeartBeatTimers  */\
	& NODE_PREFIX ## _obj1017,                 /* ProducerHeartBeatTime */\
	TIMER_NONE,                                /* ProducerHeartBeatTimer */\
	_heartbeatError,           /* heartbeatError */\
	\
	{REPEAT_NMT_MAX_NODE_ID_TIMES(NMTable_Initializer)},/* NMTable[128], 心跳 状态 */\
    {REPEAT_NMT_MAX_NODE_ID_TIMES(0)},/* NMTNodeIniStep, is  well initialized at "Unknown_state". Is it ok ? (FD)*/\
	\
	/* NMT-nodeguarding */\
	TIMER_NONE,                                /* GuardTimeTimer */\
	TIMER_NONE,                                /* LifeTimeTimer */\
	_nodeguardError,           /* nodeguardError */\
	& NODE_PREFIX ## _obj100C,                 /* GuardTime */\
	& NODE_PREFIX ## _obj100D,                 /* LifeTimeFactor */\
	{REPEAT_NMT_MAX_NODE_ID_TIMES(nodeGuardStatus_Initializer)},/* nodeGuardStatus[128], 节点 状态 */\
	\
	/* SYNC */\
	TIMER_NONE,                                /* syncTimer */\
	& NODE_PREFIX ## _obj1005,                 /* COB_ID_Sync */\
	& NODE_PREFIX ## _obj1006,                 /* Sync_Cycle_Period */\
	/*& NODE_PREFIX ## _obj1007, */            /* Sync_window_length */\
	_post_sync,                 /* post_sync */\
	_post_TPDO,                 /* post_TPDO */\
	_post_SlaveBootup,			/* post_SlaveBootup */\
    _post_SlaveStateChange,		/* post_SlaveStateChange */\
	\
	/* General */\
	0,                                         /* toggle */\
	NULL,                   /* canSend */\
	NODE_PREFIX ## _scanIndexOD,                /* scanIndexOD */\
	_storeODSubIndex,                /* storeODSubIndex */\
    /* DCF concise */\
    NULL,       /*dcf_odentry*/\
	NULL,		/*dcf_cursor*/\
	1,		/*dcf_entries_count*/\
	0,		/* dcf_status*/\
    0,      /* dcf_size */\
    NULL,   /* dcf_data */\
	\
	/* EMCY */\
	Error_free,                      /* error_state */\
	sizeof(NODE_PREFIX ## _obj1003) / sizeof(NODE_PREFIX ## _obj1003[0]),      /* error_history_size */\
	& NODE_PREFIX ## _highestSubIndex_obj1003,    /* error_number */\
	& NODE_PREFIX ## _obj1003[0],    /* error_first_element */\
	& NODE_PREFIX ## _obj1001,       /* error_register */\
    & NODE_PREFIX ## _obj1014,       /* error_cobid */\
	/* error_data: structure s_errors */\
	{\
	REPEAT_EMCY_MAX_ERRORS_TIMES(ERROR_DATA_INITIALIZER)\
	},\
	_post_emcy,              /* post_emcy */\
	/* LSS */\
	lss_Initializer\
}
// CANOPEN_NODE_DATA_INITIALIZER_VAR Createed by wuyj 2018.07.18
#define CANOPEN_NODE_DATA_INITIALIZER_VAR(VAR,NODE_PREFIX) do{\
	/* Object dictionary*/\
	VAR.bDeviceNodeId 	= & NODE_PREFIX ## _bDeviceNodeId;     /* bDeviceNodeId */\
	VAR.objdict 		= NODE_PREFIX ## _objdict;             /* objdict  */\
	VAR.PDO_status 		= NODE_PREFIX ## _PDO_status;          /* PDO_status */\
	VAR.RxPDO_EventTimers = NULL;                              /* RPDO 无接收超时, RxPDO_EventTimers */\
	VAR.RxPDO_EventTimers_Handler = _RxPDO_EventTimers_Handler; /* RxPDO_EventTimers_Handler */\
	VAR.sendTimer		= TIMER_NONE;						   /* sendTimer 发送超时 */ \
	VAR.firstIndex 		= & NODE_PREFIX ## _firstIndex;        /* firstIndex 		*/\
	VAR.lastIndex 		= & NODE_PREFIX ## _lastIndex;         /* lastIndex 		*/\
	VAR.ObjdictSize 	= & NODE_PREFIX ## _ObjdictSize;       /* ObjdictSize 	*/\
	VAR.iam_a_slave 	= & NODE_PREFIX ## _iam_a_slave;       /* iam_a_slave 	*/\
	VAR.valueRangeTest  = NODE_PREFIX ## _valueRangeTest;      /* valueRangeTest 	*/\
	\
	/* SDO, structure s_transfer */\
	{\
		int i=0;\
		memset(&VAR.transfers[0],0,sizeof(s_transfer)*SDO_MAX_SIMULTANEOUS_TRANSFERS);	/* 先清0 */\
		for(i=0;i<SDO_MAX_SIMULTANEOUS_TRANSFERS;i++)\
		{\
			VAR.transfers[i].state 	= SDO_RESET;  /* state 	*/\
			VAR.transfers[i].rxstep = RXSTEP_INIT;/* rxstep */\
			VAR.transfers[i].timer =	-1 ;      /* timer 报警句柄  */\
			VAR.transfers[i].Callback =	NULL   ;  /* 回调  */\
		}\
	}\
	\
	/* State machine*/\
	VAR.nodeState = Unknown_state;      /* nodeState */\
	/* structure s_state_communication */\
	/* csBoot_Up,csSDO,csEmergency,csSYNC,csHeartbeat,csPDO,csLSS */\
	memset(&VAR.CurrentCommunicationState,0,sizeof(s_state_communication));	/* CurrentCommunicationState 清0 */\
	\
	VAR.initialisation =	_initialisation;     /* VAR.initialisation 	*/\
	VAR.preOperational = 	_preOperational;     /* VAR.preOperational 	*/\
	VAR.operational    =	_operational;        /* VAR.operational 	*/\
	VAR.stopped 	   =	_stopped;            /* VAR.stopped 		*/\
    VAR.NMT_Slave_Node_Reset_Callback = NULL;\
    VAR.NMT_Slave_Communications_Reset_Callback = NULL;\
	\
	/* NMT-heartbeat */\
	VAR.ConsumerHeartbeatCount 	=	& NODE_PREFIX ## _highestSubIndex_obj1016; /* VAR.ConsumerHeartbeatCount 	*/\
	VAR.ConsumerHeartbeatEntries=	NODE_PREFIX ## _obj1016;                   /* VAR.ConsumerHeartbeatEntries 	*/\
	VAR.ConsumerHeartBeatTimers =	NODE_PREFIX ## _heartBeatTimers;           /* VAR.ConsumerHeartBeatTimers  	*/\
	VAR.ProducerHeartBeatTime 	=	& NODE_PREFIX ## _obj1017;                 /* VAR.ProducerHeartBeatTime 	*/\
	VAR.ProducerHeartBeatTimer 	=	TIMER_NONE;                                /* VAR.ProducerHeartBeatTimer 	*/\
	VAR.heartbeatError			=	_heartbeatError;           /* heartbeatError */\
	{/* NMTable[128], 心跳 状态, 初始为 未知状态 */\
		int i;\
		for(i=0;i<NMT_MAX_NODE_ID;i++)\
		{	\
			VAR.NMTable[i] = Unknown_state;\
			VAR.NMTNodeIniStep[i] = 0;/* Slave 初始步骤 */\
		}\
	}\
	\
	/* NMT-nodeguarding */\
	VAR.GuardTimeTimer	= 	TIMER_NONE;                               \
	VAR.LifeTimeTimer 	= 	TIMER_NONE;                               \
	VAR.nodeguardError 	=   _nodeguardError;   				/* VAR.nodeguardError */\
	VAR.GuardTime 		=	& NODE_PREFIX ## _obj100C;      /* GuardTime 	*/\
	VAR.LifeTimeFactor	=	& NODE_PREFIX ## _obj100D;      /* LifeTimeFactor */\
	{/* nodeGuardStatus[128], 节点 时间, 初始为 0 */\
		memset(&VAR.nodeGuardStatus[0],0,sizeof(UNS8)*NMT_MAX_NODE_ID);\
	}\
	\
	/* SYNC */\
	VAR.syncTimer 		=	TIMER_NONE;                          /* VAR.syncTimer 			*/\
	VAR.COB_ID_Sync 	=	& NODE_PREFIX ## _obj1005;           /* VAR.COB_ID_Sync 		*/\
	VAR.Sync_Cycle_Period =	& NODE_PREFIX ## _obj1006;           /* VAR.Sync_Cycle_Period 	*/\
	/*VAR.Sync_window_length =	& NODE_PREFIX ## _obj1007, */    /* VAR.Sync_window_length 	*/\
	VAR.post_sync 			=	_post_sync;                 /* VAR.post_sync 			*/\
	VAR.post_TPDO 			=	_post_TPDO;                 /* VAR.post_TPDO 			*/\
	VAR.post_SlaveBootup 	=	_post_SlaveBootup;			/* VAR.post_SlaveBootup 	*/\
	VAR.post_SlaveStateChange =   _post_SlaveStateChange;	/* VAR.post_SlaveStateChange */\
	\
	/* General */\
	VAR.toggle 			=	0;                                  /* VAR.toggle 			*/\
	VAR.canHandle 		=	NULL;                   			/* VAR.canHandle 			*/\
	VAR.scanIndexOD 	=	NODE_PREFIX ## _scanIndexOD;        /* VAR.scanIndexOD 		*/\
	VAR.storeODSubIndex =	_storeODSubIndex;                	/* VAR.storeODSubIndex 	*/\
    /* DCF concise */\
	VAR.dcf_odentry		=  	NULL;       /* VAR.dcf_odentry			*/\
	VAR.dcf_cursor		=	NULL;		/* VAR.dcf_cursor			*/\
	VAR.dcf_entries_count=	1;			/* VAR.dcf_entries_count 	*/\
	VAR.dcf_status		=	0;			/* VAR.dcf_status			*/\
	VAR.dcf_size 		=    0;      	/* VAR.dcf_size 			*/\
	VAR.dcf_data 		=   NULL;   	/* VAR.dcf_data 			*/\
	\
	/* EMCY */\
	VAR.error_state 	=	Error_free;          			/* VAR.error_state 			*/\
	VAR.error_history_size= sizeof(NODE_PREFIX ## _obj1003) / sizeof(NODE_PREFIX ## _obj1003[0]);   /* VAR.error_history_size 	*/\
	VAR.error_number 	=	& NODE_PREFIX ## _highestSubIndex_obj1003; 		/* VAR.error_number 		*/\
	VAR.error_first_element= & NODE_PREFIX ## _obj1003[0];    				/* VAR.error_first_element 	*/\
	VAR.error_register 	=	& NODE_PREFIX ## _obj1001;      				/* VAR.error_register 		*/\
	VAR.error_cobid 	=	& NODE_PREFIX ## _obj1014;       				/* VAR.error_cobid 			*/\
	/* error_data[EMCY_MAX_ERRORS] 清 0 */\
	{\
		memset(&VAR.error_data[0],0,sizeof(s_errors)*EMCY_MAX_ERRORS);/*error_data[EMCY_MAX_ERRORS] 清 0*/\
	}\
	VAR.post_emcy	= _post_emcy;              /* VAR.post_emcy */\
	/* LSS */\
	/*lss_Initializer;CO_ENABLE_LSS 中的 lss_transfer unini, if use, need ini */\
	\
}while(0)

#ifdef __cplusplus
};
#endif

#endif /* __data_h__ */


