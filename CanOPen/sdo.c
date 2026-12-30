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
/*!
 ** @file   sdo.c
 ** @author Edouard TISSERANT and Francis DUPIN
 ** @date   Tue Jun  5 09:32:32 2007
 **
 ** @brief
 **
 **
 */

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR µ÷ÊÔÊ± ²ÅÊ¹ÓÃ 
#define DEBUG_ERR_CONSOLE_ON  // ÐèÒª,  MSG_ERR ´óÁ¿ ÒýÓÃ 

#include <stdlib.h>

#include "canfestival.h"
#include "sysdep.h"

/* Uncomment if your compiler does not support inline functions */
//#define NO_INLINE

#ifdef NO_INLINE
#define INLINE
#else
#define INLINE inline
#endif

/*Internals prototypes*/

UNS8 GetSDOClientFromNodeId( CO_Data* d, UNS8 nodeId );

/*!
 ** Called by writeNetworkDict
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param count
 ** @param dataType
 ** @param data
 ** @param Callback
 ** @param endianize
 **
 ** @return
 **/
INLINE UNS8 _writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,
		UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callback, UNS8 endianize, UNS8 useBlockMode);

/*!
 ** Called by readNetworkDict
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param dataType
 ** @param Callback
 **
 ** @return
 **/
INLINE UNS8 _readNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subIndex,
		UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode);


/***************************************************************************/
/* SDO (un)packing macros */

/** Returns the command specifier (cs, ccs, scs) from the first byte of the SDO
*/
#define getSDOcs(byte) (byte >> 5)

/** Returns the number of bytes without data from the first byte of the SDO. Coded in 2 bits
*/
#define getSDOn2(byte) ((byte >> 2) & 3)

/** Returns the number of bytes without data from the first byte of the SDO. Coded in 3 bits
*/
#define getSDOn3(byte) ((byte >> 1) & 7)

/** Returns the transfer type from the first byte of the SDO
*/
#define getSDOe(byte) ((byte >> 1) & 1)

/** Returns the size indicator from the first byte of the SDO
*/
#define getSDOs(byte) (byte & 1)

/** Returns the indicator of end transmission from the first byte of the SDO
*/
#define getSDOc(byte) (byte & 1)

/** Returns the toggle from the first byte of the SDO
*/
#define getSDOt(byte) ((byte >> 4) & 1)

/** Returns the index from the bytes 1 and 2 of the SDO
*/
#define getSDOindex(byte1, byte2) (((UNS16)byte2 << 8) | ((UNS16)byte1))

/** Returns the subIndex from the byte 3 of the SDO
*/
#define getSDOsubIndex(byte3) (byte3)

/** Returns the subcommand in SDO block transfer
*/
#define getSDOblockSC(byte) (byte & 3)


/*!
 **
 **
 ** @param d
 ** @param id
 **/
void SDOTimeoutAlarm(CO_Data* d, UNS32 id) // SDO ³¬Ê± »Øµ÷º¯Êý 
{
	UNS16 offset;
	UNS8 nodeId;
	/* Get the client->server cobid.*/
	offset = d->firstIndex->SDO_CLT;
	if ((offset == 0) || ((offset+d->transfers[id].CliServNbr) > d->lastIndex->SDO_CLT)) {
		return ;
	}
	nodeId = (UNS8) *((UNS32*) d->objdict[offset+d->transfers[id].CliServNbr].pSubindex[3].pObject);
	MSG_ERR(0x1A01, "SDO timeout.not received.", 0);
	MSG_WAR(0x2A02, "server node id : ", nodeId);
	MSG_WAR(0x2A02, "         index : ", d->transfers[id].index);
	MSG_WAR(0x2A02, "      subIndex : ", d->transfers[id].subIndex);
	/* Reset timer handler */
	d->transfers[id].timer = TIMER_NONE;
	/*Set aborted state*/
	d->transfers[id].state = SDO_ABORTED_INTERNAL;
	/* Sending a SDO abort */
	sendSDOabort(d, d->transfers[id].whoami, d->transfers[id].CliServNbr,d->transfers[id].index, d->transfers[id].subIndex, SDOABT_TIMED_OUT);
	d->transfers[id].abortCode = SDOABT_TIMED_OUT;
	/* Call the user function to inform of the problem.*/
	if(d->transfers[id].Callback)
		/*If ther is a callback, it is responsible to close SDO transfer (client)*/
		(*d->transfers[id].Callback)(d, nodeId);
	/*Reset the line if (whoami == SDO_SERVER) or the callback did not close the line.
	  Otherwise this sdo transfer would never be closed. */
	if(d->transfers[id].abortCode == SDOABT_TIMED_OUT) 
		resetSDOline(d, (UNS8)id);
}

#define StopSDO_TIMER(id) \
	MSG_WAR(0x3A05, "StopSDO_TIMER for line : ", line);\
d->transfers[id].timer = DelAlarm(d->transfers[id].timer,d->canHandle); /* É¾³ý ¾¯±¨ ¾ä±ú */

#define StartSDO_TIMER(id) \
	MSG_WAR(0x3A06, "StartSDO_TIMER for line : ", line);\
d->transfers[id].timer = SetAlarm(d,id,&SDOTimeoutAlarm,MS_TO_TIMEVAL(SDO_TIMEOUT_MS),0); /* ·ÇÖÜÆÚ 3s ³¬Ê±, ÉèÖÃ  SDOTimeoutAlarm ±¨¾¯, 3000ms, µ¥´Î  */

#define RestartSDO_TIMER(id) \
	MSG_WAR(0x3A07, "restartSDO_TIMER for line : ", line);\
if(d->transfers[id].timer != TIMER_NONE) { StopSDO_TIMER(id) StartSDO_TIMER(id) } /* ÖØÆô SDOTimeoutAlarm µ¥´Î ¾¯±¨ */

/*!
 ** Reset all sdo buffers
 **
 ** @param d
 **/
void resetSDO (CO_Data* d)  // ÎÞ·¢ËÍ can message, ¸´Î» È«²¿ SDO
{
	UNS8 j;

	/* transfer structure initialization */
	for (j = 0 ; j < SDO_MAX_SIMULTANEOUS_TRANSFERS ; j++)
		resetSDOline(d, j); 
}

/*!
 **
 **
 ** @param d
 ** @param line
 **
 ** @return
 **/
UNS32 SDOlineToObjdict (CO_Data* d, UNS8 line) //  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ  
{
	UNS32 size;
	UNS32 errorCode;
	MSG_WAR(0x3A08, "Enter in SDOlineToObjdict ", line);
	/* if SDO initiated with e=0 and s=0 count is null, offset carry effective size*/
	if( d->transfers[line].count == 0)
		d->transfers[line].count = d->transfers[line].offset;
	size = d->transfers[line].count;

//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	//»áµ÷ÓÃ CallbackList ÖÐ µÄ»Øµ÷º¯Êý,   ÉèÖÃ data Öµ µ½ ¶ÔÏó, ·µ»Ø³ö´íÂë  
	errorCode = setODentry(d, d->transfers[line].index, d->transfers[line].subIndex,(void *) d->transfers[line].data, &size, 1);

	if (errorCode != OD_SUCCESSFUL)
		return errorCode;
	MSG_WAR(0x3A08, "exit of SDOlineToObjdict ", line);
	return 0;

}

/*!
 **
 **
 ** @param d
 ** @param line
 **
 ** @return
 **/
