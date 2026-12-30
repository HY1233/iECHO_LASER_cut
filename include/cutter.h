
#include "motion_darc.h"

//#pragma once
#ifndef _CUTTER_H 
#define _CUTTER_H



//#define SK_MACHINE_SELECT   //闂侇偄顦扮�氣暞k闁哄牆鎼悗锟� baiyan2011-5-3
//#define HMDATASELECT
//#define BK_MACHINE_SELECT   //闂侇偄顦扮�氣暈k闁哄牆鎼悗锟� aronx 2011-8-10
//#define	STEPMOTOR           //闁哄牆鎼妵鏃堟焻婢跺顏ユ慨婵勫劥缁绘﹢鎮介崹顐ｇ皻

//#define LINEDISPCOUNT_OLD		24	//閻炴稑鏈Ο澶岀矆閸濆嫮鎽熺紒妤嬮檮閺嗭拷
//#define LINEDISPCOUNT_NEW		16
#define LINECNT24				24  //閻炴稑鏈Ο澶岀矆閸濆嫮鎽熺紒妤嬮檮閺嗭拷
//----闁哄牆鎼悗椋庢媼閹呮毎-------------------------
#define UNINITIALIZE 	44
#define SC_MACHINE 		11
#define SC_TMACHINE		12
#define GLK_MACHINE		13
#define SK_MACHINE 		22
#define BK_MACHINE 		33
#define TK_MACHINE		34
//#define EK_MACHINE		35  // 閻炴凹鍋勮ぐ鍥р槈閿燂拷
#define BKM_MACHINE		36		// 闁告瑥鏈晶顓㈠级閹稿孩绨�
#define PK2_MACHINE		38		// PK2 闁哄牆鎼悗锟�
//#define MANUALMODEL_MACHINE 40		//闁煎浜滈悾鐐▕婢跺绨氶柛顭掓嫹(闁哄牆鎼▍鎺楀垂鐎ｎ亜濞囬柛娆樺灟娴滄帗娼忛幘鍐插汲)
//-----	闁哄牆鎼妵鏃堝垂鐎ｎ亜濞囬柛娆忥梗闁叉粓寮幏宀婂晭閻庣櫢鎷�------------------
#define MAXONMOTOR1  11
#define MAXONMOTOR2  12
#define MAXONMOTOR3  13
#define MAXONMOTOR4  14

