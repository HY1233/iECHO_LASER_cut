

#define ERR_NoError                       0
#define ERR_EventError                   -1
#define ERR_LinkError                    -2
#define ERR_MNET_Ring_Used               -3
#define ERR_Invalid_Ring                 -4
#define ERR_Invalid_Slave                -5
#define ERR_Invalid_Hardware             -6
#define ERR_Value_Out_Range              -8
#define ERR_Invalid_Setting              -9

#define ERR_Axis_Communication          -11  
#define ERR_Axis_command                -12
#define ERR_Axis_Receive                -13
#define ERR_Invalid_Operating_Velocity  -14
#define ERR_PosOutOfRange               -15
#define ERR_Invalid_MaxVel              -16
#define ERR_Speed_Change                -17
#define ERR_SlowDown_Point              -18
#define ERR_Invalid_DIO                 -19
#define ERR_Invalid_Comparator          -20
#define ERR_Comparator_Config           -21
#define ERR_CompareSourceError          -22
#define ERR_CompareActionError          -23
#define ERR_CompareMethodError          -24
#define ERR_ComparatorRead              -25
#define ERR_LimitOutOfRange             -26

#define ERR_Latch_Config                -30
#define ERR_LatchError                  -31
#define ERR_LatchRead                   -32
#define ERR_HomeConfig                  -35

/////////////////////G94 BUS ERROR///////////////////
#define ERR_G94_RECEIVE_TimeOut         -36
#define ERR_G94_CPURead                 -37

/////////////////////M4 ERROR///////////////////
#define ERR_M4_CPLDRead                 -46
#define ERR_M4_RegisterRead             -47
#define ERR_M4_CPLDWrite                -48
#define ERR_M4_RegisterWrite            -49
#define ERR_M4_InvalidAxisNo            -50
#define ERR_M4_MOFStatusErr             -51
#define ERR_M4_InvalidAxisSelect        -52
#define ERR_M4_MPGmode		        -53
#define ERR_M4_InvalidMpgEnable	        -54
#define ERR_M4_MOFConfigmode		-55
#define ERR_M4_SpeedError    		-56
#define ERR_M4_AxisArrayError		-57

#define ERR_Invalid_DeviceNumber  -58
#define ERR_LoadDriver_Failed        -59
#define ERR_Resource_Failed          -60
#define ERR_Invalid_InputPulseMode -61
#define ERR_Invalid_Logic                -62
#define ERR_Invalid_OutputPulseMode -63
#define ERR_Invalid_FeedbackSource -64
#define ERR_Invalid_ALMMode           -65
#define ERR_Invalid_ERCActiveTime   -66
#define ERR_Invalid_ERCUnactiveTime -67
#define ERR_Invalid_SDMode              -68
#define ERR_Invalid_HomeMode         -69
#define ERR_Invalid_EZCount             -70
#define ERR_Invalid_ERCOperation    -71
#define ERR_Invalid_LatchNumber     -72
#define ERR_Device_NotOpened        -73
#define ERR_Watchdog_Started        -74
#define ERR_ConfigFileOpenError      -75
#define ERR_Invalid_Position_Change -76
#define ERR_Invalid_StartVel             -77
#define ERR_Invalid_AccTime            -78
#define ERR_Invalid_DecTime           -79
#define ERR_Invalid_Ratio                -80
#define ERR_Invalid_ELMode            -81
#define ERR_Invalid_AccRange         -82
#define ERR_Invalid_DecRange         -83
#define ERR_Invalid_Memory            -84
#define ERR_Invalid_DIOValue          -85
#define ERR_Invalid_ORGLogic          -86
#define ERR_Invalid_EZLogic             -87
#define ERR_Invalid_LatchSetting      -88
#define ERR_Invalid_RelPosition        -89
#define ERR_Invalid_Baudrate           -90
#define ERR_No_Device_Initialized		-91
#define ERR_DeviceBusy					-92
#define ERR_Invalid_Table_Size			-93
#define ERR_Invalid_Compare_Pulse_Mode	-94
#define ERR_Invalid_Compare_Pulse_Width	-95
#define ERR_Invalid_Compare_Pulse_Logic	-96
#define ERR_Function_NotSupport			-97
#define ERR_Invalid_ORGOffset			-98
#define ERR_Invalid_FwMemoryMode        -99

/////////////////////AMAX-2240 ERROR///////////////////
#define ERR_AMAX2240					-200
#define ERR_Invalid_Center_Position		ERR_AMAX2240 - 1
#define ERR_Invalid_End_Position		ERR_AMAX2240 - 2
#define ERR_Invalid_Path_Cmd_Function	ERR_AMAX2240 - 3
#define ERR_Invalid_Compare_Start_Data	ERR_AMAX2240 - 4
#define ERR_Invalid_Compare_Interval_Data	ERR_AMAX2240 - 5

/////////////////////AMAX-2240 FIRMWARE ERROR///////////////////
#define ERR_AMAX2240_FIRM				-250
// Command execution error
#define ERR_CommandCodeError		ERR_AMAX2240_FIRM - 1
#define ERR_CommandCountExceed		ERR_AMAX2240_FIRM - 2
#define ERR_CommandAddedCountError  ERR_AMAX2240_FIRM - 3
#define ERR_TerminalSymbolError	    ERR_AMAX2240_FIRM - 4
#define ERR_CmpoutBufferIsFull		ERR_AMAX2240_FIRM - 5
#define ERR_InterruptButNoData		ERR_AMAX2240_FIRM - 6 //Engineer Error code

// Motion command error
#define ERR_MotionHaveDone  		ERR_AMAX2240_FIRM - 7
#define ERR_SurplusPulseNotEnough   ERR_AMAX2240_FIRM - 8
#define ERR_InvalidSpeedSection     ERR_AMAX2240_FIRM - 9
#define ERR_InterpolationMove       ERR_AMAX2240_FIRM - 10
#define ERR_InvalidSpeedPattern     ERR_AMAX2240_FIRM - 11
#define ERR_AMAX_FWDownloadExceed	ERR_AMAX2240_FIRM - 12
#define ERR_AMAX_FWUpdateFailed		ERR_AMAX2240_FIRM - 13
#define ERR_CntBufferIsFull			ERR_AMAX2240_FIRM - 14
#define ERR_CntMoveIsBusy			ERR_AMAX2240_FIRM - 15
#define ERR_CntBufferIsNull			ERR_AMAX2240_FIRM - 16
#define ERR_FwMemoryAllocateError	ERR_AMAX2240_FIRM - 17

// AMAX2710 error code
#define  ERR_AMAX2710_ERROR          -300
#define  ERR_Module_Not_Initialize    ERR_AMAX2710_ERROR-1
#define  ERR_Module_Initialize_Fail    ERR_AMAX2710_ERROR-2
#define  ERR_AI_Channel_Error   ERR_AMAX2710_ERROR-3
#define  ERR_AI_Gain_Invalid      ERR_AMAX2710_ERROR-4
#define  ERR_AO_Channel_Error  ERR_AMAX2710_ERROR-5
#define  ERR_AO_Range_Error     ERR_AMAX2710_ERROR-6
#define  ERR_AO_Value_Invalid    ERR_AMAX2710_ERROR-7
#define  ERR_BUFFER_TOO_SMALL    ERR_AMAX2710_ERROR-8
#define  ERR_MODE_UNMATCHED      ERR_AMAX2710_ERROR-9

#define ADM_SUCCESS(Status)  ((int)(Status>=0))
#define ADM_SUCCESS_SC(Status)  ((int)(Status>=-1))

