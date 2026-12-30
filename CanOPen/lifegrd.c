/*
  This file is part of CanFestival, a library implementing CanOpen
  Stack.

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
  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307
  USA
*/

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR, µ÷ÊÔ²ÅÓÃ 

/*!
** @file   lifegrd.c
** @author Edouard TISSERANT
** @date   Mon Jun  4 17:19:24 2007
**
** @brief
**
**
*/
#include <data.h>
#include "lifegrd.h"
#include "canfestival.h"
#include "dcf.h"
#include "sysdep.h"


void ConsumerHeartbeatAlarm(CO_Data* d, UNS32 id);
void ProducerHeartbeatAlarm(CO_Data* d, UNS32 id);
UNS32 OnHearbeatProducerUpdate(CO_Data* d, const indextable * unused_indextable, UNS8 unused_bSubindex);

void GuardTimeAlarm(CO_Data* d, UNS32 id);
UNS32 OnNodeGuardUpdate(CO_Data* d, const indextable * unused_indextable, UNS8 unused_bSubindex);


e_nodeState getNodeState (CO_Data* d, UNS8 nodeId)
{
  e_nodeState networkNodeState = Unknown_state;
  #if NMT_MAX_NODE_ID>0
  if(nodeId < NMT_MAX_NODE_ID)
    networkNodeState = d->NMTable[nodeId];
  #endif
  return networkNodeState;
}

/*! 
** The Consumer Timer Callback
**
** @param d
** @param id
 * @ingroup heartbeato
**/
void ConsumerHeartbeatAlarm(CO_Data* d, UNS32 id) // ÐÄÌø ³¬Ê± Ôò Çå³¬Ê± ¾ä±ú, ¶Ï¿ªÁ¬½Ó,µ÷³ö´í»Øµ÷º¯Êý   
{
  UNS8 nodeId = (UNS8)(((d->ConsumerHeartbeatEntries[id]) & (UNS32)0x00FF0000) >> (UNS8)16);

  /* timer have been notified and is now free (non periodic)*/
  /* -> avoid deleting re-assigned timer if message is received too late*/
  d->ConsumerHeartBeatTimers[id]=TIMER_NONE; // Çå³ý Ïû·ÑÕß ÐÄÌø »Øµ÷º¯Êý ¾ä±ú 
  
  /* set node state */
  d->NMTable[nodeId] = Disconnected;  // ¶Ï¿ªÁ¬½Ó 
  /*! call heartbeat error with NodeId */
  (*d->heartbeatError)(d, nodeId); // ÏÔÊ¾ HeartbeatErr, ÒÔÇ°Îª ¿Õ º¯Êý,   µ÷ Ïû·ÑÕß ÐÄÌø ³ö´í »Øµ÷º¯Êý,   
}


