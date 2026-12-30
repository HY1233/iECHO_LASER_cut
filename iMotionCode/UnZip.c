/*
 * UnZip.c
 *
 *  Created on: 2021年12月2日
 *      Author: wuyj
 */

#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"

#include "filecom.h"
#include "kory_COMMAND.h"

//----------------------------
#include "Display_cut.h"
#include "timer.h"


//-----------------------------

#include  <os.h>
#include "uCOS_Display.h"

/* ----------------------- Platform includes --------------------------------*/
#include "port.h"
//#include "dco.h"

/* ----------------------- ZIP includes ----------------------------------*/

//------------------------------
#include "KoryComm.h"
#include "CutIOdef.h"


////---------------------------------------------
//int filelen = 229;
//  // 229
//const char ziptestchar[]= { 0xAD,0x91,0x3B,0x8A,
//		0x43,0x31,0x0C,0x45,0xFB,0x40,0x76,0xA2,0x80,0xFE,0x1F,0x5C,0x3D,0x66,0x9A,0x34,
//		0xc3,0x83,0x30,0x4D,0xF6,0xBF,0x90,0x48,0xAE,0x53,0x85,0xA8,0x30,0x57,0x47,0xD7,
//		0XD7,0XD8,0XBE,0XFF,0XAD,0XC7,0X0F,0X82,0X22,0XCC,0XB2,0XEE,0XE7,0X16,0X5B,0x3F,
//		0X4E,0X01,0X59,0XE7,0XBF,0X63,0X17,0X44,0XE1,0XD4,0X7A,0X8E,0X63,0X1D,0X87,0x73,
//		0x98,0x01,0x31,0x15,0x08,0xBA,0x0D,0x51,0x72,0x06,0x4E,0x17,0xB8,0x19,0xB9,0x0F,
//		0x72,0x2C,0x01,0x0D,0x24,0xB8,0x91,0xA5,0xF2,0xB0,0x60,0x65,0x30,0x09,0x6D,0x86,
//		0xE2,0x35,0x2C,0xAB,0x0C,0x1C,0x67,0x2B,0x4D,0xF0,0xBA,0x5E,0x8E,0x23,0xD0,0xAA,
//		0xC0,0x55,0xB3,0xA5,0x68,0xD6,0x3A,0x7F,0x03,0xBD,0x1C,0x5C,0x94,0xBE,0x18,0x35,
//		0x3A,0x2C,0xE1,0xA3,0xF8,0x77,0xE1,0xAE,0xDb,0x1C,0x4C,0x93,0x66,0x84,0x3D,0x50,
//		0x42,0xFF,0x53,0x53,0xB0,0xCD,0xD7,0x8B,0x0B,0x6B,0x5B,0x52,0xFA,0x8D,0xA0,0x1B,
//		0x82,0x14,0x8A,0x6D,0x08,0x49,0x70,0xAA,0xDA,0x4D,0x52,0xF5,0x98,0xB0,0x3F,0xA2,
//		0x6F,0xF2,0x02,0x50,0x4B,0x01,0x02,0x3F,0x00,0x14,0x00,0x00,0x00,0x08,0x00,0x72,
//		0x8A,0x8D,0x53,0x9E,0x81,0xB6,0xE8,0xB7,0x00,0x00,0x00,0xAF,0x01,0x00,0x00,0x0E,
//		0x00,0x24,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x20,0x00,0x00,0x00,0x00,0x00,0x00,
//		0x00
//};

// 58
//const char ziptestchar[]={
//		0x1D,0x8F,0x39,0xAA,0x03,  0x41,0x0c,0x44,0xF3,0x81,
//		0xB9,0x89,0x0C,0xDA,0x17,  0x3A,0x1A,0xFE,0x4F,0x9C,
//		0x98,0x01,0xE3,0xC4,0xF7,  0x3F,0x88,0xA5,0x4E,0x1A,
//		0xE9,0x55,0x75,0x51,0x7A,  0xBE,0xD6,0xFB,0x0F,0x41,
//		0x11,0xE6,0x59,0xCF,0x7B,  0x0F,0x7B,0x7E,0xDF,0x02,
//		0xB2,0xEE,0x8F,0x8B,0x96,  0x43,0x14,0xAE
//};

//#pragma DATA_SECTION(SQ_ccl,"ZIP_dataRam");	//
//#pragma DATA_SECTION(SQ1_cl1,"ZIP_dataRam");	//
//#pragma DATA_SECTION(SQ2_cl2,"ZIP_dataRam");	//
//#pragma DATA_SECTION(Huf_ccl,"ZIP_dataRam");	//
//#pragma DATA_SECTION(Huf_cl1,"ZIP_dataRam");	//
//#pragma DATA_SECTION(Huf_Dist,"ZIP_dataRam");	//

//-------------------------
extern bool HPGLFull(void);

//---------------------------
typedef struct _ZipHeader{
	bool lastPackage;	// 是否最后一包
	int  libMod;		// 压缩库 标志。 0--无库， 1---动态Huffman ，2---静态Huffman。 》=3 出错
	int  HLIT;			// 文件/宽度码 CL1的长度(257~286)
	int  HDIST;			// 长度码 CL2 的长度 (1~30), 本程序最多到 18(512), 超出则可能溢出，出错
	int  HCLEN;			// 再压缩码字 CCL 长度 (4~18)
}ZipHeader;

