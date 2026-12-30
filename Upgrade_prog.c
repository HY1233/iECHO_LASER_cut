
/*
*********************************************************************************************************
*                                             INCLUDE FILES
*********************************************************************************************************
*/

#include  <app_cfg.h>

#include  <ucos_ii.h>
#include  <cpu_core.h>
#include  <lib_def.h>

#include  <bsp.h>

extern void Flashstart();
extern void Update_main();
extern void OTPBootLoaderChk();  // 跳转到 OTP 引导致区 ,_OTPBootLoaderChk
			

extern void SoftwareReset();	// 软件复位 到 引导 程序 

//unsigned long BootLoader_ver;
//unsigned long OTPBootVer()	// 取 OTP Boot loader 版本号
//{
//   // VERSION   		: origin = 0x3807BA, length = 0x000002	/* OTP 0x3807BA 引导程序 版本号  */
//   // CHECKSUM  		: origin = 0x3807BC, length = 0x000004	/* OTP 0x3807BC 校验 和 */
//	// ver == 1101 , 起始在 0x 380400 , 1102 在 380402 处 , 其它 未定义 , FFFF 表示 程序
//   unsigned long ver = BootLoader_ver&0x0FFFF;	// *(unsigned long *)0x3807BA;  //
//
//   return ver;
//
//}

unsigned long BootKey;
#define BOOTLOADERKEY 0x55AAAA55
unsigned long GetOTPBootEntryAddr()		// 取 OTP 入口地址 , 上电, 复位, 或 引导命令( 主程序) 时会调用 
{
	
	//unsigned long ver = OTPBootVer();  // 取OTP 版本号
	if(BootKey != BOOTLOADERKEY)	return (unsigned long)Flashstart;	// 转 应用, 不需要 BootLoader
	BootKey = 0L;		// 清除 引导 模式 

	return (unsigned long)Update_main;
	//if(ver == 0x1101)		return 0x380400;	// Boot_rom jump to BootFlash
	//else if(ver == 0x1102)	return 0x380402;	// OTPBoot
	//else					return (unsigned long)Flashstart; // 重启 DSP 应用程序, 表示 0x300000, 应用程序 起始地址.  暂时不跳到引导程序  , 直接进入 应用程序
}

void ResetToBootLoad()	// 由主程序 main 调用   复位到 引导程序 , 若返回 则表示 复位不成功 
{
	int j = 0;
	int i = 0;
	unsigned long EntryAddr;
	BootKey = BOOTLOADERKEY;		// 设复位 标志,  因为 GetOTPBootEntryAddr 需用到 BootKey
	EntryAddr = GetOTPBootEntryAddr();  // 因为 GetOTPBootEntryAddr 需用到 BootKey
	if(EntryAddr == (unsigned long)Flashstart)	return;	// 不复位 
	BootKey = BOOTLOADERKEY;		// 设复位标志 
	SoftwareReset();	// 软件复位 
	for(i=0;i<500;i++) j++;  // 延迟 500 
	// 512 CLK 之后 复位 
	// printf("转引导程序失败");
}



//------------The End ---------------------
