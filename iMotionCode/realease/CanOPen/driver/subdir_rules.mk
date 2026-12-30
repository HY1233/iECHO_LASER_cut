################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iECHO_LASER_cut/realease/can_f28335f1.obj: F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/driver/can_f28335f1.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/canpen.obj: F:/iECHO_LASER_cut/CanOPen/driver/canpen.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/driver/canpen.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