//#define STEPMOTOR1	 21
//#define STEPMOTOR2	 22
//#define STEPMOTOR3	 23
//#define STEPMOTOR4	 24
#define OTHERMOTOR	 30 //   30 ----------闁稿繗娉涢悾鐘诲嫉閸濆嫨浠�
#define DELTAMOTOR1	 31	//   31 ---------- SK鐎殿喖绻愯ぐ瀛樻綇閹冪闁哄牆鎼妵锟�(鐟滄澘宕幖閿嬵殗濡搫顔婇柛娆忥攻濡棙娼锟介ˇ鍙夋媴閿燂拷),閻庝絻顫夋晶宥夊嫉婢跺绨氶柛銊ヮ儏閹酣鎮介敓锟�
#define DELTAMOTOR2	 32 //   32 ---------- SK鐎殿喖绻愯ぐ瀛樻綇閹冭摕闁哄牆鎼妵锟�(鐟滄澘宕幖閿嬵殗濡搫顔婇柛娆忥攻濡棙娼锟介ˇ鍙夋媴閿燂拷),閻庝絻顫夋晶宥夊嫉婢跺绨氶柛銊ヮ儏閹酣鎮介敓锟�
//------2013.12.12 add----------
#define NOHEAD  0		// 闁哄牆鎼妵锟�1 闁哄牜浜濋弬渚�寮甸崫鍕╀粓
#define MAXONHEAD	  1 	// MAXON 闁汇垹鐏氬┃锟介柡鍫濇惈閵囷拷
#define DELTAHEAD	  2     // DELTA 闁汇垹鐏氬┃锟介柡鍫濇惈閵囷拷
#define PPTHEAD		  3     // 闁告瑥鑻鍥╂暜閿曪拷閹稑顫濋弮锟藉┃锟藉璁规嫹(濞戞搫鎷烽柤鍓插墮瑜般劑宕橀幓鎺旀憰缂備礁瀚▎锟�)
#define BYMACHINEHEAD 4     // 闁哄秷顫夊畵渚�寮甸敓锟� 闁割煉鎷� 闂佹澘绉堕悿鍡涘嫉閸濆嫨浠�
#define SCTHEAD		  5		// sc,sct闁哄牆鎼妵锟�
//#define EKHEAD		  6		// EK 闁哄牆鎼妵锟�, 閻炴凹鍋勮ぐ鍥р槈閿燂拷
#define GLKHEAD		  7		// 濠㈣埖淇洪ˉ鍡涘嫉閸濆嫨浠�
#define DELTAMILLHEAD 8     // DELTA 闁告瑯浜濆﹢浣诡殗濡搫顔�,闁哄啰濮靛Λ鍡樻姜椤掍焦绨氬璁规嫹(濠㈠爢鍐潬闁绘粌娲幗姘跺礆閿熶粙寮甸崫鍕╀粓)
#define DBLHMILLHEAD  9		//MAXONMILLHEAD 9		// MAXON 闁告瑯浜濆﹢浣诡殗濡搫顔�,闁哄啰濮靛Λ鍡樻姜椤掍焦绨氬璁规嫹(濠㈠爢鍐潬闁绘粌娲幗姘跺礆閿熶粙寮甸崫鍕╀粓)
#define PTMHEAD		  10    // 闁告瑥鑻锟�, 濞戞搫鎷烽弶鐑嗗枦濞村棝宕氶敓锟�+闁告劖褰冮悺鐔煎籍鐎ｎ厽绁�,(闁哄啫顑堝ù鍡欑磼閸曨亝顐�), PT3闁活澁鎷� , 闁哄牆顦甸悵顔芥償閿旇棄浠橀柛鎺炴嫹
#define PTMSHEAD	  11    // 闁告瑥鑻锟�, 濞戞搫鎷烽弶鐑嗗枦濞村棝宕氶敓锟�+闁告劖褰冮悺鐔煎籍鐎ｎ厽绁�,(闁哄啫顑堝ù鍡欑磼閸曨亝顐�), PT3闁活澁鎷� , 闁哄啰濞�閻濐喗鎯旈敂钘変粯闁告帪鎷�
#define MAM_DHEAD	  12	//MAM-D 闁告瑥鏈悥锝囨媼閺夊潡鐛�	(闁哄啰濞�閻濐喗鎯旈敓锟�,闁哄啰濮甸弻鐔煎触閿燂拷)
#define ZRESETHEAD    13	// z 闁哄牆鎼妵鏃堟晬閿燂拷 闁绘粓顣︾拹锟� 濡ゅ倹锕㈤。鍫曞箰椤栨艾袟闁告帪鎷烽柨娑樻湰濡棙娼敓锟� 1200pps, SC闁哄倻鎳撶槐鈩冨緞瀹ュ嫮绉�
//------17,18,19 濞戞挸绉烽崗妯兼媼閸撗呮瀭,闁汇垼浜埢鍏兼償韫囨洜鑸堕悗鐧告嫹--------
#define PENHEAD				17 //	 缂佹鎷�
#define REDLIGHTHEAD		18 //	 缂佷勘鍨归崢锟�
#define CAMERAHEAD			19 //	 闁硅棄瀚崕姘緞閿燂拷
		
//---uvw濞戞挸绉烽崗妯荤┍椤旇姤鏆�----
#define UVW			1
#define XYZ			0 
//------------------------
#define PENON 	1
#define PENOFF 	0
//#define UNDEAL	10	// 濞戞挸绉撮ˇ鈺呮偠閿燂拷

//闁告垶妞介弫濠囧及閸撗佷粵
//DRerr----------闁烩晛鐡ㄧ敮瀵告嫚缂佹ɑ娈堕柛鎴炴そ閺侊拷
//Rerr-----------濞戞搩鍘介弻鍥ㄧ▔椤撯槅鍤㈤柡浣规緲閸ゎ參鏌ㄩ敓锟�
//Wer1,Wer2,Wer3,Wer4-----------濞戞搩鍘介弻鍥ㄧ▔椤撶偛鏅搁柛娑欏灊閹躲倝宕欏ú顏呮櫓
//IniFpgaErr--------------------闁告帗绻傞～鎰板礌閺堝粷GA闁告垶妞介弫锟�,闁烩晛鐡ㄧ敮鎾礃濞嗗繑鍤掑ù鐘�曢崵顓㈡煥閿燂拷
//CDWer-------------------------FPGAchk闁告劖鐟ラ幊鈩冪閵堝懎姣夐梺鍖℃嫹
//ReCrc-------------------------濞戞搩鍘介弻鍥ㄧ▔椤撱垹娅㈤柡鍌涘椤撳摜绮诲鎶甤
//RcmdErr-----------------------閻犲洨绮弳鐔煎川閹存帗濮㈤柛鎰懁缁楀娼婚敓锟�
//------------闁告帪鎷风紒妤佹煥閻ｇ偓绋婇敓锟�----------------
//--濞寸姰鍎遍幃妤佺▔瀹ュ洦鏆�-------------
//#define PEN1		 1
//#define PEN2		 2
//#define PEN3		 3
//#define PEN4		 4
//#define PEN5		 5
//#define PEN6		 10
//#define REDLIGHT	 7
//#define CAMERAV      8
//#define PENXIEDAO    11