ZipHeader  zipHead = {0,0,0,0,0}; // 解码头

//U16 SQ_ccl[19];		//0~18 ccl 序列， 顺序代表对应的字，值代表Huffman 树 深度
//U16 SQ1_cl1[286];	//0~285 CL1 序列, 顺序代表对应的字，值代表Huffman 树 深度
//U16 SQ2_cl2[30];	//0~29 cl2 度列，本程序只能到 17, >17的都是0, 否则出错, 顺序代表对应的字，值代表Huffman 树 深度

struct huffman_bits{
	U16 code:12;//11:0 Huffman code 编码,码宽8bits，因为HLIT_MAX=285 < 8BITS, HDIST_MAX=512 = 8BITS
	U16 wide:4;	//15:12 Huffman 编码宽度,码宽8bits，因为HLIT_MAX=285 < 8BITS, HDIST_MAX=512 = 8BITS, 8 可以使用 3 位表示
};
union huf_code{
	U16 wide_Code; // Huffman 编码宽度 (4bits)+ 编码值(12bits)
	struct huffman_bits bit;
};
typedef struct _Huffman_code{
	union huf_code hucode;	// Huffman 编码
	U16		code_val;
}Huffman_code;

typedef struct _ZIP_Huffman{
	U16 maxHufBitdeep;	//Huffman 最大位深度, 位数 bits
	U16 maxHuf_cnt;	// Huffman 最大编码值
	Huffman_code *pHuffman;
}ZIP_Huffman;
//Huffman_code Huf_ccl[19];	// CCL Huffman 编码
//Huffman_code Huf_cl1[286];	// CL1 Huffman 编码
//Huffman_code Huf_Dist[30];	// Dist Huffman 编码

//ZIP_Huffman 	Zip_CCL = {0,0,Huf_ccl};
//ZIP_Huffman		Zip_CL1 = {0,0,Huf_cl1};
//ZIP_Huffman		Zip_Dist = {0,0,Huf_Dist};

//#pragma DATA_SECTION(testbuf,"ZIP_dataRam");	//
//char testbuf[300];
const char MarkVal[] = { 0x00,0x01,0x03,0x07,0x0F,0x1F,0x3F,0x7F,0xFF};

U32 zip_cc 	= 0, 	zip_cc_last 	= 0;
int  zip_bit 	= 0, 	zip_bit_last	= 0;
char lastChar2Bytes[] = {0,0};	// 上次 帧 剩余的 2 字节
int lastCodecnt = 0;
extern long FileBytes_All;

int HeadZipInCode(const unsigned char *strx)
{
	int i ,j;

	//------ 为解码准备 -----------
	i = 0;j=0; zip_bit = 0;
	lastCodecnt = 0;  // 上帧 数据清 0
	lastChar2Bytes[0] = 0;
	lastChar2Bytes[1] = 0;

	//----- 初始 zip_cc ---------
	zip_cc = ( (strx[i++] &0x7F) | ((strx[i++] &0x7F)<<7));
	zip_bit = 14;
	zip_cc_last 	= zip_cc;
	zip_bit_last	= zip_bit;

	//------取数 -----------------
	j = 1;	// 取 1 bit
	zipHead.lastPackage = (zip_cc & MarkVal[j]);	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;

	j = 2;	// 取 2 bit
	zipHead.libMod = (zip_cc & MarkVal[j]);	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;
	//------- HLIT ----------------
	j = 5;	// 取 5 bit
	zipHead.HLIT = (zip_cc & MarkVal[j]);	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;
	//if(zip_bit != 8)  ESTOP0;	// DEBUG

	//------- HDIST ----------------
	j = 5;	// 取 5 bit
	zipHead.HDIST = (zip_cc & MarkVal[j]);	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;

	//------- HCLEN ----------------
	//i += GetCombinZip8_bytes(&strx[i]); // 取下一单元7位,8bit值在 zip_cc中, zip_cc1 为剩下的位
	zip_cc = ( zip_cc  | ((strx[i++] & 0x7F)<< zip_bit));
	zip_bit += 7;
	zip_cc_last 	= zip_cc;
	zip_bit_last	= zip_bit;

	j = 4;	// 取 1 bit
	zipHead.HCLEN |= ((zip_cc & MarkVal[j]));	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;
	//--------------------------------
	zipHead.HLIT 	+= 257;
	zipHead.HDIST 	+= 1;
	zipHead.HCLEN	+= 4;
	return i;
}
//ZipHeader  zipHead = {0,0,0,0,0}; // 解码头
//
//U16 SQ_ccl[19];		//0~18 ccl 序列， 顺序代表对应的字，值代表Huffman 树 深度
//U16 SQ1_cl1[286];	//0~285 CL1 序列, 顺序代表对应的字，值代表Huffman 树 深度
//U16 SQ2_cl2[30];	//0~29 cl2 度列，本程序只能到 17, >17的都是0, 否则出错, 顺序代表对应的字，值代表Huffman 树 深度
void resumZipbit()
{
	zip_cc 	= zip_cc_last;
	zip_bit	= zip_bit_last;
}

