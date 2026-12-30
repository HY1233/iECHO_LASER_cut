//#include "type_def.h"
//--------------------
//extern F32 PauseAcc,PauseS;
//---------------------------------
extern float KDZ;
extern bool SynSpeedMove(F32 vel); // use L axis, 6 轴 同 步 FPGA 速 度
extern BOOL DLineMove6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 *pv0,F32 vel,F32 Expand,int bFiledu);
extern volatile I16 HeadGroupValue;
////-------取高度 pulse / encoder 的值-------------------
//F32 GetEncoderFactor(int bHigh) // 复位 只能采用 选择值, 不能使用 CurrentSocketNo
//{
//	if(bHigh)	return HeadParaBlock[HeadGroupValue].HPtoEncoder;  // 必定为 1.0 ,Maxon为 -0.15
//	else		return HeadParaBlock[HeadGroupValue].RPtoEncoder;	// Maxon = 2.0 其它为 1.0
//}

//-------取高度 pulse / encoder 的值-------------------
// bSecond 表示第 2 高度 值 
//I32 GetHEncoderValue(int bSecond)  // 恢位只能 Reset only use HeadGroupValue, unuse CurrentSocketNo
//{
//	I32 dtCoor1;
//	CPU_SR_ALLOC();
//
//	DisableInterrupt;
//	if(HeadGroupValue == 0)
//	{
//		if(bSecond==1 || bSecond==2  )  // =1,2 第 2 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode3Value.all; // 机头 1	Z
//		else 		  // =0,3, 第 1 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode4Value.all; // 机头 1	U
//	}
//	else if(HeadGroupValue == 1)
//	{
//		if(bSecond==1 || bSecond==2  )  // =1,2 第 2 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode5Value.all; // 机头 2  V
//		else 		  // =0,3, 第 1 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode6Value.all; // 机头 2  W
//	}
//	else if(HeadGroupValue == 2)
//	{
//		if(bSecond==1 || bSecond==2  )  // =1,2 第 2 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode1Value.all; // 机头 3 X
//		else 		  // =0,3, 第 1 高度 编码值
//			dtCoor1 = (I32)FpgaDataBlock.Value.Encode2Value.all; // 机头 3 Y
//	}
//	else // socket4 无编码器
//	{
//		dtCoor1 = 0l;
//	}
//	if(SocketHead(HeadGroupValue) == MAXONHEAD) //Maxon 只取 U 轴编码器
//		dtCoor1 = (I32)FpgaDataBlock.Value.Encode4Value.all; // 机头 1
//	EnableInterrupt;
//
//	return dtCoor1;
//}
//
//------判断是否到位----------------------
//#define HMAXVEL 15000  //最高15k
//#define HFACTOR -0.15
//检测限位位置	
//int pos[7],normchkpls,bdisp,plstest=0;
////int thick_l1=1; thick_l2 = 2;
//int thickcnt1 = 0;
//int thickcnt = 0;
//I32 UEncoderPluseCoor1,ReadyHigh; //UEncoderPluseCoor2,UEncoderPluseCoor3,UEncoderPluseCoor4;//
//int ReachLimit(int bSecond,int ComPls,int bCompare) // bCompare 比 较值, 自动换刀下落 时检测 用. 第 2 高度值
//{
//	I32 dtd,dte,precnt;
//	I32 dtCoor1;
//	int dcnt,dcnt1,dcnt2,dtn,dtn2;
//	F32 Hfactor = GetEncoderFactor(ISHIGHENCODER); // 第 1 与 第 2 高度步长因 为 1.6 倍关系
//	dtCoor1 = GetHEncoderValue(bSecond);
//
//	dtCoor1=(I32)((F32)dtCoor1/Hfactor);
//	if(!(bSecond==1 || bSecond==2 )){	dtd = labs(ReadyHigh - Absu); }//=0,3 第 1 高度 差值  pls
//	else							{	dtd = labs(ReadyHigh - Absz); }// = 1,2,  第 2 高度 差值 pls
//
// 	//------ 步长 值 显示 ----------
//	dte = labs(dtCoor1 - UEncoderPluseCoor1);
//	if(plstest != dte ) // 需显示
//	{
//		ssprintf("\n%-6lu %-3ld",dtd,dte);
//		plstest = dte;
//	}
//	//------- 检测 -------------
//	if(bSecond == 3 || bSecond == 2)	// 2 材料厚检测,  3 自动换刀 时的 落刀
//	{
//		//---------- 比较值 显示 --------
//		if(!bCompare)	// 计算 初始值
//		{
//			int normchkpls_bak = normchkpls;
//			thickcnt = thickcnt1 = 0;
//			//if(dte > ((F32)ComPls*0.8) && (dte <= (F32)ComPls*1.2))
//			{
//				pos[6] = pos[5];
//				pos[5] = pos[4];
//				pos[4] = pos[3];
//				pos[3] = pos[2];
//				pos[2] = pos[1];
//				pos[1] = pos[0];
//				pos[0] = dte;
//				normchkpls = FtoINT((F32)(pos[4]+pos[3]+pos[2]+pos[1]+pos[0])/5.0);
//			}
//			bdisp = 1; // 显示
//			if(normchkpls != normchkpls_bak)	// 不同
//			{
//				ssprintf(" %d",normchkpls);
//			}
//		}
//		//-------- 比较判断
//		else	//if(bCompare)  // 判断的起始点 1.6mm
//		{
//			//int minpls; // = (int)((F32)ComPls *0.92 );
//			//int normpls1,normpls;
//
//			if(ComPls < 200) 		dcnt = 1; //normpls1 = normchkpls-1;  // <20k
//			else if(ComPls < 400)	dcnt = 2; //normpls1 = normchkpls-2;	 // <40k
//			else					dcnt = 3; //normpls1 = normchkpls-3;	 // 40k<vel<100k
//			if(MillType == 4)		dcnt1 = dcnt;	//normpls = normpls1; 	// 120 机头 2mm 导程
//			else if(MillType)		dcnt1 = dcnt+2;	//normpls = normpls1-2;  // 10mm 导程
//			else					dcnt1 = dcnt;	//normpls	= normpls1;
//			if(bSecond == 3)		dcnt1 = dcnt+2;	//normpls -= 2;		// 自动换刀 多减 1 , 这样会更稳定
//			dcnt2 = dcnt1 +1;	//minpls	= normpls1 - 2;
//			if(bdisp)	{ssprintf("normpls=%d",normchkpls-dcnt1); } // 显示
//			bdisp = 0;
//			dte = labs(dtCoor1 - UEncoderPluseCoor1);
//			//---------for debug ------------
//			pos[6] = pos[5];
//			pos[5] = pos[4];
//			pos[4] = pos[3];
//			pos[3] = pos[2];
//			pos[2] = pos[1];
//			pos[1] = pos[0];
//			pos[0] = dte;
//			//--------差-------------
//			dtn = normchkpls - dte ;
//			//----- 小 dcnt2 以上 则 加 入 pos[1](上点值）判断 ------------
//			if(dtn > 0){
//				dtn2 = normchkpls*2 - dte - pos[1] ;
//				if(dtn2 >= dcnt2) return 1;
//			}
//			//----- 小于 dcnt1 , 需连续 2 次 --------
//			if(dtn > dcnt1){
//				thickcnt++; if(thickcnt > 1) return 1;
//			}else{
//				thickcnt = 0;
//			}
//			//----- 连续 3 次 小于 normchkpls --------
//			if( dte < normchkpls) {
//				thickcnt1++; if(thickcnt1 > 2) return 1;
//			}else {
//				thickcnt1 = 0;
//			}
//		}
//	}
//	else
//	{
//		precnt = 400;
//		if(bSecond == 1 )  precnt = 120; // 第 2 高度复 位
//		if(dtd > precnt)  // bSecond==1 第2 高度,  修改后, Maxon 电机需重新验证 maxon = 2000
//		{
//			if( labs(dtCoor1 - UEncoderPluseCoor1) <= 7) //25
//				return 1;	//返回到位
//		}
//	}
//	//UEncoderPluseCoor4 = UEncoderPluseCoor3;
//	//UEncoderPluseCoor3 = UEncoderPluseCoor2;
//	//UEncoderPluseCoor2 = UEncoderPluseCoor1;
//	UEncoderPluseCoor1 = dtCoor1;
//	return 0;
//
//	//------- 第 2 高度 到位 检测 --------
//}


