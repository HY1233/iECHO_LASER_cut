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
** @file   timer.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 09:32:32 2007
**
** @brief
**
**
*/

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 
//#define DEBUG_ERR_CONSOLE_ON  // 不需要, 因 没有 MSG_ERR 引用  

#include <applicfg.h>
#include "timer.h"

//-------------------------
extern TIMEVAL last_counter_val;

#pragma DATA_SECTION(timers_a,"ExpandConstRam"); // 硬件参数 缓存 
#pragma DATA_SECTION(timers_b,"ExpandConstRam"); // 硬件参数 缓存 

/*  ---------  The timer table --MAX_NB_TIMER=8------- */
s_timer_entry timers_a[MAX_NB_TIMER]; //= {{TIMER_FREE, NULL, NULL, 0, 0, 0},};
s_timer_entry timers_b[MAX_NB_TIMER]; //= {{TIMER_FREE, NULL, NULL, 0, 0, 0},};
	/*
	结构体 s_timer_entry 有以下 6 成员 
	UNS8 state;
	CO_Data* d;
	TimerCallback_t callback; 
	UNS32 id; 
	TIMEVAL val;
	TIMEVAL interval;
	*/

TIMEVAL total_sleep_time_A = TIMEVAL_MAX;  //  最大 终止 时间 = 0xFFFF
TIMEVAL total_sleep_time_B = TIMEVAL_MAX;  //  最大 终止 时间 = 0xFFFF
TIMER_HANDLE last_timer_raw_A = -1;		// 最后 一行 的 超时 警报 序号 
TIMER_HANDLE last_timer_raw_B = -1;		// 最后 一行 的 超时 警报 序号 

#define min_val(a,b) ((a<b)?a:b)

/*!
** -------  Use this to declare a new alarm ------
**
** @param d
** @param id
** @param callback
** @param value
** @param period
**
** @return
**/
#define nCANB 0

// 设置 报警 回调函数, 时间, 周期 , 若 timers 中 有则修改, 无则 添加 . timers 为超时响应队列 
// 只有 有 超时 回调 函数的 才有 加入队列 的必要 
TIMER_HANDLE SetAlarm(CO_Data* d, UNS32 id, TimerCallback_t callback, TIMEVAL value, TIMEVAL period) //  若 timers 中 有则修改, 无则 添加, 设置 报警 回调函数, 时间, 周期 
{
	TIMER_HANDLE row_number;
	s_timer_entry *row; // 结构体有 6 成员 
	TIMER_HANDLE last_timer_raw = -1;		// 最后 一行 的 超时 警报 序号 
	TIMEVAL CANtotal_sleep_time;

	if(d->canHandle)	// cana
	{	row = timers_a; last_timer_raw = last_timer_raw_A; CANtotal_sleep_time = total_sleep_time_A; }
	else
	{	row = timers_b; last_timer_raw = last_timer_raw_B; CANtotal_sleep_time = total_sleep_time_B; }
	/* in order to decide new timer setting we have to run over all timer rows , 最多 只能有 8(timers 数组 最大值=8) 个 报警函数 */
	for(row_number=0; row_number <= last_timer_raw + 1 && row_number < MAX_NB_TIMER; row_number++, row++)
	{
		if (callback && 	/* if something to store */
		   row->state == TIMER_FREE) /* 需处理 且 该行 是空的 则添加.  and empty row */
		{	/* just store */
			TIMEVAL real_timer_value;
			//TIMEVAL elapsed_time;
			// 若 检测到的行号 row_number 已经是 最后一行, 则 上次 行 自行 加 1. 
			// last_timer_raw 记录 警报 最后位置 值. 
			if (row_number == last_timer_raw + 1)   // 提升 查询速度 
			{	last_timer_raw++; 
				if(d->canHandle) 	last_timer_raw_A++; 
				else  				last_timer_raw_B++; 
			}
			/* set next wakeup alarm if new entry is sooner than others, or if it is alone */
			real_timer_value = getTimer(d->canHandle) + value; // 计算 终止时间 
			//real_timer_value = min_val(real_timer_value, TIMEVAL_MAX); // 32 位, 不需比较, 下次唤醒时间 

			if (CANtotal_sleep_time > real_timer_value)	// 小于 需重定时 
			{
				if(d->canHandle) 	total_sleep_time_A = real_timer_value; // 重设最大睡眠 时间 
				else  				total_sleep_time_B = real_timer_value; // 重设最大睡眠 时间 
				setTimer(real_timer_value,d->canHandle); // 重设 超时时间  
			}
			row->callback = callback; // 保存 回调函数 
			row->d = d;
			row->id = id;
			row->val = real_timer_value;
			row->interval = period; // 若 不为 0 , 则表示 周期 报警
			row->state = TIMER_ARMED; // 改为 设定状态, 触发后 自动清除(period !=0 除外)  
			return row_number; // 返回 句柄 (行号), 用于删除  
		}
	}

	return TIMER_NONE;
}

