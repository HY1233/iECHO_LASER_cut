################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iECHO_LASER_cut/realease/DSP2833x_ADC_cal.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_ADC_cal.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_ADC_cal.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_Adc.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_Adc.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_CpuTimers.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_CpuTimers.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_DMA.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_DMA.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_DMA.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_ECan.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_ECan.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_ECan.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_PieCtrl.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_PieCtrl.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_PieCtrl.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_Sci.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Sci.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_Sci.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_SysCtrl.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_SysCtrl.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_SysCtrl.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_Xintf.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Xintf.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_Xintf.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/DSP2833x_usDelay.obj: F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_usDelay.asm $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="DSP2833x_common/source/DSP2833x_usDelay.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


