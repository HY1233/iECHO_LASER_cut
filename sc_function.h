//#ifndef _H_FUNCTION_SC_
//#define _H_FUNCTION_SC_

extern I16 GetAlarm(void);  		//----------报警检测-----------------------
extern bool MoveSelectLine(bool bXYZMove,bool bUVWMove,bool load);
extern f32 LinearCalculateVelocity(F32 acc,f32 s,f32 v0);
//extern f32 LinearCalculateAcc(f32 s,f32 vt);
extern f32 LinearCalculateDecDist(f32 vel,f32 v0,F32 acc);
extern	f32 CalculateLinearacc_time(f32 vt,f32 v0,F32 acc);
extern	f32 CalculateSacc_time(f32 vt,f32 v0,f32 acc);
extern 	bool SetSvon(int nMotornumber,bool bSVON);
extern	bool suppress(I16 x,I16 y,I16 z,I16 u,I16 v,I16 w,I16 j,I16 k,I16 l,I16 m);
extern	bool SetSaccP0(void);
extern	U32 SACC_T2SACC_F(F32 t);
//extern	bool SetSacc_f(U32 acc);
//extern	F32 SaccCalculateDecDist(F32 vel);
//extern  I16 Alarm_Deal(void);	//报警响应程序
extern bool Readencoder_Direct(void);
extern bool GetMachineOls(i16 AxisNo);
extern void WriteDspIO(void);
extern bool SetMotorDir(bool Motor1,bool Motor2,bool Motor3,bool Motor4,bool Motor5,bool Motor6,bool Motor7,bool Motor8,bool Motor9,bool Motor10);
extern bool SetEncoderModelA(bool bEnc1UP,bool bEnc2UP,bool bEnc3UP,bool bEnc4UP,bool bEnc5UP,bool bEnc6UP);
extern U32 GetModelLen(void);


//#endif
