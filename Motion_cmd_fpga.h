
//#include "typedef_file.h"
#include "include\Type_def.h"
#include "include\extern_virtual_main.h"


#ifndef FPGA_MOTION_FUNC
#define FPGA_MOTION_FUNC

extern void Queue_init(void);
extern int GetQueueLength();
extern void MovepEnd(void);
extern void MovepHead(void);
extern bool WriteIn(struct command_regs1* word1);
extern int WriteInA(struct command_regs1* word1);
extern bool ReadOut(struct command_regs* word);
extern void ClearCmd(struct command_regs* word);
extern bool IsEmpty(void);
extern struct command_regs* GetpHead(void);
extern void RestorepHead(struct command_regs* p,int len);
extern void ClearCmd2(struct command_regs1 *word);

extern volatile struct queue_vars QueueBlock;

#endif