void proceedNODE_GUARD(CO_Data* d, Message* m ) //  ÐÄÌø »ò ÊØ»¤(Ô¶³Ì)½ÓÊÕ,  É¾³ý ³¬Ê±, Ö´ÐÐ ³¬Ê± »Øµ÷º¯Êý,  ²»Ö§³Ö Ô¶ ³Ì,  ½ÓÊÕ 0x700+NOD_ID (½Úµã±£»¤ (Ô¶³Ì), ÐÄÌø) ºóµÄÏìÓ¦ 
{
  UNS8 nodeId = (UNS8) GET_NODE_ID((*m));

  if((m->rtr == 1) ) // ÊÕµ½  Ô¶³Ì Ö¡  ÊÇ½Úµã ÊØ»¤. ÐèÒª ·¢ËÍ Ó¦´ð node guarding request
    /*!  Notice that only the master can have sent this node guarding request    */
    {
		return;	// Ô¶³Ì Ö¡ ²»´¦Àí 
  //    /* Receiving a NMT NodeGuarding (request of the state by the master) 
  //    Only answer to the NMT NodeGuarding request,  the master is not checked (not implemented) */
  //    if (nodeId == *d->bDeviceNodeId ) // node_id ÊÇ±¾»ú ID, Ôò·¢ËÍ 
  //      {
  //        Message msg;
  //        UNS16 tmp = *d->bDeviceNodeId + 0x700;
  //        msg.cob_id = UNS16_LE(tmp);
  //        msg.len = (UNS8)0x01;
  //        msg.rtr = 0; 
  //        msg.data[0] = d->nodeState;
  //        if (d->toggle)
  //          {
  //            msg.data[0] |= 0x80 ;
  //            d->toggle = 0 ;
  //          }
  //        else
  //          d->toggle = 1 ;
  //        /* send the nodeguard response. */
  //        MSG_WAR(0x3130, "Sending NMT Nodeguard to master, state: ", d->nodeState);
  //        canSend(d->canHandle,&msg ); // proceedNODE_GUARD Ô¶³Ì Ó¦´ð ÎÞ³¬ Ê± ÉèÖÃ 
  //      }
    }
    else /* Not a request CAN, ±¾µØ Ö¡, ÆäËü½ÚµãµÄ Ó¦´ð, Ö»×ö ½ÓÊÕ³¬Ê± ¼ì²â   */
    {  /* ÐÄÌø, The state is stored on 7 bit */
      e_nodeState newNodeState = (e_nodeState) ((*m).data[0] & 0x7F); // È¡ÐÅÏ¢ µÄ½Úµã×´Ì¬ 
      MSG_WAR(0x3110, "Received NMT nodeId : ", nodeId);
      
      /* Record node response for node guarding service */
	  // »Ö¸´ ½Úµã ÊÙÃü 
      d->nodeGuardStatus[nodeId] = *d->LifeTimeFactor; // »Ö¸´ ½Úµã ÊÙÃü .
       
       /* the slave's state receievd is stored in the NMTable ,×´Ì¬²»Í¬ Ôò±£´æ ½ÚµãÐÂ×´Ì¬*/
      if (d->NMTable[nodeId] != newNodeState) // ±£´æ ÐÂ ×´Ì¬ µ½ NMTable 
      {
        (*d->post_SlaveStateChange)(d, nodeId, newNodeState); // ×´Ì¬ÇÐ»»ÏÔÊ¾, ÒÔÇ°Îª ¿Õº¯Êý 
        d->NMTable[nodeId] = newNodeState; // ±£´æ µ½½Úµã ×´Ì¬ ÁÐ±í ÖÐ 
		if(d->NMTable[nodeId] == Pre_operational &&  d->NMTNodeIniStep[nodeId] == 0x30) // ÒÑÅäÖÃÍê³É , µ«Î´³É¹¦ 
		{ // ÖØÅäÖÃ 
			  d->NMTNodeIniStep[nodeId] = 26;	// ³õÊ¼²½Öè ´Ó 0 ²½¿ªÊ¼. 
			  (*d->post_SlaveBootup)(d, nodeId); // SlaveBootup,Æô¶¯ÅäÖÃ ,¼ì²â ÊÇ·ñÓÐÐÂ½Úµã, »ò nodeId ³åÍ», ¿Õº¯Êý 
		}
      }

      /* ½Úµã ÔÚ³õÊ¼ Ì¬ Ôòµ÷ÓÃ post_SlaveBootup »Øµ÷ º¯Êý,¼ì²â ÊÇ·ñÓÐ nodeId ³åÍ», Boot-Up frame reception */
      if ( d->NMTable[nodeId] == Initialisation) // Æô¶¯Ê±Ö»ÓÐÒ»´Î, BootUp  ½Úµã ÔÚ³õÊ¼ Ì¬ Ôòµ÷ÓÃ post_SlaveBootup »Øµ÷ º¯Êý  
      {
          /* The device send the boot-up message (Initialisation) to indicate the master that it is entered in  pre_operational mode   */
          //ssprintf("\n 0x3100,Bootup%hX ",nodeId);
          //MSG_WAR(0x3100, "The NMT is a bootup from node : ", nodeId);
          /* call post SlaveBootup with NodeId */
		  d->NMTNodeIniStep[nodeId] = 0;	// ³õÊ¼²½Öè ´Ó 0 ²½¿ªÊ¼. 
		  (*d->post_SlaveBootup)(d, nodeId); // SlaveBootup,Æô¶¯ÅäÖÃ ,¼ì²â ÊÇ·ñÓÐÐÂ½Úµã, »ò nodeId ³åÍ», ¿Õº¯Êý 
      }
	   // ²éÕÒ ¸Ã·¢ËÍÕß ÐÄÌø ³¬Ê±Ê±¼ä ¿ÉÒÔÉèÎª 3s, ²¢¶Ô ÖØÉè ³¬Ê± ¾¯±¨ 
      if( d->NMTable[nodeId] != Unknown_state )  // ½Úµã·Ç Î´ÖªÌ¬ , Ïû·Ñ ÐÄÌø 
      {
        UNS8 index, ConsumerHeartBeat_nodeId ;
        for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ ) 
          { // nodeId Îª½ÓÊÕµÄ Id
            ConsumerHeartBeat_nodeId = (UNS8)( ((d->ConsumerHeartbeatEntries[index]) & (UNS32)0x00FF0000) >> (UNS8)16 ); // È¡Ïû·Ñ ½Úµã
            if ( nodeId == ConsumerHeartBeat_nodeId ) // Óë ½Úµã Í¬ , Çå³¬Ê± 
              {
                TIMEVAL time = ( (d->ConsumerHeartbeatEntries[index]) & (UNS32)0x0000FFFF ) ; // ÖØÉè³¬Ê± Ê±¼ä
                /* Renew alarm for next heartbeat. */
                DelAlarm(d->ConsumerHeartBeatTimers[index],d->canHandle ); // d->ConsumerHeartBeatTimers[index] Ê±ÖÓÐòºÅ 
                d->ConsumerHeartBeatTimers[index] = SetAlarm(d, index, &ConsumerHeartbeatAlarm, MS_TO_TIMEVAL(time), 0); // ÉèÖÃ µ¥´Î ConsumerHeartbeatAlarm ±¨¾¯, Ê±¼ä, µ¥´Î 
              }
          }
      }
    }
}

