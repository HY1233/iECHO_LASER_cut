#include "mb.h"


#ifndef _MODEBUSENCODE_H_
#define _MODEBUSENCODE_H_



//void ModBusRevData_Deal();	// 485 接收响应 
void InitialSCICToCom();	// scic 手操器初始化 

//----------- 读 编码器 delta -----------
eMBErrorCode ReadMotorEnCoder(UCHAR MotorNo,I32 *pval); // 读 编码器 , p0-09 (0x0012) 的值  
//----------- 读 出错码 delta -----------
eMBErrorCode ReadMotorErrorCode(UCHAR MotorNo,int *pval); // 读 p0-01 (0x0002) 的值 
//----------- 读 平均 力矩  delta -----------
eMBErrorCode ReadMotorTorque(UCHAR MotorNo,int *pval); // 读 力矩 , p0-10 (0x0014) 的值 

eMBErrorCode preSV485Com(int bitFlag); // 只由主程序调用 , 定时调用 会失败 ， 因为接收是 定时程序 , 所以 等待时不会接收 
//-----------------------------------
int IsThereSVMotor(int motorno); // 检测 马达 是否存在 
//void SetModbusXYOrg(); // 设 置 Modbus 复位  原点 , 无 bEnSV485Com 时不会设置  



#endif

//-------------the end--------------------------