U16 GetZipBitValue(const unsigned char *str1, int bits,U16 *bitVal) // 取 bits 个位的值
{
	int i = 0,j,k;
	//int len;
	U16 val = 0;

	zip_cc_last 	= zip_cc;
	zip_bit_last	= zip_bit;
	//------ 保存 原始位置 ------------
	//if(bits >= 13) { ESTOP0; bits = 13; }	// 出错
	//-----取数 ---zip_bit 为已用位数--------
	while(zip_bit < 16){
		zip_cc  |=  ((U32)(str1[i++] &0x7F)<<zip_bit);
		zip_bit += 7;
		zip_cc_last 	= zip_cc;
		zip_bit_last	= zip_bit;
	}
	//------按位取值-------
	//len = 8-zip_bit;	// 剩下 bits 位
	if(zip_bit >= bits) 	{ j = bits ; k = 0; }	// 取  bit 位
	else					{ j = zip_bit;  k = bits-zip_bit; }
	val = (zip_cc & MarkVal[j]);	//  取 j 个 bits
	zip_cc >>= j;
	zip_bit -= j;

	//------ 取 未够 的位 -----------
	if(k != 0)	// 还有 bit 未取
	{
		ESTOP0;	// 出错 ，一般 不会到此
//		return -1;
//		//----再次取数 位-- 可能出错  -----------------
//		zip_cc = ( zip_cc | ((str1[i++] &0x7F)<<zip_bit));
//		zip_bit += 7;
//		zip_cc_last 	= zip_cc;
//		zip_bit_last	= zip_bit;
//		//----------------------------
//		val1 = ((zip_cc & MarkVal[k])<<j);	//  取 j 个 bits
//		val |= val1;
//		zip_cc >>= k;
//		zip_bit -= k;
	}
	*bitVal = val;
	return i;

}

int ZipSQ_Generate(const unsigned char *strx,int litLen,U16 *sqx ) // ccl
{
	int i = 0,j;
	char tmp[19];

	//------ 取值 到 SQ_ccl 中----------
	for(j=0;j<litLen;j++)
	{
		i += GetZipBitValue(&strx[i],3,(U16 *)&tmp[j]); // 取 3 位
	}
	//----- 补齐 数据 ------------
	for(;j<19;j++)
	{
		tmp[j] = 0;
	}
	//------交换位置 ---------------
	j = 0;
	sqx[16] = tmp[j++];
	sqx[17] = tmp[j++];
	sqx[18] = tmp[j++];
	sqx[0]  = tmp[j++];
	sqx[8]  = tmp[j++];
	sqx[7]  = tmp[j++];
	sqx[9]  = tmp[j++];
	sqx[6]  = tmp[j++];
	sqx[10] = tmp[j++];
	sqx[5]  = tmp[j++];
	sqx[11] = tmp[j++];
	sqx[4]  = tmp[j++];
	sqx[12] = tmp[j++];
	sqx[3]  = tmp[j++];
	sqx[13] = tmp[j++];
	sqx[2]  = tmp[j++];
	sqx[14] = tmp[j++];
	sqx[1]  = tmp[j++];
	sqx[15] = tmp[j++];
	return i;
}

int ZipHuffman_Generate(const unsigned char *sqx,int SQlen, ZIP_Huffman *pccl) // ccl  *phuffman  串 SQ
{
	volatile int cnt;
	int i=0,j,cntmax=0,x;
	U16 kmax = 1;
	int bitsmax = 1;
	Huffman_code *phuffman = pccl->pHuffman;
	U16 kval = 0,kval_rev;

	//------统计 个数 --------------
	//ESTOP0;
	cnt = 0;
	for(i=0;i<SQlen;i++)
	{
		if(sqx[i] != 0){
			cntmax++;
			bitsmax = max(bitsmax,sqx[i]);
		}
	}
	pccl->maxHuf_cnt = cntmax;
	for(j=1;j<=bitsmax;j++) 	// bits 位
	{
		kval <<= 1;	// 增加一位
		kmax <<= 1;
		for(i=0;i<SQlen;i++)
		{
			if(sqx[i] == j)	 // 编码
			{
				if(kval >= kmax)	{ ESTOP0; return ZIPENCODE_ERR;}
				pccl->maxHufBitdeep = j;	// 保存最大 深度
				phuffman[cnt].code_val = i;
				phuffman[cnt].hucode.bit.wide = j;

				//phuffman[cnt].hucode.bit.code = kval;
				//ESTOP0;
				kval_rev = 0;
				for(x=0;x<j;x++)
				{
					kval_rev <<= 1;
					if((kval & (1<<x)))	kval_rev |= 0x01;
				}
				phuffman[cnt].hucode.bit.code = kval_rev;
				kval++;
				cnt++;
				if(cnt >= cntmax) break;
			}
		}
		if(cnt >= cntmax) break;
	}
	if(cnt != cntmax) { ESTOP0; return ZIPENCODE_ERR;} // 统计与 实际 不一致
	return SUCCEED;
}

