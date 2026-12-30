################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iMotionCut5.1-CCS6.2/realease/cpu_core.obj: F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uC-CPU/cpu_core.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iMotionCut5.1-CCS6.2/DSP2833x_headers/include" --include_path="F:/iMotionCut5.1-CCS6.2" --include_path="F:/iMotionCut5.1-CCS6.2/include" --include_path="F:/iMotionCut5.1-CCS6.2/DSP2833x_Headers/include" --include_path="F:/iMotionCut5.1-CCS6.2/DSP2833x_common/include" --include_path="F:/iMotionCut5.1-CCS6.2/CanOPen/driver" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/OS2" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/BSP" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uCOS-II/Ports/C28x/Generic/CCS" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uCOS-II/Source" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uC-CPU" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uC-CPU/C28x/CCS" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/Software/uC-LIB" --include_path="F:/iMotionCut5.1-CCS6.2/TMDSDOCK28335/BSP/OS/uCOS-II" --include_path="F:/iMotionCut5.1-CCS6.2/modbus/port" --include_path="F:/iMotionCut5.1-CCS6.2/modbus/rtu" --include_path="F:/iMotionCut5.1-CCS6.2/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iMotionCut5.1-CCS6.2/realease" --obj_directory="F:/iMotionCut5.1-CCS6.2/realease" --asm_directory="F:/iMotionCut5.1-CCS6.2/realease" --list_directory="F:/iMotionCut5.1-CCS6.2/realease" --preproc_with_compile --preproc_dependency="TMDSDOCK28335/Software/uC-CPU/cpu_core.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


