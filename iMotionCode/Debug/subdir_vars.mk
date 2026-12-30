################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
LIB_SRCS += \
../Flash28335_API_V210.lib \
../Update_F28335.lib 

ASM_SRCS += \
F:/iECHO_LASER_cut/F280x_ADCcalibrationDriver.asm \
F:/iECHO_LASER_cut/LoaderProg.asm \
F:/iECHO_LASER_cut/src/Passwords.asm \
F:/iECHO_LASER_cut/bsp_start.asm 

C_SRCS += \
F:/iECHO_LASER_cut/BaseMotion.c \
../CBoardCommunication.c \
F:/iECHO_LASER_cut/EnCodeHPGL.c \
F:/iECHO_LASER_cut/F2833X-SCI.c \
F:/iECHO_LASER_cut/KoryComm.c \
F:/iECHO_LASER_cut/KoryModem.c \
F:/iECHO_LASER_cut/MBusEncode.c \
F:/iECHO_LASER_cut/src/Main_BIOS.c \
F:/iECHO_LASER_cut/Motion_Darc.c \
F:/iECHO_LASER_cut/Motion_cmd_fpga.c \
F:/iECHO_LASER_cut/Motion_function.c \
F:/iECHO_LASER_cut/Motion_function_sk.c \
F:/iECHO_LASER_cut/ParaSet1.c \
F:/iECHO_LASER_cut/ShowMessage.c \
../UnZip.c \
F:/iECHO_LASER_cut/Upgrade_prog.c \
F:/iECHO_LASER_cut/UserMotion.c \
F:/iECHO_LASER_cut/XintForspi.c \
F:/iECHO_LASER_cut/XramCheck.c \
F:/iECHO_LASER_cut/XramRead.c \
../app.c \
F:/iECHO_LASER_cut/bsp.c \
F:/iECHO_LASER_cut/uCOS_Display.c \
F:/iECHO_LASER_cut/wyj_Queue.c \
F:/iECHO_LASER_cut/x25650_eeprom.c 

OBJS += \
F:/iECHO_LASER_cut/Debug/BaseMotion.obj \
F:/iECHO_LASER_cut/Debug/CBoardCommunication.obj \
F:/iECHO_LASER_cut/Debug/EnCodeHPGL.obj \
F:/iECHO_LASER_cut/Debug/F280x_ADCcalibrationDriver.obj \
F:/iECHO_LASER_cut/Debug/F2833X-SCI.obj \
F:/iECHO_LASER_cut/Debug/KoryComm.obj \
F:/iECHO_LASER_cut/Debug/KoryModem.obj \
F:/iECHO_LASER_cut/Debug/LoaderProg.obj \
F:/iECHO_LASER_cut/Debug/MBusEncode.obj \
F:/iECHO_LASER_cut/Debug/Main_BIOS.obj \
F:/iECHO_LASER_cut/Debug/Motion_Darc.obj \
F:/iECHO_LASER_cut/Debug/Motion_cmd_fpga.obj \
F:/iECHO_LASER_cut/Debug/Motion_function.obj \
F:/iECHO_LASER_cut/Debug/Motion_function_sk.obj \
F:/iECHO_LASER_cut/Debug/ParaSet1.obj \
F:/iECHO_LASER_cut/Debug/Passwords.obj \
F:/iECHO_LASER_cut/Debug/ShowMessage.obj \
F:/iECHO_LASER_cut/Debug/UnZip.obj \
F:/iECHO_LASER_cut/Debug/Upgrade_prog.obj \
F:/iECHO_LASER_cut/Debug/UserMotion.obj \
F:/iECHO_LASER_cut/Debug/XintForspi.obj \
F:/iECHO_LASER_cut/Debug/XramCheck.obj \
F:/iECHO_LASER_cut/Debug/XramRead.obj \
F:/iECHO_LASER_cut/Debug/app.obj \
F:/iECHO_LASER_cut/Debug/bsp.obj \
F:/iECHO_LASER_cut/Debug/bsp_start.obj \
F:/iECHO_LASER_cut/Debug/uCOS_Display.obj \
F:/iECHO_LASER_cut/Debug/wyj_Queue.obj \
F:/iECHO_LASER_cut/Debug/x25650_eeprom.obj 

ASM_DEPS += \
./F280x_ADCcalibrationDriver.d \
./LoaderProg.d \
./Passwords.d \
./bsp_start.d 

C_DEPS += \
./BaseMotion.d \
./CBoardCommunication.d \
./EnCodeHPGL.d \
./F2833X-SCI.d \
./KoryComm.d \
./KoryModem.d \
./MBusEncode.d \
./Main_BIOS.d \
./Motion_Darc.d \
./Motion_cmd_fpga.d \
./Motion_function.d \
./Motion_function_sk.d \
./ParaSet1.d \
./ShowMessage.d \
./UnZip.d \
./Upgrade_prog.d \
./UserMotion.d \
./XintForspi.d \
./XramCheck.d \
./XramRead.d \
./app.d \
./bsp.d \
./uCOS_Display.d \
./wyj_Queue.d \
./x25650_eeprom.d 