UNS32 objdictToSDOline (CO_Data* d, UNS8 line)
{
    UNS32  size = SDO_MAX_LENGTH_TRANSFER;
	UNS8  dataType;
	UNS32 errorCode;

	MSG_WAR(0x3A05, "objdict->line index : ", d->transfers[line].index);
	MSG_WAR(0x3A06, "  subIndex : ", d->transfers[line].subIndex);

//  	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	// È¡Êý¾Ý µ½ data, size ,dataType ÖÐ 
	errorCode = getODentry(d, d->transfers[line].index,	d->transfers[line].subIndex,
			(void *)d->transfers[line].data, &size, &dataType, 1);

	if (errorCode != OD_SUCCESSFUL)  // ²»³É¹¦ ÔòÍË³ö 
		return errorCode;

	d->transfers[line].count = size; // ±£´æ size, offset Çå 0
	d->transfers[line].offset = 0;

	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 ** @param nbBytes
 ** @param data
 **
 ** @return
 **/
UNS8 lineToSDO (CO_Data* d, UNS8 line, UNS32 nbBytes, UNS8* data) {
	UNS8 i;
	UNS32 offset;


	if ((d->transfers[line].offset + nbBytes) > d->transfers[line].count) {
		MSG_ERR(0x1A11,"SDO Size too large. ", nbBytes);
		return 0xFF;
	}
	offset = d->transfers[line].offset;
//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	for (i = 0 ; i < nbBytes ; i++)
		* (data + i) = d->transfers[line].data[offset + i];

	d->transfers[line].offset = d->transfers[line].offset + nbBytes;
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 ** @param nbBytes
 ** @param data
 **
 ** @return
 **/
UNS8 SDOtoLine (CO_Data* d, UNS8 line, UNS32 nbBytes, UNS8* data) // SDO ±£´æÊý¾Ý µ½ line ÖÐ 
{
	UNS8 i;
	UNS32 offset;

	offset = d->transfers[line].offset;
//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	for (i = 0 ; i < nbBytes ; i++)
		d->transfers[line].data[offset + i] = * (data + i);

	d->transfers[line].offset = d->transfers[line].offset + nbBytes;
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param CliServNbr
 ** @param whoami
 ** @param index
 ** @param subIndex
 ** @param abortCode
 **
 ** @return
 **/
UNS8 failedSDO (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS16 index,
		UNS8 subIndex, UNS32 abortCode)
{
	UNS8 err;
	UNS8 line;
	err = getSDOlineOnUse( d, CliServNbr, whoami, &line );
	if (!err) /* If a line on use have been found.*/
		MSG_WAR(0x3A20, "FailedSDO : line found : ", line);
	if ((! err) && (whoami == SDO_SERVER)) {
		resetSDOline( d, line );
		MSG_WAR(0x3A21, "FailedSDO : line released : ", line);
	}
	if ((! err) && (whoami == SDO_CLIENT)) {
		StopSDO_TIMER(line);
		d->transfers[line].state = SDO_ABORTED_INTERNAL;
		d->transfers[line].abortCode = abortCode;
	}
	MSG_WAR(0x3A22, "Sending SDO abort ", 0);
	err = sendSDOabort(d, whoami, CliServNbr, index, subIndex, abortCode);
	if (err) {
		MSG_WAR(0x3A23, "Unable to send the SDO abort", 0);
		return 0xFF;
	}
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 **/
void resetSDOline ( CO_Data* d, UNS8 line )
{
	//UNS32 i;
	MSG_WAR(0x3A25, "reset SDO line nb : ", line);
	initSDOline(d, line, 0, 0, 0, SDO_RESET); //  ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ SDO ÐÐ Îª ¿Õ   , ²»·¢ËÍ can message
	//for (i = 0 ; i < SDO_MAX_LENGTH_TRANSFER ; i++) // 1024 ¸ö Êý¾Ý Çå 0 ¸ÃÐÐÈ«²¿Êý¾Ý È«²¿Çå 0 
	//	d->transfers[line].data[i] = 0;
	memset(&d->transfers[line].data[0],0,sizeof(UNS8) * SDO_MAX_LENGTH_TRANSFER);	// 512 ¸ö Êý¾Ý Çå 0 ¸ÃÐÐÈ«²¿Êý¾Ý È«²¿Çå 0  
	d->transfers[line].whoami = 0;  // whoami Çå 0
	d->transfers[line].abortCode = 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 ** @param CliServNbr
 ** @param index
 ** @param subIndex
 ** @param state
 **
 ** @return
 **/
UNS8 initSDOline (CO_Data* d, UNS8 line, UNS8 CliServNbr, UNS16 index, UNS8 subIndex, UNS8 state) /* ÓÐ³¬Ê± Éè¶¨. ²»·¢ËÍ CAN message */
{
	MSG_WAR(0x3A25, "init SDO line nb : ", line);
	if (state == SDO_DOWNLOAD_IN_PROGRESS       || state == SDO_UPLOAD_IN_PROGRESS ||
        state == SDO_BLOCK_DOWNLOAD_IN_PROGRESS || state == SDO_BLOCK_UPLOAD_IN_PROGRESS){
		StartSDO_TIMER(line) /* Éè SDOTimeoutAlarm µ¥´Î ¾¯±¨, 3000ms */
	}else{
		StopSDO_TIMER(line)  
	}
	d->transfers[line].CliServNbr = CliServNbr;
	d->transfers[line].index = index;
	d->transfers[line].subIndex = subIndex;
	d->transfers[line].state = state;
	d->transfers[line].toggle = 0;
	d->transfers[line].count = 0;
	d->transfers[line].offset = 0;
    d->transfers[line].peerCRCsupport = 0;
    d->transfers[line].blksize = 0;
    d->transfers[line].ackseq = 0;
    d->transfers[line].objsize = 0;
    d->transfers[line].lastblockoffset = 0;
    d->transfers[line].seqno = 0;
    d->transfers[line].endfield = 0;
    d->transfers[line].rxstep = RXSTEP_INIT;
	d->transfers[line].dataType = 0;
	d->transfers[line].Callback = NULL;
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param whoami
 ** @param line
 **
 ** @return
 **/
UNS8 getSDOfreeLine ( CO_Data* d, UNS8 whoami, UNS8 *line ) // È¡ ÐÂ SDO ÐÐ, ²¢Éè whoami 
{

	UNS8 i;// ÕÒ¸ö ×´Ì¬ÊÇ  Î´Ê¹ÓÃµÄ SDO ÐÐ, ²¢Éè whoami 

	for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){ // ÕÒ¸ö ×´Ì¬ÊÇ  Î´Ê¹ÓÃµÄ SDO ÐÐ, ²¢Éè whoami 
		if ( d->transfers[i].state == SDO_RESET ) {
			*line = i;
			d->transfers[i].whoami = whoami;
			return 0;
		} /* end if */
	} /* end for */
	MSG_ERR(0x1A25, "Too many SDO . Aborted.", i);
	return 0xFF;
}

/*!
 **
 **
 ** @param d
 ** @param CliServNbr
 ** @param whoami
 ** @param line
 **
 ** @return
 **/
UNS8 getSDOlineOnUse (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS8 *line) /* È¡ SDO ÐÐ Öµ */
{

	UNS8 i;

	for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){
		if ( (d->transfers[i].state != SDO_RESET) &&
				(d->transfers[i].state != SDO_ABORTED_INTERNAL) &&
				(d->transfers[i].CliServNbr == CliServNbr) &&
				(d->transfers[i].whoami == whoami) ) {
			if (line) *line = i;
			return 0;
		}
	}
	return 0xFF;
}

/*!
 **
 **
 ** @param d
 ** @param CliServNbr
 ** @param whoami
 ** @param line
 **
 ** @return
 **/
UNS8 getSDOlineToClose (CO_Data* d, UNS8 CliServNbr, UNS8 whoami, UNS8 *line)
{

	UNS8 i;

	for (i = 0 ; i < SDO_MAX_SIMULTANEOUS_TRANSFERS ; i++){
		if ( (d->transfers[i].state != SDO_RESET) &&
				(d->transfers[i].CliServNbr == CliServNbr) &&
				(d->transfers[i].whoami == whoami) ) {
			if (line) *line = i;
			return 0;
		}
	}
	return 0xFF;
}


/*!
 **
 **
 ** @param d
 ** @param CliServNbr
 ** @param whoami
 **
 ** @return
 **/
UNS8 closeSDOtransfer (CO_Data* d, UNS8 nodeId, UNS8 whoami) // Ö÷»ú master Ê¹ÓÃ 
{
	UNS8 err;
	UNS8 line;
    UNS8 CliNbr;
	/* First let's find the corresponding SDO client in our OD  */
	CliNbr = GetSDOClientFromNodeId(d, nodeId); //ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE 
	if(CliNbr >= 0xFE) // nodeId ²»ÕýÈ·
		return SDO_ABORTED_INTERNAL;
    err = getSDOlineToClose(d, CliNbr, whoami, &line);  // È¡ line Öµ 
	if (err) {
		MSG_WAR(0x2A30, "No SDO communication to close", 0);
		return 0xFF;
	}
	resetSDOline(d, line);
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 ** @param nbBytes
 **
 ** @return
 **/
UNS8 getSDOlineRestBytes (CO_Data* d, UNS8 line, UNS32 * nbBytes)
{
	/* SDO initiated with e=0 and s=0 have count set to null */
	if (d->transfers[line].count == 0)
		* nbBytes = 0;
	else
		* nbBytes = d->transfers[line].count - d->transfers[line].offset;
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param line
 ** @param nbBytes
 **
 ** @return
 **/
UNS8 setSDOlineRestBytes (CO_Data* d, UNS8 line, UNS32 nbBytes) // ÉèÖÃ ÐèÏÂÔØ µÄ×Ö½ÚÊý 
{
	d->transfers[line].count = nbBytes;
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param whoami
 ** @param CliServNbr
 ** @param pData
 **
 ** @return
 **/
UNS8 sendSDO (CO_Data* d, UNS8 whoami, UNS8 CliServNbr, UNS8 *pData) // ·µ»Ø 0 ±íÊ¾ ³É¹¦¡£  ²Ù×÷ »ò Ô¤²Ù×÷ Ì¬ ²»ÄÜ·¢ËÍ SDO 
{
	UNS16 offset;
	UNS8 i;
	Message m;

	MSG_WAR(0x3A38, "sendSDO",0);
	if( !((d->nodeState == Operational) ||  (d->nodeState == Pre_operational ))) {
		MSG_WAR(0x2A39, "unable to send the SDO (not in op or pre-op mode", d->nodeState);
		return 0xFF;
	}

	/*get the server->client cobid*/
	if ( whoami == SDO_SERVER )	{  // ÎÞ SVR ³ö´í 
		offset = d->firstIndex->SDO_SVR;
		if ((offset == 0) || ((offset+CliServNbr) > d->lastIndex->SDO_SVR)) {
			MSG_ERR(0x1A42, "SendSDO : SDO server not found", 0);
			return 0xFF;
		}
		// SVR µÄ  SDO send Ê¹ÓÃ CLT µÄ ID  Ó¦´ð 
		m.cob_id = (UNS16) *((UNS32*) d->objdict[offset+CliServNbr].pSubindex[2].pObject); // SDO send Ê¹ÓÃ SVR µÄ ID
		MSG_WAR(0x3A41, "I am server Tx cobId : ", m.cob_id);
	}
	else {			/*case client*/
		/* Get the client->server cobid.*/
		offset = d->firstIndex->SDO_CLT;
		if ((offset == 0) || ((offset+CliServNbr) > d->lastIndex->SDO_CLT)) { // ÎÞ CLT ³ö´í 
			MSG_ERR(0x1A42, "SendSDO : SDO client not found", 0);
			return 0xFF;
		}
		//  CLT µÄ  SDO send Ê¹ÓÃ SVR µÄ ID  Ó¦´ð 
		m.cob_id = (UNS16) *((UNS32*) d->objdict[offset+CliServNbr].pSubindex[1].pObject);
		MSG_WAR(0x3A41, "I am client Tx cobId : ", m.cob_id);
	}
	/* message copy for sending */
	m.rtr = NOT_A_REQUEST;
	/* the length of SDO must be 8 */
	m.len = 8;
	for (i = 0 ; i < 8 ; i++) {
		m.data[i] =  pData[i];
	}
//	m.timevalue = 0;
	return canSend(d->canHandle,&m); // ·µ»Ø 0 ±íÊ¾³É¹¦, 1 ±íÊ¾ ÎÞÄÚ´æ. CANa Ê¹ÓÃÊ± Ðè d->canHandle=1, ·ñÔò CANb, 
}

/*!
 **
 **
 ** @param d
 ** @param whoami
 ** @param index
 ** @param subIndex
 ** @param abortCode
 **
 ** @return
 **/
UNS8 sendSDOabort (CO_Data* d, UNS8 whoami, UNS8 CliServNbr, UNS16 index, UNS8 subIndex, UNS32 abortCode)
{
	UNS8 data[8];
	UNS8 ret;

	MSG_WAR(0x2A50,"Sending SDO abort ", abortCode);
	data[0] = 0x80;
	/* Index */
	data[1] = index & 0xFF; /* LSB */
	data[2] = (index >> 8) & 0xFF; /* MSB */
	/* Subindex */
	data[3] = subIndex;
	/* Data */
	data[4] = (UNS8)(abortCode & 0xFF);
	data[5] = (UNS8)((abortCode >> 8) & 0xFF);
	data[6] = (UNS8)((abortCode >> 16) & 0xFF);
	data[7] = (UNS8)((abortCode >> 24) & 0xFF);
	ret = sendSDO(d, whoami, CliServNbr, data);

	return ret;
}

/*!
 **
 **
 ** @param d
 ** @param m
 **
 ** @return
 **/
	// Ê×:  ÏÂÔØ: 1,3; ÉÏ´«: 2,2; ¿éÏÂÔØ: 6,5;  ¿é´«: 5,6,5;
	// ÖÐ:  ÏÂÔØ: 0,1; ÉÏ´«: 3,0; ¿é: ÎÞcs , Ö»ÓÐ c+seqno
	// Î²:  ÏÂÔØ: 0,1; ÉÏ´«: 3,0; ¿éÏÂÔØ: 6,5;  ¿éÉÏ´«: 6,5
	// ½ÓÊÕÊý¾Ý-- ¿ìËÙ:Ð´: 	  sever:2F,28,27,23-->1; 	client:60-->3; 	
	// ½ÓÊÕÊý¾Ý-- ÏÂÔØ: Ê×´Î: sever:21-->1; 			client:60-->3; 
	// ½ÓÊÕÊý¾Ý-- ¿ìËÙ:¶Á: 	  sever:40-->2; 			client:4F,4B,47,43-->2;
	// ½ÓÊÕÊý¾Ý--ÉÏ´«:¶ÁÊ×Î: sever:40-->2; 			client:41-->2;  
	// ½ÓÊÕÊý¾Ý--ÏÂÔØÐ¼ä: 	sever:00,10-->0; 		client:20,30-->1; ×îºóclient: 09~1F -->0
	// ½ÓÊÕÊý¾Ý--ÉÏ´«ÖÐ¼ä: 	sever:60,70-->3; 		client:00,10-->0; ×îºóclient: 09~1F -->0 

UNS8 proceedSDO (CO_Data* d, Message *m) // ÊÕµ½ CAN Êý¾Ý ºó µÄ SDO ´¦Àí 
{
	UNS8 err;
	UNS8 cs;
	UNS8 line;
	UNS32 nbBytes; 		/* received or to be transmited. */
	UNS8 nodeId = 0;  	/* The node Id of the server if client otherwise unused */
	UNS8 CliServNbr;
	UNS8 whoami = SDO_UNKNOWN;  /* SDO_SERVER or SDO_CLIENT.*/
	UNS32 errorCode; /* while reading or writing in the local object dictionary.*/
	UNS8 data[8];    /* data for SDO to transmit */
	UNS16 index;
	UNS8 subIndex;
	UNS32 abortCode;
	UNS32 i;
	UNS8	j;
	UNS32 *pCobId = NULL;
	UNS16 offset;
	UNS16 lastIndex;
	UNS8 SubCommand;	/* Block transfer only */
    UNS8 SeqNo;         /* Sequence number in block transfer */
    UNS8 AckSeq;        /* Sequence number of last segment that was received successfully */
	UNS8 NbBytesNoData; /* Number of bytes that do not contain data in last segment of block transfer */ 

	MSG_WAR(0x3A60, "proceedSDO ", 0);
	whoami = SDO_UNKNOWN;
	cs = 0xFF;	// ÏÈ³õÊ¼Îª Î´³õÊ¼»¯ , added by wuyj 2018.7.10
	/* Looking for the cobId in the object dictionary. µ½¶ÔÏó×ÖµäÖÐÕÒ Í¨ÐÅ²ÎÊý */
	/* Am-I a server ? ÊÇ·þÎñÆ÷ ?  */
	offset = d->firstIndex->SDO_SVR;
	lastIndex = d->lastIndex->SDO_SVR;
	j = 0;
	if(offset)  //  ÓÐ SDO ·þÎñ 
	{
	//------- ÕÒ·þÎñ Æ÷ºÅ, ÕÒµ½ ºó whoami Ôò ¸³ SDO_SERVER Öµ ÁË  -----------
	  while (offset <= lastIndex) // ÕÒ·þÎñ Æ÷ºÅ 
	  {
		// ×Öµä ¸öÊý´íÎó 
		if (d->objdict[offset].bSubCount <= 1) // ÎÞ Ôò³ö´í ·µ»Ø 
		{ 
			MSG_ERR(0x1A61, "Subindex 1  not found at index ", 0x1200 + j);
			return 0xFF;
		}
		/* Looking for the cobid received. */
		pCobId = (UNS32*) d->objdict[offset].pSubindex[1].pObject;
		if ( *pCobId == UNS16_LE(m->cob_id) )// cob_id ÏàÍ¬ 
		{ 
			whoami = SDO_SERVER; // ÉèÎª ·þÎñÆ÷ 
			MSG_WAR(0x3A62, "proceedSDO. I am server. index : ", 0x1200 + j);
			/* Defining Server number = index minus 0x1200 where the cobid received is defined. */
			CliServNbr = j; //  ·þÎñºÅ 
			break;
		}
		j++;
		offset++;
	} /* end while */
   } /* end if */
	//----Èô Î´ÕÒµ½ ·þÎñÆ÷ºÅ, ÔòÕÒ ¿Í»§¶Ë ºÅ -----------
	if (whoami == SDO_UNKNOWN) // Î´ÕÒµ½ ·þÎñÆ÷ 
	{ 
		/* Am-I client ? */
		offset = d->firstIndex->SDO_CLT; // È¡ SDO ¿Í»§¶Ë ÐòºÅ 
		lastIndex = d->lastIndex->SDO_CLT;
		j = 0;
		if(offset)
		{
		 while (offset <= lastIndex) // ÕÒ¿Í »§¶Ë
		 {
			if (d->objdict[offset].bSubCount <= 3) { /* Ð¡ÓÚ 3 ±íÊ¾ ²»ÊÇ¿Í»§¶Ë */
				MSG_ERR(0x1A63, "Subindex 3  not found at index ", 0x1280 + j);
				return 0xFF;
			}
			/* Looking for the cobid received. */
			pCobId = (UNS32*) d->objdict[offset].pSubindex[2].pObject;
			if (*pCobId == UNS16_LE(m->cob_id) )  // µØÖ·ÏàµÈ 
			{
				whoami = SDO_CLIENT; // ÉèÎª¿Í»§¶Ë 
				MSG_WAR(0x3A64, "proceedSDO. I am client index : ", 0x1280 + j);
				/* Defining Client number = index minus 0x1280 where the cobid received is defined. */
				CliServNbr = j;
				/* Reading the server node ID, if client it is mandatory in the OD */
				nodeId = *((UNS8*) d->objdict[offset].pSubindex[3].pObject); // ¶Á node_ID 
				break;
			}
			j++;
			offset++;
		} /* end while */
	  } /* end if */
	}
	if (whoami == SDO_UNKNOWN)// ÎÞ SDO Ôò·µ»Ø  
		return 0xFF;/* This SDO was not for us ! */

	/* Test if the size of the SDO is ok */
	if ( (*m).len != 8)  /* Ëù¶ÁÊý¾Ý ³¤¶È < 8 Ôò³ö´í */
	{
		MSG_ERR(0x1A67, "Error size SDO", 0);
		failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_GENERAL_ERROR);
		return 0xFF;
	}

	if (whoami == SDO_CLIENT) { /* ¿Í»§ ·þÎñ ¶ËÏÔÊ¾ */
		MSG_WAR(0x3A68, "I am CLIENT number ", CliServNbr);
	}
	else {
		MSG_WAR(0x3A69, "I am SERVER number ", CliServNbr);
	}

	/* È·ÈÏ ¸Ã¿Í»§ ·Ç¸´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø ¸Ã SDO ÐÐºÅ. ÕÒ Nbr,whoami ÏàµÈµÄ line, ÕÒµ½ ·µ»Ø 0, ·ñÔò·µ»Ø 0xFF */
	err = getSDOlineOnUse( d, CliServNbr, whoami, &line ); // È¡ SDO ÐÐ Öµ(index), ÓÐÔò·µ»Ø0, ·ñÔò·µ»Ø FF , ¼ì²â SDO ÊÇ·ñÒÑ³õÊ¼»¯ 

	/* Let's find cs value, first it is set as "not valid" ,cs = 0xFF; 	// ÐèÈ¡ cs Öµ ,0xFf is "not valid" */
	/* Special cases for block transfer : in frames with segment data cs is not specified */
	// ´«Êä¿é µÄÌØÊâ Çé¿ö : Î´Ö¸¶¨ ·Ö¶ÎÊý¾Ý cs µÄ Ö¡ 
   	if (!err)// Î´ ÕÒµ½ line  , ¿é ´«Êä Ê± , ÎÞ sc, Ö»ÓÐ seqno 
   	{  
		if ((whoami == SDO_SERVER) && (d->transfers[line].state == SDO_BLOCK_DOWNLOAD_IN_PROGRESS) ||
			(whoami == SDO_CLIENT) && (d->transfers[line].state == SDO_BLOCK_UPLOAD_IN_PROGRESS)) 
		{	
			// ÎÒÊÇ·þÎñÆ÷ ÏÂÔØ, »ò ÎÒÊÇ ¿Í»§¶Ë ÉÏ´« . ( ´«Ïò ÎÒ) 	
			if(m->data[0] == 0x80)	/* If first byte is 0x80 it is an abort frame (seqno = 0 not allowed) */
				cs = 4; // ÊÇ È¡Ïû Ö¡ 
			else
				cs = 6; // ÊÇ ÖÐ¼ä ¿é ÄÚÈÝÖ¡ , ÓÉ data[0]µÄ bit7 È·ÈÏ ÊÇ·ñÓÐÏÂÒ»¿é 
		}
	}
	/* Other cases : cs is specified, cs ÒÑÖ¸¶¨ , sever ·¢¹ýÀ´µÄÊÇ scs, client ·¢¹ýÀ´µÄÊÇ ccs */ 
	if (cs == 0xFF) // Î´¼¤»î, ÊÇµÚÒ»´Î SDO Í¨ÐÅ , data[0]<<5 ºó Ö» ¿ÉÄÜÎª 1,2 ÎÞÆäËüÖµ 
		cs = getSDOcs(m->data[0]); //È¡ cs Öµ (data[0] ÓÒÒÆ 5 Î»,¿ìËÙ: 2F,28,27,23-->1; 40,4F,4B,47,43-->2; 60-->4;

	/* Testing the command specifier */
	/* Allowed : cs = 0, 1, 2, 3, 4, 5, 6 */
	/* cs = other : Not allowed -> abort. */
	switch (cs) {

		case 0: // Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5;
			/* I am SERVER , ÖÐ, Î² ÏÂÔØ */
			if (whoami == SDO_SERVER) { // ÊÕµ½ ÏÂÔØ Êý¾Ý ¶Î 
				/* Receiving a download segment data : an SDO transfer should have been yet initiated. */
				if (!err) // ÎÒÊÇ·þÎñÆ÷, state != SDO_DOWNLOAD_IN_PROGRESS Ôò err=1, ·ñÔò err =0;
					err = d->transfers[line].state != SDO_DOWNLOAD_IN_PROGRESS; // Î´³õÊ¼Îª ÏÂÔØ Ôò³ö´í 
				if (err) { // ÈôÎ´³õÊ¼»¯ »ò !SDO_DOWNLOAD_IN_PROGRESS ÔòÏÔÊ¾ ³ö´í, ²¢ ·µ»Ø
					MSG_ERR(0x1A70, "SDO error : Received download segment for unstarted trans. index 0x1200 + ",
							CliServNbr);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the wathdog , ÖØÉè ³¬Ê± ¾¯±¨, Ê±¼ä 3s ¼° ³¬Ê± »Øµ÷ º¯Êý */
				RestartSDO_TIMER(line)
					MSG_WAR(0x3A71, "Received SDO download segment defined at index 0x1200 + ", CliServNbr);
				index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;
				/* Toggle test. ·´Ïà±êÖ¾ ²»¶Ô Ôò³ö´í */
				if (d->transfers[line].toggle != getSDOt(m->data[0])) {
					MSG_ERR(0x1A72, "SDO error : Toggle error : ", getSDOt(m->data[0]));
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_TOGGLE_NOT_ALTERNED);
					return 0xFF;
				}
				/* Nb of data to be downloaded , È¡×Ö½Ú */
				nbBytes = 7 - getSDOn3(m->data[0]); // È¡×Ö½ÚÊý, data[0]--bit[3,2] ¿Õ×Ö½ÚÊý,(e=1,s=1¼´ bit1,0=11Ê±²ÅÓÐÐ§)
				/* Store the data in the transfer structure. */
				err = SDOtoLine(d, line, nbBytes, (*m).data + 1); // ±£´æ,  ×î¶à 7 ¸ö, SDO ±£´æÊý¾Ý µ½ line ÖÐ 
				if (err) {
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
					return 0xFF;
				}
				/* Sending the SDO response, CS = 1 , Ó¦´ð »Ø cs=1, toggle ·´Ïà */
				data[0] = (1 << 5) | (d->transfers[line].toggle << 4);
				for (i = 1 ; i < 8 ; i++)
					data[i] = 0;
				MSG_WAR(0x3A73, "SDO. Send response to download request defined at index 0x1200 + ", CliServNbr);
				sendSDO(d, whoami, CliServNbr, data);  // Ó¦´ð ÒÔ CLT
				/* Inverting the toggle for the next segment. */
				d->transfers[line].toggle = ! d->transfers[line].toggle & 1;
				/* If it was the last segment, */
				if (getSDOc(m->data[0])) { // ÈôÊÇ×îºóÒ»Ö¡ , Ôò¸´Î» ×´Ì¬ 
					/* Transfering line data to object dictionary. */
					/* The code does not use the "d" of initiate frame. So it is safe if e=s=0 */
					errorCode = SDOlineToObjdict(d, line); //  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ  
					if (errorCode) {
						MSG_ERR(0x1A54, "SDO error : Unable to copy the data in the object dictionary", 0);
						failedSDO(d, CliServNbr, whoami, index, subIndex, errorCode);
						return 0xFF;
					}
					/* Release of the line */
					resetSDOline(d, line);
					MSG_WAR(0x3A74, "SDO. End of download defined at index 0x1200 + ", CliServNbr);
				}
			} /* end if SERVER */
			else { /* if CLIENT ,  ÉÏ´« µÄ ÖÐ Óë Î², ±£´æÊý¾Ýºó ¼ÌÐøÉêÇë ÉÏ´« */
				/* I am CLIENT */
				/* It is a request for a previous upload segment. We should find a line opened for this.*/
				if (!err)
					err = d->transfers[line].state != SDO_UPLOAD_IN_PROGRESS;
				if (err) {
					MSG_ERR(0x1A75, "SDO error : Received segment response for unknown trans. from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the wathdog */
				RestartSDO_TIMER(line)
					index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;
				/* test of the toggle; */
				if (d->transfers[line].toggle != getSDOt(m->data[0])) {
					MSG_ERR(0x1A76, "SDO error : Received segment response Toggle error. from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_TOGGLE_NOT_ALTERNED);
					return 0xFF;
				}
				/* nb of data to be uploaded, ±£´æÊý¾Ý */
				nbBytes = 7 - getSDOn3(m->data[0]);
				/* Storing the data in the line structure. */
				err = SDOtoLine(d, line, nbBytes, (*m).data + 1); // ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ 
				if (err) {
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
					return 0xFF;
				}
				/* Inverting the toggle for the next segment.  ¼ÌÐøÉêÇë */
				d->transfers[line].toggle = ! d->transfers[line].toggle & 1;
				/* If it was the last segment,*/
				if ( getSDOc(m->data[0])) {  // ¼ì²âÉÏ´ÎÊý¾Ý ÊÇ·ñ Îª Î² 
					/* Put in state finished , Î²Êý¾Ý Ôò½áÊø */
					/* The code is safe for the case e=s=0 in initiate frame. */
					StopSDO_TIMER(line)
						d->transfers[line].state = SDO_FINISHED;
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId); // SDO ½áÊøÊ± »Øµ÷ 

					MSG_WAR(0x3A77, "SDO. End of upload from node : ", nodeId);
				}
				else { /* more segments to receive, ·ÇÎ² Êý¾Ý , Ôò¼ÌÐø ÉêÇë */
					/* Sending the request for the next segment. */
					data[0] = (3 << 5) | (d->transfers[line].toggle << 4);
					for (i = 1 ; i < 8 ; i++)
						data[i] = 0;
					sendSDO(d, whoami, CliServNbr, data);
					MSG_WAR(0x3A78, "SDO send upload segment request to nodeId", nodeId);
				}
			} /* End if CLIENT */
			break;

		case 1: // ÏÂÔØ Óë¿ìËÙ ÏÂÔØ. Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5;  SDO ÆðÊ¼ Ö»ÓÐ server download »ò ¿ìËÙ;   sever:1,2; client:4,2; Client download, ÏÂÔØ 
			/* I am SERVER */
			/* Receive of an initiate download */
			if (whoami == SDO_SERVER) { /* sever ½ÓÊÕ µÚÒ»Ö¡ */
				index = getSDOindex(m->data[1],m->data[2]);
				subIndex = getSDOsubIndex(m->data[3]);
				MSG_WAR(0x3A79, "Received SDO Initiate Download (to store data) defined at index 0x1200 + ",
						CliServNbr);
				MSG_WAR(0x3A80, "Writing at index : ", index);
				MSG_WAR(0x3A80, "Writing at subIndex : ", subIndex);

				/* Search if a SDO transfer have been yet initiated */
				if (! err) { /* Èô ÕÒµ½ line, Ôò³ö´í */
					MSG_ERR(0x1A81, "SDO error : Transmission yet started.", 0);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* No line on use. Great ! */
				/* Try to open a new line. */
				err = getSDOfreeLine( d, whoami, &line ); // È¡ ÐÂ SDO ÐÐ,  ²¢Éè whoami  . PC Ê±¿ÉÓÃ ¶àÐÐ SDO
				if (err) { /* Î´È¡µ½ ¿Õ µÄ SDO ÐÐ */
					MSG_ERR(0x1A82, "SDO error : No line free, too many SDO in progress. Aborted.", 0);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				initSDOline(d, line, CliServNbr, index, subIndex, SDO_DOWNLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Îª ÏÂÔØ ×´Ì¬ 
				// ¿ìËÙ ÏÂÔØ Ôò ±£´æ µ½ line, ÔÙµ½ ×Öµä, È»ºó ¸´Î» ×´Ì¬ , ²¢Ó¦´ð 3, e=1
				if (getSDOe(m->data[0])) { /* e ±í¿ìËÙ, If SDO expedited  ×óÒÆ << 1 &1 , Ö»ÄÜÊÇ ÆÕÍ¨ÏÂÔØ, ·Ç¿ìËÙ */
					/* nb of data to be downloaded */
					nbBytes = 4 - getSDOn2(m->data[0]); // È¡ ×Ö½Ú ¸öÊý
					/* Storing the data in the line structure. */
					d->transfers[line].count = nbBytes;
					err = SDOtoLine(d, line, nbBytes, (*m).data + 4); // ×î¶à 4 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ 
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					/* SDO expedited -> transfer finished. Data can be stored in the dictionary. */
					/*The line will be reseted when it is downloading in the dictionary. */
					MSG_WAR(0x3A83, "SDO Initiate Download is an expedited transfer. Finished. ", 0);
					/* Transfering line data to object dictionary. */
					errorCode = SDOlineToObjdict(d, line); // ÏÂÔØµ½ ×Öµä ,//  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ  
					if (errorCode) {
						MSG_ERR(0x1A84, "SDO error : Unable to copy the data in the object dictionary", 0);
						failedSDO(d, CliServNbr, whoami, index, subIndex, errorCode);
						return 0xFF;
					}
					/* Release of the line. */
					resetSDOline(d, line); // ¿Õ³ö line ÐÐ 
				}
				else {/* ÆÕÍ¨ ÏÂÔØÊ×, Ôò ±£´æ ×î´ó ×Ö½Ú Öµ ,È»ºó Ó¦´ð 3,  So, if it is not an expedited transfer */
					if (getSDOs(m->data[0])) { // ÓÐ size ËµÃ÷ , ÔòºÏ³É 32bits µ½ nbBytes ÖÐ 
						nbBytes = (m->data[4]) + ((UNS32)(m->data[5])<<8) + ((UNS32)(m->data[6])<<16) + ((UNS32)(m->data[7])<<24);
						err = setSDOlineRestBytes(d, line, nbBytes); // ±£´æ´óÐ¡ sever
						if (err) {
							failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
							return 0xFF;
						}
					}
				}
				/* ÒÔ 3 Ó¦´ð: Sending a SDO, cs=3, Ó¦´ð Ê± ÎÞ e, Ö» m */
				data[0] = 3 << 5; //  
				data[1] = index & 0xFF;        /* LSB */
				data[2] = (index >> 8) & 0xFF; /* MSB */
				data[3] = subIndex;
				for (i = 4 ; i < 8 ; i++)
					data[i] = 0;
				sendSDO(d, whoami, CliServNbr, data); // ·¢ËÍ SDO Ó¦´ð, ²Ù×÷ »ò Ô¤²Ù×÷ Ì¬ »á ²»·¢ËÍ  
			} /* end if I am SERVER */
			else {
				/* I am CLIENT , ÏÂÔØ ÖÐ »ò Î² , toggleÕýÈ·ºó, ÔÙ¼ÌÐøÏÂÔØ »ò ÖÕÖ¹  , ¿é´«ºãÎª 6 */
				/* It is a response for a previous download segment. We should find a line opened for this. */
				if (!err) // ÖØÐÂ¸ù¾Ý state ÅÐ¶Ï err
					err = d->transfers[line].state != SDO_DOWNLOAD_IN_PROGRESS;
				if (err) { 
					MSG_ERR(0x1A85, "SDO error : Received segment response for unknown trans. from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the wathdog ,client Ö»ÓÐ ·Ö¶Î ÏÂÔØ ÖÐ Îª 1 */
				RestartSDO_TIMER(line)
					index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;
				/* test of the toggle; ÅÐ¶Ï toggle ±êÖ¾, ·´Ïà±êÖ¾ ÏàµÈ Ôò³ö´í ·µ»Ø */
				if (d->transfers[line].toggle != getSDOt(m->data[0])) {
					MSG_ERR(0x1A86, "SDO error : Received segment response Toggle error. from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_TOGGLE_NOT_ALTERNED);
					return 0xFF;
				}
				// ÒÔÉÏ Ó¦´ðÕýÈ·, Client ÐèÈ·¶¨ ÏÂÒ»²½ ·¢ËÍ ÄÚÈÝ 
				/* End transmission or downloading next segment. We need to know if it will be the last one. */
				getSDOlineRestBytes(d, line, &nbBytes); // È¡Ðè·¢ËÍ µÄ bytes Öµ
				if (nbBytes == 0) { // ÈôÒÑ ·¢ËÍ Íê³É Ôò ÍË³ö 
					MSG_WAR(0x3A87, "SDO End download. segment response received. OK. from nodeId", nodeId);
					//StopSDO_TIMER ²»ÄÜ¼Ó ·ÖºÅ 
					StopSDO_TIMER(line)
						d->transfers[line].state = SDO_FINISHED; // ÉèÍê³É ±êÖ¾ 
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId); // SDO ½áÊøÊ± »Øµ÷  
					return 0x00;
				}
				/* At least one transfer to send.	*/
				if (nbBytes > 7) { // ¶àÓÚ Ò»Ö¡ 
					/* several segments to download.*/
					/* code to send the next segment. (cs = 0; c = 0) */
					d->transfers[line].toggle = ! d->transfers[line].toggle & 1;
					data[0] = (d->transfers[line].toggle << 4);
					err = lineToSDO(d, line, 7, data + 1); //  ´Ó line È¡Êý¾Ý µ½ data[2~7] ÖÐ
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
				}
				else { // ½ö½ö Ò» Ö¡ 
					/* Last segment. */
					/* code to send the last segment. (cs = 0; c = 1)*/
					d->transfers[line].toggle = ! d->transfers[line].toggle & 1;
					data[0] = (UNS8)((d->transfers[line].toggle << 4) | ((7 - nbBytes) << 1) | 1);
					err = lineToSDO(d, line, nbBytes, data + 1); //  ´Ó line È¡Êý¾Ý µ½ data[2~7] ÖÐ
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					for (i = nbBytes + 1 ; i < 8 ; i++)
						data[i] = 0;
				}
				MSG_WAR(0x3A88, "SDO sending download segment to nodeId", nodeId);
				sendSDO(d, whoami, CliServNbr, data);  // ½« data[0~7] ·¢ ³ö 
			} /* end if I am a CLIENT */
			break;

		case 2:     //Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5;
			/* I am SERVER, ÉÏ´« Ê×.³õÊ¼×´Ì¬ ºó Ñ¡ e »ò ·Ç e ·½Ê½ ÉÏ´« */
			/* Receive of an initiate upload.*/
			if (whoami == SDO_SERVER) { // client ·¢À´µÄ Ê× Ö»ÓÐ index,subindex, Í¨¹ý ¿ìËÙ·½Ê½  »ò ÆÕÍ¨ÉÏ
				index = getSDOindex(m->data[1],m->data[2]);
				subIndex = getSDOsubIndex(m->data[3]);
				MSG_WAR(0x3A89, "Received SDO Initiate upload (to send data) defined at index 0x1200 + ",
						CliServNbr);
				MSG_WAR(0x3A90, "Reading at index : ", index);
				MSG_WAR(0x3A91, "Reading at subIndex : ", subIndex);
				/* Search if a SDO transfer have been yet initiated*/
				if (! err) { // ÒÑ³õÊ¼»¯ Ôò³ö´í ·µ»Ø
					MSG_ERR(0x1A92, "SDO error : Transmission yet started at line : ", line);
					MSG_WAR(0x3A93, "Server Nbr = ", CliServNbr);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* No line on use. Great !*/
				/* Try to open a new line.*/
				err = getSDOfreeLine( d, whoami, &line );// È¡ ÐÂ SDO ÐÐ, ²¢Éè whoami  
				if (err) {
					MSG_ERR(0x1A71, "SDO error : No line free, too many SDO in progress. Aborted.", 0);
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				initSDOline(d, line, CliServNbr, index, subIndex, SDO_UPLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Îª ÉÏ´« ×´Ì¬ 
				/* Transfer data from dictionary to the line structure. */
				errorCode = objdictToSDOline(d, line); // ´Ó ×Öµä È¡Êý  Ð´Èë transfer[line] ÖÐ , Îª ´« ËÍ ×¼±¸  

				if (errorCode) { // Ð´Èë line ²»³É¹¦ 
					MSG_ERR(0x1A94, "SDO error : Unable to copy the data from object dictionary. Err code : ",
							errorCode);
					failedSDO(d, CliServNbr, whoami, index, subIndex, errorCode);
					return 0xFF;
				}
				/* Preparing the response. È¡ ×Ö½Ú ×ÜÖµ */
				//  È¡ÐèÒª ÉÏ ´« µÄ×Ö½ÚÊý , sever Ó¦´ð 
				getSDOlineRestBytes(d, line, &nbBytes);	/* Nb bytes to transfer ? */
				if (nbBytes > 4) { // >4 ×Ö½Ú, Ðè ·Ö ¶Î ´«ËÍ , ÏÈ´«ËÍ ×Ö½ÚÊý 
					/* normal transfer. (segmented). */
					/* code to send the initiate upload response. (cs = 2) */
					data[0] = (2 << 5) | 1; // »ò 1 ±íÊ¾  ´«×Ö½Ú Êý  
					data[1] = index & 0xFF;        /* LSB */
					data[2] = (index >> 8) & 0xFF; /* MSB */
					data[3] = subIndex;
					data[4] = (UNS8) nbBytes;
					data[5] = (UNS8) (nbBytes >> 8);
					data[6] = (UNS8) (nbBytes >> 16);
					data[7] = (UNS8) (nbBytes >> 24);
 					MSG_WAR(0x3A95, "SDO. Sending normal upload initiate response defined at index 0x1200 + ", nodeId);
					sendSDO(d, whoami, CliServNbr, data);
				}
				else { // ²ÉÓÃ ¿ìËÙ ´«ËÍ  
					/* Expedited upload. (cs = 2 ; e = 1) */
					data[0] = (UNS8)((2 << 5) | ((4 - nbBytes) << 2) | 3);
					data[1] = index & 0xFF;        /* LSB */
					data[2] = (index >> 8) & 0xFF; /* MSB */
					data[3] = subIndex;
					err = lineToSDO(d, line, nbBytes, data + 4); // È¡ line ÄÚÈÝ 
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					for (i = 4 + nbBytes ; i < 8 ; i++)
						data[i] = 0;
					MSG_WAR(0x3A96, "SDO. Sending expedited upload initiate response defined at index 0x1200 + ",
							CliServNbr);
					sendSDO(d, whoami, CliServNbr, data);
					/* Release the line.*/
					resetSDOline(d, line);
				}
			} /* end if I am SERVER*/
			else {
				/* I am CLIENT , ÉÏ´«µÄÊ×Ö¡. ÈôÊÇ e Ôò ±£´æ ÄÚÈÝ ºó ½áÊø, ·Ç e Ôò ±£´æ ×Ö½Ú Öµ ºó ÇëÇó ÉÏ´«(ÒÔ cs=3ÇëÇó)*/
				/* It is the response for the previous initiate upload request.*/
				/* We should find a line opened for this. */
				if (!err)
					err = d->transfers[line].state != SDO_UPLOAD_IN_PROGRESS; // Î´³õÊ¼»¯ Ôò³ö´í( client ÇëÇóÇ° Ðè ³õÊ¼, ·ñÔò³ö´í) 
				if (err) { 
					MSG_ERR(0x1A97, "SDO error : Received response for unknown upload request from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the wathdog ¸´Î»¿´ÃÅ¹· */
				RestartSDO_TIMER(line)
					index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;

				if (getSDOe(m->data[0])) { /* e Ôò ±£´æ ÄÚÈÝ, If SDO expedited ¿ìËÙ Ðè±£´æ <=4 Êý¾Ý  */
					/* nb of data to be uploaded */
					nbBytes = 4 - getSDOn2(m->data[0]);
					/* Storing the data in the line structure. */
					err = SDOtoLine(d, line, nbBytes, (*m).data + 4);// ×î¶à 4 ¸ö,  SDO ±£´æÊý¾Ý ½ line ÖÐ 
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					/* SDO expedited -> transfer finished. data are available via  getReadResultNetworkDict(). */
					MSG_WAR(0x3A98, "SDO expedited upload finished. Response received from node : ", nodeId);
					StopSDO_TIMER(line)
						d->transfers[line].count = nbBytes;
					d->transfers[line].state = SDO_FINISHED; // Éè´«ËÍ Íê³É ²¢·µ»Ø 
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷ 
					return 0;
				}
				else { /* ·Ç e Ôò ÒÔ 3  ÇëÇó ¼ÌÐø ÉÏ´« ; So, if it is not an expedited transfer */
					/* Storing the nb of data to receive. */
					if (getSDOs(m->data[0])) { // ÓÐ size ËµÃ÷ ÊÇ³¤¶È , ÔòºÏ³É 32bits µ½ nbBytes ÖÐ
						nbBytes = m->data[4] + ((UNS32)(m->data[5])<<8) + ((UNS32)(m->data[6])<<16) + ((UNS32)(m->data[7])<<24);
						err = setSDOlineRestBytes(d, line, nbBytes); // ±£´æ´óÐ¡ client 
						if (err) {
							failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
							return 0xFF;
						}
					}
					/* Requesting next segment. (cs = 3), ÒÔ 3  ÇëÇó ¼ÌÐø ÉÏ´« */
					data[0] = 3 << 5;
					for (i = 1 ; i < 8 ; i++)
						data[i] = 0;
					MSG_WAR(0x3A99, "SDO. Sending upload segment request to node : ", nodeId);
					sendSDO(d, whoami, CliServNbr, data);
				}
			} /* End if CLIENT */
			break;

		case 3: // Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5;
			/* I am SERVER , server Ö»ÄÜÊÇ ÉÏ´«µÄ ÖÐ »ò Î² */
			if (whoami == SDO_SERVER) { // È¡ ÏÂÒ»Ö¡ ÄÚÈÝ, ÅÐ¶Ï ³¤¶È <7 Ôò ÉÏ´« Î²(cs = 0; c = 1), ·ñÔò ÉÏ´« ·Ö¶Î ÖÐ(cs = 0; c = 0) 
				/* Receiving a upload segment. */
				/* A SDO transfer should have been yet initiated. */
				if (!err)
					err = d->transfers[line].state != SDO_UPLOAD_IN_PROGRESS; // Î´³õÊ¼»¯Ôò³ö´í 
				if (err) {
					MSG_ERR(0x1AA0, "SDO error : Received upload segment for unstarted trans. index 0x1200 + ",
							CliServNbr);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the wathdog ¸´Î»¿´ÃÅ¹· */
				RestartSDO_TIMER(line)
					MSG_WAR(0x3AA1, "Received SDO upload segment defined at index 0x1200 + ", CliServNbr);
				index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;
				/* Toggle test.*/
				if (d->transfers[line].toggle != getSDOt(m->data[0])) {
					MSG_ERR(0x1AA2, "SDO error : Toggle error : ", getSDOt(m->data[0]));
					failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_TOGGLE_NOT_ALTERNED);
					return 0xFF;
				}
				/* Uploading next segment. We need to know if it will be the last one. */
				getSDOlineRestBytes(d, line, &nbBytes); // ÉÏ´« , È¡×Ö½ÚÊý 
				if (nbBytes > 7) { // >7 ÖÐ¶ÎÉÏ ´« 
					/* The segment to transfer is not the last one.*/
					/* code to send the next segment. (cs = 0; c = 0) */
					data[0] = (d->transfers[line].toggle << 4);
					err = lineToSDO(d, line, 7, data + 1);
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					/* Inverting the toggle for the next tranfert. */
					d->transfers[line].toggle = ! d->transfers[line].toggle & 1;
					MSG_WAR(0x3AA3, "SDO. Sending upload segment defined at index 0x1200 + ", CliServNbr);
					sendSDO(d, whoami, CliServNbr, data);
				}
				else {
					/* Last segment. Î²¶ÎÉÏ´« */
					/* code to send the last segment. (cs = 0; c = 1) */
					data[0] = (UNS8)((d->transfers[line].toggle << 4) | ((7 - nbBytes) << 1) | 1);
					err = lineToSDO(d, line, nbBytes, data + 1);
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					for (i = nbBytes + 1 ; i < 8 ; i++)
						data[i] = 0;
					MSG_WAR(0x3AA4, "SDO. Sending last upload segment defined at index 0x1200 + ", CliServNbr);
					sendSDO(d, whoami, CliServNbr, data);
					/* Release the line */
					resetSDOline(d, line); // ¿Õ³ö line 
				}
			} /* end if SERVER*/
			else {
				/* I am CLIENT, 3 ±íÊ¾ ÏÂÔØ Ê× (server Ê× Ó¦´ð=3), ÈôÕýÈ· Ôò¼ÌÐø ÏÂÒ»Ö¡ ÏÂÔØ, len<7 Î²ÏÂÔØ, ·ñÔò ÖÐ¶Î ÏÂÔØ */
				/* It is the response for the previous initiate download request. */
				/* We should find a line opened for this. */
				if (!err) // ÈôÕýÈ· Ôò¼ÌÐø ÏÂÒ»Ö¡ ÏÂÔØ, len<7 Î²ÏÂÔØ, ·ñÔò ÖÐ¶Î ÏÂÔØ
					err = d->transfers[line].state != SDO_DOWNLOAD_IN_PROGRESS; // Î´³õÊ¼»¯ Ôò³ö´í 
				if (err) {
					MSG_ERR(0x1AA5, "SDO error : Received response for unknown download request from nodeId", nodeId);
					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					return 0xFF;
				}
				/* Reset the watchdog */
				RestartSDO_TIMER(line)
					index = d->transfers[line].index;
				subIndex = d->transfers[line].subIndex;
				/* End transmission or requesting  next segment. */
				getSDOlineRestBytes(d, line, &nbBytes); // È¡·¢ËÍ×Ö½ÚÊý 
				if (nbBytes == 0) {
					MSG_WAR(0x3AA6, "SDO End download expedited. Response received. from nodeId", nodeId);
					StopSDO_TIMER(line)
						d->transfers[line].state = SDO_FINISHED;
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷ 
					return 0x00;
				}
				if (nbBytes > 7) { // >7 Ôò ÖÐ¼ä ÏÂÔØ 
					/* more than one request to send */
					/* code to send the next segment. (cs = 0; c = 0)	*/
					data[0] = (d->transfers[line].toggle << 4);
					err = lineToSDO(d, line, 7, data + 1);
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
				}
				else {
					/* Last segment. <=7 Î² ÏÂÔØ */
					/* code to send the last segment. (cs = 0; c = 1)	*/
					data[0] = (UNS8)((d->transfers[line].toggle << 4) | ((7 - nbBytes) << 1) | 1);
					err = lineToSDO(d, line, nbBytes, data + 1);
					if (err) {
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					for (i = nbBytes + 1 ; i < 8 ; i++)
						data[i] = 0;
				}
				MSG_WAR(0x3AA7, "SDO sending download segment to nodeId", nodeId);
				sendSDO(d, whoami, CliServNbr, data);

			} /* end if I am a CLIENT		*/
			break;

		case 4: // Òì³£ Çé¿ö 
			abortCode =
				(UNS32)m->data[4] |
				((UNS32)m->data[5] << 8) |
				((UNS32)m->data[6] << 16) |
				((UNS32)m->data[7] << 24);
			/* Received SDO abort. */
			if (whoami == SDO_SERVER) {
				if (!err) {
					resetSDOline( d, line ); // ¸´Î»×´Ì¬ 
					MSG_WAR(0x3AA8, "SD0. Received SDO abort. Line released. Code : ", abortCode);
				}
				else
					MSG_WAR(0x3AA9, "SD0. Received SDO abort. No line found. Code : ", abortCode);
				/* Tips : The end user has no way to know that the server node has received an abort SDO. */
				/* Its is ok, I think.*/
			}
			else { /* If I am CLIENT */
				if (!err) {
					/* Çå³ý ¿´ÃÅ¹· . The line *must* be released by the core program. */
					StopSDO_TIMER(line)
						d->transfers[line].state = SDO_ABORTED_RCV;
					d->transfers[line].abortCode = abortCode;
					MSG_WAR(0x3AB0, "SD0. Received SDO abort. Line state ABORTED. Code : ", abortCode);
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷ 
				}
				else
					MSG_WAR(0x3AB1, "SD0. Received SDO abort. No line found. Code : ", abortCode);
			}
			break;
		case 5: /* ¿é , Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5;  Command specifier for data transmission - the client or server is the data producer */
			//  ÉÏ´«, client´«À´ subcmd: 0--ÉêÇë, 1--½áÊø, 2--×Ó¿é, 3--Æô¶¯. 
			SubCommand = getSDOblockSC(m->data[0]); // È¡ ÉÏ´« ¿é ×ÓÃüÁî  
			if (whoami == SDO_SERVER) { /* Server block upload */
				if (SubCommand == SDO_BCS_INITIATE_UPLOAD_REQUEST) { //0--ÉêÇëÉÏ´«:  ¿éÊ× Ö»ÉÏ´« size (×Ü´óÐ¡) 
				    index = getSDOindex(m->data[1],m->data[2]);
				    subIndex = getSDOsubIndex(m->data[3]);
				    MSG_WAR(0x3AB2, "Received SDO Initiate block upload defined at index 0x1200 + ",
						CliServNbr);
				    MSG_WAR(0x3AB3, "Reading at index : ", index);
				    MSG_WAR(0x3AB4, "Reading at subIndex : ", subIndex);
				    /* Search if a SDO transfer have been yet initiated */
				    if (! err) {
					    MSG_ERR(0x1A93, "SDO error : Transmission yet started at line : ", line);
					    MSG_WAR(0x3AB5, "Server Nbr = ", CliServNbr);
					    failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					    return 0xFF;
				    }
				    /* No line on use. Great !*/
				    /* Try to open a new line.*/
				    err = getSDOfreeLine( d, whoami, &line );// È¡ ÐÂ SDO ÐÐ,   ²¢Éè whoami  
				    if (err) {
					    MSG_ERR(0x1A73, "SDO error : No line free, too many SDO in progress. Aborted.", 0);
					    failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
					    return 0xFF;
				    }
				    initSDOline(d, line, CliServNbr, index, subIndex, SDO_BLOCK_UPLOAD_IN_PROGRESS); // ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ ¿é ÉÏ´« ×´Ì¬  
                    d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1; // CRC Ö§³Ö ±êÖ¾ 
                    d->transfers[line].blksize = m->data[4]; // ¿é´óÐ¡ 
				    /* Transfer data from dictionary to the line structure. */
				    errorCode = objdictToSDOline(d, line); //  ´Ó ×Öµä È¡Êý  Ð´Èë transfer[line] ÖÐ 
				    if (errorCode) {
					    MSG_ERR(0x1A95, "SDO error : Unable to copy the data from object dictionary. Err code : ",
							errorCode);
					    failedSDO(d, CliServNbr, whoami, index, subIndex, errorCode);
					    return 0xFF;
				    }
 				    /* Preparing the response.*/
					// Ó¦´ðÊ± Ðè·ÅÈë Êý¾Ý ×Ü³¤¶È nbBytes
				    getSDOlineRestBytes(d, line, &nbBytes);	/* get Nb bytes to transfer */
                    d->transfers[line].objsize = nbBytes;
                    data[0] = (6 << 5) | (1 << 1) | SDO_BSS_INITIATE_UPLOAD_RESPONSE;
					data[1] = index & 0xFF;        /* LSB */
					data[2] = (index >> 8) & 0xFF; /* MSB */
					data[3] = subIndex;
					data[4] = (UNS8) nbBytes;
					data[5] = (UNS8) (nbBytes >> 8);
					data[6] = (UNS8) (nbBytes >> 16);
					data[7] = (UNS8) (nbBytes >> 24);
					MSG_WAR(0x3A9A, "SDO. Sending normal block upload initiate response defined at index 0x1200 + ", nodeId);
					sendSDO(d, whoami, CliServNbr, data);
                }
				else if (SubCommand == SDO_BCS_END_UPLOAD_REQUEST) { // 1-- ¿é½áÊø ¶Î Ôò ¸´Î»×´Ì¬, ²»ÐèÒªÓ¦´ð  
				    MSG_WAR(0x3AA2, "Received SDO block END upload request defined at index 0x1200 + ", CliServNbr);
 				    /* A SDO transfer should have been yet initiated. */
				    if (!err)
					    err = d->transfers[line].state != SDO_BLOCK_UPLOAD_IN_PROGRESS;
				    if (err) {
					    MSG_ERR(0x1AA1, "SDO error : Received block upload request for unstarted trans. index 0x1200 + ",
							    CliServNbr);
					    failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					    return 0xFF;
				    }
                    /* Release the line */
					resetSDOline(d, line);
                }
				// 2-- ¿é ÖÐ¼ä ¶Î, ÉêÇëÉÏ´«, 3--Æô¶¯ ¿é ÉÏ´«.  Ó¦´ðÎª: ÉÏ´«Ò»Ö¡ 
				else if ((SubCommand == SDO_BCS_UPLOAD_RESPONSE) || (SubCommand == SDO_BCS_START_UPLOAD)) {
 				    /* A SDO transfer should have been yet initiated. */
					// ÈôÊÇ ¿é Ó¦´ð »ò ¿é Æô¶¯
				    if (!err)
					    err = d->transfers[line].state != SDO_BLOCK_UPLOAD_IN_PROGRESS;
				    if (err) {
					    MSG_ERR(0x1AA1, "SDO error : Received block upload response for unstarted trans. index 0x1200 + ",
							    CliServNbr);
					    failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					    return 0xFF;
				    }
				    /* Reset the wathdog */
				    RestartSDO_TIMER(line);
				    /* Uploading first or next block */
				    index = d->transfers[line].index;
				    subIndex = d->transfers[line].subIndex;
                    if (SubCommand == SDO_BCS_UPLOAD_RESPONSE) { //2-- ¿é ÖÐ¼ä ¶Î, ÉêÇëÉÏ´«
					    MSG_WAR(0x3AA2, "Received SDO block upload response defined at index 0x1200 + ", CliServNbr);
                        d->transfers[line].blksize = m->data[2]; // È¡ ¿é´óÐ¡ 
                        AckSeq = (m->data[1]) & 0x7f;  // ¿éÐòºÅ 
                        getSDOlineRestBytes(d, line, &nbBytes); // È¡ ×Ö½ÚÊý 
                        if((nbBytes == 0) && (AckSeq == d->transfers[line].seqno)){ /* ÎÞ×Ö½ÚÁË, ÇÒÐòºÅÏàµÈ, Si tout est envoy  et confirm re u on envoi un block end upload response */
                            // ·¢ËÍ×îºóÒ»¶Î data[0].cs= 6; data[0].bit0 = 1; // ±íÊ¾½áÊø
                            data[0] = (6 << 5) | ((d->transfers[line].endfield) << 2) | SDO_BSS_END_UPLOAD_RESPONSE;
                            for (i = 1 ; i < 8 ; i++)
						        data[i] = 0;
					        MSG_WAR(0x3AA5, "SDO. Sending block END upload response defined at index 0x1200 + ", CliServNbr);
					        sendSDO(d, whoami, CliServNbr, data);
                            break; // ÖÕÖ¹ case ·ÖÖ§
                        }
                        else // »¹ ÓÐ×Ö½Ú 
                            d->transfers[line].offset = d->transfers[line].lastblockoffset + 7 * AckSeq; // 7*ÐòºÅ = ×Ö½ÚÎ» 
                        
                        if(d->transfers[line].offset > d->transfers[line].count) { /* Bad AckSeq reveived (too high) */
					        MSG_ERR(0x1AA1, "SDO error : Received upload response with bad ackseq index 0x1200 + ",
							    CliServNbr);
					        failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					        return 0xFF; // ³ö´íÔò·µ»Ø 
                        }
           			}
                    else  // ¿é Æô¶¯ ,subcommand=3-- ¿é Æô¶¯
					    MSG_WAR(0x3AA2, "Received SDO block START upload defined at index 0x1200 + ", CliServNbr);
                    
                    //   ¿é ÉÏ´« 
                    d->transfers[line].lastblockoffset = (UNS8) d->transfers[line].offset;
                    for(SeqNo = 1 ; SeqNo <= d->transfers[line].blksize ; SeqNo++) { // Ò»´Î ½«Õû ¿é ·¢Íê 
                        d->transfers[line].seqno = SeqNo;
				        getSDOlineRestBytes(d, line, &nbBytes); // È¡Ðè·¢ËÍµÄ ×Ö½Ú Êý
                        if (nbBytes > 7) { // ·Ö¶à´Î·¢ËÍ 
					        /* The segment to transfer is not the last one.*/
 					        data[0] = SeqNo;
					        err = lineToSDO(d, line, 7, data + 1);
					        if (err) {
						        failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						        return 0xFF;
					        }
					        MSG_WAR(0x3AA5, "SDO. Sending upload segment defined at index 0x1200 + ", CliServNbr);
					        sendSDO(d, whoami, CliServNbr, data);
				        }
				        else {
					        /* Last segment is in this block */
					        data[0] = 0x80 | SeqNo;  // bit7=1(c=1) ±íÊ¾ ×îºóÒ»Ö¡
					        err = lineToSDO(d, line, nbBytes, data + 1);
					        if (err) {
						        failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						        return 0xFF;
					        }
					        for (i = nbBytes + 1 ; i < 8 ; i++)
						        data[i] = 0;
					        MSG_WAR(0x3AA5, "SDO. Sending last upload segment defined at index 0x1200 + ", CliServNbr);
					        sendSDO(d, whoami, CliServNbr, data);
                            d->transfers[line].endfield = (UNS8) (7 - nbBytes);
                            break;
				        }
                    }
                }
			}      /* end if SERVER */
			else { /* ¿éÏÂÔØ,  if CLIENT (block download) */
				// Æô¶¯ ¿éÏÂÔØ, »ò ÇëÇó ¿é ÏÂÔØ
                if ((SubCommand == SDO_BSS_INITIATE_DOWNLOAD_RESPONSE) || (SubCommand == SDO_BSS_DOWNLOAD_RESPONSE)) {
                    /* We should find a line opened for this. */
                    if (!err)
                        err = d->transfers[line].state != SDO_BLOCK_DOWNLOAD_IN_PROGRESS;
                    if (err) {
                        MSG_ERR(0x1AAA, "SDO error : Received response for unknown block download request from node id", nodeId);
                        failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
                        return 0xFF;
                    }
                    /* Reset the watchdog */
                    RestartSDO_TIMER(line)
                    if (SubCommand == SDO_BSS_INITIATE_DOWNLOAD_RESPONSE) { //¿éÏÂÔØ³õÊ¼ÇëÇó³É¹¦, clientÔò±£´æ¿éÊýblksize,crc±êÖ¾, subcommand==0, ¿éÏÂÔØ ³õÊ¼³É¹¦
                           index = d->transfers[line].index;
                        subIndex = d->transfers[line].subIndex;
                        d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1;
                        d->transfers[line].blksize = m->data[4];
                    }
                    else {  // ¿éÏÂÔØ ÖÐ ¶Î Ó¦´ð, client ÏìÓ¦ , 
                    	d->transfers[line].blksize = m->data[2];  // ¿éÊý
                        AckSeq = (m->data[1]) & 0x7f;			//  ÐòºÅ 
                        getSDOlineRestBytes(d, line, &nbBytes); // È¡»¹ÐèÏÂÔØ µÄ ×Ö½ÚÊý 	
                        if((nbBytes == 0) && (AckSeq == d->transfers[line].seqno)){ /* Si tout est envoyÃ© et confirmÃ© reÃ§u on envoi un block end download request */
                      		// ---- Êý¾ÝÏÂÔØ Íê³É, ÇÒ Ó¦´ð³É¹¦ Ôò ·¢ËÍ ×îºó Ö¡ 
                            data[0] = (6 << 5) | ((d->transfers[line].endfield) << 2) | SDO_BCS_END_DOWNLOAD_REQUEST;
                            for (i = 1 ; i < 8 ; i++)
						        data[i] = 0;
					        MSG_WAR(0x3AA5, "SDO. Sending block END download request defined at index 0x1200 + ", CliServNbr);
					        sendSDO(d, whoami, CliServNbr, data);
                            break;
                        }
                        else // ÒÆ¶¯ Æ«ÒÆÁ¿ 
                            d->transfers[line].offset = d->transfers[line].lastblockoffset + 7 * AckSeq;
                        // ¼ì²âÆ«ÒÆ Á¿  ÊÇ·ñ Òç³ö , Òç³ö Ôò·µ»Ø 
                        if(d->transfers[line].offset > d->transfers[line].count) { /* Bad AckSeq reveived (too high) */
					        MSG_ERR(0x1AA1, "SDO error : Received upload segment with bad ackseq index 0x1200 + ",
							    CliServNbr);
					        failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
					        return 0xFF;
                        }
					}
					// client ¼ÌÐø ÏÂÔØ block ¿é   
                 	d->transfers[line].lastblockoffset = (UNS8) d->transfers[line].offset;
                	for(SeqNo = 1 ; SeqNo <= d->transfers[line].blksize ; SeqNo++) { // Ò»´Î·¢Íê ËùÓÐ¿é 
                        d->transfers[line].seqno = SeqNo;
				        getSDOlineRestBytes(d, line, &nbBytes);
                        if (nbBytes > 7) {
					        /* The segment to transfer is not the last one.*/
 					        data[0] = SeqNo;
					        err = lineToSDO(d, line, 7, data + 1);
					        if (err) {
						        failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						        return 0xFF;
					        }
					        MSG_WAR(0x3AAB, "SDO. Sending download segment to node id ", nodeId);
					        sendSDO(d, whoami, CliServNbr, data);
				        }
				        else {
					        /* Last segment is in this block , ·¢×îºóÒ»¿é */
					        data[0] = 0x80 | SeqNo;
					        err = lineToSDO(d, line, nbBytes, data + 1);
					        if (err) {
						        failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_GENERAL_ERROR);
						        return 0xFF;
					        }
					        for (i = nbBytes + 1 ; i < 8 ; i++)
						        data[i] = 0;
					        MSG_WAR(0x3AAB, "SDO. Sending last download segment to node id ", nodeId);
					        sendSDO(d, whoami, CliServNbr, data);
                            d->transfers[line].endfield = (UNS8) (7 - nbBytes);
                            break;
				        }
                    }
				}
				else if (SubCommand == SDO_BSS_END_DOWNLOAD_RESPONSE) { // ×îºó¿éÏìÓ¦, ½áÊø
					MSG_WAR(0x3AAC, "SDO End block download response from nodeId", nodeId);
					StopSDO_TIMER(line)
					d->transfers[line].state = SDO_FINISHED;
					if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷ 
					return 0x00;
				}
				else { // ÆäËü Ôò³ö´í 
			    	MSG_ERR(0x1AAB, "SDO error block download : Received wrong subcommand from nodeId", nodeId);
    				failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
	    			return 0xFF;
				}
			}      /* end if CLIENT */
			break;
		case 6: /* ¿é, Ê×: 1,3; 2,2; 6,5; 5,6,5; ÖÐ: 0,1; 3,0; Î²:0,1;3,0;6,5; Command specifier for data reception - the client or server is the data consumer */
			if (whoami == SDO_SERVER) { /* ÏÂÔØ Ê×(size) ÖÐ(data) Î²(crc) Ðè±£´æ, Server block download */
				if (err) { // ÓÐ´íÎó 
					/* ÎÞÊý¾ÝÍ·, Ôò·µ»Ø  Nothing already started */
					SubCommand = (m->data[0]) & 1;
					if (SubCommand != SDO_BCS_INITIATE_DOWNLOAD_REQUEST) {
			    	    MSG_ERR(0x1AAC, "SDO error block download : Received wrong subcommand from node id", nodeId);
    				    failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
	    			    return 0xFF;
				    }
					index = getSDOindex(m->data[1],m->data[2]);
					subIndex = getSDOsubIndex(m->data[3]);
					MSG_WAR(0x3A9B, "Received SDO block download initiate defined at index 0x1200 + ",
						CliServNbr);
					MSG_WAR(0x3A9B, "Writing at index : ", index);
					MSG_WAR(0x3A9B, "Writing at subIndex : ", subIndex);
					/* Try to open a new line. */
					err = getSDOfreeLine( d, whoami, &line ); // È¡ ÐÂ SDO ÐÐ, ²¢Éè whoami  
					if (err) {
						MSG_ERR(0x1A89, "SDO error : No line free, too many SDO in progress. Aborted.", 0);
						failedSDO(d, CliServNbr, whoami, index, subIndex, SDOABT_LOCAL_CTRL_ERROR);
						return 0xFF;
					}
					initSDOline(d, line, CliServNbr, index, subIndex, SDO_BLOCK_DOWNLOAD_IN_PROGRESS);// ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ ÏÂÔØ  ×´Ì¬ 
                    d->transfers[line].rxstep = RXSTEP_STARTED;
                    d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1;
					if ((m->data[0]) & 2)	/* if data set size is indicated */
                    	d->transfers[line].objsize = (UNS32)m->data[4] + (UNS32)m->data[5]*256 + (UNS32)m->data[6]*256*256 + (UNS32)m->data[7]*256*256*256;
                    data[0] = (5 << 5) | SDO_BSS_INITIATE_DOWNLOAD_RESPONSE; // A0
					data[1] = (UNS8) index;        /* LSB */
					data[2] = (UNS8) (index >> 8); /* MSB */
					data[3] = subIndex;
					data[4] = SDO_BLOCK_SIZE;
					data[5] = data[6] = data[7] = 0;
					MSG_WAR(0x3AAD, "SDO. Sending block download initiate response - index 0x1200 + ", CliServNbr);
					sendSDO(d, whoami, CliServNbr, data);
				}
				// ÎÞ´íÎó , ÏÂÔØ Ê×(size) ÖÐ(data) Î²(crc) Ðè±£´æ
				else if (d->transfers[line].rxstep == RXSTEP_STARTED) { // ÖÐ¼ä¿é , ±£´æ 7 data, seqno
					MSG_WAR(0x3A9B, "Received SDO block download data segment - index 0x1200 + ", CliServNbr);
    		    	RestartSDO_TIMER(line)
					SeqNo = m->data[0] & 0x7F; // seqno
					if (m->data[0] & 0x80) {	/* c==1?  Last segment ? , ×îºóÒ» ¿é */
						// ×îºó¿é Èô ÐòºÅÕýÈ· Ôò ¿½±´ Êý¾Ý µ½ tmpData
					    if(SeqNo == (d->transfers[line].seqno + 1)) { // ÊÇ×îºó¿é, Ö¡ ºÅ ÕýÈ· Ôò ¿½±´ Êý¾Ý µ½ tmpData ÖÐ
							d->transfers[line].rxstep = RXSTEP_END;
							d->transfers[line].seqno = SeqNo;
							/* Store the data temporary because we don't know yet how many bytes do not contain data */
							memcpy(d->transfers[line].tmpData, m->data, 8); // ×îºó¿é ±£´æÊý¾Ý µ½ tmpData 
						}
						// ×îºó¿é ,  ·¢ËÍÓ¦´ð, ²»±Øµ½ SDO_BLOCK_SIZE ²Å·¢ -------
						data[0] = (5 << 5) | SDO_BSS_DOWNLOAD_RESPONSE; // ÖÐ¼ä ¿é 
						data[1] = d->transfers[line].seqno;
						data[2] = SDO_BLOCK_SIZE;
						data[3] = data[4] = data[5] = data[6] = data[7] = 0;
						MSG_WAR(0x3AAE, "SDO. Sending block download response - index 0x1200 + ", CliServNbr);
						sendSDO(d, whoami, CliServNbr, data);
                        d->transfers[line].seqno = 0; // ÐòºÅ Çå 0 
					}
					else { // ·Ç ×îºó¿é // ÖÐ¼ä ¶Î , ±£´æÊý¾Ý µ½ line ÖÐ 
					   	if (SeqNo == (d->transfers[line].seqno + 1)) {	
							d->transfers[line].seqno = SeqNo;
							/* Store the data in the transfer structure. */
							err = SDOtoLine(d, line, 7, (*m).data + 1); //  7 ¸ö,   SDO ±£´æÊý¾Ý µ½ line ÖÐ 
							if (err) {
								failedSDO(d, CliServNbr, whoami, d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERAL_ERROR);
								return 0xFF;
							}
						}
						if (SeqNo == SDO_BLOCK_SIZE) { // µ½×î ºó ÐòºÅ Ôò ÖØÐÂ ·¢¿é ÏÂÔØ
							data[0] = (5 << 5) | SDO_BSS_DOWNLOAD_RESPONSE;
							data[1] = d->transfers[line].seqno;
							data[2] = SDO_BLOCK_SIZE;
							data[3] = data[4] = data[5] = data[6] = data[7] = 0;
							MSG_WAR(0x3AAE, "SDO. Sending block download response - index 0x1200 + ", CliServNbr);
							sendSDO(d, whoami, CliServNbr, data);
                            d->transfers[line].seqno = 0; // ÐòºÅ Çå 0 
						}
					}
				}
				else if (d->transfers[line].rxstep == RXSTEP_END) { /* ¿éÎ² Ó¦´ðºó½áÊø, endphase */
					MSG_WAR(0x3A9B, "Received SDO block download end request - index 0x1200 + ", CliServNbr);
					/* here store remaining bytes in tmpData to line, check size and confirm or abort */
					if ((m->data[0] & 1) != SDO_BCS_END_DOWNLOAD_REQUEST) { // ·Ç 1 Ôò³ö´í 
		    			MSG_ERR(0x1AAD, "SDO error block download : Received wrong subcommand - index 0x1200 + ", CliServNbr);
    					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
	    				return 0xFF;
					}
    		    	RestartSDO_TIMER(line)
					NbBytesNoData = (m->data[0]>>2) & 0x07; // È·¶¨ ¸Õ½ÓÊÕ¿é µÄ×Ö½ÚÊý , ÄÚÈÝ ÒÑ·ÅÔÚ tmpData ÖÐ 
					/* ±£´æ×îºóÖ¡,  Store the data in the transfer structure. */
					err = SDOtoLine(d, line, 7-NbBytesNoData, d->transfers[line].tmpData + 1);// ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ 
					if (err) {
						failedSDO(d, CliServNbr, whoami, d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					// »¹ÓÐ crc Î´ÏìÓ¦ 
					if(d->transfers[line].objsize){ /* ÈôÓÐ size, µ« len ²»µÈ Ôò±¨´í. If size was indicated in the initiate request */
						if (d->transfers[line].objsize != d->transfers[line].offset){
		    					MSG_ERR(0x1AAE, "SDO block download : sizes do not match - index 0x1200 + ", CliServNbr);
    							failedSDO(d, CliServNbr, whoami, d->transfers[line].index, d->transfers[line].subIndex, SDOABT_LOCAL_CTRL_ERROR);
	    						return 0xFF;
						}
					}
					// ·¢ËÍ Ó¦´ð; data[0].bit0=1 ±íÊ¾ ×îºóÖ¡ Ó¦´ð
					data[0] = (5 << 5) | SDO_BSS_END_DOWNLOAD_RESPONSE;
					for (i = 1 ; i < 8 ; i++)
						data[i] = 0;
					MSG_WAR(0x3AAF, "SDO. Sending block download end response - index 0x1200 + ", CliServNbr);
					sendSDO(d, whoami, CliServNbr, data);
					/* Ð´Èë×Öµä, Transfering line data to object dictionary. */
					errorCode = SDOlineToObjdict(d, line); //  Èô CallbackList ÖÐ ÓÐ»Øµ÷º¯Êý, Ôòµ÷ÓÃ  
					if (errorCode) {
						MSG_ERR(0x1AAF, "SDO error : Unable to copy the data in the object dictionary", 0);
						failedSDO(d, CliServNbr, whoami, d->transfers[line].index, d->transfers[line].subIndex, errorCode);
						return 0xFF;
					}
					/* ÊÍ·Å  line,  Release of the line */
					resetSDOline(d, line);
					MSG_WAR(0x3AAF, "SDO. End of block download defined at index 0x1200 + ", CliServNbr);
				}
		    }      /* end if SERVER */
		    else { /* if CLIENT (block upload) */
				// Client ÉÏ´« 
				if (err) {
       				/* Nothing already started */
			    	MSG_ERR(0x1AAD, " block upload : no transmission started", nodeId);
    				failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
	    			return 0xFF;
				}
    			RestartSDO_TIMER(line)
				if (d->transfers[line].rxstep == RXSTEP_INIT) { // ¿éÉÏ´« µÄ ³õÊ¼ Ó¦´ð 
				    if ((m->data[0] & 1) == SDO_BSS_INITIATE_UPLOAD_RESPONSE) {
						// ÇëÇó Æô¶¯ ¿é ÉÏ´«
					    MSG_WAR(0x3A9C, "Received SDO block upload response from node id ", nodeId);
						d->transfers[line].rxstep = RXSTEP_STARTED;
                        d->transfers[line].peerCRCsupport = ((m->data[0])>>2) & 1;
					    if ((m->data[0]) & 2)	/* if data set size is indicated */
                    	    d->transfers[line].objsize = (UNS32)m->data[4] + (UNS32)m->data[5]*256 + (UNS32)m->data[6]*256*256 + (UNS32)m->data[7]*256*256*256;
                        data[0] = (5 << 5) | SDO_BCS_START_UPLOAD;
					    for (i = 1 ; i < 8 ; i++)
						    data[i] = 0;
                        MSG_WAR(0x3AB6, "SDO. Sending block upload start to node id ", nodeId);
					    sendSDO(d, whoami, CliServNbr, data);
                    }
                }
				else if (d->transfers[line].rxstep == RXSTEP_STARTED) { // ÒÑÆô¶¯ 
					SeqNo = m->data[0] & 0x7F;
					if (m->data[0] & 0x80) {	/* ×îºó Ö¡ Last segment ? */
					    if(SeqNo == (d->transfers[line].seqno + 1)) {
							d->transfers[line].rxstep = RXSTEP_END;
							d->transfers[line].seqno = SeqNo;
							/* Store the data temporary because we don't know yet how many bytes do not contain data */
							memcpy(d->transfers[line].tmpData, m->data, 8); // ±£´æ tmpData ÖÐ
						}
						//-- ·¢ËÍÓ¦´ð ------
						data[0] = (5 << 5) | SDO_BCS_UPLOAD_RESPONSE;
						data[1] = d->transfers[line].seqno;
						data[2] = SDO_BLOCK_SIZE;
						data[3] = data[4] = data[5] = data[6] = data[7] = 0;
						MSG_WAR(0x3AB7, "SDO. Sending block upload response to node id ", nodeId);
						sendSDO(d, whoami, CliServNbr, data);
                        d->transfers[line].seqno = 0;
					}
					else { // ·Ç×îºóÖ¡ , Ôò±£´æÄÚÈÝ µ½ line ÖÐ 
					   	if (SeqNo == (d->transfers[line].seqno + 1)) {	// ÐòºÅÏàµÈ Ôò±£´æ 
							d->transfers[line].seqno = SeqNo;
							/* Store the data in the transfer structure. */
							err = SDOtoLine(d, line, 7, (*m).data + 1);//  7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ 
							if (err) {
								failedSDO(d, CliServNbr, whoami, d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERAL_ERROR);
								return 0xFF;
							}
						}
						//---- µ½ ×î´ó bksize=SDO_BLOCK_SIZE, Ôò·¢ËÍ ÔÙ´Î ¿éÇëÇó 
						if (SeqNo == SDO_BLOCK_SIZE) {
							data[0] = (5 << 5) | SDO_BCS_UPLOAD_RESPONSE;
							data[1] = d->transfers[line].seqno;
							data[2] = SDO_BLOCK_SIZE;
							data[3] = data[4] = data[5] = data[6] = data[7] = 0;
							MSG_WAR(0x3AAE, "SDO. Sending block upload response to node id ", nodeId);
							sendSDO(d, whoami, CliServNbr, data);
                            d->transfers[line].seqno = 0;
						}
					}
				}
				else if (d->transfers[line].rxstep == RXSTEP_END) { /* ×îºóÖ¡,  endphase */
					/* here store remaining bytes in tmpData to line, check size and confirm or abort */
					if ((m->data[0] & 1) != SDO_BSS_END_UPLOAD_RESPONSE) { // ±êÖ¾²»¶Ô Ôò³ö´í 
			    		MSG_ERR(0x1AAD, " block upload : Received wrong --node ", nodeId);
    					failedSDO(d, CliServNbr, whoami, 0, 0, SDOABT_LOCAL_CTRL_ERROR);
	    				return 0xFF;
					}
					//---- ×ªÒÆ tmpData Êý¾Ý µ½ line ÖÐ 
					NbBytesNoData = (m->data[0]>>2) & 0x07; // 
					/* Store the data in the transfer structure. */
					err = SDOtoLine(d, line, 7-NbBytesNoData, d->transfers[line].tmpData + 1);//  ×î¶à 7 ¸ö,  SDO ±£´æÊý¾Ý µ½ line ÖÐ 
					if (err) {
						failedSDO(d, CliServNbr, whoami, d->transfers[line].index,  d->transfers[line].subIndex, SDOABT_GENERAL_ERROR);
						return 0xFF;
					}
					//--- Èô×Ö½Ú ²»¶Ô Ôò±¨´í ²¢·µ»Ø 
					if(d->transfers[line].objsize){ /* If size was indicated in the initiate request */
						if (d->transfers[line].objsize != d->transfers[line].offset){
			    				MSG_ERR(0x1AAE, " block download : sizes not match --nod ", nodeId);
    							failedSDO(d, CliServNbr, whoami, d->transfers[line].index, d->transfers[line].subIndex, SDOABT_LOCAL_CTRL_ERROR);
	    						return 0xFF;
						}
					}
					//--- ·¢ËÍ½áÊø Ö¡ -----
					data[0] = (5 << 5) | SDO_BCS_END_UPLOAD_REQUEST;
					for (i = 1 ; i < 8 ; i++)
						data[i] = 0;
					MSG_WAR(0x3AAF, "SDO. Sending block upload end request to node id ", nodeId);
					sendSDO(d, whoami, CliServNbr, data);
					MSG_WAR(0x3AAF, "SDO. End of block upload request", 0);
                    StopSDO_TIMER(line)
					d->transfers[line].state = SDO_FINISHED;
				    if(d->transfers[line].Callback) (*d->transfers[line].Callback)(d,nodeId);// SDO ½áÊøÊ± »Øµ÷ 
				}
			}      /* end if CLIENT */
			break;
		default:
			/* Error : Unknown cs */
			MSG_ERR(0x1AB2, "SDO. Received unknown command specifier : ", cs);
			return 0xFF;

	} /* End switch */
	return 0;
}


/*!
 **
 **
 ** @param d
 ** @param nodeId
 **
 ** @return
 ** 	0xFF : No SDO client available
 **     0xFE : Not found
 **     otherwise : SDO client number
 **/
UNS8 GetSDOClientFromNodeId( CO_Data* d, UNS8 nodeId ) //ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE
{
	UNS8 SDOfound = 0;
	UNS8 CliNbr;
	UNS16 lastIndex;
	UNS16 offset;
	UNS8 nodeIdServer;

	offset = d->firstIndex->SDO_CLT;
	lastIndex = d->lastIndex->SDO_CLT;
	if (offset == 0) {
		MSG_ERR(0x1AC6, "No SDO client index found for nodeId ", nodeId);
		return 0xFF;
	}
	CliNbr = 0;
	while (offset <= lastIndex) {
		if (d->objdict[offset].bSubCount <= 3) {
			MSG_ERR(0x1AC8, "Sub 3  not found at index ", 0x1280 + CliNbr);
			return 0xFF;
		}
		/* looking for the server nodeId */
		nodeIdServer = *((UNS8*) d->objdict[offset].pSubindex[3].pObject); //ObjDict_obj1280_Node_ID_of_the_SDO_Server
		MSG_WAR(0x1AD2, "index : ", 0x1280 + CliNbr);
		MSG_WAR(0x1AD3, "nodeIdServer : ", nodeIdServer);

		if(nodeIdServer == nodeId) { // ÕÒµ½ Í¨ÐÅ nodeIdServer Îª  ÐèÒªµÄ nodeId 
			SDOfound = 1;
			break;
		}
		offset++;
		CliNbr++;
	} /* end while */
	if (!SDOfound) {
		MSG_WAR(0x1AC9, "SDO No preset client found to communicate with node : ", nodeId);
		return 0xFE;
	}
	MSG_WAR(0x3AD0,"        SDO client defined at index  : ", 0x1280 + CliNbr);

	return CliNbr;
}


/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param count
 ** @param dataType
 ** @param data
 ** @param Callback
 ** @param endianize
 **
 ** @return
 **/
 // BytesCnt 
void OthertoCharCpy(int BytesCnt,void * pTarget,void * pSource,int dataType) // ÆäËüÀàÐÍ Êý¾Ý ×ª»»µ½ ×Ö·û ÐÍ ¿½±´
{
	int i,j;

		/* Copy data to transfers structure. */
		i = 0;
		for (j = 0 ; j < BytesCnt ; j++) { // ×î´ó 1024bytes , ÓÉ SDO_MAX_LENGTH_TRANSFER ¶¨
//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
//# ifdef CANOPEN_BIG_ENDIAN
//		if (dataType == 0 && endianize)
//			d->transfers[line].data[count - 1 - j] = ((char *)data)[j];
//		else /* String of bytes. */
//			d->transfers[line].data[j] = ((char *)data)[j];
//#  else
		switch(dataType)
		{
			case	int16 :        
			case	uint16:
			{ 
				int dx = ((int *)pSource)[j/2];
				((char *)pTarget)[i++] = (dx & 0x0FF) ;
				j++;
				((char *)pTarget)[i++] = (dx>>8) & 0x0FF ;
				break;    
			}   
			case	int32 :       
			case	uint32:        
			case	real32: 
			{ 
				long dx = ((long *)pSource)[j/4];
				((char *)pTarget)[i++] = (dx & 0x0FF) ;
				j++;
				((char *)pTarget)[i++] = (dx>>8) & 0x0FF ;
				j++;
				((char *)pTarget)[i++] = (dx>>16) & 0x0FF ;
				j++;
				((char *)pTarget)[i++] = (dx>>24) & 0x0FF ;
				break;   
			}   
			case	boolean:      
			case	int8  :        
			case	uint8 :  
			default:      
				((char *)pTarget)[i++] = ((char *)pSource)[j]; // ×î¶à 32 bytes
				break;
		} 
		//((char *)pTarget)[i++] = ((char *)pSource)[j]; // ×î¶à 32 bytes
//#  endif
	}
}

 /* SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE */
INLINE UNS8 _writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callback, UNS8 endianize, UNS8 useBlockMode)
{
	UNS8 err;
	UNS8 line;
	UNS8 CliNbr;
	//UNS32 j;
	UNS8 i;
	UNS8 buf[8];

	MSG_WAR(0x3AC0, "Send SDO to write in the dictionary of node : ", nodeId);
	MSG_WAR(0x3AC1, "                                   At index : ", index);
	MSG_WAR(0x3AC2, "                                   subIndex : ", subIndex);
	MSG_WAR(0x3AC3, "                                   nb bytes : ", count);

	if(count > SDO_MAX_LENGTH_TRANSFER ) {// ÄÚ´æÒç³ö. SDOABT_OUT_OF_MEMORY;
		ssprintf("\n SDO_err:RAM_OVERFLOW,count=%ul>512",count);	// SDO ×î³¤ ³¬³ö 512 £¬µ÷ÓÃ³ö´í
		return 0xFF; // Added by wuyj 2018.08.14
	}
	/* First let's find the corresponding SDO client in our OD  */
	CliNbr = GetSDOClientFromNodeId( d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE
	if(CliNbr >= 0xFE) // FF-->no Client, FE-->there Client,but no nodeId
		return CliNbr;
	/* Verify that there is no SDO communication yet. */
	err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);  //  ·Ç¸´Î», ·ÇÖÕÖ¹, Ôò·µ»Ø 0,  ²¢È¡»Ø ¸Ã SDO ÐÐºÅ 
	if (!err) {  // ÔÚÊ¹ÓÃ Ôò·µ»Ø, ÎÞ ´íÎó, ±íÊ¾ SDO ÒÑ¿ªÊ¼
		MSG_ERR(0x1AC4, "SDO error : yet established with node : ", nodeId);
		return 0xFF;
	}
	/* Taking the line ... */
	err = getSDOfreeLine( d, SDO_CLIENT, &line ); // È¡ ÐÂ SDO ÐÐ,²¢Éè whoami  
	if (err) { // ÓÐ´íÎó, ±íÊ¾ ÒÑÎÞ SDO ÐÐ Ôò·µ»Ø 
		MSG_ERR(0x1AC5, "SDO error : No line free, Aborted for node : ", nodeId);
		return (0xFF);
	}
	else
		MSG_WAR(0x3AE1, "Transmission on line : ", line);
    if(useBlockMode) { // ¿éÄ£Ê½ Ôò³õÊ¼ SDO ÐÐÎª ¿é ÏÂÔØ ×´Ì¬ 
	    initSDOline(d, line, CliNbr, index, subIndex, SDO_BLOCK_DOWNLOAD_IN_PROGRESS);// ÓÐ³¬Ê±Éè¶¨, ÉèÖÃ Ê×Ö¡ ×´Ì¬ 
	    d->transfers[line].objsize = count; // ±£´æ ´óÐ¡ 
    }
    else  // ¿ìËÙÄ£Ê½, Ôò ³õÊ¼ SDO ÐÐÎª ¿ìËÙÏÂÔØ ×´Ì¬ 
	    initSDOline(d, line, CliNbr, index, subIndex, SDO_DOWNLOAD_IN_PROGRESS);// ÓÐ³¬Ê±Éè¨, ÉèÖÃ Ê×Ö¡ ×´Ì¬ 
	d->transfers[line].count = count;
	d->transfers[line].dataType = dataType;

//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	OthertoCharCpy(count,d->transfers[line].data,data,dataType); //CANOPEN_BIG_ENDIAN

    if(useBlockMode) {
	    buf[0] = (6 << 5) | (1 << 1 );   /* CCS = 6 , CC = 0 , S = 1 , CS = 0 */
 	    for (i = 0 ; i < 4 ; i++)
		    buf[i+4] = (UNS8)((count >> (i<<3))); /* i*8 */
    }
    else {
	    /* Send the SDO to the server. Initiate download, cs=1. */
	    if (count <= 4) { /* Expedited transfer */
		    buf[0] = (UNS8)((1 << 5) | ((4 - count) << 2) | 3);
		    for (i = 4 ; i < 8 ; i++)
			    buf[i] = d->transfers[line].data[i - 4];
		    d->transfers[line].offset = count;
	    }
	    else { /** Normal transfer */
		    buf[0] = (1 << 5) | 1;
		    for (i = 0 ; i < 4 ; i++)
			    buf[i+4] = (UNS8)((count >> (i<<3))); /* i*8 */
	    }
    }
	buf[1] = index & 0xFF;        /* LSB */
	buf[2] = (index >> 8) & 0xFF; /* MSB */
	buf[3] = subIndex;

	d->transfers[line].Callback = Callback; // ÉèÖÃ SDO »Øµ÷º¯Êý, SDO ½áÊøÊ±µ÷ÓÃ  

	err = sendSDO(d, SDO_CLIENT, CliNbr, buf);
	if (err) {
		MSG_ERR(0x1AD1, "SDO error while sending SDO to node: ", nodeId);
		/* release the line */
		resetSDOline(d, line);
		return 0xFF;
	}
	

	return 0;
}
//INLINE UNS8 _writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callback, UNS8 endianize, UNS8 useBlockMode)
//{
//	UNS8 ret = L_writeNetworkDict(d,nodeId,index,subIndex,count,dataType,data,Callback,endianize,useBlockMode);
//	if(ret != 0)
//	{
//		ssprintf(" WSDOerr ");
//	}
//	return ret;
//}


/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param count
 ** @param dataType
 ** @param data
 ** @param useBlockMode
 **
 ** @return
 **/
UNS8 writeNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index,UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, UNS8 useBlockMode)
{
	return _writeNetworkDict (d, nodeId, index, subIndex, count, dataType, data, NULL, 1, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE 

}

/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param count
 ** @param dataType
 ** @param data
 ** @param Callback
 ** @param useBlockMode
 **
 ** @return
 **/
UNS8 writeNetworkDictCallBack (CO_Data* d, UNS8 nodeId, UNS16 index,
		UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callback, UNS8 useBlockMode)
{
	return _writeNetworkDict (d, nodeId, index, subIndex, count, dataType, data, Callback, 1, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE
}

UNS8 writeNetworkDictCallBackAI (CO_Data* d, UNS8 nodeId, UNS16 index,
		UNS8 subIndex, UNS32 count, UNS8 dataType, void *data, SDOCallback_t Callback, UNS8 endianize, UNS8 useBlockMode)
{
	UNS8 ret;
	UNS16 lastIndex;
	UNS16 offset;
	UNS8 nodeIdServer;
	//UNS8 i;

	ret = _writeNetworkDict (d, nodeId, index, subIndex, count, dataType, data, Callback, endianize, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE
	if(ret == 0xFE) // 0xFE ±í nodeId ²»Í¬ ,Èô nodeIdServer==0 ÔòÖØÉè nodeId ÔÙ SDO Í¨ÐÅ 
	{
		offset = d->firstIndex->SDO_CLT;
		lastIndex = d->lastIndex->SDO_CLT;
		if (offset == 0)
		{
			MSG_ERR(0x1AC6, " No SDO client index found", 0);
			return 0xFF;
		}
		//i = 0;
		while (offset <= lastIndex)
		{
			if (d->objdict[offset].bSubCount <= 3)
			{
				MSG_ERR(0x1AC8, "Sub 3 not found at index ", 0x1280 + i);
				return 0xFF;
			}
			nodeIdServer = *(UNS8*) d->objdict[offset].pSubindex[3].pObject;
			if(nodeIdServer == 0) // nodeIdServer ==0 Éè nodeId ºóÔÙÍ¨ÐÅ 
			{
				*(UNS32*)d->objdict[offset].pSubindex[1].pObject = (UNS32)(0x600 + nodeId);
				*(UNS32*)d->objdict[offset].pSubindex[2].pObject = (UNS32)(0x580 + nodeId);
				*(UNS8*) d->objdict[offset].pSubindex[3].pObject = nodeId;
				return _writeNetworkDict (d, nodeId, index, subIndex, count, dataType, data, Callback, endianize, useBlockMode);//SDO Ïò nodeId ·¢ËÍ data , ÎÞ¿Í»§0xFF, nodeId²»Í¬: 0xFE
			}
			offset++;
		}
		return 0xFF;
	}
	else if(ret == 0)
	{
		return 0;
	}
	else
	{
		return 0xFF;
	}
}

/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param dataType
 ** @param Callback
 ** @param useBlockMode
 **
 ** @return
 **/
INLINE UNS8 _readNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode) // SDO ÉÏÔØ Êý¾Ý
{
	UNS8 err;
	UNS8 i;
	UNS8 CliNbr;
	UNS8 line;// SDO ÉÏÔØ Êý¾Ý
	UNS8 data[8];

	MSG_WAR(0x3AD5, "Send SDO to read in the dictionary of node : ", nodeId);
	MSG_WAR(0x3AD6, "                                  At index : ", index);
	MSG_WAR(0x3AD7, "                                  subIndex : ", subIndex);

	/* First let's find the corresponding SDO client in our OD  */
	CliNbr = GetSDOClientFromNodeId( d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE
	if(CliNbr >= 0xFE) // 0xFF-->ÎÞClient, 0xFE-->nodeId ²»Í¬ 
		return CliNbr;

	/* Verify that there is no SDO communication yet. */
	err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);// È·ÈÏ ¸Ã ¿Í»§ ·Ç¸´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø ¸Ã SDO ÐÐºÅ
	if (!err) { // ÎÞ´íÎó ±íÊ¾ SDO ÔÚÓÃ, Ðè·µ»Ø 
		MSG_ERR(0x1AD8, "SDO error : yet established with node : ", nodeId);
		return 0xFF;
	}
	/* Taking the line ... */
	err = getSDOfreeLine( d, SDO_CLIENT, &line );// È¡ ÐÂ SDO ÐÐ, ²¢Éè whoami 
	if (err) {
		MSG_ERR(0x1AD9, "SDO error : No line free,Aborted for node : ", nodeId);
		return (0xFF);
	}
	else
		MSG_WAR(0x3AE0, "Transmission on line : ", line);

    if(useBlockMode) { // ¿éÄ£Ê½ 
	    initSDOline(d, line, CliNbr, index, subIndex, SDO_BLOCK_UPLOAD_IN_PROGRESS);// ÉèÎª ¿éÉÏÔØ ×´Ì¬
	    /* Send the SDO to the server. Initiate block upload, cs=0. */
	    d->transfers[line].dataType = dataType;
	    data[0] = (5 << 5) | SDO_BCS_INITIATE_UPLOAD_REQUEST;
	    data[1] = index & 0xFF;        /* LSB */
	    data[2] = (index >> 8) & 0xFF; /* MSB */
	    data[3] = subIndex;
	    data[4] = SDO_BLOCK_SIZE;
	    for (i = 5 ; i < 8 ; i++)
		    data[i] = 0;
    }
    else {
	    initSDOline(d, line, CliNbr, index, subIndex, SDO_UPLOAD_IN_PROGRESS);// ÉèÎª ¿ìËÙÉÏÔØ ×´Ì¬ 
	    /* Send the SDO to the server. Initiate upload, cs=2. */
	    d->transfers[line].dataType = dataType;
	    data[0] = (2 << 5);
	    data[1] = index & 0xFF;        /* LSB */
	    data[2] = (index >> 8) & 0xFF; /* MSB */
	    data[3] = subIndex;
	    for (i = 4 ; i < 8 ; i++)
		    data[i] = 0;
    }
	d->transfers[line].Callback = Callback; // ÉèÖÃ SDO »Øµ÷º¯Êý, SDO ½áÊøÊ±µ÷ÓÃ 
	err = sendSDO(d, SDO_CLIENT, CliNbr, data);
	if (err) {
		MSG_ERR(0x1AE5, " Err while sending SDO to node : ", nodeId);
		/* release the line */
		resetSDOline(d, line);
		return 0xFF;
	}
	return 0;
}

/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param dataType
 ** @param useBlockMode
 **
 ** @return
 **/
UNS8 readNetworkDict (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, UNS8 useBlockMode)
{
	return _readNetworkDict (d, nodeId, index, subIndex, dataType, NULL, useBlockMode); // SDO ÉÏÔØ Êý¾Ý
}

/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param index
 ** @param subIndex
 ** @param dataType
 ** @param Callback
 ** @param useBlockMode
 **
 ** @return
 **/
UNS8 readNetworkDictCallback (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode)
{
	return _readNetworkDict (d, nodeId, index, subIndex, dataType, Callback, useBlockMode);
}

UNS8 readNetworkDictCallbackAI (CO_Data* d, UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, SDOCallback_t Callback, UNS8 useBlockMode)
{
	UNS8 ret;
	UNS16 lastIndex;
	UNS16 offset;
	UNS8 nodeIdServer;
	//UNS8 i;

	ret = _readNetworkDict (d, nodeId, index, subIndex, dataType, Callback, useBlockMode);
	if(ret == 0xFE)
	{
		offset = d->firstIndex->SDO_CLT;
		lastIndex = d->lastIndex->SDO_CLT;
		if (offset == 0)
		{
			MSG_ERR(0x1AC6, " No SDO client index found", 0);
			return 0xFF;
		}
		//i = 0;
		while (offset <= lastIndex)
		{
			if (d->objdict[offset].bSubCount <= 3)
			{
				MSG_ERR(0x1AC8, "Sub 3  not found at index ", 0x1280 + i);
				return 0xFF;
			}
			nodeIdServer = *(UNS8*) d->objdict[offset].pSubindex[3].pObject;
			if(nodeIdServer == 0)
			{
				*(UNS32*)d->objdict[offset].pSubindex[1].pObject = (UNS32)(0x600 + nodeId);
				*(UNS32*)d->objdict[offset].pSubindex[2].pObject = (UNS32)(0x580 + nodeId);
				*(UNS8*) d->objdict[offset].pSubindex[3].pObject = nodeId;
				return _readNetworkDict (d, nodeId, index, subIndex, dataType, Callback, useBlockMode);
			}
			offset++;
		}
		return 0xFF;
	}
	else if(ret == 0)
	{
		return 0;
	}
	else
	{
		return 0xFF;
	}
}

/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param data
 ** @param size : *size MUST contain the size of *data buffer before calling
 **                     The function set it to the actual number of written bytes
 ** @param abortCode
 **
 ** @return
 **    SDO_PROVIDED_BUFFER_TOO_SMALL if *data is not big enough
 **    or any transmission status value.
 **/
void ChartoOtherCpy(int BytesCnt,void * pTarget,void * pSource,int dataType) //  ×Ö·û ×ª»»µ½ ÆäËüÀàÐÍÊý¾Ý  ¿½±´
{
	int i,j;
	/* Copy payload to data pointer */
//	#warn "SDO_DYNAMIC_BUFFER_ALLOCATION ÒÑÉ¾³ý , 2018.7.16"
	i = 0;
	for  ( j = 0 ; j < BytesCnt ; j++) {
//# ifdef CANOPEN_BIG_ENDIAN
//		if (d->transfers[line].dataType != visible_string)
//			( (char *) data)[BytesCnt - 1 - j] = d->transfers[line].data[j];
//		else /* String of bytes. */
//			( (char *) data)[j] = d->transfers[line].data[j]; // ×î´ó 32 bytes
//# else
		//( (char *) data)[i++] = d->transfers[line].data[j]; // char ÒÔ 8bits ±íÊ¾Ê±ÕýÈ·, È¡Êý¾Ý , ÓÉÓÚ  data ÊÇ UNS8, ËùÒÔ ÕýÈ·
		switch(dataType)
		{
			case	int16 :        
			case	uint16:
			{ 
				int dx;
				dx = (((char *)pSource)[j+1] & 0x0FF);
				dx <<=8;
				dx |= (((char *)pSource)[j] & 0x0FF);
				j++;
				( (int *) pTarget)[i++] = dx;
				break;    
			}   
			case	int32 :       
			case	uint32:        
			case	real32: 
			{ 
				long dx=0L;
				dx = (((char *)pSource)[j+3] & 0x0FF);
				dx <<=8;
				dx |= (((char *)pSource)[j+2] & 0x0FF);
				dx <<=8;
				dx |= (((char *)pSource)[j+1] & 0x0FF);
				dx <<=8;
				dx |= (((char *)pSource)[j] & 0x0FF);
				j += 3;
				( (long *) pTarget)[i++] = dx;
				break;    
			}   
			case	boolean:      
			case	int8  :        
			case	uint8 :  
			default:     
				( (char *) pTarget)[i++] = ((char *)pSource)[j]; 
				break;
		}

//# endif
	}
}
#ifdef NEEDREADRESULT
UNS8 getReadResultNetworkDict (CO_Data* d, UNS8 nodeId, void* data, UNS32 *size,UNS32 * abortCode)//Î´ÓÃ dcf ÓÃ
{
	//UNS32 j;
	UNS8 err;
	UNS8 CliNbr;
	UNS8 line;
	* abortCode = 0;

	/* First let's find the corresponding SDO client in our OD  */
	CliNbr = GetSDOClientFromNodeId(d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE
	if(CliNbr >= 0xFE) {
        *size = 0;
		return SDO_ABORTED_INTERNAL;
    }

	/* Looking for the line tranfert. */
	err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);// È·ÈÏ ¸Ã ¿Í»§ ·Ç¸´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø SDO ÐÐºÅ
	if (err) { // ÓÐ´íÎó Ôò·µ»Ø 
		MSG_ERR(0x1AF0, "SDO error : No line for node : ", nodeId);
        *size = 0;
        return SDO_ABORTED_INTERNAL;
	}

    /* If transfer not finished just return, but if aborted set abort code and size to 0 */
    if (d->transfers[line].state != SDO_FINISHED) { // ½ÓÊÕ Î´Íê³É Ôò·µ»Ø 
	    if((d->transfers[line].state == SDO_ABORTED_RCV) || (d->transfers[line].state == SDO_ABORTED_INTERNAL)) {
            *abortCode = d->transfers[line].abortCode;
            *size = 0;
        }
		return d->transfers[line].state;
    }

	/* if SDO initiated with e=0 and s=0 count is null, offset carry effective size*/
	if( d->transfers[line].count == 0)
		d->transfers[line].count = d->transfers[line].offset;

    /* Check if the provided buffer is big enough */
    if(*size < d->transfers[line].count) { // ³ß´ç²»¹» Ôò·µ»Ø 
		*size = 0;
		return SDO_PROVIDED_BUFFER_TOO_SMALL;
    }
	
    /* Give back actual size */
    *size = d->transfers[line].count; // È¡´óÐ¡ 

	ChartoOtherCpy( *size,data,d->transfers[line].data,d->transfers[line].dataType);//Î´ÓÃ CANOPEN_BIG_ENDIAN

    resetSDOline(d, line);
	return SDO_FINISHED;
}
#endif
/*!
 **
 **
 ** @param d
 ** @param nodeId
 ** @param abortCode
 **
 ** @return
 **/
UNS8 getWriteResultNetworkDict (CO_Data* d, UNS8 nodeId, UNS32 * abortCode)
{
	UNS8 line = 0;
	UNS8 err;
	UNS8 CliNbr;
	* abortCode = 0;
	
	/* First let's find the corresponding SDO client in our OD  */
	CliNbr = GetSDOClientFromNodeId(d, nodeId);//ÒÔ  nodeId ÕÒ SDO ¿Í»§¶Ë, ÓÐ Client,µ« nodeId ²»Í¬Ôò·µ»Ø 0xFE
	if(CliNbr >= 0xFE)
		return SDO_ABORTED_INTERNAL;

	/* Looking for the line tranfert. */
	err = getSDOlineOnUse(d, CliNbr, SDO_CLIENT, &line);// È·ÈÏ ¸Ã ¿Í»§ ·Ç¸´Î», ·ÇÖÕÖ¹×´Ì¬,  ²¢È¡»Ø SDO ÐÐºÅ
	if (err) {
		MSG_ERR(0x1AF1, "SDO error : No line for node : ", nodeId);
		return SDO_ABORTED_INTERNAL;
	}
	* abortCode = d->transfers[line].abortCode;
    if (d->transfers[line].state != SDO_FINISHED)
	    return d->transfers[line].state;
    resetSDOline(d, line);
	return SDO_FINISHED;
}
//----------- the end ----------
//----------- the end ----------
//----------- the end ----------
