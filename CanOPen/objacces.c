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
/*!
** @file   objacces.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 08:55:23 2007
**
** @brief
**
**
*/




//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 Use 690 bytes
#define DEBUG_ERR_CONSOLE_ON // 需要,  MSG_ERR 引用 


#include "data.h"

//We need the function implementation for linking
//Only a placeholder with a define isnt enough!
UNS8 accessDictionaryError(UNS16 index, UNS8 subIndex, UNS32 sizeDataDict, UNS32 sizeDataGiven, UNS32 code)
{
#ifdef DEBUG_ERR_CONSOLE_ON
  MSG_ERR(0x2B09,"Dictionary index : ", index);
  MSG_ERR(0X2B10,"           subindex : ", subIndex);
  switch (code) {
  case  OD_NO_SUCH_OBJECT:
    MSG_ERR(0x2B11,"Index not found ", index);
    break;
  case OD_NO_SUCH_SUBINDEX :
    MSG_ERR(0x2B12,"SubIndex not found ", subIndex);
    break;
  case OD_WRITE_NOT_ALLOWED :
    MSG_ERR(0x2B13,"Write not allowed, data is read only ", index);
    break;
  case OD_LENGTH_DATA_INVALID :
    MSG_ERR(0x2B14,"Conflict size data. Should be (bytes)  : ", sizeDataDict);
    MSG_ERR(0x2B15,"But you have given the size  : ", sizeDataGiven);
    break;
  case OD_NOT_MAPPABLE :
    MSG_ERR(0x2B16,"Not mappable data in a PDO at index    : ", index);
    break;
  case OD_VALUE_TOO_LOW :
    MSG_ERR(0x2B17,"Value range error : value too low. SDOabort : ", code);
    break;
  case OD_VALUE_TOO_HIGH :
    MSG_ERR(0x2B18,"Value range error : value too high. SDOabort : ", code);
    break;
  default :
    MSG_ERR(0x2B20, "Unknown error code : ", code);
  }
  #endif

  return 0;
}
// _getODentry( CO_Data* d, UNS16 wIndex,UNS8 bSubindex,void * pDestData,UNS32 * pExpectedSize,UNS8 * pDataType,UNS8 checkAccess,UNS8 endianize)
UNS32 _getODentry( CO_Data* d, UNS16 wIndex, UNS8 bSubindex, void * pDestData, UNS32 * pExpectedSize, UNS8 * pDataType, UNS8 checkAccess,UNS8 endianize)
{ /* DO NOT USE MSG_ERR because the macro may send a PDO -> infinite
    loop if it fails. */
  UNS32 errorCode;
  UNS32 szData;
  const indextable *ptrTable;
  ODCallback_t *Callback;

  ptrTable = (*d->scanIndexOD)(wIndex, &errorCode, &Callback); // 取 索引入口 地址 及回调函数 Callback 
  if (errorCode != OD_SUCCESSFUL)
    return errorCode;

  if( ptrTable->bSubCount <= bSubindex ) { /* 总数 <= 索引 则出错  */
    /* Subindex not found */
    accessDictionaryError(wIndex, bSubindex, 0, 0, OD_NO_SUCH_SUBINDEX); /* 出错码显示*/
    return OD_NO_SUCH_SUBINDEX;
  }
	//  只写 则出错
  if (checkAccess/* 只读或只写 */ && (ptrTable->pSubindex[bSubindex].bAccessType & WO/*只写*/)) {
    MSG_WAR(0x2B30, "Access Type : ", ptrTable->pSubindex[bSubindex].bAccessType);
    accessDictionaryError(wIndex, bSubindex, 0, 0, OD_READ_NOT_ALLOWED);
    return OD_READ_NOT_ALLOWED;
  }
	// 无目标 存贮 地址 则出错 
  if (pDestData == 0) {
    return SDOABT_GENERAL_ERROR;
  }
	//  超出 pExpectedSize 缓存字节数 则出错
  if (ptrTable->pSubindex[bSubindex].size > *pExpectedSize) { /* 字典对应的字节数 > 需取 字节数, 则出错*/
    /* Requested variable is too large to fit into a transfer line, inform    *
     * the caller about the real size of the requested variable.              */
    *pExpectedSize = ptrTable->pSubindex[bSubindex].size;
    return SDOABT_OUT_OF_MEMORY;
  }

  *pDataType = ptrTable->pSubindex[bSubindex].bDataType; // 取 数据类型 
  szData = ptrTable->pSubindex[bSubindex].size; // 取字节数 到 szData

//#  ifdef CANOPEN_BIG_ENDIAN  /* int8,16,32,uint8,16,32 */
//  if(endianize && *pDataType > boolean && !(
//         *pDataType >= visible_string &&
//         *pDataType <= domain)) {
//    /* data must be transmited with low byte first */
//    UNS8 i, j = 0;
//    MSG_WAR(boolean, "data type ", *pDataType);
//    MSG_WAR(visible_string, "data type ", *pDataType);
//    for ( i = szData ; i > 0 ; i--) { /* 交换 顺序后保存到 pDestData 中 */
//      MSG_WAR(i," ", j);
//      ((UNS8*)pDestData)[j++] = ((UNS8*)ptrTable->pSubindex[bSubindex].pObject)[i-1]; // 交换 数据 顺序 保存到  pDestData 中 
//    }
//    *pExpectedSize = szData; /* 取数据 大小 */
//  }
//  else /* no endianisation change */
//#  endif

  if(*pDataType != visible_string) { /* 非字符串 */
	  OthertoCharCpy(szData,pDestData,ptrTable->pSubindex[bSubindex].pObject,*pDataType); //CANOPEN_BIG_ENDIAN
      //memcpy(pDestData, ptrTable->pSubindex[bSubindex].pObject,szData);
      *pExpectedSize = szData;
  }else{ // 字 符 串 
      /* TODO : CONFORM TO DS-301 :
       *  - stop using NULL terminated strings
       *  - store string size in td_subindex
       * */
      /* Copy null terminated string to user, and return discovered size */
      UNS8 *ptr = (UNS8*)ptrTable->pSubindex[bSubindex].pObject;
      UNS8 *ptr_start = ptr;
      /* *pExpectedSize IS < szData . if null, use szData */
      UNS8 *ptr_end = ptr + (*pExpectedSize ? *pExpectedSize : szData) ;
      UNS8 *ptr_dest = (UNS8*)pDestData;
      while( *ptr && ptr < ptr_end){ /* 字符串则直接拷贝 */
          *(ptr_dest++) = *(ptr++); /* 取数据 */
      }

    *pExpectedSize = (UNS32) (ptr - ptr_start); /* 取数据 大小 */
    /* terminate string if not maximum length */
    if (*pExpectedSize < szData)  // 加入结束 符 
            *(ptr) = 0;
  }

  return OD_SUCCESSFUL;
}