//-------changed by wuyj---------------
//闁告帪鎷烽柛蹇涱棑鐞氼偊宕归敓锟�
//There is all Blade,not pen,all value large than 0
//#define PENNO       9  //缂佹鎷�,闁绘顫夐悾鈺呭礆閿熶粙宕楅敓锟�
#define ROLL18MM     0
#define TINE1     	 1	//PEN1	//1
#define ROLL40MM     2	//PEN2	//2
#define EOTBLADE     3	//PEN2	//3  //
#define TINE2        4	//PEN4	//4
#define FLAT         5	//PEN5	//5
#define RUSH         6	//SC--闁告劖褰冮妵锟�,PEN6	//10
#define XIEDAO       7	//
#define POTBLADE	 8	//婵ɑ鏌ㄦ慨鈺呭箰椤栨艾袟闁告帪鎷�
#define PENNO		 9  //缂佹鏌х拹锟�9闁告瑥鍢查崹渚�宕楅敓锟�
#define DRILL		10	//闂佸�燁嚙閻★拷 闁告帪鎷� 闁哄啰濮甸弻鐔煎触閿燂拷 , 闁哄牜浜為弫锟�
#define DRTBLADE	12  //濞戞捁顕ф慨鈺傛姜椤掑啰鏋傞柛鎺炴嫹
#define PUNCH1		13  //闁告劖褰冮悺锟�1  BK,SK
#define PUNCH2      14  //闁告劖褰冮悺锟�2  BK,SK
#define MILLING		15  //闂佹拝绲介崹锟�
#define CREASE		16	//闁告ê顑囧Λ鏃堝礆閿燂拷
#define MILLING1	17  // 闂佹拝绲介崹锟�1
#define MILLING2	18  // 闂佹拝绲介崹锟�2
#define MILLING3	19  // 闂佹拝绲介崹锟�3
#define GLKDRILL	20	// GLK 闂佸�燁嚙閻★拷 DRILL1,2,3  , 闂佸�燁嚙閻★拷 闁告帪鎷� 闁哄啰濮甸弻鐔煎触閿燂拷
#define PT3_1		21	// 闁告劧鎷� 閻庢冻鎷� 濞戞搫鎷� 闁肩鎷� 闁哄喛鎷� 閺夌儑鎷� 鐎归潻鎷� 闁稿骏鎷� , 闂佽鎷� 闁活澁鎷� 闁哄偊鎷� 闁告熬鎷� 閻㈩垽鎷� 闁告棑鎷� 闁哄喛鎷� 閺夌儐鍓ㄧ槐锟� 闁告艾鎲￠惃锟� 1
#define REDLIGHTNO	22	// 缂佷勘鍨归崢锟� 闁告帪鎷� 闁告瑱鎷�
#define CAMERANO	23	// 闁硅棄瀚崕姘緞閿燂拷 闁告帪鎷烽柛娆欐嫹
#define PT3_2		24	// 闁告劧鎷� 閻庢冻鎷� 濞戞搫鎷� 闁肩鎷� 闁哄喛鎷� 閺夌儑鎷� 鐎归潻鎷� 闁稿骏鎷� , 闂佽鎷� 闁活澁鎷� 闁哄偊鎷� 闁告熬鎷� 閻㈩垽鎷� 闁告棑鎷� 闁哄喛鎷� 閺夌儐鍓ㄧ槐锟�, 闁告艾鎲￠惃锟�2
#define TUWEN1BLADE	25	// 闁搞儳鍋撻弸鍐礆閿燂拷 1
#define TUWEN2BLADE	26	// 闁搞儳鍋撻弸锟� 闁告帪鎷� 2
#define EOTDRILL	27	// EOT 濡炵懓宕慨锟� 闁活煉鎷� 闂佹枻鎷� 閻庢冻鎷�
#define EOTCUT1		28	// 闁瑰壊鍨版慨锟� 閻忓繑鐗曢崹锟�
#define LASERBLADE	29  //
#define PEMOBLADE	30  // 喷墨头
#define DRTDRILL	31	// 轮刀驱动的钻孔刀
#define PT4			33  // 电冲孔刀


