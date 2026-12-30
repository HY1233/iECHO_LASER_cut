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

#define DEBUG_ERR_CONSOLE_ON  // ÐèÒª,  MSG_ERR ´óÁ¿ ÒýÓÃ 
//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR µ÷ÊÔÊ± ²ÅÊ¹ÓÃ 

//#include <stdlib.h>
//#include <string.h> /* ÐèÓÃ ÄÚ´æ¿½±´ Óë ×Ö·û¿½±´ */

#include "pdo.h"
#include "objacces.h"
#include "canfestival.h"
#include "sysdep.h"

/*!
** @file   pdo.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 09:32:32 2007
**
** @brief
**
**
*/

/*!
**
**
** @param d
** @param TPDO_com TPDO communication parameters OD entry
** @param TPDO_map TPDO mapping parameters OD entry
**
** @return
**/

UNS8 buildPDO (CO_Data * d, UNS8 numPdo, Message * pdo) // ³¬³ö 8bytes µÄ»áÎÞÐ§ , Ê¹ÓÃ ¶ÔÏó×Öµä Ìî³ä 
{
  const indextable *TPDO_com = d->objdict + d->firstIndex->PDO_TRS + numPdo; 	// Í¨ÐÅ ²ÎÊý 
  const indextable *TPDO_map = d->objdict + d->firstIndex->PDO_TRS_MAP + numPdo;// Ó°Éä ²ÎÊý 

  UNS8 prp_j = 0x00;
  UNS32 offset = 0x00000000;
  const UNS8 *pMappingCount = (UNS8 *) TPDO_map->pSubindex[0].pObject; // Ó¦ÓÃ²ÎÊý ¸öÊý 
	// È¡ cob_id ÌîÈë pdo, ³õÖµÓÉ setNodeId ÊµÏÖ 
  pdo->cob_id = (UNS16) UNS16_LE(*(UNS32*)TPDO_com->pSubindex[1].pObject & 0x7FF); // ÌîÈë cob_id
  pdo->rtr = NOT_A_REQUEST; // ÌîÈë rtr , ·ÇÔ¶³Ì 

  MSG_WAR (0x3009, "  PDO CobId is : ", *(UNS32 *) TPDO_com->pSubindex[1].pObject);
  MSG_WAR (0x300D, "  Number of objects mapped : ", *pMappingCount);

  do
    {
      UNS8 dataType;            /* Unused */
      UNS8 tmp[] = { 0, 0, 0, 0, 0, 0, 0, 0 };  /* temporary space to hold bits */

      /* pointer fo the var which holds the mapping parameter of an mapping entry  */
      UNS32 *pMappingParameter =  (UNS32 *) TPDO_map->pSubindex[prp_j + 1].pObject;  // È¡Ó°Éä ¶ÔÏó 
      UNS16 index = (UNS16) ((*pMappingParameter) >> 16);  // ¸ß 16bits Ö÷Ë÷Òý, ÖÐ 8 Î»---×ÓË÷Òý
      UNS32 Size = (UNS32) (*pMappingParameter & (UNS32) 0x000000FF);     /* µÍ8 Î»--- ³¤¶È  , Size in bits */

      /* get variable only if Size != 0 and Size is lower than remaining bits in the PDO */
      if (Size && ((offset + Size) <= 64)) // ×î¶à 64 bits , ³¬³ö ÔòºöÂÔ 
        {
          UNS32 ByteSize = 1 + ((Size - 1) >> 3);        /* ÆÚ´ý×Ö½ÚÊý,getODentryÓÃ,   bit »¯Îª×Ö½ÚÊý, 1->8 => 1 ; 9->16 => 2, ... */
          UNS8 subIndex = (UNS8) (((*pMappingParameter) >> (UNS8) 8) & (UNS32) 0x000000FF); // È¡ ×ÓË÷Òý 

          MSG_WAR (0x300F, "  got mapping parameter : ", *pMappingParameter);
          MSG_WAR (0x3050, "    at index : ", TPDO_map->index);
          MSG_WAR (0x3051, "    sub-index : ", prp_j + 1);
			/*  read from object,µ½ tmp ÖÐ , ByteSize ÎªÆÚ´ý ×Ö½ÚÊý, dataTypeÎª ÀàÐÍ, Èô·µ»Ø OD_SUCCESSFUL Ôò³É¹¦ */
          if (getODentry (d, index, subIndex, tmp, &ByteSize, &dataType, 0/* È¨ÏÞ 0=RW */) !=    OD_SUCCESSFUL)
            {  // È¡Öµ Î´³É¹¦ Ôò·µ»Ø 
              MSG_ERR (0x1013, " Couldn't find mapped variable at index-subindex-size : ",(UNS32) (*pMappingParameter));
              return 0xFF;
            }
          /* copy bit per bit in little endian */
		  /* ½« tmp µÄÖµ °´Î» ¿½±´ µ½ pdo->data ÖÐ */
          CopyBits ((UNS8) Size, ((UNS8 *) tmp), 0, 0, /* bit¸öÊý,Ô´µØÖ·, Ô´ÆðÊ¼Î», Ð¡¶Ë·½Ê½; Ä¿±êµØÖ· */
                    (UNS8 *) & pdo->data[offset >> 3], (UNS8)(offset % 8), 0); //offset bit Î»×ÜÊý, >>3 »¯Îª×Ö½ÚÊý, offset ÆðÊ¼ =0

          offset += Size;
        }
      prp_j++;
    }
  while (prp_j < *pMappingCount);

  pdo->len = (UNS8)(1 + ((offset - 1) >> 3)); //offset ÓÉ bit »¯Îª×Ö½Ú Öµ 

  MSG_WAR (0x3015, "  End scan mapped variable", 0);

  return 0;
}

