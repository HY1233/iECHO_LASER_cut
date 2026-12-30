
//#include "EditList.h"
#include "include\cutter.h"
#include "include\Type_def.h"


void SaveMillTypeToEEprom(int milno,int lenmm);	// 保存

//------------------------------------------- 
	unsigned int ReadParaFromEEprom(BCutterParaInfo *p);

	unsigned int SaveFixToE2PROM();  //将CutterValue_fix 参数写EEPROm ParaSetValue_SavePara


	//BOOL FillCutterValueFormE2prom(bool bFromXram);
//	int ReadParaFromE2PROM(bool bFromXram);
	//unsigned int ReadParaFrom(bool bFromXram);
//	bool ParaSet_ParaInit(void); 
	void MC_SPIOutLong(unsigned long data,bool bToXram,bool bE2promContinueWrite);
	void MC_SPIOutInt(unsigned int data,bool bToXram,bool bE2promContinueWrite);
	long MC_SPIInLong(bool bFromXram);
	int  MC_SPIInInt(bool bFromXram);
//	bool SaveToBuffOrE2PROM(bool bToXram);
	void SetE2PROMPageAdd(unsigned int add,bool readpara);
	bool WriteProfileString(unsigned char* strSection,bool readpara,bool w0d0a);
	bool GetProfileString(bool remote,unsigned char* strSection,int max);


	//bool CompareString(char *strSection,char *dest,int leng);
	int  CalStringLen(char *strSection);

	int GetPosFromName(unsigned char *NameString,int MaxRang);
	void BladeIDInfoUpdate(int socketindex,int bUpdate);// socketindex槽号(1--9) , bUpdate=0 表示  卸 , bUpdate 非 0  表示 装