int FillSQxbySQ_kcode(const unsigned char *strx,const Huffman_code *pHuffcode, U16 *sqx,int *Out_index) //根据 kcode 填充 SQx
{
	int i = 0,j1=0;
	int sqxIndex = 0;	// *psqxIndex;
	U16 kcode 	= pHuffcode->hucode.bit.code ;
	U16 kval 	= pHuffcode->code_val ;
	//int *psqxIndex;

	switch(kval)
	{
	case 16:	// 前字重复, 3+kcode
		kval = *(sqx-1); //[sqxIndex-1]; // 取前面字符码
		i += GetZipBitValue(&strx[i],2,&kcode); // 取 2 位
		for(j1=0;j1<(kcode+3);j1++){
			sqx[sqxIndex++] = kval;
		}
		break;
	case 17:  // 0 重复
		//kval = 0; // 0字符
		i += GetZipBitValue(&strx[i],3,&kcode); // 取 3 位
		for(j1=0;j1<(kcode+3);j1++){
			sqx[sqxIndex++] = 0;
		}
		break;
	case 18:  // 0 重复
		//kval = 0; // 0字符
		i += GetZipBitValue(&strx[i],7,&kcode); // 取 7 位
		for(j1=0;j1<(kcode+11);j1++){
			sqx[sqxIndex++] = 0;
		}
		break;
	default:
		sqx[sqxIndex++] = kval;
		break;
	}
	*Out_index += sqxIndex;
	return i;
}
// 到 Huffman 树中 找 对应 码 kcode 的 序号
int FindTreeCode(const ZIP_Huffman *pccl,int kbits,int maxindex,int kcode)
{
	int huffindex	= 0;
	int bFind 		= 0;

	//------- 找相同位 bits 的 index -------------------
	for(huffindex=0;huffindex<maxindex;huffindex++)
	{
		if( pccl->pHuffman[huffindex].hucode.bit.wide == kbits){
			bFind = 1;
			break;
		}
	}
	if(!bFind) return -1;	// 未找到

	//------ 找 相同 码code 的 index --------------------
	for( ;huffindex<maxindex;huffindex++) // 按 bits 位数找，按 cntmax 个 全程找
	{
		if( pccl->pHuffman[huffindex].hucode.bit.wide != kbits)	break;
		if(pccl->pHuffman[huffindex].hucode.bit.code == kcode) return huffindex;	// 返回序号
	}
	return -1;  // 未找到
}

//---- 从 strx 串中 通过pclx 找一个对应码 code 的序号 ----
int FindCodeByCLx(const unsigned char *str2,const ZIP_Huffman *pccl,int *sqxIndex)
{
	volatile int i=0;
	int currentHuffbitno,CCL_index ;
	U16 kcode;
	//const unsigned char *str4;
	//volatile int cc = *str2;


	if(pccl->maxHufBitdeep > 13) {  ESTOP0;  return -1;}	// > 10bits 则 失败;	// 出错
	currentHuffbitno = pccl->pHuffman[0].hucode.bit.wide;	// 从最小码 长开始
	for(;currentHuffbitno <= pccl->maxHufBitdeep; currentHuffbitno++ ) // 从最低位 找到 最高位的 编码
	{
		//ESTOP0;
		i += GetZipBitValue(&str2[i],currentHuffbitno,&kcode); 	// 取 currentHuffbitno 位 的 code
		CCL_index = FindTreeCode(pccl,currentHuffbitno,pccl->maxHuf_cnt,kcode);//在 CCL 中找 kcode 的 Huffman index
		//ESTOP0;
		if(CCL_index != -1) 	// 找到 对应的序号
		{
			*sqxIndex = CCL_index;
			return i;
		}else{	// 未找到
			resumZipbit();	// 还原
		}
	}

	return -1;	// 失败
}


//---- 从 strx 串中 通过 CCL 找一个对应码 code 并解码 填充到 SQx中----
int FindCodeByCCLandFilltoSQx(const unsigned char *str3,const ZIP_Huffman *pccl,U16 *sqx,int *sqxIndex)
{
	int i=0,nRet=0;
	int CCL_index ;

	nRet = FindCodeByCLx(&str3[0],pccl,&CCL_index);//从 strx 串中 通过pccl 找一个对应码 code 的序号
	//ESTOP0;
	if(nRet == -1)	return -1;	// 返回 失败
	i = nRet;
	// 填充 数据
	//ESTOP0;
	i += FillSQxbySQ_kcode(&str3[i],&pccl->pHuffman[CCL_index],&sqx[*sqxIndex],sqxIndex); // 根据 CCL 序号 填充 SQx

	return i;	// 返回 已用 bits 值
}

