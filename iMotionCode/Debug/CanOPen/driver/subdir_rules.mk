################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iECHO_LASER_cut/Debug/can_f28335f1.obj: F:/iECHO_LASER_cut/CanOPen/driver/can_f28335f1.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 --opt_for_speed=4 --include_path="C:/ti/xdctools_3_31_03_43_core/packages/ti/xdais" --include_path="F:/iECHO_LASER_cut" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" -g --define="_DEBUG" --define="LARGE_MODEL" --define="CUTTER_FLASH" --quiet --display_error_number --diag_warning=225 --diag_suppress=303 --diag_wrap=off -k --c_src_interlist --asm_listing --output_all_syms --temp_directory="F:/iECHO_LASER_cut/Debug" --obj_directory="F:/iECHO_LASER_cut/Debug" --asm_directory="F:/iECHO_LASER_cut/Debug" --list_directory="F:/iECHO_LASER_cut/Debug" --preproc_with_compile --preproc_dependency="CanOPen/driver/can_f28335f1.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/Debug/canpen.obj: F:/iECHO_LASER_cut/CanOPen/driver/canpen.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 --opt_for_speed=4 --include_path="C:/ti/xdctools_3_31_03_43_core/packages/ti/xdais" --include_path="F:/iECHO_LASER_cut" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" -g --define="_DEBUG" --define="LARGE_MODEL" --define="CUTTER_FLASH" --quiet --display_error_number --diag_warning=225 --diag_suppress=303 --diag_wrap=off -k --c_src_interlist --asm_listing --output_all_syms --temp_directory="F:/iECHO_LASER_cut/Debug" --obj_directory="F:/iECHO_LASER_cut/Debug" --asm_directory="F:/iECHO_LASER_cut/Debug" --list_directory="F:/iECHO_LASER_cut/Debug" --preproc_with_compile --preproc_dependency="CanOPen/driver/canpen.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