/*!
**
**
** @param d
** @param cobId
**
** @return
**/
UNS8
sendPDOrequest (CO_Data * d, UNS16 RPDOIndex)
{
  UNS16 *pwCobId;
  UNS16 offset = d->firstIndex->PDO_RCV;
  UNS16 lastIndex = d->lastIndex->PDO_RCV;

  if (!d->CurrentCommunicationState.csPDO)
    {
      return 0;
    }

  /* Sending the request only if the cobid have been found on the PDO
     receive */
  /* part dictionary */

  MSG_WAR (0x3930, "sendPDOrequest RPDO Index : ", RPDOIndex);

  if (offset && RPDOIndex >= 0x1400)
    {
      offset += RPDOIndex - 0x1400;
      if (offset <= lastIndex)
        {
          /* get the CobId */
          pwCobId = d->objdict[offset].pSubindex[1].pObject;

          MSG_WAR (0x3930, "sendPDOrequest cobId is : ", *pwCobId);
          {
            Message pdo;
            pdo.cob_id = UNS16_LE(*pwCobId);
            pdo.rtr = REQUEST; // Ô¶³Ì 
            pdo.len = 0;
//			pdo.timevalue = 0;	// ÎÞ³¬Ê± 
            return canSend (d->canHandle, &pdo); // CANa Ê¹ÓÃÊ± Ðè d->canHandle=1, ·ñÔò CANb, sendPDOrequest, ·¢ËÍÔ¶³Ì PDO, ÎÞ³¬Ê±¿ØÖÆ 
          }
        }
    }
  MSG_ERR (0x1931, "sendPDOrequest : RPDO Index not found : ", RPDOIndex);
  return 0xFF;
}


/*!
**
**
** @param d
** @param m
**
** @return
**/