int ZipSQx_Generate(const unsigned char *strx, const ZIP_Huffman *pccl,U16 DistLen, U16 *sqx) // ccl 串 SQ
{
	volatile int i = 0;
	int sqxIndex=0,sumBitx=0;

	//------ 取值 到 SQ1_CL1 中----------
	sqxIndex = 0;
	if(pccl->pHuffman[0].hucode.bit.wide < 1) { ESTOP0; return ZIPENCODE_ERR;} // 小于 1 位 出错
	do{
		sumBitx = FindCodeByCCLandFilltoSQx(&strx[i],pccl,sqx,&sqxIndex); //使用游程。 返回已用掉的bits 数。从 strx 串中 通过 CCL 找一个对应码 code 并解码 填充到 SQx中,
		if(sumBitx == -1)  { ESTOP0; return -1; } //ZIPENCODE_ERR; 在 CCL 未到对应的码，返回 出错
		//ESTOP0;
		i += sumBitx;
	}while(sqxIndex < DistLen);
	if(sqxIndex != DistLen) { ESTOP0; return -1;} // ZIPENCODE_ERR;长度不等 则出错
	return i; // 返回所字符 bit数
}

//---- 宽度扩展 --------------------------------
const  unsigned char WideBitList[] = {
		0,		0,		0,		0,		0,		0,		0,		0,		1,		1,
		1,		1,		2,		2,		2,		2,		3,		3,		3,		3,
		4,		4,		4,		4,		5,		5,		5,		5,		0
};
const U16 WideValList[] = {
		3,		4,		5,		6,		7,		8,		9,		10,		11,		13,
		15,		17,		19,		23,		27,		31,		35,		43,		51,		59,
		67,		83,		99,		115,	131,	163,	195,	227,	258
};



//--- 距离 扩展表 , 最多取 10bits, 到 code=24, 长度 4096--------
const unsigned char DistBitList[] = {
		0,		0,		0,		0,		1,		1,		2,		2,		3,		3,
		4,		4,		5,		5,		6,		6,		7,		7,		8,		8,
		9,		9,		10,		10,		11,		11,		12,		12,		13,		13
};

//--- 树的 值 ------------------------------------------
const U16 DistValList[] = {
		1,		2,		3,		4,		5,		7,		9,		13,		17,		25,
		33,		49,		65,		97,		129,	193,	257,	385,	513,	769,
		1025,	1537,	2049,	3073,	4097,	6145,	8193,	12289,	16385,	24577
};


int UncodeZipDistVal(const unsigned char *strx,U16 index, U16 *value )
{
	int bitcnt,i=0;
	U16 val1,val2=0;

	//index = pclx->code_val; // 取 集团 码
	if(index > 24)  { ESTOP0; 	index = 24; }// 取 集团 码
	bitcnt 	= DistBitList[index];
	val1  	= DistValList[index];

	//----- 再取 bitcnt 位 后相加 -------------
	if(bitcnt != 0){
		i = GetZipBitValue(&strx[0],bitcnt,&val2); // 取 bitcnt 位
	}
	*value = val1 + val2;
	return i;
}

int UncodeZipWideVal(const unsigned char *strx,U16 code_index, U16 *value )
{
	int bitcnt,i=0;
	U16 val1,val2=0;

	if(code_index > 28)	{ ESTOP0; code_index = 28; }
	bitcnt 	= WideBitList[code_index]; // 取还需要取的位数
	val1 	= WideValList[code_index]; // 起始值
	//----- 再取 bitcnt 位 后相加 -------------
	if(bitcnt != 0){
		i = GetZipBitValue(&strx[0],bitcnt,&val2); // 取 bitcnt 位
	}
	*value = val1 + val2;
	return i;
}


extern void SaveFileChar_Q(char cc);
//extern long GetFileRamSpace();	// 取文件指针 距 最大值的 空间值 大小。
extern void SaveFileChar_Page(char cc); // 有页码检测与变换
extern void CopyFileString_Page(int dist,int wide);	// 从串拷贝 字符串, wide 为字节数
extern void CopyFileString_Q(int dist,int wide);
extern int IsSaveFileChar_Q();

typedef void ( * _SaveFileChar)(char cc);
typedef void (* _CopyFileRam)(int dist,int wide);


int UnZipbEOF = 0;

_SaveFileChar Savefilechar = SaveFileChar_Page;
_CopyFileRam  CopyFileString = CopyFileString_Page;
int FillFileBytesCnt = 0;
//int FillFilebyCL1code(const unsigned char *strx,const Huffman_code *pHuf) //根据 pHuf 填充 pRam
//{
//	U16 kval;
//	U16 dist;
//	int Dist_index = 0;
//	U16 wide = 0;
//	int i = 0,j=0;
//
//	//------ 解码 开始 ----------------
//	kval = pHuf->code_val;
//	if(kval == 256)// 解码结束 码  EOF
//	{
//		ESTOP0;  //  ENDCODE = 30				*DataEnd = ENDCODE;	//end of file
//		Savefilechar(ENDCODE);
//		Savefilechar(ENDCODE);
//		Savefilechar(ENDCODE);
//		UnZipbEOF = 1;
//		FillFileBytesCnt++;	// 先提取 再自加 ;
//		//return 0;
//	}
//	else if(kval < 256) // 文字码, 先低再高
//	{
//		//ESTOP0;
//		Savefilechar(kval);
//		FillFileBytesCnt++;	// 先提取 再自加 ;
//		//return 0;
//	}else{	// 宽度码
//		//ESTOP0;
//		i += UncodeZipWideVal(&strx[i],kval-257,&wide); //宽度 最小对应 3
//		//--- 取长度码 -----
//		j = FindCodeByCLx(&strx[i],&Zip_Dist,&Dist_index);//从 strx 串中 通过Zip_Dist 找一个对应码 code 的序号 Dist_index
//		if(j == -1)  return -1;	// 返回失败
//		i += j;
//		i += UncodeZipDistVal(&strx[i],Zip_Dist.pHuffman[Dist_index].code_val,&dist); // 根据 Dist_index 取距离 dist
//		//----- 拷贝 wide 个字符 ------------
//		if(dist > 6145) { ESTOP0; return -1; } // 出错 ，解码结束 码
//		CopyFileString(dist,wide);
//		FillFileBytesCnt += wide; // 计算字数
//		ESTOP0;
//	}
//	return i;
//}