C_DEPS__QUOTED += \
"BaseMotion.d" \
"CBoardCommunication.d" \
"EnCodeHPGL.d" \
"F2833X-SCI.d" \
"KoryComm.d" \
"KoryModem.d" \
"MBusEncode.d" \
"Main_BIOS.d" \
"Motion_Darc.d" \
"Motion_cmd_fpga.d" \
"Motion_function.d" \
"Motion_function_sk.d" \
"ParaSet1.d" \
"ShowMessage.d" \
"UnZip.d" \
"Upgrade_prog.d" \
"UserMotion.d" \
"XintForspi.d" \
"XramCheck.d" \
"XramRead.d" \
"app.d" \
"bsp.d" \
"uCOS_Display.d" \
"wyj_Queue.d" \
"x25650_eeprom.d" 

OBJS__QUOTED += \
"F:\iECHO_LASER_cut\Debug\BaseMotion.obj" \
"F:\iECHO_LASER_cut\Debug\CBoardCommunication.obj" \
"F:\iECHO_LASER_cut\Debug\EnCodeHPGL.obj" \
"F:\iECHO_LASER_cut\Debug\F280x_ADCcalibrationDriver.obj" \
"F:\iECHO_LASER_cut\Debug\F2833X-SCI.obj" \
"F:\iECHO_LASER_cut\Debug\KoryComm.obj" \
"F:\iECHO_LASER_cut\Debug\KoryModem.obj" \
"F:\iECHO_LASER_cut\Debug\LoaderProg.obj" \
"F:\iECHO_LASER_cut\Debug\MBusEncode.obj" \
"F:\iECHO_LASER_cut\Debug\Main_BIOS.obj" \
"F:\iECHO_LASER_cut\Debug\Motion_Darc.obj" \
"F:\iECHO_LASER_cut\Debug\Motion_cmd_fpga.obj" \
"F:\iECHO_LASER_cut\Debug\Motion_function.obj" \
"F:\iECHO_LASER_cut\Debug\Motion_function_sk.obj" \
"F:\iECHO_LASER_cut\Debug\ParaSet1.obj" \
"F:\iECHO_LASER_cut\Debug\Passwords.obj" \
"F:\iECHO_LASER_cut\Debug\ShowMessage.obj" \
"F:\iECHO_LASER_cut\Debug\UnZip.obj" \
"F:\iECHO_LASER_cut\Debug\Upgrade_prog.obj" \
"F:\iECHO_LASER_cut\Debug\UserMotion.obj" \
"F:\iECHO_LASER_cut\Debug\XintForspi.obj" \
"F:\iECHO_LASER_cut\Debug\XramCheck.obj" \
"F:\iECHO_LASER_cut\Debug\XramRead.obj" \
"F:\iECHO_LASER_cut\Debug\app.obj" \
"F:\iECHO_LASER_cut\Debug\bsp.obj" \
"F:\iECHO_LASER_cut\Debug\bsp_start.obj" \
"F:\iECHO_LASER_cut\Debug\uCOS_Display.obj" \
"F:\iECHO_LASER_cut\Debug\wyj_Queue.obj" \
"F:\iECHO_LASER_cut\Debug\x25650_eeprom.obj" 

ASM_DEPS__QUOTED += \
"F280x_ADCcalibrationDriver.d" \
"LoaderProg.d" \
"Passwords.d" \
"bsp_start.d" 

C_SRCS__QUOTED += \
"F:/iECHO_LASER_cut/BaseMotion.c" \
"../CBoardCommunication.c" \
"F:/iECHO_LASER_cut/EnCodeHPGL.c" \
"F:/iECHO_LASER_cut/F2833X-SCI.c" \
"F:/iECHO_LASER_cut/KoryComm.c" \
"F:/iECHO_LASER_cut/KoryModem.c" \
"F:/iECHO_LASER_cut/MBusEncode.c" \
"F:/iECHO_LASER_cut/src/Main_BIOS.c" \
"F:/iECHO_LASER_cut/Motion_Darc.c" \
"F:/iECHO_LASER_cut/Motion_cmd_fpga.c" \
"F:/iECHO_LASER_cut/Motion_function.c" \
"F:/iECHO_LASER_cut/Motion_function_sk.c" \
"F:/iECHO_LASER_cut/ParaSet1.c" \
"F:/iECHO_LASER_cut/ShowMessage.c" \
"../UnZip.c" \
"F:/iECHO_LASER_cut/Upgrade_prog.c" \
"F:/iECHO_LASER_cut/UserMotion.c" \
"F:/iECHO_LASER_cut/XintForspi.c" \
"F:/iECHO_LASER_cut/XramCheck.c" \
"F:/iECHO_LASER_cut/XramRead.c" \
"../app.c" \
"F:/iECHO_LASER_cut/bsp.c" \
"F:/iECHO_LASER_cut/uCOS_Display.c" \
"F:/iECHO_LASER_cut/wyj_Queue.c" \
"F:/iECHO_LASER_cut/x25650_eeprom.c" 

ASM_SRCS__QUOTED += \
"F:/iECHO_LASER_cut/F280x_ADCcalibrationDriver.asm" \
"F:/iECHO_LASER_cut/LoaderProg.asm" \
"F:/iECHO_LASER_cut/src/Passwords.asm" \
"F:/iECHO_LASER_cut/bsp_start.asm" 


