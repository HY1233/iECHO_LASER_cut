

#ifndef _DISPLAY_CUT_
#define _DISPLAY_CUT_


int sprintf(char *buf, const char *fmt, ...);  // 调用 需堆栈 100,  一次最多格式化 120 字符 
void ssprintf(const char *fmt, ...); // 字符串显示, 最多 150bytes
void OSprintf(const char *str,int os_err  );	// 显示 系统出错 码字符串 
void printf(const char *);


#endif