//void GetUEncoderPulse(int bSecond)
//{
//	I32 dtCoor1;
//	F32 Hfactor = GetEncoderFactor(ISHIGHENCODER);  //比例因子
//	dtCoor1 = GetHEncoderValue(bSecond); //
//	dtCoor1=(I32)((F32)dtCoor1/Hfactor);
//	//UEncoderPluseCoor3 = UEncoderPluseCoor2 = UEncoderPluseCoor1 = dtCoor1;
//	UEncoderPluseCoor1 = dtCoor1;
//	if(bSecond==1 || bSecond==2 )		ReadyHigh = Absz; // 判断的 起点 , 以 z 为第 2 高度
//	else								ReadyHigh = Absu; //  判断的 起点
//
//}



//extern int bFpgaRead;
//abs(DistU) <  1000 则出错 , 注: 第 2 高度 以 Z 为主.
//extern F32 GetDistanceXY(F32 dx,F32 dy); // 求 Sxy 合 位 移
//I16  Torque_tr_HMove_A(I32 DistU_U,I32 DistU_Z, F32 MaxVel,F32 acc,int bSecond )	// 边矩高度 移动 , DistU=0 则出错 READCRCERR
//{
//	I16  iReturn,i;
//	F32 Sxyz;   //长
//	F32 vmax;
//	F32 Sadd,Syun,Sdec;
//	F32 t;			//加减速时间 秒
//	int n,cnt;//ndec;
//	F32 dt;//dtdec;
//	F32 ku,kz;
//	I32 u0,z0;
//	I32 ut,uz;	//
//	I32 du,dz; //I32 MainAxis,SlaveAxis;
//	I32 mainds;
//	F32 ds;
//	F32 dels;
//	F32 mv0,mvt,vLast;
//	int bCompare,bZAxis;
//	CPU_SR_ALLOC();
//
//
//	//-----------------------
//	bZAxis = 0;
//	bCompare = 0;
//	thickcnt = 0;  // ReachLimit 力矩 去抖动 用
//	GetUEncoderPulse(bSecond);	// 取第 1 高度, 初始化变量, ReachLimit 需要用到 ,与 U , W 无关
//	//----4轴标志----
//    Mdx = 0;
//    Mdy = 0;
//    Mdz = 0;
//	Mdu = 0;
//	Mdv = 0;
//	Mdw = 0;
//
//	if(!WaitQueueEmpty(2000000))  goto  queueover ;//返回　"队列满"  //队列不空返回不成功
//	DELAY_US(200000);	//150ms
//	acc = 800000.0;	// 800k
//	switch(bSecond)
//	{
//		case 1:	// 第 2 高 度复位
//		case 2:	// 找材料厚度 , Z 主
//			MaxVel /= KDZ;
//			bZAxis = 1;
//			acc = 80000.0;	// 80k
//			break;
//		case 3:	// 自动换刀下落( 两 高度 同时落, 或 主 轴落下 ), 同时间下落 则不除
//			break;
//		case 0:   // 非 Z 轴 的 高度。
//		default:	// 高度复位
//			if((MaxVel > HMAXVEL)) MaxVel = HMAXVEL;  //0 复位, 1 第2高度, 2 材料厚度, 3 力矩落刀,  定 复位 最大 速度 15k
//			break;
//	}
//	//------------------------直-----------------------------------------
//	Mv0 = Mvt;	//MVxyz;
//	SetSacc(0);				//设为梯形
//	SetLinearAcc(acc);		//设定加速度
//
//	//--------------------------
//	Sxyz = GetDistanceXY(DistU_Z,DistU_U) ; 	// 轴 长
//	if(bZAxis)	Sxyz /= KDZ;
//	if(Sxyz < 600.0) return FUNCCALLERROR;		   // 无 距 离 则  返回 出错 , 函数调用出错
//
//	kz = (F32)DistU_Z/Sxyz;
//	ku = (F32)DistU_U/Sxyz;
//	SynSpeedMove(MINVEL);	//BUG  同 步 到 MINVEL 速度
//	vLast = mv0 = Mv0 = MINVEL; //   STARTVEL
//	vmax = LinearCalculateVelocity(acc,Sxyz/2.0,Mv0);
//	if(vmax>MaxVel)	vmax = MaxVel;
//
//	//4. 计 算 加 速 时 间
//	t = CalculateLinearacc_time(vmax,mv0,acc);
//
//	//5. 计 算 三 段 速 度 距 离
//	Sdec = FtoINT(LinearCalculateDecDist(vmax,mv0,acc));
//	Sadd = Sdec;
//	Syun = Sxyz-Sdec-Sadd; // 非 减 速 段
//	if(Syun <200L)
//	{
//		Syun = 0L;
//		if(Sdec > Sxyz)  Sdec = Sxyz;
//		Sadd = Sxyz - Sdec;
//	}
//
//   //6.------- 加 速 运 动 段 ----------------
//   u0 = 0;
//   z0 = 0;
//   dels = 0;
//   n = (int)(t*200);	//5ms (t*300);  //3.3ms
//   if(n<1)  n=1;
//   dt = t/n;		// 求 单 位 时 间
//   MotionDt = dt;	// 运 动 时 间
//
//	//运动
//   mv0 = MINVEL;
//   for( ;n>0;n--)
//   {   	//求速度vt, 距离ds = v0*dt + a*dt*dt/2;
//	   DisableInterrupt;
//	   bFpgaRead = 0;	// 先清 已读 标志
//	   EnableInterrupt;
//	   ds = ( dt*mv0);
//      mvt = dt * acc * 10.0;	// 乘10倍
//      ds += (mvt * dt/2.0);
//	  mvt += mv0; 			//速度
//	  mv0 = mvt;
//      //求 dx,dy,dz
//      dels += ds;
//	  ut = dels * ku;  // ut 是整型
//	  uz = dels * kz;
//	  du = ut - u0; // I32 du
//	  dz = uz - z0;
//	  u0 = ut;
//	  z0 = uz;
//	  if(n>1){ // 需等待
//		for(i=0;i<7;i++) { DELAY_US(1000); if(bFpgaRead)	break; }  // 等待读取反馈
//	  }
//	  mainds = max(labs(du),labs(dz));
//	  if(DLineMove6(0.0,0.0,dz,du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//	  WaitQueueEmpty(5000);	//等队列非满,最长5ms
//
//	}
//
//	    //运动
//		//7.------- 匀速运动段---------------------------------------------------------------------
//		Syun += Sdec;  // 无减速段
//		cnt = 0;
//		if(Syun >= 1)
//		{
//			int maxcnt,maxlen ;
//			u0 = 0;
//			z0 = 0;
//			t = (f32)Syun/(f32)(vmax);	//匀速度时间
//			n = (int)(t*200);  //200-->5ms,247--4.048ms,900--1.1 ms, 3.3ms
//			if(n<1)  n=1;
//			dt = t/n;		//求单位时间
//			MotionDt = dt;	//运动时间
//			Mv0 = mvt = vmax;
//			//----- 计算 步长,  步长固定 便于 检测 力矩变化 -----------
//			ds = FtoINT(dt*vmax);  if(fabs(ds) < 1.0) { ESTOP0; if(ds < 0) ds = 1.0; else ds = 1.0; }
//			ut = ds * ku;  // ut 是整型
//			uz = ds * kz;
//			du = ut - u0; // I32 du
//			dz = uz - z0;
//			u0 = ut;
//			z0 = uz;
//			mainds = max(labs(du),labs(dz));
//			//----- 运动 到位 -----------
//			printf("\n Compls=");
//			printf2B(mainds,DECFORMAT);
//			cnt = 0; bCompare = 0;
//			maxcnt = 60;	ds = 0.0;//60;
//			if(bSecond == 3 )							maxlen = 20000.0; //maxlen = 20000.0;  自动换刀, 2mm 导程 , 运动 10mm 后 比较
//			else	if(bSecond == 1 || bSecond ==2)  	maxlen = 3000.0; // maxlen = 10000.0; 第 2高度 复位，找材料厚度
//			else										maxlen = 10000.0; // 高度 复位。 非换刀 2mm 导程 , 运动 5mm 后 比较
//		    //if(DLineMove6(0.0,0.0,dz,du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//		    //ds += mainds;
//			for( ;n>0;n--)
//			{
//				DisableInterrupt;
//				bFpgaRead = 0;	// 先清 已读 标志
//				EnableInterrupt;
//				ds += mainds;
//			    if(DLineMove6(0.0,0.0,dz,du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//	 			//WaitQueueEmpty(5000);	//等队列非满,最长5ms
//	 			for(i=0;i<7;i++) { DELAY_US(1000); if(bFpgaRead)	break; }  // 等待读取反馈
//	  			if(ReachLimit(bSecond,labs(mainds),bCompare))  goto xyzsucceed;  //返回
//				cnt++;
//				if(cnt > maxcnt || ds>maxlen)	bCompare = 1;	// 200ms 或 10000 后 ( 电机平稳运动) 开始比较
//			}
//
//		}
//	//---------- 找 不 到 大力点 --------------------
//	iReturn = NOREACH;
//	goto endloop;	// 转出 口
//
//	//-------------------------
//xyzsucceed:	// 找到 大力点
//  	iReturn = SUCCEED;
//	//8----------------- 还原速度段, 无减速运动段-----------------------------------------------------------
//endloop:  // 反 向 上移
////------- 降到 minvel-----------
//	ds = 4.0;
//	du = ds * ku;  // ut 是整型
//	dz = ds * kz;
//	MotionDt = 0.001;	//运动时间
//	mvt = MINVEL;   // 最小速度
//	mv0 = Mvt;
//	if(DLineMove6(0.0,0.0,dz,du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//	//---------反向 提速 到 Mvt-------
//	MotionDt = 0.001;	//运动时间
//	mvt = mv0;   // 最小速度
//	mv0 = MINVEL;
//	if(DLineMove6(0.0,0.0,-dz,-du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//
//	//---- 防止 报 AL30 , 降速 到  minvel---------
//	ds = 400.0;
//	du = -ds * ku;  // ut 是整型
//	dz = -ds * kz;
//	t = fabs((f32)ds/(f32)(Mvt));	//匀速度时间
//	MotionDt = t;	//运动时间
//	mvt = Mvt;   // 最小速度
//	mv0 = MINVEL;
//  	if(DLineMove6(0.0,0.0,dz,du,0.0,0.0,&vLast,mvt,1.0,1) != SUCCEED)  goto  queueover;
//
////----------- 返回 出错码 -----------
//   return iReturn ;		//返回未到位
//
////------------------------------------------结束段-------------------------------------------
//
//queueover: //队
//	MachineRdy = 0;		//机器未准备好
//	return QUEUEOVER;
//}