/*! The Producer Timer Callback
**
**
** @param d
** @param id
 * @ingroup heartbeato
**/
void ProducerHeartbeatAlarm(CO_Data* d, UNS32 id) // ·¢ËÍ ÐÄÌø, ÓÐÊ±¼ä ¼ä¸ô Ôò  ·¢ ËÍ ÐÄÌø 
{
  if(*d->ProducerHeartBeatTime) // Éú²ú ÐÄÌø,  Ê±¼ä ²»Îª 0 ,  Ôò  ·¢ ËÍ ÐÄÌø 
    {
      Message msg;
      /* Time expired, the heartbeat must be sent immediately
      ** generate the correct node-id: this is done by the offset 1792
      ** (decimal) and additionaly
      ** the node-id of this device.
      */
      UNS16 tmp = *d->bDeviceNodeId + 0x700; // 0x0E, NODE_GUARD, Éú²úÕß·¢ËÍ 
      msg.cob_id = UNS16_LE(tmp);
      msg.len = (UNS8)0x01;
      msg.rtr = 0;
      msg.data[0] = d->nodeState; /* No toggle for heartbeat !*/
//	  msg.timevalue = 0;	// ÎÞ·¢ËÍ³¬Ê± 
      /* send the heartbeat */
      MSG_WAR(0x3130, " Producing heartbeat: ", d->nodeState);
      canSend(d->canHandle,&msg );  // ProducerHeartbeatAlarm , ·¢ËÍ Heartbeat

    }else{
      d->ProducerHeartBeatTimer = DelAlarm(d->ProducerHeartBeatTimer,d->canHandle); // ·µ»Ø -1; TIMER_NONE
    }
}

/**
 * @brief The guardTime - Timer Callback.
 * 
 * This function is called every GuardTime (OD 0x100C) ms <br>
 * On every call, a NodeGuard-Request is sent to all nodes which have a
 * node-state not equal to "Unknown" (according to NMTable). If the node has
 * not responded within the lifetime, the nodeguardError function is called and
 * the status of this node is set to "Disconnected"
 *
 * @param d 	Pointer on a CAN object data structure 
 * @param id
 * @ingroup nodeguardo
 */