//----濮掓稒顭堥绫琾gl闁哄倸娲ｅ▎銏ゆ儍閸曨偄鐎紒妤佹煥瑜帮拷----濞戞挸绉烽々锔界┍椤旇姤鏆�---------------------------
//ROLL18MM,  TINE1,  TINE2,  EOTBLADE,  POTBLADE,  FLAT,  PUNCH1,  PUNCH2	 ,PENNO
#define PENSP		1
#define ROLL18MMSP	2
#define TINE1SP		3
#define ROLL40MMSP	4
#define EOTBLADESP	5
#define TINE2SP		6
#define FLATSP		7
#define RUSHSP		8
#define XIEDAOSP	9
#define POTBLADESP	10
#define DRTBLADESP  13
#define PUNCH1SP	14
#define PUNCH2SP	15
#define MILLINGSP	16
#define UDTSP		18
#define MILLING1SP	20
#define MILLING2SP	21
#define MILLING3SP	22
#define KISSCUT1SP	33
#define KISSCUT2SP	34
#define KISSCUT3SP	35
#define UDT1SP		36
#define UDT2SP		37 
#define DRILLSP		38
#define GLKDRILLSP	39
#define CREASESP		31	// 闁告﹫鎷�
#define PT3_1SP		41
#define PT3_2SP		43
#define MARKER_1SP	44
#define MARKER_2SP	45
#define TUWEN1BLADESP	51	// 闁搞儳鍋撻弸鍐礆閿燂拷 1
#define TUWEN2BLADESP	52	// 闁搞儳鍋撻弸锟� 闁告帪鎷� 2

#define EOTDRILLSP	58

#define REDLIGHTSP		46	// 缂佷勘鍨归崢锟�
#define CAMERASP	47	// 闁硅棄瀚崕姘緞閿燂拷

//------------ default velocity---------------------------
//#define SC_MAXVEL 		200000.0	//2.0m
//#define EK_MAXVEL 		200000.0	//1.2m
//#define SC_T_MAXVEL 	180000.0  //1.8m
//#define GLK_MAXVEL		150000.0  //0.9m/s  200000.0	//1.2m/s
//#define GLSC_MAXVEL		250000.0	//1.5m/s
//#define SK_MAXVEL 		240000.0
//#define BK_MAXVEL 		250000.0	// 240000.0 2015.1.26 chanbged
//#define BK4_MAXVEL		320000.0	// 300K=1.8M/S, 320K=1.92M/S,
//#define PK2_MAXVEL 		200000.0	// 200k 閻庣數鎳撶花锟� 1.2m/s 0.006
#define LASER_MAXVEL	5000000.0   //

//-------------------------------------------------------
//#define STEPMOTORHIGHACC 70000.0	//70K
//#define STEPMOTORROLLACC 60000.0	//70K

#define	MOXONROLLONEPPS1  4000.0	//MAXON 闁哄喛鎷� 閺夌儑鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS
#define	MOXONHIGHONEPPS1  2666.7	//MAXON 濡ゅ偊鎷� 閹艰揪鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS
#define	DELTAROLLONEPPS1  1200.0	//DELTA 闁哄喛鎷� 閺夌儑鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS
#define	DELTAHIGHONEPPS1  2500.0	//DELTA 濡ゅ偊鎷� 閹艰揪鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS
#define STEPROLLONEPPS1	  5000.0	//STEP	闁哄喛鎷� 閺夌儑鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS
#define STEPHIGHONEPPS1	  5000.0	//STEP	濡ゅ偊鎷� 閹艰揪鎷� 闁活澁鎷� 闁哄牞鎷� 濞戞搫鎷� 闁革讣鎷� 闁活煉鎷� PPS

//#define STEPMOTORROTATEVEL 110000.0	//110000--1320 85000.0	//闁哄啫顑堝ù鍡楊潰閵夈劎绠婚柡鍫嫹濠㈠爢鍥锋嫹閻斿嘲顔�
//#define STEPMOTORHIGHVEL 100000.0	//100000--1200 85000.0 --1020	//75000.0--900	//濡ゅ倹锚鐎瑰啿顫㈤妷銊х闂侇偆鍠庣�癸拷 900 , 1200
//#define	EK_MAXROTATEVEL  STEPMOTORROTATEVEL  //ek 闁哄啫顑堝ù锟�
//-----------------------------------------------------------

