################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Each subdirectory must supply rules for building sources it contributes
F:/iECHO_LASER_cut/realease/CanOpen_F.obj: F:/iECHO_LASER_cut/CanOPen/CanOpen_F.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/CanOpen_F.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/CanaObjDict.obj: F:/iECHO_LASER_cut/CanOPen/CanaObjDict.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/CanaObjDict.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/MasterConfig.obj: F:/iECHO_LASER_cut/CanOPen/MasterConfig.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/MasterConfig.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/ObjDict.obj: F:/iECHO_LASER_cut/CanOPen/ObjDict.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/ObjDict.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/SlaveConfig.obj: F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/SlaveConfig.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/emcy.obj: F:/iECHO_LASER_cut/CanOPen/emcy.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/emcy.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/lifegrd.obj: F:/iECHO_LASER_cut/CanOPen/lifegrd.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/lifegrd.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/nmtMaster.obj: F:/iECHO_LASER_cut/CanOPen/nmtMaster.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/nmtMaster.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/nmtSlave.obj: F:/iECHO_LASER_cut/CanOPen/nmtSlave.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/nmtSlave.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/objacces.obj: F:/iECHO_LASER_cut/CanOPen/objacces.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/objacces.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/pdo.obj: F:/iECHO_LASER_cut/CanOPen/pdo.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/pdo.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/sdo.obj: F:/iECHO_LASER_cut/CanOPen/sdo.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/sdo.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/states.obj: F:/iECHO_LASER_cut/CanOPen/states.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/states.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/sync.obj: F:/iECHO_LASER_cut/CanOPen/sync.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/sync.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '

F:/iECHO_LASER_cut/realease/timer.obj: F:/iECHO_LASER_cut/CanOPen/timer.c $(GEN_OPTS) $(GEN_HDRS)
	@echo 'Building file: $<'
	@echo 'Invoking: C2000 Compiler'
	"C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/bin/cl2000" -v28 -ml -mt --float_support=fpu32 -O0 --include_path="F:/iECHO_LASER_cut/iMotionCode/os_head" --include_path="F:/iECHO_LASER_cut" --include_path="C:/ti/xdctools_3_31_03_43_core/packages/xdc" --include_path="F:/iECHO_LASER_cut/DSP2833x_headers/include" --include_path="F:/iECHO_LASER_cut/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_Headers/include" --include_path="F:/iECHO_LASER_cut/DSP2833x_common/include" --include_path="F:/iECHO_LASER_cut/CanOPen/driver" --include_path="F:/iECHO_LASER_cut/modbus/port" --include_path="F:/iECHO_LASER_cut/modbus/rtu" --include_path="F:/iECHO_LASER_cut/modbus/include" --include_path="C:/ti/ccsv6/tools/compiler/ti-cgt-c2000_15.12.1.LTS/include" --advice:performance=all -g --define="LARGE_MODEL" --define=INCL_COM_SERIAL --display_error_number --diag_warning=225 --diag_wrap=off --c_src_interlist --temp_directory="F:/iECHO_LASER_cut/realease" --obj_directory="F:/iECHO_LASER_cut/realease" --asm_directory="F:/iECHO_LASER_cut/realease" --list_directory="F:/iECHO_LASER_cut/realease" --preproc_with_compile --preproc_dependency="CanOPen/timer.d" $(GEN_OPTS__FLAG) "$<"
	@echo 'Finished building: $<'
	@echo ' '