/*!
**  -----  Use this to remove an alarm ----
**
** @param handle
**
** @return
**/
TIMER_HANDLE DelAlarm(TIMER_HANDLE handle,int bCana) // handle 句柄 ,清除 警报 提醒 
{
	/* Quick and dirty. system timer will continue to be trigged, but no action will be preformed. */
	MSG_WAR(0x3320, "DelAlarm. handle = ", handle);
	if(handle != TIMER_NONE)
	{
		if(bCana){
			if(handle == last_timer_raw_A) // 若删除的超时 时钟为 最后一个, 则 last_timer_raw 减 1, 加快查询速度
				last_timer_raw_A--;
			timers_a[handle].state = TIMER_FREE; // 删除 即 设为 空闲 

		}else{
			if(handle == last_timer_raw_B) // 若删除的超时 时钟为 最后一个, 则 last_timer_raw 减 1, 加快查询速度
				last_timer_raw_B--;
			timers_b[handle].state = TIMER_FREE; // 删除 即 设为 空闲 
		}

	}
	return TIMER_NONE;
}

/*!
** ------  timeDispatch is called on each timer expiration ----
**
**/

int tdcount=0;

void timeDispatch(int bCana,int bTimeChg) /*  时间 警报 发布 */
{
	TIMER_HANDLE i;
	s_timer_entry *row;
	TIMEVAL next_wakeup = TIMEVAL_MAX; /* used to compute when should normaly occur next wakeup */
	/* First run : change timer state depending on time */
	/* Get time since timer signal */
	TIMEVAL overrun;
	int bAlarmed;
	TIMER_HANDLE last_timer_raw = -1;		// 最后 一行 的 超时 警报 序号 
	TIMEVAL CANtotal_sleep_time;

	
	//------- 确定 时钟 序列 ---------
	if(bCana)	// cana
	{	row = timers_a; last_timer_raw = last_timer_raw_A; CANtotal_sleep_time = total_sleep_time_A; }
	else
	{	row = timers_b; last_timer_raw = last_timer_raw_B; CANtotal_sleep_time = total_sleep_time_B; }

	//------------------------------------
	if(bTimeChg)	// 时间溢出, 修改时间
	{
		for(i=0;  i <= last_timer_raw; i++, row++)  // 查询 时间 回调函数 
		{
			if (row->state & TIMER_ARMED) /* 修改时钟 */
			{		
				/* Each armed timer value in decremented. */
				bAlarmed = 1;
				row->val -= (TIMEVAL)0x80000000; // 减  周期 时间  
			}
		}
		if(bAlarmed) // 有警报, 则 设置 警报 值 
			next_wakeup = (CANtotal_sleep_time - (TIMEVAL)0x80000000); // 减  周期 时间  
	}
	else	// 超时
	{
		overrun = CANtotal_sleep_time; 	// 时限值 
		for(i=0; i <= last_timer_raw; i++, row++)  // 查询 时间 回调函数 
		{
			if (row->state & TIMER_ARMED) /* if row is active , 时钟 已设置 */
			{
				if (row->val <= overrun) /* 超时 , to be trigged */
				{
					if (!row->interval) /* 非周期, 无时间 间隔, 单次 if simply outdated */
					{
						row->state = TIMER_TRIG; /* 设触发 , ask for trig */
					}
					else /* 周期性,  有时间间隔 , or period have expired */
					{
						/* set val as interval, with 32 bit overrun correction, */
						/* modulo for 64 bit not available on all platforms     */
						row->val = row->interval + getTimer(bCana);	// 计算 下次 终止时间  - (overrun % (UNS32)row->interval); // 重设 报警 时间 
						row->state = TIMER_TRIG_PERIOD; /* 触发 超时 , ask for trig, periodic */
						/* Check if this new timer value is the soonest */
						if(row->val < next_wakeup) // 采用 32bit 计时, 此行不需要 
							next_wakeup = row->val;  // 设 唤醒 时间  
					}
				}
				else // 时间未到 则  找最短的 报警 时间值  
				{
					/* Check if this new timer value is the soonest */
					if(row->val < next_wakeup) // 采用 32bit 计时, 此行不需要
						next_wakeup = row->val; // 设 唤醒 时间  	
				}
			}//end if TIMER_ARMED
		}//end for
	}
	/* Remember how much time we should sleep. */
	CANtotal_sleep_time = next_wakeup; // 本次 超时 响应 时间间隔 
	if(bCana)
		total_sleep_time_A = CANtotal_sleep_time;
	else
		total_sleep_time_B = CANtotal_sleep_time;

	/* Set timer to soonest occurence */
	setTimer(next_wakeup,bCana); // 32bit, // 定时扫描, 此行 不需要 设置 时钟 周期
	

	/*TIMER_TRIG 及 TIMER_TRIG_PERIOD 都调用 回调函数.  Then trig them or not. 响应 超时 */
	//------- 确定 时钟 序列 ---------
	if(bCana)	// cana
		row = timers_a;
	else
		row = timers_b;
	for(i=0; i<=last_timer_raw; i++, row++)  // 调用 回调函数 
	{
		if (row->state & TIMER_TRIG) // 已触发 时间 警
		{
			row->state &= ~TIMER_TRIG; /* TIMER_TRIG_PERIOD 清除后为 TIMER_ARMED, 而 TIMER_TRIG 清除后 则不再继续.   (bit1), reset trig state (will be free if not periodic) */
			if(row->callback) 
				(*row->callback)(row->d, row->id); //调用 回调 函数 
		}
	}
}