//void GuardTimeAlarm(CO_Data* d, UNS32 id) //²»²ÉÓÃ,  ½Úµã±£»¤, Ò»°ã²»Ã 
//{
//  if (*d->GuardTime)  // ½Úµã ÊØ»¤ Ê±¼ä ²»Îª 0
//  {
//    UNS8 i;
//
//    MSG_WAR(0x00, "Producing nodeguard-requests: ", 0);
//    for (i = 0; i < NMT_MAX_NODE_ID; i++) 
//    {
//      /*Send node guard request to all nodes except this node, if the  node state is not "Unknown_state"  */
//      if (d->NMTable[i] != Unknown_state && i != *d->bDeviceNodeId)  /* ·Ç ±¾Éí ½ÚµãµØÖ· */
//	  {
//        /* Check if the node has confirmed the guarding request within the LifeTime  (GuardTime * LifeTimeFactor)*/
//        if (d->nodeGuardStatus[i] <= 0) // Ê±¼äÒò×Ó <=0 , Ôòµ÷ÓÃ ³ö´í»Ø µ÷º¯Êý nodeguardError()
//        { 
//          MSG_WAR(0x00, "Node Guard alarm for nodeId : ", i);
//          // Call error-callback function
//          if (*d->nodeguardError) // ³ö´í »Øµ÷º¯Êý 
//            (*d->nodeguardError)(d, i); //  Îª ¿Õº¯Êý 
//
//          // Mark node as disconnected
//          d->NMTable[i] = Disconnected; // ÍøÂç ×´Ì¬ ÉèÎª  ¶Ï¿ªÁ¬½Ó 
//        }
//
//        d->nodeGuardStatus[i]--; // ÊÙÃü ¼õ 1 
//        masterSendNMTnodeguard(d, i); // ÔÙ´Î ·¢ËÍ Ô¶³Ì , ·¢ËÍ ½Úµã±£»¤ 
//
//      }
//    }
//  }
//  else // ±¾½Úµã Ôò²»·¢ËÍ nodeguard
//  {
//    d->GuardTimeTimer = DelAlarm(d->GuardTimeTimer,d->canHandle);
//  }
//
//
//
//}

/**
 * This function is called, if index 0x100C or 0x100D is updated to
 * restart the node-guarding service with the new parameters
 *
 * @param d 	Pointer on a CAN object data structure 
 * @param unused_indextable
 * @param unused_bSubindex
 * @ingroup nodeguardo
 */
//UNS32 OnNodeGuardUpdate(CO_Data* d, const indextable * unused_indextable, UNS8 unused_bSubindex)
//{
//  nodeguardStop(d);
//  nodeguardInit(d);
//  return 0;
//}


/*! This is called when Index 0x1017 is updated.
**
**
** @param d
** @param unused_indextable
** @param unused_bSubindex
**
** @return
 * @ingroup heartbeato
**/
UNS32 OnHeartbeatProducerUpdate(CO_Data* d, const indextable * unused_indextable, UNS8 unused_bSubindex)
{
  heartbeatStop(d); // Í£Ö¹ ÐÄÌø 
  heartbeatInit(d); // ÐÄÌø³õÊ¼»¯ 
  return 0;
}

void heartbeatInit(CO_Data* d) // ÐÄÌø³õÊ¼»¯ 
{

  UNS8 index; /* Index to scan the table of heartbeat consumers */
  RegisterSetODentryCallBack(d, 0x1017, 0x00, &OnHeartbeatProducerUpdate); /* ÉèÉú²úÕßÐÄÌø»Øµ÷º¯Êý,  ÉèÖÃ 1017 »Øµ÷º¯Êý , heartbeat time,Éú²úÕß ÐÄÌøÊ±¼ä ¼ä¸ô */

  d->toggle = 0;

  for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ ) // Ïû·Ñ Õß ÐÄÌø ³¬Ê± ³õÊ¼»¯ 
    {
      TIMEVAL time = (UNS16) ( (d->ConsumerHeartbeatEntries[index]) & (UNS32)0x0000FFFF ) ;
      if ( time ) // ÓÐÊ±¼ä ÔòÉè³¬Ê± 
        {
          d->ConsumerHeartBeatTimers[index] = SetAlarm(d, index, &ConsumerHeartbeatAlarm, MS_TO_TIMEVAL(time), 0);// ÉèÖÃ µ¥´Î ConsumerHeartbeatAlarm ±¨¾¯ , Ê±¼ä, µ¥´Î 
        }
    }

  if ( *d->ProducerHeartBeatTime ) // ÉèÖÃ ÐÄÌøÖÜÆÚ, Éú²ú ÐÄÌø   
    {
      TIMEVAL time = *d->ProducerHeartBeatTime;
      d->ProducerHeartBeatTimer = SetAlarm(d, 0, &ProducerHeartbeatAlarm, MS_TO_TIMEVAL(time), MS_TO_TIMEVAL(time));// ÉèÖÃ Ñ­»· ProducerHeartbeatAlarm ±¨¾¯ , Ê±¼ä, Ñ­»·  
    }
}