//#define SC_STARTV 	1500.0	// 3000.0  changed 2015.1.26
//#define SC_T_STARTV 1500.0	// 3000.0  changed 2015.1.26
//#define SK_STARTV 	2000.0
//#define BK_STARTV 	1000.0	// 2500.0 changed 2015.1.26
//#define BK4_STARTV  1000.0
//#define PK2_STARTV 	1000.0	// 2500.0 changed 2015.1.26
//#define SC_ACC_1G 	100000.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
//#define SC_T_ACC_1G 100000.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
//#define GLK_ACC_1G	166667.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
////#define EK_ACC_1G	166667.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
//#define SK_ACC_1G 	235000.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
//#define BK_ACC_1G 	166600.0		// 闁哄嫸鎷� 闂傚嫨鍊撴禍锟� 10 濞寸姰鍎遍幃妤呮儍閿燂拷 闁稿鎷�
//#define PK2_ACC_1G  170000.0		// 1G
#define LASER_ACC_N		1666666.0  //1G 1.6M. 500000.0	// 0.02mm精度，2^16=65536 即 655.36mm 1G= 10m/ss=10000/0.02=500k/s
//#define ABS_ACC			150000000.0
#define MILLINGPENDOWNVEL 100 //1mm/s 闁告娲戠紞锟�:0.01mm/s
#define MILLINGXYVEL 5000	//5cm/s  units: 0.01mm/s


//#define SC_MAXROTATEACC  SC_ACC_1G*0.7
//#define SC_TMAXROTATEACC SC_T_ACC_1G*0.7
//#define SK_MAXROTATEACC	 SK_ACC_1G *0.7
//#define	BK_MAXROTATEACC	 BK_ACC_1G *0.7
#define	BK_RESETACC		8000.0
#define PK2_RESETACC	8000.0
#define SK_RESETACC		5000.0
#define	SC_RESETACC		15000.0	//0.15G
#define SC_TRESETACC	20000.0	//0.2G
#define MAXSTEPSPEED	70000.0	//闁哄牞鎷峰鍫嗗嫷鍔勯弶鈺傜洴閿熺晫鍠庣�癸拷70K
#define TRANSVEL		15000.0 // 15K 闂侇偓鎷� 闁哄偊鎷� 闂侇偓鎷� 閹艰揪鎷�
#define GLK_TRANSVEL	22500.0	//0.135 m/s
#define TRANSLEN		10000.0	//闂侇偂鐒﹂弸锟犳⒐閸喖顔�
#define TRANSTIME		2000.0	//闁告ê顑嗛弸锟犲籍閸洘锛� 2s



//---------闂侇偆鍠庣�规娊姊介幇顓у壘------------------
//#define ABSVEL 	1000000L	// typedef 闁哄牞鎷� -ABS VEL-//1000000
#define ABSACC		1000000L //150000000L	//-ABS ACC---
#define SACCMAXACC  1000000L //100000000L	//S
#define	LINEACC		1000000L //100000000L	//T闁告梻濞�閿熺晫鍠庣�癸拷
#define	MAXVACC		1000000L //500000L	//闁告碍鍨电缓楣冨礉閻樹紮鎷烽悢鍑ゆ嫹閿燂拷
#define MINVEL 		2000 //( m_Para.MotionPara.MinLineVel > 1000 ? m_Para.MotionPara.MinLineVel:1000	) //1000	//FPGA闁哄牞鎷烽悘蹇撶箻濡惧搫顫㈤敓锟�
//#define MINCUTVEL 	2000	// 闁哄牞鎷烽悘蹇撶箰閸ㄥ繘宕滈弻銉嫹閻斿嘲顔�
#define MMINVEL		500.0		//闁哄牞鎷烽悘蹇撶箻閿熺晫鍠庣�癸拷
//----added by wuyj 2012.6.17---缂佹妫侀ˇ褔鏁撻敓锟�-----
//#define ZRESETACC	50000		//100000		//MAXACC
#define SACC_F		16000000L	//  0.1s闁汇劌鍤柛鏃傚█閿熺晫鍠庣�癸拷
//#define ARCSPEED	1000000L //4000000L		//160000L	 //闁革箑妫濋敓鐣屽枎鐎癸拷
#define PATHSPEED 	1000000L //4000000L		//160000L
//#define ABSZVEL		1000000L //4000000L		// Z 闁搞儻鎷� 闁圭粯鍔欓敓鏂ゆ嫹 3 闁稿﹤绋勭槐锟� 闁圭鎷峰ù鐙呮嫹 闁哄牞鎷峰璁规嫹 鐟滆埇鍨圭槐锟� 闂侇偆鍠庣�癸拷 ABSZVEL = 1000000/3

//---------濞戞挸绉堕弫锟�--------------------
//#define MAXACC		100000L	//1M 闁硅矇鍐ㄧ厬闁告绱曞▓鎴﹀嫉閿熻姤寰勯—姘跺礉閻樹紮鎷烽悢宄邦唺