UNS8 proceedPDO (CO_Data * d, Message * m) // ½ÓÊÕµ½ PDO ºóµÄ´¦Àí 
{
  UNS8 numPdo;
  UNS8 numMap;                  /* Number of the mapped varable */
  UNS8 *pMappingCount = NULL;   /* count of mapped objects... */
  /* pointer to the var which is mapped to a pdo... */
  /*  void *     pMappedAppObject = NULL;   */
  /* pointer fo the var which holds the mapping parameter of an mapping entry */
  UNS32 *pMappingParameter = NULL;
  //UNS8 *pTransmissionType = NULL;       /* pointer to the transmission   type */
  UNS16 wCobId, *pwCobId = NULL;
  UNS8 Size;
  UNS8 offset;
  UNS8 status;
  UNS32 objDict;
  UNS16 offsetObjdict;
  UNS16 lastIndex;
  UNS8 nodeindex;

  status = state2; // ×´Ì¬ 2 

  MSG_WAR (0x3935, "proceedPDO, cobID : ", (UNS16_LE(m->cob_id) & 0x7ff));
  offset = 0x00;
  numPdo = 0;
  numMap = 0;
  if ((*m).rtr == NOT_A_REQUEST) // ·ÇÔ¶³Ì
  { 
      offsetObjdict = d->firstIndex->PDO_RCV; // 0x1400 , PDO ½ÓÊÕ 
      lastIndex = d->lastIndex->PDO_RCV;

      if (offsetObjdict) // Æ«ÒÆÁ¿ 
        while (offsetObjdict <= lastIndex)
        {
            switch (status)
            {
              case state2: //  ÆÁ ±Î nodeId 
                pwCobId = d->objdict[offsetObjdict].pSubindex[1].pObject;	// & 0x0700L; // cob_id Ö¸Õë 
				nodeindex = (m->cob_id & 0x3F);
				wCobId = *pwCobId & 0x0700;
                if (wCobId == (UNS16_LE(m->cob_id)&0x700) && (nodeindex>0x30 && nodeindex <= 0x3A))  //cob_id Ò»ÖÂ Ôò×ª È¡Êý state4, UNS16_LE ¶¨ÒåÎª (v) Óë½ÓÊÕµÄ cob_id Öµ ÏàµÈ
                  {
                    /* The cobId is recognized */
					nodeindex -= 0x31;	// µç»úÐòºÅ 
                    status = state4; //  ×ª×´Ì¬ 4 
                    MSG_WAR (0x3936, "cobId found at index ",  0x1400 + numPdo);
                    break;
                  }
                else
                  { // ²»Í¬ Ôò×ª ÏÂÒ»¸ö 
                    /* received cobId does not match */
                    numPdo++;
                    offsetObjdict++;
                    status = state2; // ÖØÐÂ ×ª×´Ì¬ 2 
                    break;
                  }
				// È¡Êý , ÐèÓ°Éä ²ÎÊý 
              case state4:     /* È¡Êý ²¢·µ»Ø ,  Get Mapped Objects Number  */
                /* The cobId of the message received has been found in the dictionnary. */
                offsetObjdict = d->firstIndex->PDO_RCV_MAP;  // È¡ Ó°Éä µØÖ·ÁË 
                lastIndex = d->lastIndex->PDO_RCV_MAP;
				/* È¡ Ó°Éä ¸öÊý  */ 
                pMappingCount = (UNS8 *) (d->objdict + offsetObjdict +  numPdo)->pSubindex[0].pObject; // pObject Ó°Éä¶ÔÏó, pObject[0] Öµ Îª ¶ÔÏó¸öÊý 
                numMap = (nodeindex*3);	//0; Ó°ÉäÁ¿Æ«ÒÆµØÖ· , 1 ¸ö nodeId ±£´æ 3 ¸ö 
                while (numMap < *pMappingCount) // *pMappingCount ÎªÓ°Éä×ÜÊý 
                  {
                    UNS8 tmp[] = { 0, 0, 0, 0, 0, 0, 0, 0 };
                    UNS32 ByteSize;
					// È¡Ó°Éä²ÎÊý µØÖ· 
                    pMappingParameter = (UNS32 *)(d->objdict + offsetObjdict + numPdo)->pSubindex[numMap + 1].pObject; // È¡¶ÔÏó pObject[1] µØÖ· , Öµ Îª Ó°Éä Ë÷Òý+ ×ÓË÷Òý 
                    if (pMappingParameter == NULL) // 0 ±íÊ¾ Î´ÆôÓÃ, ÎÞ Ôò·µ»Ø 
                    {
                        MSG_ERR (0x1937, "Couldn't get mapping parameter : ", numMap + 1);
                        return 0xFF;
                    }
                    /* Get the addresse of the mapped variable. */
                    /* detail of *pMappingParameter : */
                    /* The 16 hight bits contains the index, the medium 8 bits contains the subindex, */
                    /* and the lower 8 bits contains the size of the mapped variable. */
                    Size = (UNS8) (*pMappingParameter & (UNS32) 0x000000FF); // bit Î»Êý 

                    /* set variable only if Size != 0 and  Size is lower than remaining bits in the PDO */
                    if (Size && ((offset + Size) <= (m->len << 3))) // ÒÔ bits ±È½Ï , offset ÎªÒÑÈ¡Êý¾ÝÎ»
                      {
                        /*  ´Ó m ÖÐ ¸´ÖÆÊý¾Ý µ½ tmp ÖÐ ,copy bit per bit in little endian */
                        CopyBits (Size, (UNS8 *) & m->data[offset >> 3],offset % 8, 0, ((UNS8 *) tmp), 0, 0);
                        /*1->8 => 1 ; 9->16 =>2, ... */
                        ByteSize = (UNS32)(1 + ((Size - 1) >> 3)); // »¯Îª bytes 
						/*  ÉèÖÃ tmp  Öµ µ½ d ¶ÔÏó, µ÷ÓÃ ¶ÔÏó »Øµ÷º¯Êý , ²¢·µ»Ø³ö´íÂë   */
						//setODentry »áµ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º¯Êý 
                        objDict = setODentry (d, (UNS16)((*pMappingParameter) >> 16), (UNS8) (((*pMappingParameter) >> 8) & 0xFF), tmp, &ByteSize, 0); // ¿ÉÄÜ µ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º¯Êý 
                        if (objDict != OD_SUCCESSFUL) // ²»³É¹¦ÔòÏÔÊ¾³ö´íÂë , ·µ»Ø 0xFF 
                          {
                            MSG_ERR (0x1938, "error accessing to the mapped var : ", numMap + 1);
                            MSG_WAR (0x2939, "         Mapped at index : ", (*pMappingParameter) >> 16);
                            MSG_WAR (0x2940, "                subindex : ",((*pMappingParameter) >> 8) & 0xFF);
                            return 0xFF;
                          }
                        MSG_WAR (0x3942, "Variable updated by PDO cobid : ",  UNS16_LE(m->cob_id));
                        MSG_WAR (0x3943, "         Mapped at index : ", (*pMappingParameter) >> 16);
                        MSG_WAR (0x3944, "                subindex : ",((*pMappingParameter) >> 8) & 0xFF);
                        offset += Size;
                      }
                    numMap++;
                  }             /* end loop while on mapped variables */
                if (d->RxPDO_EventTimers) // ÎÞ PDO ½ÓÊÕ³¬Ê±Ê±ÖÓ,  Ö¸Õë·Ç¿Õ Ôò ´¦Àí ½ÓÊÕ³¬Ê±,  ÓÐ»Øµ÷º¯Êý ¾ä±ú 
                {
                    TIMEVAL EventTimerDuration = *(UNS16 *)d->objdict[offsetObjdict].pSubindex[5].pObject; // È¡³¬Ê±Ê±¼ä
                    if(EventTimerDuration) //ms, Ê±¼ä ²»Îª 0, ÔòÉ¾³ý ÉÏ´Î³¬Ê± ¾¯±¨, ÖØÐÂÉèÖÃ ±¾´Î±¨¾¯Ê±¼ä 
                    {
                        DelAlarm (d->RxPDO_EventTimers[numPdo],d->canHandle); // É¾³ý ±¾´Î¾¯±¨ 
                        d->RxPDO_EventTimers[numPdo] =	SetAlarm (d, numPdo, d->RxPDO_EventTimers_Handler, MS_TO_TIMEVAL (EventTimerDuration), 0); /* RxPDO ÉèÖÃ µ¥´Î RxPDO_EventTimers_Handler ±¨¾¯, Ê±¼ä, µ¥´Î */
                    }
                }
                return 0; // ·µ»Ø 0
           }      /* end switch status */
      }           /* end while */
  }               /* end if Donnees , RTR = 0*/
  // Ô¶³Ì PDO ÔÝÊ± ²»Ö§³Ö 
  //else if ((*m).rtr == REQUEST) // Ô¶³Ì PDO , ¼ì²âÊÇ·ñ ÐèÓ¦´ð ·¢ËÍ 
  //      /* Ô¶³Ì, end if Requete */
  //
  return 0;
}