//I16 Torque_tr_HMove(I32 DistU_U,I32 DistU_Z, F32 MaxVel,F32 acc,int bSecond )  // 实时
//{
//	int nRet;
//	//int bRealTime_bak = bRealTime;
//	F32 KDZ_bak = KDZ;
//	if(!bRealTime)
//		WaitQueueEmpty(2000000);	// 等运动 结束
//	DELAY_US(50000);	//50ms
//	//bRealTime = 1;//实时
//	if(MaxVel > 200000.0)	MaxVel = 200000.0;  // 限速 100k
//	KDZ = 1.0;
//	nRet = Torque_tr_HMove_A(DistU_U,DistU_Z,MaxVel,acc,bSecond);
//	KDZ = KDZ_bak;
//	//bRealTime = bRealTime_bak;
//	return nRet;
//}

//I16  Iecho_tr_HReset_A(I32 DistU, F32 MaxVel,F32 acc,int bSecond ) // 0,1,2 无 3
//{
//	I16  iReturn;
//
////	PauseAcc = 0.0;	// 高度复位 , Acc = 0.0
//	if(bSecond == 1 || bSecond == 2)	// 2--厚度检测 , 1---毛刷 复位
//	{
//		iReturn = Torque_tr_HMove(0L,DistU,MaxVel,acc,bSecond);	//Iecho_tr_HReset_A Z 主 , 实时 力矩 运动
//		//DELAY_US(50000);	// 50MS
//		//if(GetAxisZAlarm(selectIO))		ClrMotorErrorAndSvon(AxisZ);  //高度Z 复位 , Z 电机 清错误
//	}
//	else  // 正常复位
//	{
//		iReturn = Torque_tr_HMove(DistU,0L,MaxVel,acc,bSecond);	//Iecho_tr_HReset_A 实时 力矩 运动
//	}
//	return iReturn;
//}



//sacc 4轴直线插补
//I16  Iecho_tr_HReset(I32 DistU, F32 MaxVel,F32 acc,int bSecond )
//{
//	int nRet;
//
//	if(bSecond == 0)	// 正常 高度 复位
//	{
//		if(!IsThereHead()) { printf("\n No Head,short high!"); DistU /= 10;}
//	}
//
//	nRet = Iecho_tr_HReset_A(DistU,MaxVel,acc,bSecond);  // 会自动 实时
//
//	if(bSecond)			return nRet;		// 厚度检测与 换刀 不检测 是否有机头,  非 复位 则返回 , 不需要 机头检测
//	else	// 复位 时 需检测 是否有机头
//	{
//		if(IsThereHead())  	return nRet;
//		else	{ printf(" No Head,HReset Ignor!");	return SUCCEED;}
//	}
//}

//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------
//----------- the end --------------------------