//void nodeguardInit(CO_Data* d) // ÊÙÃü ÊØ»¤ 
//{
//
//  RegisterSetODentryCallBack(d, 0x100C, 0x00, &OnNodeGuardUpdate); /* ÉèÖÃ( ×¢²á) »Øµ÷º¯Êý , Guard time, ÊØ»¤Ê±¼ä */
//  RegisterSetODentryCallBack(d, 0x100D, 0x00, &OnNodeGuardUpdate); /* ÉèÖÃ( ×¢²á) »Øµ÷º¯Êý , Life time factor, ÊÙÃüÒò×Ó*/
//
//  if (*d->GuardTime && *d->LifeTimeFactor)  // ÊØ»¤Ê±¼ä GuardTime* ÊØ»¤Òò×Ó LifeTimeFactor = Éú´æÖÜÆÚ 
//  {
//    UNS8 i;
//
//    TIMEVAL time = *d->GuardTime;
//    d->GuardTimeTimer = SetAlarm(d, 0, &GuardTimeAlarm, MS_TO_TIMEVAL(time), MS_TO_TIMEVAL(time));// ÉèÖÃ ÖÜÆÚ GuardTimeAlarm ±¨¾¯ , Ê±¼ä, Ñ­»· 
//    MSG_WAR(0x0, "GuardTime: ", time);
//
//    for (i = 0; i < NMT_MAX_NODE_ID; i++)  // ³õÊ¼ 128 ¸ö½Úµã µÄÊÙÃü (Ê±¼äÒò×Ó) 
//    {
//      /** Set initial value for the nodes */
//      if (d->NMTable[i] != Unknown_state && i != *d->bDeviceNodeId) 
//      { 
//        d->nodeGuardStatus[i] = *d->LifeTimeFactor; // ±£´æÉúÃü Ê±¼ä Òò×Ó 
//      }
//    }
//
//    MSG_WAR(0x0, "Timer for node-guarding startet", 0);
//  }
//
//}

void heartbeatStop(CO_Data* d)
{
  UNS8 index;
  for( index = (UNS8)0x00; index < *d->ConsumerHeartbeatCount; index++ )
    {
      d->ConsumerHeartBeatTimers[index] = DelAlarm(d->ConsumerHeartBeatTimers[index],d->canHandle);
    }

  d->ProducerHeartBeatTimer = DelAlarm(d->ProducerHeartBeatTimer,d->canHandle);
}

void nodeguardStop(CO_Data* d)
{
  d->GuardTimeTimer = DelAlarm(d->GuardTimeTimer,d->canHandle);
}


void lifeGuardInit(CO_Data* d) //  Ô¤²Ù×÷Ê±»áµ÷ÓÃ   
{
  heartbeatInit(d); // Æô¶¯ ÐÄÌø 
  //nodeguardInit(d);	// Æô¶¯ ½Úµã±£»¤ (ÊÙÃü ±£»¤²»ÐèÒª )  
}


void lifeGuardStop(CO_Data* d)
{
  heartbeatStop(d);
  nodeguardStop(d);
}


void _heartbeatError(CO_Data* d, UNS8 heartbeatID){} //heartbeatError ¿Õº¯Êý 
void Cana_heartbeatError(CO_Data* d, UNS8 heartbeatID){} //CanaheartbeatError ¿Õº¯Êý 
void _post_SlaveBootup(CO_Data* d, UNS8 SlaveID){}   // post_SlaveBootup  ¿Õº¯Êý 
void _post_SlaveStateChange(CO_Data* d, UNS8 nodeId, e_nodeState newNodeState){} //post_SlaveStateChange  ¿Õº¯Êý 
void _nodeguardError(CO_Data* d, UNS8 id){} //nodeguardError  ¿Õº¯Êý 