/*!
**
**
** @param NbBits
** @param SrcByteIndex
** @param SrcBitIndex
** @param SrcBigEndian
** @param DestByteIndex
** @param DestBitIndex
** @param DestBigEndian
**/

void CopyBits (UNS8 NbBits, UNS8 * SrcByteIndex, UNS8 SrcBitIndex, /* bit¸öÊý,Ô´µØÖ·, Ô´ÆðÊ¼Î» */
          UNS8 SrcBigEndian, UNS8 * DestByteIndex, UNS8 DestBitIndex,
          UNS8 DestBigEndian)
{
  /* This loop copy as many bits that it can each time, crossing */
  /* successively bytes */
  // boundaries from LSB to MSB.
  while (NbBits > 0)
    {
      /* Bit missalignement between src and dest */
      INTEGER8 Vect = DestBitIndex - SrcBitIndex; // È¡ bit Î»²î 

      /* We can now get src and align it to dest */
      UNS8 Aligned =
        Vect > 0 ? *SrcByteIndex << Vect : *SrcByteIndex >> -Vect; // Ô´ÄÚÈÝ ÒÆÎ» Vect Î», Óë Ä¿±êÎ» ¶ÔÆë  

      /* Compute the nb of bit we will be able to copy, ÒÔ 8bits ¼ÆËã */
      UNS8 BoudaryLimit = (Vect > 0 ? 8 - DestBitIndex : 8 - SrcBitIndex); // ¼ÆËã nByte ¿É¿½ÈëµÄ bit Êý
      UNS8 BitsToCopy = BoudaryLimit > NbBits ? NbBits : BoudaryLimit; // È¡¿½±´ µÄ bit ¸öÊý 

      /* Create a mask that will serve in: */
      UNS8 Mask = /* ¿½±´Î» Çå0 , ÆäËüÎ»ÖÃ 1  */
        ((0xff << (DestBitIndex + BitsToCopy)/* ×îµÍ DestBitIndex+BitsToCopy ¸ö bit ±äÎª 0,ÆäËüÎª 1 */) |
         (0xff >> (8 - DestBitIndex)/* ×îµÍ DestBitIndex bit ±äÎª 1, ÆäËüÎª0 */));

      /* - Filtering src */
      UNS8 Filtered = Aligned & ~Mask; /* Ô´ÆäËüÎ»Çå 0 , Ö»±£Áô ¿½±´Î» */

      /* - and erase bits where we write, preserve where we don't */
      *DestByteIndex &= Mask;  /* Ä¿±ê¿½±´Î» Çå 0  */

      /* Then write. */
      *DestByteIndex |= Filtered; /* ½«Ô´ ¿½±´µ½ Ä¿±ê ÖÐ */

      /*Compute next time cursors for src, 8bits Ò»¼ÆËã  */
      if ((SrcBitIndex += BitsToCopy) > 7)      /* cross boundary ? */
        {
          SrcBitIndex = 0;      /* First bit */
          SrcByteIndex += (SrcBigEndian ? -1 : 1);      /* Next byte */
        }


      /*Compute next time cursors for dest */
      if ((DestBitIndex += BitsToCopy) > 7)
        {
          DestBitIndex = 0;     /* First bit */
          DestByteIndex += (DestBigEndian ? -1 : 1);    /* Next byte */
        }

      /*And decrement counter. */
      NbBits -= BitsToCopy;
    }

}

static void sendPdo(CO_Data * d, UNS32 pdoNum, Message * pdo) // ·¢ËÍ PDO 
{
  /*store_as_last_message */
  d->PDO_status[pdoNum].last_message = *pdo; // ±£´æ ÉÏ´Î ÐÅÏ¢ÖÐ, Áô×öÒ»´ÎµÄ±È½Ï 
  MSG_WAR (0x396D, "sendPDO cobId :", UNS16_LE(pdo->cob_id));
  MSG_WAR (0x396E, "     Nb octets  : ", pdo->len);

  canSend (d->canHandle, pdo);  // CANa Ê¹ÓÃÊ± Ðè d->canHandle=1, ·ñÔò CANb, ÓÉ sendPdo ¿ØÖÆ ³¬Ê±  »ò SYNC ÒýÆð  
}


/*!
**
**
** @param d
**
** @return
**/