UNS32 _setODentry( CO_Data* d, UNS16 wIndex,  UNS8 bSubindex, void * pSourceData, UNS32 * pExpectedSize, UNS8 checkAccess, UNS8 endianize)/* 会调用 CallbackList 中 的回调函数,  setODentry 设置 对象 值, 调用回调函数, 并 返回出错码 */
{
  UNS32 szData;
  UNS8 dataType;
  UNS32 errorCode;
  const indextable *ptrTable;
  ODCallback_t *Callback;

  ptrTable =(*d->scanIndexOD)(wIndex, &errorCode, &Callback); // 取 索引入口 地址 及回调函数 Callback 
  if (errorCode != OD_SUCCESSFUL)
    return errorCode;

  if( ptrTable->bSubCount <= bSubindex ) { /* 子索引值 超出索引总值 则出错 */
    /* Subindex not found */
    accessDictionaryError(wIndex, bSubindex, 0, *pExpectedSize, OD_NO_SUCH_SUBINDEX);
    return OD_NO_SUCH_SUBINDEX;
  }
  // 只读 则出错 
  if (checkAccess/* RO,WO*/ && (ptrTable->pSubindex[bSubindex].bAccessType == RO)) {
    MSG_WAR(0x2B25, "Access Type : ", ptrTable->pSubindex[bSubindex].bAccessType);
    accessDictionaryError(wIndex, bSubindex, 0, *pExpectedSize, OD_WRITE_NOT_ALLOWED);
    return OD_WRITE_NOT_ALLOWED;
  }

	// 取数据类型 dataType, 大小 szData
  dataType = ptrTable->pSubindex[bSubindex].bDataType;
  szData = ptrTable->pSubindex[bSubindex].size;
	switch(dataType)	// 16bits 为 char 引起的问题 
	{
		case	int16 :        
		case	uint16:
		case	int32 :       
		case	uint32:        
		case	real32: 
		{ 
			szData *= 2;	// 以 16bits 为 char 
			break;   
		}   
		case	boolean:      
		case	int8  :        
		case	uint8 :  
		default:      
			break;
	}

    /* allow to store a shorter string than entry size , 或 小于 szData 的 字符串  */
  if( *pExpectedSize == 0 || *pExpectedSize == szData || (dataType == visible_string && *pExpectedSize < szData))  
    {
		//#ifdef CANOPEN_BIG_ENDIAN
		//#endif
	      errorCode = (*d->valueRangeTest)(dataType, pSourceData);  // 测 pSourceData 是否为0. 因 0x1003 时, dataType==EMC时 pSourceData 只允许 设 0  
	      if (errorCode) {
	        accessDictionaryError(wIndex, bSubindex, szData, *pExpectedSize, errorCode);
	        return errorCode;
	      }
	  	//------ 复制数据 -----------
		  //if(wIndex == 0x3004) // 文件拷贝 需采用队列 , 并需要 采用回调函数 进行应答 (快速 SDO)
		  //{
		  //		ssprintf(" File_Save "); // 文件保存 
		  //}
		  //else
		  	ChartoOtherCpy( *pExpectedSize,ptrTable->pSubindex[bSubindex].pObject,pSourceData,dataType);//CANOPEN_BIG_ENDIAN

	      //memcpy(ptrTable->pSubindex[bSubindex].pObject,pSourceData, *pExpectedSize); // 拷贝 pSourceData 值到 pObject 项  
	     /* TODO : CONFORM TO DS-301 : 
	      *  - stop using NULL terminated strings
	      *  - store string size in td_subindex 
	      * terminate visible_string with '\0' */
	      if(dataType == visible_string && *pExpectedSize < szData) 
	        ((UNS8*)ptrTable->pSubindex[bSubindex].pObject)[*pExpectedSize] = 0; /* 字符 串 需加入 '\0' */   
	      *pExpectedSize = szData;

	      /*  CallbackList 中 的回调函数, 如修改 PDO 参数 时会 调用 触发 PDO  */
	      if(Callback && Callback[bSubindex])/* setODentry 字典 改变 回调函数 */
	      { 
	        errorCode = (Callback[bSubindex])(d, ptrTable, bSubindex); // 删除 eventtime,inhibit 警报,发送 PDO, 调用 CallbackList 中 的回调函数, 
	        if(errorCode != OD_SUCCESSFUL)
	             return errorCode; // 不成功 则返回 出错码 
	      }

	      /* TODO : Store dans NVRAM , 保存 */
	      if (ptrTable->pSubindex[bSubindex].bAccessType & TO_BE_SAVE)
	      {
	        (*d->storeODSubIndex)(d, wIndex, bSubindex); // 空函数 , 保存 字典 索引与 子索引, 
	      }
	      return OD_SUCCESSFUL;
    }else{ // 长度 不合要求 则返回 出错

	      *pExpectedSize = szData;
	      accessDictionaryError(wIndex, bSubindex, szData, *pExpectedSize, OD_LENGTH_DATA_INVALID);
	      return OD_LENGTH_DATA_INVALID;
	    }
}

const indextable * scanIndexOD (CO_Data* d, UNS16 wIndex, UNS32 *errorCode, ODCallback_t **Callback) // 取 索引入口 地址,  回调函数, 出错码
{
  return (*d->scanIndexOD)(wIndex, errorCode, Callback); // 取 索引入口 地址,  回调函数, 出错码
}

UNS32 RegisterSetODentryCallBack(CO_Data* d, UNS16 wIndex, UNS8 bSubindex, ODCallback_t Callback) // 设置( 注册) 回调函数 
{
UNS32 errorCode;
ODCallback_t *CallbackList;
const indextable *odentry;

  odentry = scanIndexOD (d, wIndex, &errorCode, &CallbackList); // 取 索引入口 地址
  if(errorCode == OD_SUCCESSFUL  &&  CallbackList  &&  bSubindex < odentry->bSubCount) // 成功 且 有回调 函数 
    CallbackList[bSubindex] = Callback; // 加入 回调 地址 
  return errorCode;
}

void _storeODSubIndex (CO_Data* d, UNS16 wIndex, UNS8 bSubindex){} //storeODSubIndex 