//---------濮掓稒顭堥锟� 闁哄牆鎼妵鏃堝磻韫囨泤鈺呮煂閿燂拷----------------------------------------------
//#define PENOFFSETX       0	//1400	//缂佹妫佺粣娑氱箔閺冨倹鐣盭閺夌偟顥愮粣娑氱矉閿燂拷,闁告娲戠紞锟�0.01mm
//#define PENOFFSETY       0	//12450	//6450	//缂佹妫佺粣娑氱箔閺冨倹鐣盰閺夌偟顥愮粣娑氱矉閿燂拷,闁告娲戠紞锟�0.01mm
//#define SOCKET1OFFSETX   1400      	//闁告帪鎷烽幖杈炬嫹1閻犵儤绻勯悷顏堟儍閸掑娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm
//#define SOCKET1OFFSETY   6450	//5150		//闁告帪鎷烽幖杈炬嫹1閻犵儤绻勯悷顏堟儍閸掑本娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm
//#define SOCKET2OFFSETX   1400		//闁告帪鎷烽幖杈炬嫹2閻犵儤绻勯悷顏堟儍閸掑娼壕瀣崺缂佸偊鎷�,濞达綇鎷�0.01mm
//#define SOCKET2OFFSETY   12450		//闁告帪鎷烽幖杈炬嫹2閻犵儤绻勯悷顏堟儍閸掑本娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm
//#define SOCKET3OFFSETX   1400		//闁告帪鎷�  閻犵儤绻勯悷顏堟儍閸掞拷 闁告娲戠紞锟�0.01mm闁挎稑鐗撻幑鍥╋拷娑欐缁憋拷
//#define SOCKET3OFFSETY   17450		//闁告帪鎷烽幖杈炬嫹3閻犵儤绻勯悷顏堟儍閸掑本娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm
//#define SOCKET4OFFSETX   1400		//闁告帪鎷烽幖杈炬嫹4閻犵儤绻勯悷顏堟儍閸掑娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm闁挎稑鐗嗙欢鐔猴拷瑙勭啲缁憋拷
//#define SOCKET4OFFSETY   17450		//闁告帪鎷烽幖杈炬嫹4閻犵儤绻勯悷顏堟儍閸掑本娼壕瀣崺缂佸偊鎷�,闁告娲戠紞锟�0.01mm
#define SOCKET1ANGLE     0
#define SOCKET2ANGLE     0
#define SOCKET3ANGLE     0
#define SOCKET4ANGLE     0          //闁告帪鎷烽幖杈炬嫹4闁挎稑鐗嗙欢鐔猴拷瑙勭啲缁憋拷

//------缂佹鏌ㄦ锟�,缂佷勘鍨归崢锟�,闁硅棄瀚崕姘緞閺夋垳鐒婄紒澶婎煼閸ｏ拷-------------------
//#define REDLIGHTOFFSETX 6300	//sk缂佷勘鍨归崢婊堟倷绾懐鐛╃紒妤佹懖閺夌偛顕▓鎴犳崉濠靛牜鐎�,闁告娲戠紞锟� .01mm
//#define REDLIGHTOFFSETY -2700	//sk缂佷勘鍨归崢婊堟倷绾懐鐛╃紒妤佹懗鐎癸拷椤掍焦韬柛鈽呮嫹,闁告娲戠紞锟�0.01mm
//#define CAMERAOFFSETX   2850	//缂佷勘鍨归崢婊堟倷绾懐鐛╃紒妤佹懖閺夌偛顕▓鎴犳崉濠靛牜鐎�,闁告娲戠紞锟�0.01mm
//#define CAMERAOFFSETY   9100	//缂佷勘鍨归崢婊堟倷绾懐鐛╃紒妤佹懗閺夌偛顕▓鎴犳崉濠靛牜鐎�,闁告娲戠紞锟�0.01mm
#define CAMERAHIGH		0		//濡ゅ倹锚鐎癸拷 0.01mm
//-------------------------------------------------
#define PENSOCKETNO				SOCKET_TOTAL_NUM		//缂佹鏌ㄦ鍥矗閿燂拷  (濞戞挸绉烽崗姗�寮ㄩ敓锟�) 4
#define REDLIGHTSOCKETNO		SOCKET_TOTAL_NUM+1		//缂佷勘鍨归崢婊勬償瑜嶈ぐ锟� (濞戞挸绉烽崗姗�寮ㄩ敓锟�) 5
#define CAMERASOCKETNO			SOCKET_TOTAL_NUM+2		// 闁硅棄瀚崕姘緞閺夋垿鐛� 闁告瑱鎷� (濞戞挸绉烽崗姗�寮ㄩ敓锟�) 6
#define PENINDEX				BLADE_TOTAL_NUM			// 缂佹姊婚崒銊ヮ嚕閿燂拷 8
#define REDLIGHTINDEX			BLADE_TOTAL_NUM+1		// 缂佷勘鍨归崢锟� 缂佷究鍨圭槐锟�,
#define CAMERAINDEX				BLADE_TOTAL_NUM+2		// 闁硅棄瀚崕姘緞閿燂拷 缂佷究鍨圭槐锟�
//闁斤拷閻ｅ瞼鎳夐柛姘娴犵娀鎮惧▎鎰槯闂傚偊鎷�
#define PENDOWNT         50     //缂佹妫侀幆銈夊礆閿熶粙寮崼鏇燂紵,unit:ms



