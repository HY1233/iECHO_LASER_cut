################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
cmd/DSP2833x_Headers_nonBIOS.exe: F:/iMotionCut5.1-CCS6.2/cmd/DSP2833x_Headers_nonBIOS.cmd $(GEN_CMDS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Linker'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --opt_for_speed=2 --advice:performance=all -g --define="LARGE_MODEL" --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iMotionCut5.1-CCS6.2/realease" --obj_directory="F:/iMotionCut5.1-CCS6.2/realease" --asm_directory="F:/iMotionCut5.1-CCS6.2/realease" --list_directory="F:/iMotionCut5.1-CCS6.2/realease" -z -m"F:/iMotionCut5.1-CCS6.2/cmd/realease/iMotionCut5.1.map" --stack_size=0x300 --warn_sections -i"F:/iMotionCut5.1-CCS6.2/iMotionCode" -i"F:/iMotionCut5.1-CCS6.2" -i"C:/tidcs/c28/C28x_FPU_fastRTS/V100/lib" -i"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/lib" -i"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --priority --reread_libs --diag_wrap=off --display_error_number --xml_link_info="iMotionCode_linkInfo.xml" --rom_model -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '

cmd/release_F28335_BIOS_flash.exe: F:/iMotionCut5.1-CCS6.2/cmd/release_F28335_BIOS_flash.cmd $(GEN_CMDS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Linker'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --opt_for_speed=2 --advice:performance=all -g --define="LARGE_MODEL" --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iMotionCut5.1-CCS6.2/realease" --obj_directory="F:/iMotionCut5.1-CCS6.2/realease" --asm_directory="F:/iMotionCut5.1-CCS6.2/realease" --list_directory="F:/iMotionCut5.1-CCS6.2/realease" -z -m"F:/iMotionCut5.1-CCS6.2/cmd/realease/iMotionCut5.1.map" --stack_size=0x300 --warn_sections -i"F:/iMotionCut5.1-CCS6.2/iMotionCode" -i"F:/iMotionCut5.1-CCS6.2" -i"C:/tidcs/c28/C28x_FPU_fastRTS/V100/lib" -i"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/lib" -i"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --priority --reread_libs --diag_wrap=off --display_error_number --xml_link_info="iMotionCode_linkInfo.xml" --rom_model -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