int UncodeZipfile_ACode(const unsigned char *strx)	// 文件解码， 根据 Zip_CL1解码文件到 File 中
{
//	int  Huffbitno;
//	int  CCL_index;
//	U16 kcode;
//	volatile int i = 0,j;
//
//	//------------------------------------------------------
//	Huffbitno = Zip_CL1.pHuffman[0].hucode.bit.wide;	// 从最小码 长开始
//
//	//---------------------------------------
//	for(;Huffbitno <= Zip_CL1.maxHufBitdeep; Huffbitno++ ) // 从最低位 找到 最高位的 编码
//	{
//		//ESTOP0;
//		i += GetZipBitValue(&strx[i],Huffbitno,&kcode); 	// 取 Huffbitno 位 的 code
//		CCL_index = FindTreeCode(&Zip_CL1,Huffbitno,Zip_CL1.maxHuf_cnt,kcode);//在 CCL 中找 kcode 的 Huffman index
//		if(CCL_index != -1) 	// 找到 对应的序号
//		{
//			j = FillFilebyCL1code(&strx[i],&Zip_CL1.pHuffman[CCL_index]);
//			if(j < 0 ){ ESTOP0;  return j;	 }// 出错 或结束
//			i += j;
//			//ESTOP0;
//			return i;
//		}else{	// 未找到
//			resumZipbit();	// 还原
//		}
//	}
	return -2;	// 未找到对应码
}

extern void SaveFileByByte(char cc);
extern void CopyFileString_ByByte(int dist,int wide);


int bZipFileReceive = 0;
int UncodeZipfile_Frame_A(unsigned char *str_buf,U16 strlenx)	//  文件解码， 根据 Zip_CL1解码文件到 File 中
{
	int i=0,j=0,k=0;
	int no = 1;
	int loopcnt;
	unsigned char *strx;

	//--------- 检测解码是否完成 -----------------
	if(!bZipFileReceive)	return SUCCEED;	// 解码完成 则直接退出
	if(lastCodecnt > 2)  { ESTOP0; lastCodecnt = 2; } // 最多剩 2 个
	strx = str_buf-lastCodecnt;	// 修改指针,从前端插入上次解码剩下的 数据
	if(lastCodecnt > 0) strx[0] = lastChar2Bytes[0];
	if(lastCodecnt > 1) strx[1] = lastChar2Bytes[1];
	strlenx += lastCodecnt;	// 增加长度

	//-------- 设定 保存函数 -----------------
	if(IsSaveFileChar_Q()) 	{
		Savefilechar = SaveFileChar_Q;		// 确定保存 函数
		CopyFileString = CopyFileString_Q;
	}
	else					{
		Savefilechar = SaveFileChar_Page;
		CopyFileString = CopyFileString_Page;
	}
	//---------- for debug ------------
	Savefilechar = SaveFileByByte;
	CopyFileString = CopyFileString_ByByte;
	//---------- 解码 ----------------------
	FillFileBytesCnt = 0; // 本次 解码 字符个数先清 0
	loopcnt = strlenx /20;
	UnZipbEOF = 0;
	for(k=0;k<loopcnt;k++)
	{
		//-----20 次 -------------------------
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//1 解码不成功 或完成
		j += no;
		//ESTOP0;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//2 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//3 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//4 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//5 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//6 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//7 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//8 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//9 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//10 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//11 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//12 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//13 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//14 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//15 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//16 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//17 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//18 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//19 解码不成功 或完成
		j += no;
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	//20 解码不成功 或完成
		j += no;

		//-------- 设定 保存函数 -----------------
		//ESTOP0;
		if(IsSaveFileChar_Q()) 	{
			Savefilechar = SaveFileChar_Q;		// 确定保存 函数
			CopyFileString = CopyFileString_Q;
		}
		else					{
			Savefilechar = SaveFileChar_Page;
			CopyFileString = CopyFileString_Page;
		}
		//---------- for debug ------------
		Savefilechar = SaveFileByByte;
		CopyFileString = CopyFileString_ByByte;
		while(HPGLFull())	// 空间不够 则  等待
		{
			OSTimeDly(2);	// 等 4ms
		}

	}
	if(no < 0)  { ESTOP0; return ZIPENCODE_ERR;} // 出错
	if( UnZipbEOF ) goto EncodeOutloop; 	// 解码完成
	//---------------------------------------
	while(j <= strlenx-2)
	{
		no = UncodeZipfile_ACode(&strx[j]); // 返回已完成解码的 字符数
		if(no < 0 || UnZipbEOF ) break; 	// 解码不成功 或完成
		j += no;
	}
	//------- 转移尾数 2bytes--------
	if(no < 0)  { ESTOP0; return ZIPENCODE_ERR;} // 出错
	if(i != strlenx-2)  ESTOP0;
	lastCodecnt = 0;
	if(j != strlenx)	{ lastChar2Bytes[0] = strx[j++]; lastCodecnt++; }
	if(j != strlenx)	{ lastChar2Bytes[1] = strx[j++]; lastCodecnt++; }
EncodeOutloop:
	FileBytes_All += FillFileBytesCnt;
	if(UnZipbEOF){  // 解码 完成
		printf(" UnZip_Finish ");
		bZipFileReceive = 0;	// 解码完成
		lastChar2Bytes[0] = 0;
		lastChar2Bytes[1] = 0;
		zip_cc 	= zip_cc_last = 0;
		zip_bit	= zip_bit_last = 0; // 已用bit 值
	}

	return SUCCEED;
}