//--------OLD default SP------------
#define HPGLNOPEN		0//闁告帪鎷风紒妤佹煥椤曨喗鎯旈弮鍌涚暠sp闁告瑱鎷�
#define HPGLPENNO		1
#define HPGLROLLNO		3
#define HPGLFLATNO		11
#define HPGLTINENO		7
#define	HPGLRUSHNO		15

//------闁告帪鎷烽柛蹇曞厴缁垳鎷嬮妶鍛闁跨噦鎷�----------------
#define ROLLUPANGLE     3000.0 //0.01閹艰揪鎷�	//閺夌儐鍠栭崹渚�骞庨鍌涘闁跨噦鎷� unit:pps
#define TINEUPANGLE     4500.0 //0.01閹艰揪鎷�	//閻忓繑鐗曢崹渚�骞庨锟介崹浣烘喆閿燂拷 unit:pps
#define MILLINGUPANGLE	18000.0 //180 闂佹拝绲介崹浣圭▔瀹ュ棗袦闁告帪鎷�
#define DUIDAOGAODU		2000	//2cm  units:0.01mm
#define FLATUPDOWNSET   300.0			//妤犵偛鍟块崹浣圭閵堝懎绾� 闂佽鎷� unit:0.01mm

//--------閻犙呮焿閹倝鎯冮崟顐㈢�幖鍥卞啫濞�(濞戞挸绉烽崗妯荤┍椤旇姤鏆�,闁告熬绠戦崹顖炲礄濞差亝鏅�)------
//闁告帪鎷烽幖杈炬嫹1闁挎稑鑻崹浣规償閿燂拷2闁挎稑鑻崹浣规償閿燂拷3闁挎稑鑻崹浣规償閿燂拷4闁挎稑鏈晶宥夊嫉婢跺﹤鐎柛蹇ユ嫹
#define MOTORSOCKET1    	0
#define MOTORSOCKET2    	1
#define MOTORSOCKET3    	2
#define MOTORSOCKET4    	3	//闁哄牞鎷峰璁规嫹4濞戞搩浜滈崹浣规償閿燂拷
#define IOSOCKET1   		4
#define IOSOCKET2   		5
#define IOSOCKET3   		6
#define PENSOCKETIO			7	//缂佹鏌ㄦ锟�,濞戞挸绉烽崗妯荤┍椤旇姤鏆� , 閻庣數鎳撶花鏌ュ箳瑜嶉崺锟� io 闁告瑱鎷�, PENSOCKETNOx 闁归潧绉靛Σ鍝ョ箔閺傚潡鐛撻柛娆欐嫹
#define REDLIGHTSOCKETIO	8	//缂佷勘鍨归崢锟� IO 闁告瑱鎷�
#define CAMERASOCKETIO		9  //閻熸瑥妫濋。锟�
#define REDLIGHTSOCKETOLD	-2	//缂佷勘鍨归崢锟� PC 闁哄嫬澧介妵姘舵偨閿燂拷 (闁稿繒鍘ч锟�)
#define CAMERASOCKETOLD		-5  //閻熸瑥妫濋。锟� PC 闁哄嫬澧介妵姘舵偨閿燂拷 (闁稿繒鍘ч锟�)
#define ALLSOCKET			-3
//#define NOPEN       		-4  //闁哄啰濮撮崹锟�

//--------闁告帪鎷烽幖鍥卞啫濞�(闁哄牆鎼▍鎺旀兜椤戞寧顐介柛娆欐嫹),闁归鍓濋幆銈夊礆閿熺晫锟藉湱鍋樼拹鐔煎箮椤掑啯鍎伴柛鎺炴嫹閹艰揪鎷�-------added by wuyj

	

//--------------------------------------

