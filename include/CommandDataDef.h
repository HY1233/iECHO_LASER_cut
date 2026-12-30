// ToComputerComm.h: interface for the ToComputerComm class.
//
//////////////////////////////////////////////////////////////////////
#ifndef CommandDataDef_H
#define CommandDataDef_H


#ifdef __cplusplus
extern "C" {
#endif

//#define  ZEROPosition    512	//零位标志
//
//#define  SCICRXBUFSIZE 300 // scic 用  注:必需>32 <512否则出错
//#define  SCICRXMAINBUFSIZE 120 // scic 主程序取命令 用  注:必需>32 <512否则出错
//#define  SCICTXBUFSIZE 300   //发送缓存
//
//#define  RECCOMMBUFSIZE  512	//SCIA 接 收 一 帧 数 据 的 的最大长度 300    //(504 * 1)//504  //512

//#define  HeadAdd1 do{	Head1No++; if(Head1No >= SCICRXBUFSIZE) Head1No=0; }while(0)
//
//-----------------显示------------------
//#define SERIAL_C 1
//#define SERIAL_B 2
//#define SERIAL_A 3
//#define SERIAL_BandC 4
//#define CRCENABLE 1
//----------------------------------------
//#define ROW1  1
//#define ROW2  2
//#define ROW3  3
//#define ROW4  4
//----------------------------------------
//#define SHADOW 1
//#define NOSHADOW 0



//typedef struct  _dataSearial
//{
//	char C_SOH;
//	char Command[2];
//	char C_STX;
//	char frameno[2];
//	char data[512];
//	char C_ETX;
//	char crc16[4];
//} dataSearial,*pdataSearial;

//typedef struct  _dataSearialack
//{
//	char C_STX;
//	char ackcode;
//	char C_ETX;
//	char crc16[4];
//} dataSearialack,*pdataSearialack;

//typedef struct  _commandSearial
//{
//	char C_SOH;
//	char Command[2];
//	char C_STX;
//	char frameno[2];
//	char C_ETX;
//	char crc16[4];
//} commandSearial,*pcommandSearial;

//typedef struct  _commandSearialack
//{
//	char C_STX;
//	char ackcode;
//	char frameno[2];
//	char data[512];
//	char C_ETX;
//	char crc16[4];
//} commandSearialack,*pcommandSearialack;

//typedef struct  _coordinatewrite
//{
//	char C_SOH;
//	char command[2];
//	char C_STX;
//	char status[2];
//	char X_coordinate[8];
//	char comma;
//	char Y_coordinate[8];
//	char C_ETX;
//	char crc16[4];
//} coordinatewrite,*pcoordinatewrite;

//typedef union _commanddataSearial{
//	dataSearial          datatype;
//	commandSearial       commandtype;
//	coordinatewrite      coordinatewritetype;
//	dataSearialack		 dataacktype;
//	commandSearialack    commandacktype;
//} commanddataSearial,*pcommanddataSearial;

//////////////////////////////////////////////////////////////////////////////
//#define SOH  0x01 //(Start of Header)发送开始	Ctrl+A
//#define STX  0x02  //(Start of Text)报文开始	Ctrl+B
//#define ETX  0x03  //(End of Text)报文结束	Ctrl+C
//#define EOT  0x04  //(End of Transmission)通信中断	Ctrl+D
//#define ACK  0x04	//为兼容,因此保留为0x04, 非0x06
//#define BS   0x08
//#define XON  0x11  //通信开始	Ctrl+Q
//#define XOFF 0x13  //通信暂停	Ctrl+S
//#define NAK  0x15
//#define CAN  0x18


//#define COMMAND_DATA   1
//#define DATA           2
//#define PASSWORD       3
//#define SHOW           5
//#define FIRSTSHOWACK   6	//为兼容,保留为6	//not 9

//#define   OUTOFTIME    -1//超时
//#define   OPOK         100 //操作成功

//主机方发送命令码定义如下：(通信数据属性为COMMAND_DATA时,发出下列命令码)
//2009.12.4,增加“//开始，确定，原点，相对原点，预览，取消，暂停,换刀，刀具1，刀具2，刀具3，刀具4，笔”命令
//#define   DATA_START_CUT           1  //数据传送
//#define   PARA_SET                 2  // 参数设定
//#define   PREVIEW				   3  //预览,红光定位
//#define   DIGITAL_TRANS            4  //数字化仪座标传输方式(上层的数字化仪请求命令)
//#define   CUTTER_STATUS_QURY       5  //切割机状态查询
//#define   READ_PARA                6  //读参数
//#define   CUTTER_RESET             7  //切割机复位
//#define   SET_ORIG                 8  //数字化仪时定起点位置
//#define   DATA_SEND_FINISHED       9  //数据传送完成
//#define   CUT_RANGE_SET           10  //通过数字化仪取范围
//#define   PASSWORD_EDIT           11  //修改密码
//#define   PARA_SET_CANCEL         12  //参数设定取消

//#define   STARTREC                49  //请求数据传送
//#define   START                   50  //开始
//#define   YES                     51  //确定
//#define   RELI_ORG                52  //相对原点
//#define   CANCLEB                 53  //取消
//#define   PAUSEB                  54  //暂停
//#define   CHANGE_KNIFE            55  //换刀
//#define   VIRTOOL1                56  //刀具1
//#define   VIRTOOL2                57  //刀具2
//#define   VIRTOOL3                58  //刀具3
//#define   VIRTOLL4                59  //刀具4
//#define   VIRPEN                  60  // 笔
//#define   CLEAR                   61  // 清屏
//#define   CHANGETABLE             62  // 换床
//#define   A                       63
//#define   B                       64
//#define   SAVEPARAVALUE           65     //非数字化仪状态为：参数保存键
//////格式 操控码 X Y 位移单位0.01mm
//#define   MOVEXYNET               66    //X\Y是ASCII码的形式X,Y
//////读取机头位置,返回值X Y 单位0.01mm
//#define   READXYNET               67
//#define   HMMOVEXYNET             71    //高精度  X\Y是ASCII码的形式X,Y
//////读取机头位置,返回值X Y 单位0.01mm
//#define   HMREADXYNET             72    //SK
//#define   ARMQUERYSTATUS          68

//#define   CUTTER_TOOLOP           69   //防止机头抬落、Z复位嵌套的标志
//#define   AREAWIND                70   //区域吸风
//从机应答命令码定义如下: (通信数据属性为ACK时,应答下列命令码)
//#define   PASSWORD_SEND           20  //传送密码
//#define   DATA_CUT_FINISHED       21  //切割完成
//#define   DATA_RECIEVED           22  //数据接收正确后的应答
//#define   COMMAND_RUNNED          23  //命令已执行
//#define   CUTTER_READY            24  //已就绪
//#define   DONTKONOW               25  //传送了未定义的命令
//#define   VERIFIED                26  //验证通过
//#define   PAWWORD_ERROR           27  //密码不正确
//#define   DATA_ERROR              28  //数据有误
//#define   CUTTER_BUSY             29  //从机正在切割时的应答
//#define   BUFF_FULL               30  //接收数据缓冲区满
//#define   CUT_DATA_RECIEVED       31  //请求接收切割数据

//#define   CUT_DATA                40//数据传送/切割范围获取
//#define   PARA_DATA               41//参数设定
//#define   PARAVERIFIED            42//密码验证
//#define   PAPAPASSEDIT            48//修改参数设置密码
//#define   DIGITALPARA             43//数字化仪获取的样片参数

//#define   ENDDIGITAL              44//结束数字化仪操作
//#define   IDELSTATUS              45//数字化仪联络主机，表示目前线路畅通
//#define   OFFSTATUS               46//裁床处在脱机状态
//#define   ENDFETCHRANGE           47//结束获取切割范围

/////////////////////////////////////////////////////////////////
//#define   ONLINE                  0//
//#define   OFFLINE                 1
//#define   FAILURELINE             2

///////////////////数字化仪状态\切割状态/////////////////////////////
//#define   NODIGITALSTATUS         0//非数字化仪状态
//#define   DIGITALSTATUS           1//上位机发数字化仪命令
//#define   DIGITALPRESSED          2//数字化仪键按下
////////////////////获取切割范围//////////////////////////
//#define   FETCHCUTTERANGESTATUS   3//上位机发获取切割范围命令

#ifdef __cplusplus
}
#endif /* extern "C" */
#endif