extern void ClearDataAndMoveZipQueue(int bExpand);

typedef struct _zipFrame_struct{
	int bUsed;
	unsigned char *str_buf;
	unsigned char strlenx;
	int bExpand;
}zipFramestruct;

zipFramestruct ZipFrameData = {0,0,0,0};
int UncodeZipfile_Frame_Thread()	// bExpand 影响指针移动。 文件解码， 根据 Zip_CL1解码文件到 File 中
{
	if(ZipFrameData.bUsed != 1 ) { 	return SUCCEED;}	// 无数据则返回
	int nRet = UncodeZipfile_Frame_A(ZipFrameData.str_buf,ZipFrameData.strlenx);	// 文件解码， 根据 Zip_CL1解码文件到 File 中
	ClearDataAndMoveZipQueue(ZipFrameData.bExpand);
	ZipFrameData.bUsed = -1;
	return nRet;
}

//------- 功能扩展----由 SetSem_Flg 设置------------------
extern INT8U SetSem_Flg(U32 flagbit);
void UncodeZipfile_Frame(unsigned char *str_buf,U16 strlenx,int bExpand)	// bExpand 影响指针移动。  文件解码， 根据 Zip_CL1解码文件到 File 中
{
	ESTOP0;
	if(ZipFrameData.bUsed == 1)	{ ESTOP0; } // 有数据则可能出错
	if(bExpand != 0) 	{ ESTOP0; } // 可能出错
	ZipFrameData.bUsed = 1;
	ZipFrameData.bExpand = bExpand;
	ZipFrameData.str_buf = str_buf;
	ZipFrameData.strlenx = strlenx;
	SetSem_Flg(1L<<26);	// 设置 帧解码标志
}


//int ReceiveIni_File(const unsigned char *Recbuf,int len,int bExpand) // bExpand 影响指针移动
//{
//	int nRet = SUCCEED;
//	int i = 0,j=0,k=0;
//
//	//------ 找文件头 -----------
//	FileBytes_All = 0L;
//	for(i = 0;i<len;i++){	// 找解码 头
//		if(Recbuf[i] > 127 ) break;
//	}
//	if(i >= len) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//
//	//---- 产生 ZipHead 的 HLIT,HDIST,HCLEN----
//	i += HeadZipInCode(&Recbuf[i]);	// 产生 HLIT,HDIST,HCLEN 值，同时 产生 zip_bit,zip_cc , 返回下一个字符位置
//	if(i >= len) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//
//	//---- 生成  深度值 到 SQ_CCL 中-------
//	i += ZipSQ_Generate((unsigned char *)&Recbuf[i],zipHead.HCLEN,SQ_ccl);	// SQ_CCL, ccl 队列 串
//	if(i >= len) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//
//	//--- 根据 SQ_CCL 的值 生成 Zip_CCL 的 Huffman tree----
//	nRet = ZipHuffman_Generate((unsigned char *)SQ_ccl,19,&Zip_CCL);	// 通过 SQ_ccl 生成 Huffman tree. CCL
//	if(nRet != SUCCEED) return nRet;
//
//	//--- 根据 Zip_CCL 的值 生成 SQ1_ccl 深度值----
//	j = ZipSQx_Generate((unsigned char *)&Recbuf[i],&Zip_CCL,zipHead.HLIT ,SQ1_cl1);	// 通过 Zip_CCL 生成  SQ1_cl1
//	if(j == -1 ) { ESTOP0; return ZIPENCODE_ERR;}
//	i += j;
//	if(i >= len) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//
//	//-----根据 SQ1_cll 生成 Zip_CL1----------
//	for(k=zipHead.HLIT;k<286;k++) { SQ1_cl1[k] = 0; }
//	nRet = ZipHuffman_Generate((unsigned char *)SQ1_cl1,286,&Zip_CL1);	// 通过 SQ_CL1 生成 Huffman tree. ZIP_CL1
//	if(nRet != SUCCEED) return nRet;
//
//	//--- 根据 Zip_CCL 的值 生成 SQ2_ccl 深度值----
//	j = ZipSQx_Generate((unsigned char *)&Recbuf[i],&Zip_CCL,zipHead.HDIST ,SQ2_cl2);	//
//	if(j == -1 ) { ESTOP0; return ZIPENCODE_ERR;}
//	i += j;
//	if(i >= len) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//
//	//-----根据 SQ2_cl2 生成 ----Zip_Dist------
//	for(k=zipHead.HDIST;k<30;k++) { SQ2_cl2[k] = 0; }
//	nRet = ZipHuffman_Generate((unsigned char *)SQ2_cl2,30,&Zip_Dist);	// 通过 SQ_ccl 生成 Huffman tree. CCL
//	if(nRet != SUCCEED) return nRet;
//	for(j=0;j<Zip_Dist.maxHuf_cnt; j++ )
//	{
//		if(Zip_Dist.pHuffman[j].code_val > 24) { ESTOP0; return ZIPYOUBAIOTOOLONGERROR;}	// 游 标窗超 4097 则出错 ZIPYOUBAIOTOOLONGERROR
//	}
//	if(i >= (len-4)) return ZIPFIRSTFRAMESHORT; // ZIP 初始化时长度太短
//	//----------   码表 生成 成功 后继续 解码 -----------------------
//	bZipFileReceive = 1; // 设置 解开始
//	UncodeZipfile_Frame((unsigned char *)&Recbuf[i],len-i,bExpand);
//
//
//	return SUCCEED;
//}