/*
#define DSPPOWERUP			0x10	//濞戞挸锕﹂弫锟�
#define STARTFPGA			0x11	//闁告凹鍨版慨銆GA
#define INIEEPROM			0x12	//闁告帗绻傞～鎰板礌閺夊垾prom
#define INIXRAM				0x13 	//闁告帗绻傞～鎰板礌閺夋矘m
#define INISYSPARA  		0x14	//闁告帗绻傞～鎰寲閼姐倗鍩犻柛娆忓�归弳锟�
#define DSPFINDHOME 		0x15	//19	//闁瑰灚鍎崇敮顐︽倷閿燂拷
#define DSPIDLE 			0x16	//27	//閻忓繗浜崡锟�
#define DSPPAUSE			0x17	//28 	//DSP pause is the same as DSP idle
#define DSPALARM			0x18	//33	//闁硅翰鍎撮锟�
#define DSPCUTTING  		0x19	//72	//闁告帒娲ゆ竟锟�
#define DSPMANUALMOVE		0x1a	//73	//闁归潧顑嗛悞铏圭矓鐠囨彃袟
#define DSPTRANSMATERIAL	0x1b	//34	//闂侇偂鐒﹂弸锟�
#define DSPPREVIEW			0x1c	//35	//濡澘瀚～锟�
#define POWERUPSELFCHECK	0x1d	//36	//濞戞挸锕﹂弫鎼佹嚊椤忓拋姊�
#define MANUALRESETHEAD		0x1e	//37	//闁归潧顑呮慨鈺傚緞瀹ュ嫮绉撮柡鍫濇惈閵囷拷 闁绘鍩栭敓鏂ゆ嫹
#define DIGITIALSTATUS		0x1f	//38//闁轰焦婢橀悺褔宕犻弽锕�宕曢柣妯垮煐閿熸枻鎷� (缂佷勘鍨归崢婊咃拷鐢垫嚀閸ｎ垶宕㈤悢鍝勪化)
#define QIYUSTATUS			0x00	//婵ɑ鏌ㄩ悡锟�
#define DSPOTHERMOVE		0x01	// 闁告帒娲ゆ竟濠囧礂鐠鸿櫣鏆婇弶鈺傚姇婵拷
//  閺夆晜蓱濠�锟� 02,03,04---0F
//#define DSPCARMERA			0x02	//  濞戞挸绉堕弫锟�. 闁硅棄瀚崕姘緞鐎电笑闁诡剨鎷�
*/

//---------------------
#define CIRCLEANGLE0  0.2 //11.4 度
#define MAXARC_R (2147483640L)  //娑撳秷顩︽穱顔芥暭閵嗭拷  2^31
#define MAXARC_BBI (1073741824) //娑撳秷顩︽穱顔芥暭閵嗭拷  2^30
//#define MAXARC_R1 (2147483640L)  // 2^31
//#define MAXARC_R1  (2147483L)  // 2M


//---------function-------------
#define FPGA_DELAY(A) SetFpgaDelay(A)

#define SOCKET_TOTAL_NUM  	4	//4//8
#define MAXSOCKETINDEX 		SOCKET_TOTAL_NUM+2 // 閻庡湱鍋樼拹锟� 7 濞戞搫鎷�	閹艰揪鎷�, 濞寸媴鎷� 0 缂佺媴鎷�
#define BLADE_TOTAL_NUM 	8//12
#define MAXBLADEINDEX		BLADE_TOTAL_NUM+2	// 闁哄牞鎷峰鍫嗗啫鐎柛蹇涱棑閸屻劌顕ｉ弴鐐插▏
#define STARTV		(2000.0f)	//闁哄牞鎷峰ù锝呴叄閿熸枻鎷�
#define	PI			 3.14159265358f

//闁哄牞鎷烽悘蹇撶箳缁ㄦ寧鎯旈敓锟�---------added by wuyj-----------
//濮掓稒顭堥濠氬础閺囨氨绉�,闂傚浄鎷烽柛銉ユ惈閻ｇ偓绋夊鍛秮
#define MACHINEPRECISION 		0.0125f	//濡澘瀚鏇㈠嫉閸濆嫭鐝ょ紒顔藉劤鐎癸拷0.01mm
#define DEFAULTFILEPRECISION   	0.025f	//闁哄倸娲ｅ▎銏㈠垝閹冾唺

#define ROTATEDATA		6000.0f
/////////////////////////////////////////////////////
//------濡ゅ倹锚鐎癸拷  ---------------------
#define HMAXVEL 15000  //闁哄牞鎷峰Δ鍌︽嫹15k
#define HFACTOR -0.15

#define HIGHTSIZE		105 //95	//12mm 35930l	//濡ゅ倹锚鐎规娊寮甸敓鑺ュ緞瑜嶉敓鏂ゆ嫹 105mm

//---------------------------------------
#define LEFTTABLE  0
#define RIGHTTABLE 1
#define TOTALTABLE 2


//-------------------add by wuyj 2011.10.14------------------
#define STEPDISTANCE    0.00425f  //unit is mm, 婵縿鍎寸换妯裤亹閹捐娅�



#endif

//-----------THE END -------------