UNS8 sendPDOevent (CO_Data * d) //·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ  PDO (·ÇÍ¬²½ PDO)
{
  /* Calls _sendPDOevent specifying it is not a sync event */
  return _sendPDOevent (d, 0);  //  0--- ÊÂ¼þ »ò ÖÜÆÚ  PDO , Ìõ¼þ²»Âú×ã ²»·¢ËÍ, 0 ±íÊ¾ ·Ç Í¬²½, 1 ±íÊ¾Í¬²½ 
}


UNS8 sendOnePDOevent (CO_Data * d, UNS8 pdoNum) // ÊÂ¼þ »ò ÖÜÆÚ PDO,  ÏÈÉè ³¬Ê±ºó ÔÙ·¢ËÍ, ÊÂ¼þ ´¥·¢ 
{
  UNS16 offsetObjdict;
  Message pdo;
  if (!d->CurrentCommunicationState.csPDO || /* ²»ÔÊÐí »ò ÔÚ½ûÖ¹Ê±¼ä Ôò·µ»Ø 0 */
      (d->PDO_status[pdoNum].transmit_type_parameter & PDO_INHIBITED /*  transmit_type_parameter bit0==1 ²»·¢ËÍ */)) 
    {
      return 0;
    }

  offsetObjdict = (UNS16) (d->firstIndex->PDO_TRS + pdoNum); // È¡Í¨ÐÅ ²ÎÊý Æ«ÒÆÁ¿ 

  MSG_WAR (0x3968, "  PDO is on EVENT. Trans type : ", *((UNS8 *) d->objdict[offsetObjdict].pSubindex[2].pObject));
  
  memset(&pdo, 0, sizeof(pdo));
  if (buildPDO (d, pdoNum, &pdo)) // ´´½¨ pdo
    {
      MSG_ERR (0x3907, " Couldn't build TPDO number : ", pdoNum);  // ²»³É¹¦ Ôò·µ»Ø 0             
      return 0;
    }
  // Ê±¼äµ½ µ« PDO ÄÚÈÝÎ´±ä Ôò²»·¢·¢, Ö±½Ó·µ»Ø , ÓÉÓÚ PDOEventTimerAlarm ¶¨Ê±»á Çå cob_id, Òò´Ë ÄÚÈÝ ²»Í¬ ¶ø·¢ËÍ 
  /*Compare new and old PDO, Èô cob_id,len  data=0  ÏàµÈ Ôò ·µ»Ø  */
  if (d->PDO_status[pdoNum].last_message.cob_id == pdo.cob_id
      && d->PDO_status[pdoNum].last_message.len == pdo.len
      && memcmp(d->PDO_status[pdoNum].last_message.data, pdo.data, 8) == 0
    )
    { /* Êý¾ÝÍêÈ«ÏàÍ¬, ÎÞÐÂÊý¾Ý Ôò·µ»Ø */
      /* No changes -> go to next pdo */
      return 0;
    }
  else // Êý¾Ý ²»Í¬, Ðè PDO ´«ËÍ ,ÏÈÉè ¶¨Ê± µ÷ÓÃ »Øµ÷º¯Êý , È»ºó·¢ËÍ 
    {

      TIMEVAL EventTimerDuration;
      TIMEVAL InhibitTimerDuration;

      MSG_WAR (0x306A, "Changes TPDO number : ", pdoNum);
      /* Changes detected -> transmit message */
      EventTimerDuration = *(UNS16 *) d->objdict[offsetObjdict].pSubindex[5].pObject;   /* ¶¨Ê±´¥·¢Ê±¼ä */
      InhibitTimerDuration = *(UNS16 *) d->objdict[offsetObjdict].pSubindex[3].pObject; /* Éú²ú ½ûÖ¹ Ô¼Êø Ê±¼ä */

      /* Start both event_timer and inhibit_timer */
      if (EventTimerDuration) /* PDO ·¢ËÍ, ¶¨Ê±´¥·¢ PDO, Ôò³¬Ê±±¨¾¯  */
        {
          DelAlarm (d->PDO_status[pdoNum].event_timer,d->canHandle); // É¾³ý ±¾´Î¾¯±¨
          d->PDO_status[pdoNum].event_timer = SetAlarm (d, pdoNum, &PDOEventTimerAlarm,MS_TO_TIMEVAL (EventTimerDuration), 0);/* Éè ¶¨Ê± ·¢ËÍ  PDOEventTimerAlarm »Øµ÷º¯Êý  */
                      
        }

      if (InhibitTimerDuration) /* PDO ·¢ËÍ,  Ê±¼äÔ¼Êø µÄ PDO, ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO, ²¢ ÉèÖÃ³¬Ê± Óë »Øµ÷ º¯Êý  */
        {
          DelAlarm (d->PDO_status[pdoNum].inhibit_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨
          d->PDO_status[pdoNum].inhibit_timer = SetAlarm (d, pdoNum, &PDOInhibitTimerAlarm,  US_TO_TIMEVAL (InhibitTimerDuration * 100), 0);/* ÉèÖÃ µ¥´Î ±¨¾¯ PDOInhibitTimerAlarm, Ê±¼ä, µ¥´Î  */
          
          /* and inhibit TPDO, ½ûÖ¹ PDO */
          d->PDO_status[pdoNum].transmit_type_parameter |=   PDO_INHIBITED; // ÉèÏÞÖ¹, Ê±¼äµ½Ç° ²»ÔÙ·¢ PDO
        }

      sendPdo(d, pdoNum, &pdo); // PDO ·¢ËÍ 
    }
    return 1;
}


void PDOEventTimerAlarm (CO_Data * d, UNS32 pdoNum) /* ¶¨Ê± PDO, ÓÐµãÀàËÆ ÖÜÆÚ PDO, ÖÜÆÚÎªÍ¬Ò»Ê±ÖÓ ¶ø ¶¨Ê±Îª ÏìÓ¦ºóÔÙÉè, ·ÇÍ¬Ò»Ê±ÖÓ.   */
{
  /* This is needed to avoid deletion of re-attribuated timer */
  d->PDO_status[pdoNum].event_timer = TIMER_NONE; /* -1, 255*/
  /* force emission of PDO by artificially changing last emitted */
  d->PDO_status[pdoNum].last_message.cob_id = 0; // ²»ÉèÎª 0 , sendOnePDOevent ¿ÉÄÜ ·¢ËÍ²»³öÈ¥ 
  sendOnePDOevent (d, (UNS8) pdoNum); // ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO  
}


void PDOInhibitTimerAlarm (CO_Data * d, UNS32 pdoNum) /* Ê±¼äÔ¼ÊøµÄ PDO, ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO,ÉèÖÃ³¬Ê± Óë »Øµ÷ º¯Êý, Êý¾Ý ÏàÍ¬ ¿ÉÄÜ²»»á·¢ËÍ,  Éú²ú ½ûÖ¹ Ô¼Êø »Øµ÷ º¯Êý */
{
  /* This is needed to avoid deletion of re-attribuated timer */
  d->PDO_status[pdoNum].inhibit_timer = TIMER_NONE;
  /* Remove inhibit flag */
  d->PDO_status[pdoNum].transmit_type_parameter &= ~PDO_INHIBITED; // Çå³ý ±êÖ¾, sendOnePDOevent ³ÌÐò²ÅÄÜ·¢ Ê±¼äÔ¼Êø PDO
  sendOnePDOevent (d, (UNS8) pdoNum); // ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO  
}


void _RxPDO_EventTimers_Handler(CO_Data *d, UNS32 pdoNum) //¿Õº¯Êý,RxPDO_EventTimers_Handler  ÓÉÓÚ RxPDO_EventTimers=NULL, ¸Ãº¯ÊýÎ´¼¤»î.   ½ÓÊÕ PDO ³¬Ê±»Ø µ÷º¯Êý RxPDO_EventTimers_Handler
{
 	#warn "ÔÚ´Ë ¼ÓÈë Canb PDO½ÓÊÕ ³¬Ê± ´¦Àí ´úÂë"
}

/*!
**
**
** @param d
** @param isSyncEvent
**
** @return
**/


UNS8 _sendPDOevent (CO_Data * d, UNS8 isSyncEvent)  // ÊÜ PDO 1005 µÄ 0x80000000 ¿ØÖÆ, ÊÂ¼þ »ò ÖÜÆÚ »ò Í¬²½ PDO ·¢ËÍ,  »á×Ô¶¯ ¼ì²â  PDO , Ìõ¼þ²»Âú×ã ²»·¢ËÍ
{
  UNS8 pdoNum = 0x00;           /* number of the actual processed pdo-nr. */
  UNS8 *pTransmissionType = NULL;						
  UNS8 status = state3;   // ÉèÎª ×´Ì¬ 3
  UNS16 offsetObjdict = d->firstIndex->PDO_TRS;		/* PDO ·¢ËÍ */
  UNS16 offsetObjdictMap = d->firstIndex->PDO_TRS_MAP;
  UNS16 lastIndex = d->lastIndex->PDO_TRS;

  if (!d->CurrentCommunicationState.csPDO) /* Î´¿ªÍ¨ PDO */
  {
      return 0;
  }

  /* study all PDO stored in the objects dictionary */
  if (offsetObjdict)  // ÓÐ PDO ·¢ËÍ
  {
      Message pdo;/* = Message_Initializer;*/
      memset(&pdo, 0, sizeof(pdo)); // Çå 0 
      while (offsetObjdict <= lastIndex) // ËÀÑ­»· 
      {
          switch (status)
          {
            case state3: // ÆðÊ¼ 
              /* check if TPDO is not valid , Sub[1].pObject ´æ·Å COB_ID, È¡ COB_ID µÄ bit31, Èô =1 ±íÊ¾ Î´¼¤»î */
              if ( *(UNS32 *) d->objdict[offsetObjdict].pSubindex[1].pObject & 0x80000000) // Î´¼¤»î Ôò ÏÂÒ»¸ö PDO                
	          { /* Î´¼¤»î ÔòÏÔÊ¾ ºó ×ªÏÂÒ»¸ö */
	              MSG_WAR (0x3960, "Not a valid PDO ", 0x1800 + pdoNum);
	              /*Go next TPDO */
	              status = state11; // ×ªÏÂÒ»¸ö TPO 
	              break;
	          }
              /* get the PDO transmission type ,PDO Í¨ÐÅ ·½Ê½( 0--·ÇÑ­»·Í¬²½, 1--Ñ­»·Í¬²½, FC:Ô¶³ÌÍ¬²½,FD:Ô¶³ÌÒì²½, FE,FF: Òì²½)*/
              pTransmissionType = (UNS8 *) d->objdict[offsetObjdict].pSubindex[2].pObject; //Sub[2].pObject ´æ Transmission_Type µØÖ·
              MSG_WAR (0x3962, "Reading PDO at index : ", 0x1800 + pdoNum);

              /* check if transmission type is SYNCRONOUS */
              /* message transmited every n SYNC with n=TransmissionType ,×¢: PDO_status Ö»ÓÐ 1 ¸ö*/
				/* ÐèÍ¬²½, ÀàÐÍÎªÍ¬²½ PDO, Í¬²½¼ÆÊý´ÎÊý ÏàµÈ Ôò·¢ËÍ Í¬²½ PDO , ¼Æ´Î 1~240 , 0 Îª·ÇÍ¬²½ */ 
              if (isSyncEvent && 
                  (*pTransmissionType >= TRANS_SYNC_MIN) && (*pTransmissionType <= TRANS_SYNC_MAX) &&
                  ( ++d->PDO_status[pdoNum].transmit_type_parameter == *pTransmissionType)
                 )
              { // ·¢ËÍ Í¬²½ PDO 
                  d->PDO_status[pdoNum].transmit_type_parameter = 0;  /*Reset count of SYNC , Í¬²½ ·½Ê½  ·¢ËÍ PDO */
                  MSG_WAR (0x3964, "  PDO is on SYNCHRO. Trans type : ",  *pTransmissionType);
                  //--- Éú³É PDO -----------
                  memset(&pdo, 0, sizeof(pdo));
                  if (buildPDO (d, pdoNum, &pdo)) // Éú³É PDO ºó×ª state5 ·¢ËÍ 
                  {
                      MSG_ERR (0x1906, " Couldn't build TPDO number : ",   pdoNum);
                      status = state11;
                      break;
                  }
                  status = state5;  // ×ª·¢ËÍ 
              }
              /* If transmission RTR, with data sampled on SYNC */
			  /* ÐèÍ¬²½, ÀàÐÍÎª Ô¶³Ì Í¬²½ PDO, Ôò ·¢ËÍ PDO */
              else if (isSyncEvent  && (*pTransmissionType == TRANS_RTR_SYNC/*252 */))
              {  // Ô¶³Ì PDO , Ö»ÓÐ Í¬²½ÐÅºÅ Ê± ²ÅÓÐ RTR PDO 
                  if (buildPDO(d, pdoNum, &d->PDO_status[pdoNum].last_message)) // Ö»Éú³É, ²»ÂíÉÏ·¢ËÍ, Ê¹ÓÃ last_message »º´æ, Éú³ÉÔ¶³ÌÍ¬²½ PDO 
                  { /* ³ö´íÔò Çå³ý ×¼±¸¾ÍÐ÷ */
                      MSG_ERR (0x1966, " Couldn't build TPDO number : ",    pdoNum);
                      d->PDO_status[pdoNum].transmit_type_parameter &=   ~PDO_RTR_SYNC_READY; 
                  }
                  else // ½¨ PDO ³É¹¦
                  {
                      d->PDO_status[pdoNum].transmit_type_parameter |=  PDO_RTR_SYNC_READY; /* ÉèÖÃ ×¼±¸¾ÍÐ÷ */
                  }
                  status = state11;
                  break;
            }
            else /* If transmission on Event and not inhibited, check for changes */
			{   // ÐèÍ¬²½ ÇÒ ÀàÐÍ ÖÜÆÚ PDO, »ò ·ÇÍ¬²½ ÇÒ ÀàÐÍÎªÊÂ¼þ ´¥·¢ ÇÒ ÎÞÔ¼Êø Ê±¼ä Ôò·¢ËÍ PDO
                if ( (isSyncEvent && (*pTransmissionType == TRANS_SYNC_ACYCLIC)) || 
                     (!isSyncEvent && (*pTransmissionType == TRANS_EVENT_PROFILE || *pTransmissionType == TRANS_EVENT_SPECIFIC)
                       && !(d->PDO_status[pdoNum].transmit_type_parameter & PDO_INHIBITED))/* bit0=0 ·¢ËÍ */
                   )
                { // ÖÜÆÚ PDO, »òÊÂ¼þ´¥·¢ ÇÒ Ô¼Êø Ê±¼äµ½  µÄ PDO , Ðè·¢ËÍ 
                  sendOnePDOevent(d, pdoNum);  // ÓÐÊ±¼äÔ¼Êø, ·¢ËÍ ÊÂ¼þ »ò ÖÜÆÚ PDO  
                  status = state11;
                }
              	else  // ·ñÔò ²»·¢ËÍ 
                {
                  MSG_WAR (0x306C, "  PDO is not on EVENT or synchro or not at this SYNC. Trans type : ", *pTransmissionType);
                  status = state11;
                }
			}
              break;
            case state5:       // ·¢ËÍ Í¬²½ PDO Send the pdo 
              sendPdo(d, pdoNum, &pdo);  // ·¢ËÍ Í¬²½ PDO 
              status = state11;
              break;
            case state11:      /*Go to next TPDO */
              pdoNum++;
              offsetObjdict++;  // Æ«ÒÆÁ¿Ôö¼Ó 
              offsetObjdictMap++;
              MSG_WAR (0x3970, "next pdo index : ", pdoNum);
              status = state3;
              break;

            default:
              MSG_ERR (0x1972, "Unknown state has been reached :", status);
              return 0xFF;
            }                   /* end switch case */

        }                       /* end while */
    }
  return 0;
}

/*!
**
**
** @param d
** @param OD_entry
** @param bSubindex
** @return always 0
**/
// ÐÞ¸Ä TPDO ²ÎÊýÊ± µ÷ÓÃ ¸Ãº¯Êý 
UNS32 TPDO_Communication_Parameter_Callback (CO_Data * d, const indextable * OD_entry,  UNS8 bSubindex) // ÐÞ¸Ä PDO ²ÎÊýÊ±, ¸´Î»PDO ³¬Ê±,·¢ËÍÚÒ»¸ö ¶¨Ê±´¥·¢ µÄ PDO 
{
  /* If PDO are actives */
  if (d->CurrentCommunicationState.csPDO)
    switch (bSubindex)
      {
      case 2:                  /* Changed transmition type */
      case 3:                  /* Changed inhibit time */
      case 5:                  /* Changed event time */
        {
          const indextable *TPDO_com = d->objdict + d->firstIndex->PDO_TRS;
          UNS8 numPdo = (UNS8) (OD_entry - TPDO_com);    /* number of the actual processed pdo-nr. */

          /* Zap all timers and inhibit flag */
          d->PDO_status[numPdo].event_timer =  	DelAlarm (d->PDO_status[numPdo].event_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨
          d->PDO_status[numPdo].inhibit_timer =	DelAlarm (d->PDO_status[numPdo].inhibit_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨
          d->PDO_status[numPdo].transmit_type_parameter = 0;
          /* Call  PDOEventTimerAlarm for this TPDO, this will trigger emission et reset timers */
          PDOEventTimerAlarm (d, numPdo); // ·¢ËÍ Ò»¸ö PDO ,Éè PDOEventTimerAlarm »Øµ÷, Ò»¶¨·¢ËÍ 
          return 0;
        }

      default:                 /* other subindex are ignored */
        break;
      }
  return 0;
}


void PDOInit (CO_Data * d) // PDO ³õÊ¼»¯, ÉèÖÃ »Øµ÷º¯Êý , È»ºó·¢ËÍ PDO 
{
  /* For each TPDO mapping parameters */
  UNS16 pdoIndex = 0x1800;      /* OD index of TDPO */

  UNS16 offsetObjdict = d->firstIndex->PDO_TRS;
  UNS16 lastIndex = d->lastIndex->PDO_TRS;
  if (offsetObjdict)
    while (offsetObjdict <= lastIndex)
      {
        /* Assign callbacks to sensible TPDO mapping subindexes */
        UNS32 errorCode;
        ODCallback_t *CallbackList;
        /* Find callback list */
        scanIndexOD (d, pdoIndex, &errorCode, &CallbackList); // È¡ Ë÷ÒýÈë¿Ú µØÖ·,  »Øµ÷º¯Êý, ³ö´íÂë
        if (errorCode == OD_SUCCESSFUL && CallbackList) // ³õÊ¼ TPDO »Øµ÷º¯Êý Îª TPDO_Communication_Parameter_Callback
          {
            /*Assign callbacks to corresponding subindex */
            /* Transmission type */
            CallbackList[2] = &TPDO_Communication_Parameter_Callback; // Éè TPDO »Øµ÷º¯Êý 
            /* Inhibit time */
            CallbackList[3] = &TPDO_Communication_Parameter_Callback;
            /* Event timer */
            CallbackList[5] = &TPDO_Communication_Parameter_Callback;
          }
        pdoIndex++;
        offsetObjdict++;
      }

  /* Trigger a non-sync event */
  _sendPDOevent (d, 0);  // 0 -- ÊÂ ¼þ»ò ÖÜÆÚ PDO , Ìõ¼þ²»Âú×ã ²»·¢ËÍ
}

void PDOStop (CO_Data * d) /* É¾³ý ³¬Ê± ¾¯±¨, ÎÞ can message ·¢ËÍ */
{
  /* For each TPDO mapping parameters */
  UNS8 pdoNum = 0x00;           /* number of the actual processed pdo-nr. */
  UNS16 offsetObjdict = d->firstIndex->PDO_TRS;
  UNS16 lastIndex = d->lastIndex->PDO_TRS;
  if (offsetObjdict)
    while (offsetObjdict <= lastIndex)
      {
        /* Delete TPDO timers */
        d->PDO_status[pdoNum].event_timer =   	DelAlarm (d->PDO_status[pdoNum].event_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨
        d->PDO_status[pdoNum].inhibit_timer =	DelAlarm (d->PDO_status[pdoNum].inhibit_timer,d->canHandle);// É¾³ý ±¾´Î¾¯±¨
        /* Reset transmit type parameter */
        d->PDO_status[pdoNum].transmit_type_parameter = 0; /*  PDO ¼Æ´Î Çå 0  */
        d->PDO_status[pdoNum].last_message.cob_id = 0;
        pdoNum++;
        offsetObjdict++;
      }
}