//int testzip()
//{
//	int nRet = SUCCEED;
//	int i = 0,j=0,k=0;
//
//
//	//ESTOP0;
//	//filelen = CharSymbolConvert(ziptestchar,(unsigned char *)testbuf,filelen); // 产生 测试数据
//
//	//FileBytes_All = 0L;
//	//---- 产生 ZipHead 的 HLIT,HDIST,HCLEN----
//	//ESTOP0;
//	//i += HeadZipInCode(&testbuf[i]);	// 产生 HLIT,HDIST,HCLEN 值，同时 产生 zip_bit,zip_cc , 返回下一个字符位置
//
//	//ESTOP0;
//	//---- 生成  深度值 到 SQ_CCL 中-------
//	//i += ZipSQ_Generate((unsigned char *)&testbuf[i],zipHead.HCLEN,SQ_ccl);	// SQ_CCL, ccl 队列 串
//
//	//--- 根据 SQ_CCL 的值 生成 Zip_CCL 的 Huffman tree----
//	//nRet = ZipHuffman_Generate((unsigned char *)SQ_ccl,19,&Zip_CCL);	// 通过 SQ_ccl 生成 Huffman tree. CCL
//	//if(nRet != SUCCEED) return nRet;
//	//ESTOP0;
//	//--- 根据 Zip_CCL 的值 生成 SQ1_ccl 深度值----
//	//j = ZipSQx_Generate((unsigned char *)&testbuf[i],&Zip_CCL,zipHead.HLIT ,SQ1_cl1);	// 通过 Zip_CCL 生成  SQ1_cl1
//	//if(j == -1 ) { ESTOP0; return ZIPENCODE_ERR;}
//	//i += j;
//	//ESTOP0;
//	//-----根据 SQ1_cll 生成 Zip_CL1----------
//	//for(k=zipHead.HLIT;k<286;k++) { SQ1_cl1[k] = 0; }
//	//nRet = ZipHuffman_Generate((unsigned char *)SQ1_cl1,286,&Zip_CL1);	// 通过 SQ_CL1 生成 Huffman tree. ZIP_CL1
//	//if(nRet != SUCCEED) return nRet;
//	//ESTOP0;
//
//	//--- 根据 Zip_CCL 的值 生成 SQ2_ccl 深度值----
//	//j = ZipSQx_Generate((unsigned char *)&testbuf[i],&Zip_CCL,zipHead.HDIST ,SQ2_cl2);	//
//	//if(j == -1 ) { ESTOP0; return ZIPENCODE_ERR;}
//	//i += j;
//	//ESTOP0;
//
////	//-----根据 SQ2_cl2 生成 ----Zip_Dist------
////	for(k=zipHead.HDIST;k<30;k++) { SQ2_cl2[k] = 0; }
////	nRet = ZipHuffman_Generate((unsigned char *)SQ2_cl2,30,&Zip_Dist);	// 通过 SQ_ccl 生成 Huffman tree. CCL
////	if(nRet != SUCCEED) return nRet;
////	for(j=0;j<Zip_Dist.maxHuf_cnt; j++ )
////	{
////		if(Zip_Dist.pHuffman[j].code_val > 24) { ESTOP0; return ZIPYOUBAIOTOOLONGERROR;}	// 游 标窗超 4097 则出错 ZIPYOUBAIOTOOLONGERROR
////	}
//	//ESTOP0;
//	//------ 根据 Zip_CL1, Zip_Dist(CL2) 解码文件 -----
//	//testbuf[-1] = lastChar2Bytes[0] ;
//	//testbuf[-2] = lastChar2Bytes[1] ;
//	//nRet = UncodeZipfile_Globe((unsigned char *)&testbuf[i],(38-i));
//
//
//	return nRet;
//}




//----------the end --------------




