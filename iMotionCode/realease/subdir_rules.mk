################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iECHO_LASER_cut/realease/BaseMotion.obj: F:/iECHO_LASER_cut/BaseMotion.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="BaseMotion.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/CBoardCommunication.obj: ../CBoardCommunication.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CBoardCommunication.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/EnCodeHPGL.obj: F:/iECHO_LASER_cut/EnCodeHPGL.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="EnCodeHPGL.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/F280x_ADCcalibrationDriver.obj: F:/iECHO_LASER_cut/F280x_ADCcalibrationDriver.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="F280x_ADCcalibrationDriver.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/F2833X-SCI.obj: F:/iECHO_LASER_cut/F2833X-SCI.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="F2833X-SCI.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/KoryComm.obj: F:/iECHO_LASER_cut/KoryComm.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="KoryComm.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/KoryModem.obj: F:/iECHO_LASER_cut/KoryModem.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="KoryModem.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/LoaderProg.obj: F:/iECHO_LASER_cut/LoaderProg.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="LoaderProg.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/MBusEncode.obj: F:/iECHO_LASER_cut/MBusEncode.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="MBusEncode.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Main_BIOS.obj: F:/iECHO_LASER_cut/src/Main_BIOS.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Main_BIOS.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Motion_Darc.obj: F:/iECHO_LASER_cut/Motion_Darc.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Motion_Darc.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Motion_cmd_fpga.obj: F:/iECHO_LASER_cut/Motion_cmd_fpga.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Motion_cmd_fpga.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Motion_function.obj: F:/iECHO_LASER_cut/Motion_function.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Motion_function.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Motion_function_sk.obj: F:/iECHO_LASER_cut/Motion_function_sk.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Motion_function_sk.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/ParaSet1.obj: F:/iECHO_LASER_cut/ParaSet1.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="ParaSet1.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Passwords.obj: F:/iECHO_LASER_cut/src/Passwords.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Passwords.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/ShowMessage.obj: F:/iECHO_LASER_cut/ShowMessage.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="ShowMessage.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/UnZip.obj: ../UnZip.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="UnZip.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/Upgrade_prog.obj: F:/iECHO_LASER_cut/Upgrade_prog.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="Upgrade_prog.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/UserMotion.obj: F:/iECHO_LASER_cut/UserMotion.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="UserMotion.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/XintForspi.obj: F:/iECHO_LASER_cut/XintForspi.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="XintForspi.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/XramCheck.obj: F:/iECHO_LASER_cut/XramCheck.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="XramCheck.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/XramRead.obj: F:/iECHO_LASER_cut/XramRead.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="XramRead.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/app.obj: ../app.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -Ooff --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="app.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/bsp.obj: F:/iECHO_LASER_cut/bsp.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="bsp.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/bsp_start.obj: F:/iECHO_LASER_cut/bsp_start.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="bsp_start.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/uCOS_Display.obj: F:/iECHO_LASER_cut/uCOS_Display.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="uCOS_Display.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/wyj_Queue.obj: F:/iECHO_LASER_cut/wyj_Queue.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="wyj_Queue.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/x25650_eeprom.obj: F:/iECHO_LASER_cut/x25650_eeprom.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="x25650_eeprom.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


