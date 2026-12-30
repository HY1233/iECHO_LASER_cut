;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 09:14:13 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("StartTimer1")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_StartTimer1")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("DMAInitialize")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_DMAInitialize")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
	.dwendtag $C$DW$2


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("ConfigTimer_clock")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_ConfigTimer_clock")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$50)

	.dwendtag $C$DW$3


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("StartTimer0")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_StartTimer0")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
	.dwendtag $C$DW$5


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("InitSciGpio")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_InitSciGpio")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
	.dwendtag $C$DW$6


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("InitSpiaGpio")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_InitSpiaGpio")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
	.dwendtag $C$DW$7


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("InitGpio")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_InitGpio")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
	.dwendtag $C$DW$8


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("InitPieCtrl")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_InitPieCtrl")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
	.dwendtag $C$DW$9


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("InitialMotion")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_InitialMotion")
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
	.dwendtag $C$DW$10


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("OS_CPU_RTOSINT_Handler")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_OS_CPU_RTOSINT_Handler")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
	.dwendtag $C$DW$11


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("scia_fifo_init")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_scia_fifo_init")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
	.dwendtag $C$DW$12


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("scib_fifo_init")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_scib_fifo_init")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
	.dwendtag $C$DW$13


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("InitCpuTimers")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_InitCpuTimers")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
	.dwendtag $C$DW$14


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("ConfigCpuTimer")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_ConfigCpuTimer")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$50)

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$16)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$15


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("BSP_OS_TIMER2_TickInit")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_BSP_OS_TIMER2_TickInit")
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$71)

	.dwendtag $C$DW$19


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("ADCcalibrationDriverInit")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_ADCcalibrationDriverInit")
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
	.dwendtag $C$DW$21


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("InitializeXintForspi")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_InitializeXintForspi")
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
	.dwendtag $C$DW$22


$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("DspInitialize2")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_DspInitialize2")
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external
	.dwendtag $C$DW$23


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("InitFlash")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_InitFlash")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
	.dwendtag $C$DW$24


$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("InitFPGAData")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_InitFPGAData")
	.dwattr $C$DW$25, DW_AT_declaration
	.dwattr $C$DW$25, DW_AT_external
	.dwendtag $C$DW$25


$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("BSP_OS_TIMER2_TickHandler")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_BSP_OS_TIMER2_TickHandler")
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external
	.dwendtag $C$DW$26


$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("InitPeripheralClocks")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_InitPeripheralClocks")
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external
	.dwendtag $C$DW$27


$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("init_zone7")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_init_zone7")
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external
	.dwendtag $C$DW$28


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("initializeHsensor")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_initializeHsensor")
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
	.dwendtag $C$DW$29


$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("ClrT1funtimer")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_ClrT1funtimer")
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external
	.dwendtag $C$DW$30


$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("KoryComm_ini")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_KoryComm_ini")
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external
	.dwendtag $C$DW$31


$C$DW$32	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$32, DW_AT_name("cpu_timer1_isr")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_cpu_timer1_isr")
	.dwattr $C$DW$32, DW_AT_declaration
	.dwattr $C$DW$32, DW_AT_external
	.dwendtag $C$DW$32


$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("sciaRxFifoIsr")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_sciaRxFifoIsr")
	.dwattr $C$DW$33, DW_AT_declaration
	.dwattr $C$DW$33, DW_AT_external
	.dwendtag $C$DW$33


$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("spiTxFifoIsr")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_spiTxFifoIsr")
	.dwattr $C$DW$34, DW_AT_declaration
	.dwattr $C$DW$34, DW_AT_external
	.dwendtag $C$DW$34


$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("cpu_timer0_isr")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_cpu_timer0_isr")
	.dwattr $C$DW$35, DW_AT_declaration
	.dwattr $C$DW$35, DW_AT_external
	.dwendtag $C$DW$35


$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("scibTxFifoIsr")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_scibTxFifoIsr")
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external
	.dwendtag $C$DW$36


$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("scicRxFifoIsr")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_scicRxFifoIsr")
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external
	.dwendtag $C$DW$37


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("sciaTxFifoIsr")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_sciaTxFifoIsr")
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$64)

	.dwendtag $C$DW$39


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("BSP_IntVectSet")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_BSP_IntVectSet")
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$64)

$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$62)

	.dwendtag $C$DW$41


$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("CPU_IntDis")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_CPU_IntDis")
	.dwattr $C$DW$44, DW_AT_declaration
	.dwattr $C$DW$44, DW_AT_external
	.dwendtag $C$DW$44


$C$DW$45	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$45, DW_AT_name("CPU_IntEn")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_CPU_IntEn")
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external
	.dwendtag $C$DW$45


$C$DW$46	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$46, DW_AT_name("spiRxFifoIsr")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_spiRxFifoIsr")
	.dwattr $C$DW$46, DW_AT_declaration
	.dwattr $C$DW$46, DW_AT_external
	.dwendtag $C$DW$46


$C$DW$47	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$47, DW_AT_name("scibRxFifoIsr")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_scibRxFifoIsr")
	.dwattr $C$DW$47, DW_AT_declaration
	.dwattr $C$DW$47, DW_AT_external
	.dwendtag $C$DW$47


$C$DW$48	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$48, DW_AT_name("BSP_IntHandlerDummy")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_BSP_IntHandlerDummy")
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external
	.dwendtag $C$DW$48


$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("ILLEGAL_ISR")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_ILLEGAL_ISR")
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external
	.dwendtag $C$DW$49


$C$DW$50	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$50, DW_AT_name("ECanbINT1_Isr")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_ECanbINT1_Isr")
	.dwattr $C$DW$50, DW_AT_declaration
	.dwattr $C$DW$50, DW_AT_external
	.dwendtag $C$DW$50


$C$DW$51	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$51, DW_AT_name("InitAdc_iecho")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_InitAdc_iecho")
	.dwattr $C$DW$51, DW_AT_declaration
	.dwattr $C$DW$51, DW_AT_external
	.dwendtag $C$DW$51


$C$DW$52	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$52, DW_AT_name("ECanaINT1_Isr")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_ECanaINT1_Isr")
	.dwattr $C$DW$52, DW_AT_declaration
	.dwattr $C$DW$52, DW_AT_external
	.dwendtag $C$DW$52


$C$DW$53	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$53, DW_AT_name("ECanbINT0_Isr")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_ECanbINT0_Isr")
	.dwattr $C$DW$53, DW_AT_declaration
	.dwattr $C$DW$53, DW_AT_external
	.dwendtag $C$DW$53


$C$DW$54	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$54, DW_AT_name("XintfSetChk")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_XintfSetChk")
	.dwattr $C$DW$54, DW_AT_declaration
	.dwattr $C$DW$54, DW_AT_external
$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$54


$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("mcbsp_init_dlb")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_mcbsp_init_dlb")
	.dwattr $C$DW$56, DW_AT_declaration
	.dwattr $C$DW$56, DW_AT_external
	.dwendtag $C$DW$56


$C$DW$57	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$57, DW_AT_name("InitMcbspbGpioTospiB")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_InitMcbspbGpioTospiB")
	.dwattr $C$DW$57, DW_AT_declaration
	.dwattr $C$DW$57, DW_AT_external
	.dwendtag $C$DW$57


$C$DW$58	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$58, DW_AT_name("spi_fifo_init")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_spi_fifo_init")
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external
	.dwendtag $C$DW$58


$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("ECanaINT0_Isr")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_ECanaINT0_Isr")
	.dwattr $C$DW$59, DW_AT_declaration
	.dwattr $C$DW$59, DW_AT_external
	.dwendtag $C$DW$59


$C$DW$60	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$60, DW_AT_name("local_DINTCH2_ISR")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_local_DINTCH2_ISR")
	.dwattr $C$DW$60, DW_AT_declaration
	.dwattr $C$DW$60, DW_AT_external
	.dwendtag $C$DW$60


$C$DW$61	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$61, DW_AT_name("local_DINTCH3_ISR")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_local_DINTCH3_ISR")
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external
	.dwendtag $C$DW$61


$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("local_DINTCH1_ISR")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_local_DINTCH1_ISR")
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external
	.dwendtag $C$DW$62


$C$DW$63	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$63, DW_AT_name("xint3_isr")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_xint3_isr")
	.dwattr $C$DW$63, DW_AT_declaration
	.dwattr $C$DW$63, DW_AT_external
	.dwendtag $C$DW$63


$C$DW$64	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$64, DW_AT_name("HSensorChk_isr")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_HSensorChk_isr")
	.dwattr $C$DW$64, DW_AT_declaration
	.dwattr $C$DW$64, DW_AT_external
	.dwendtag $C$DW$64


$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("scicTxFifoIsr")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_scicTxFifoIsr")
	.dwattr $C$DW$65, DW_AT_declaration
	.dwattr $C$DW$65, DW_AT_external
	.dwendtag $C$DW$65

$C$DW$66	.dwtag  DW_TAG_variable
	.dwattr $C$DW$66, DW_AT_name("DELAYUS_loadstart")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_DELAYUS_loadstart")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$66, DW_AT_declaration
	.dwattr $C$DW$66, DW_AT_external

$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("DELAYUS_loadsize")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_DELAYUS_loadsize")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$67, DW_AT_declaration
	.dwattr $C$DW$67, DW_AT_external

$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("CRC16_Table_loadsize")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_CRC16_Table_loadsize")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$68, DW_AT_declaration
	.dwattr $C$DW$68, DW_AT_external

$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("CRC16_Table_loadstart")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_CRC16_Table_loadstart")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$69, DW_AT_declaration
	.dwattr $C$DW$69, DW_AT_external

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("RamFuncs_runstart")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_RamFuncs_runstart")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$70, DW_AT_declaration
	.dwattr $C$DW$70, DW_AT_external

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("DELAYUS_runstart")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_DELAYUS_runstart")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external

$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("RamFuncs_loadstart")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_RamFuncs_loadstart")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$72, DW_AT_declaration
	.dwattr $C$DW$72, DW_AT_external

$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("RamFuncs_loadsize")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_RamFuncs_loadsize")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$73, DW_AT_declaration
	.dwattr $C$DW$73, DW_AT_external

$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("FPUTABLES_loadsize")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_FPUTABLES_loadsize")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$74, DW_AT_declaration
	.dwattr $C$DW$74, DW_AT_external

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("FPUTABLES_loadstart")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_FPUTABLES_loadstart")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$75, DW_AT_declaration
	.dwattr $C$DW$75, DW_AT_external

$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("FastFPU_API_runstart")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_FastFPU_API_runstart")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external

$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("FastFPU_API_loadsize")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_FastFPU_API_loadsize")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$77, DW_AT_declaration
	.dwattr $C$DW$77, DW_AT_external

$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("CRC16_Table_runstart")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_CRC16_Table_runstart")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$78, DW_AT_declaration
	.dwattr $C$DW$78, DW_AT_external

$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("FPUTABLES_runstart")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_FPUTABLES_runstart")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$79, DW_AT_declaration
	.dwattr $C$DW$79, DW_AT_external

$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("FastFPU_API_loadstart")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_FastFPU_API_loadstart")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$80, DW_AT_declaration
	.dwattr $C$DW$80, DW_AT_external

	.global	_test
_test:	.usect	".ebss",1,1,0
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("test")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_test")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_addr _test]
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$81, DW_AT_external


$C$DW$82	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$82, DW_AT_name("sin")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_sin")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$82, DW_AT_declaration
	.dwattr $C$DW$82, DW_AT_external
$C$DW$83	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$82


$C$DW$84	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$84, DW_AT_name("sqrt")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_sqrt")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$84, DW_AT_declaration
	.dwattr $C$DW$84, DW_AT_external
$C$DW$85	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$84


$C$DW$86	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$86, DW_AT_name("cos")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_cos")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$86, DW_AT_declaration
	.dwattr $C$DW$86, DW_AT_external
$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$86


$C$DW$88	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$88, DW_AT_name("memcpy")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$88, DW_AT_declaration
	.dwattr $C$DW$88, DW_AT_external
$C$DW$89	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$3)

$C$DW$90	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$58)

$C$DW$91	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$88

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("CpuTimer1")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_CpuTimer1")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$92, DW_AT_declaration
	.dwattr $C$DW$92, DW_AT_external

$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("CpuTimer0")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_CpuTimer0")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$93, DW_AT_declaration
	.dwattr $C$DW$93, DW_AT_external

$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("XIntruptRegs")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_XIntruptRegs")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$94, DW_AT_declaration
	.dwattr $C$DW$94, DW_AT_external

$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$95, DW_AT_declaration
	.dwattr $C$DW$95, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/bsp.if F:/iECHO_LASER_cut/realease/bsp.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\231202 
	.sect	".text"
	.clink
	.global	_cosf

$C$DW$96	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$96, DW_AT_name("cosf")
	.dwattr $C$DW$96, DW_AT_low_pc(_cosf)
	.dwattr $C$DW$96, DW_AT_high_pc(0x00)
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_cosf")
	.dwattr $C$DW$96, DW_AT_external
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$96, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$96, DW_AT_TI_begin_line(0xa0)
	.dwattr $C$DW$96, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$96, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 160,column 21,is_stmt,address _cosf,isa 0

	.dwfde $C$DW$CIE, _cosf
$C$DW$97	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$97, DW_AT_name("x")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_regx 0x2b]


;***************************************************************
;* FNAME: _cosf                         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_cosf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;----------------------------------------------------------------------
; 160 | float cosf(float x) { return cos(x); }                                 
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 160,column 23,is_stmt,isa 0
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_cos")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_cos                 ; [CPU_] |160| 
        ; call occurs [#_cos] ; [] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 160,column 38,is_stmt,isa 0
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$96, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$96, DW_AT_TI_end_line(0xa0)
	.dwattr $C$DW$96, DW_AT_TI_end_column(0x26)
	.dwendentry
	.dwendtag $C$DW$96

	.sect	".text"
	.clink
	.global	_sinf

$C$DW$100	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$100, DW_AT_name("sinf")
	.dwattr $C$DW$100, DW_AT_low_pc(_sinf)
	.dwattr $C$DW$100, DW_AT_high_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_sinf")
	.dwattr $C$DW$100, DW_AT_external
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$100, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$100, DW_AT_TI_begin_line(0xa1)
	.dwattr $C$DW$100, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$100, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 161,column 21,is_stmt,address _sinf,isa 0

	.dwfde $C$DW$CIE, _sinf
$C$DW$101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$101, DW_AT_name("x")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_regx 0x2b]


;***************************************************************
;* FNAME: _sinf                         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_sinf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;----------------------------------------------------------------------
; 161 | float sinf(float x) { return sin(x); }                                 
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 161,column 23,is_stmt,isa 0
$C$DW$102	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$102, DW_AT_low_pc(0x00)
	.dwattr $C$DW$102, DW_AT_name("_sin")
	.dwattr $C$DW$102, DW_AT_TI_call

        LCR       #_sin                 ; [CPU_] |161| 
        ; call occurs [#_sin] ; [] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 161,column 38,is_stmt,isa 0
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$100, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$100, DW_AT_TI_end_line(0xa1)
	.dwattr $C$DW$100, DW_AT_TI_end_column(0x26)
	.dwendentry
	.dwendtag $C$DW$100

	.sect	".text"
	.clink
	.global	_sqrtf

$C$DW$104	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$104, DW_AT_name("sqrtf")
	.dwattr $C$DW$104, DW_AT_low_pc(_sqrtf)
	.dwattr $C$DW$104, DW_AT_high_pc(0x00)
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_sqrtf")
	.dwattr $C$DW$104, DW_AT_external
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$104, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$104, DW_AT_TI_begin_line(0xa2)
	.dwattr $C$DW$104, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$104, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 162,column 22,is_stmt,address _sqrtf,isa 0

	.dwfde $C$DW$CIE, _sqrtf
$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("x")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_regx 0x2b]


;***************************************************************
;* FNAME: _sqrtf                        FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_sqrtf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;----------------------------------------------------------------------
; 162 | float sqrtf(float x) { return sqrt(x); }                               
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 162,column 24,is_stmt,isa 0
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_name("_sqrt")
	.dwattr $C$DW$106, DW_AT_TI_call

        LCR       #_sqrt                ; [CPU_] |162| 
        ; call occurs [#_sqrt] ; [] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 162,column 40,is_stmt,isa 0
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$104, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$104, DW_AT_TI_end_line(0xa2)
	.dwattr $C$DW$104, DW_AT_TI_end_column(0x28)
	.dwendentry
	.dwendtag $C$DW$104

	.sect	".text"
	.clink
	.global	_BSP_Init

$C$DW$108	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$108, DW_AT_name("BSP_Init")
	.dwattr $C$DW$108, DW_AT_low_pc(_BSP_Init)
	.dwattr $C$DW$108, DW_AT_high_pc(0x00)
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_BSP_Init")
	.dwattr $C$DW$108, DW_AT_external
	.dwattr $C$DW$108, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$108, DW_AT_TI_begin_line(0xc6)
	.dwattr $C$DW$108, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$108, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 199,column 1,is_stmt,address _BSP_Init,isa 0

	.dwfde $C$DW$CIE, _BSP_Init
;----------------------------------------------------------------------
; 198 | void  BSP_Init (void)  /* ¿ªÆô PIE, 1~128 ÖÐ¶Ï Ö¸Ïò BSP_IntHandlerDummy
;     | , INT14--TIMER2, RTOSINT-->CPU_RTOS , Ê±ÖÓ 150Mhz,IO ¿Ú³õÊ¼»¯, LED */  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _BSP_Init                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_BSP_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 201,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 201 | asm(" EALLOW");                                                        
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 203,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | CPU_IntDis();       /* ¹ØÖÐ¶Ï, ½ö½ö ÉÏµçÓÃÒ»´Î,   */                   
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_CPU_IntDis")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_CPU_IntDis          ; [CPU_] |203| 
        ; call occurs [#_CPU_IntDis] ; [] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 205,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 205 | asm(" CLRC DBGM");                                                     
; 207 |     //--- Copy all Flash se ctions that need to run from RAM (use memcp
;     | y() from RTS library)                                                  
; 208 |     // Section RamFuncs contains user defined code that runs from CSM s
;     | ecured RAM                                                             
;----------------------------------------------------------------------
 CLRC DBGM
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 209,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 209 | memcpy(&RamFuncs_runstart, &RamFuncs_loadstart, (Uint32)&RamFuncs_loads
;     | ize);                                                                  
;----------------------------------------------------------------------
        MOV       AL,#_RamFuncs_loadsize+0 ; [CPU_] |209| 
        MOV       AH,#_RamFuncs_loadsize+0 >> 16 ; [CPU_] |209| 
        SPM       #0                    ; [CPU_] 
        MOVL      XAR5,#_RamFuncs_loadstart ; [CPU_U] |209| 
        MOVL      XAR4,#_RamFuncs_runstart ; [CPU_U] |209| 
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_name("_memcpy")
	.dwattr $C$DW$110, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |209| 
        ; call occurs [#_memcpy] ; [] |209| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | memcpy(&DELAYUS_runstart, &DELAYUS_loadstart, (Uint32)&DELAYUS_loadsize
;     | );                                                                     
;----------------------------------------------------------------------
        MOV       AL,#_DELAYUS_loadsize+0 ; [CPU_] |210| 
        MOV       AH,#_DELAYUS_loadsize+0 >> 16 ; [CPU_] |210| 
        MOVL      XAR5,#_DELAYUS_loadstart ; [CPU_U] |210| 
        MOVL      XAR4,#_DELAYUS_runstart ; [CPU_U] |210| 
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_name("_memcpy")
	.dwattr $C$DW$111, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |210| 
        ; call occurs [#_memcpy] ; [] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 211,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 211 | memcpy(&CRC16_Table_runstart, &CRC16_Table_loadstart, (Uint32)&CRC16_Ta
;     | ble_loadsize);                                                         
;----------------------------------------------------------------------
        MOV       AL,#_CRC16_Table_loadsize+0 ; [CPU_] |211| 
        MOV       AH,#_CRC16_Table_loadsize+0 >> 16 ; [CPU_] |211| 
        MOVL      XAR5,#_CRC16_Table_loadstart ; [CPU_U] |211| 
        MOVL      XAR4,#_CRC16_Table_runstart ; [CPU_U] |211| 
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_name("_memcpy")
	.dwattr $C$DW$112, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |211| 
        ; call occurs [#_memcpy] ; [] |211| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 213,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | memcpy(&FPUTABLES_runstart, &FPUTABLES_loadstart, (Uint32)&FPUTABLES_lo
;     | adsize);                                                               
;----------------------------------------------------------------------
        MOV       AL,#_FPUTABLES_loadsize+0 ; [CPU_] |213| 
        MOV       AH,#_FPUTABLES_loadsize+0 >> 16 ; [CPU_] |213| 
        MOVL      XAR5,#_FPUTABLES_loadstart ; [CPU_U] |213| 
        MOVL      XAR4,#_FPUTABLES_runstart ; [CPU_U] |213| 
$C$DW$113	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$113, DW_AT_low_pc(0x00)
	.dwattr $C$DW$113, DW_AT_name("_memcpy")
	.dwattr $C$DW$113, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |213| 
        ; call occurs [#_memcpy] ; [] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | memcpy(&FastFPU_API_runstart, &FastFPU_API_loadstart, (Uint32)&FastFPU_
;     | API_loadsize);                                                         
; 217 | //--------------------------------------------                         
;----------------------------------------------------------------------
        MOV       AL,#_FastFPU_API_loadsize+0 ; [CPU_] |214| 
        MOVL      XAR5,#_FastFPU_API_loadstart ; [CPU_U] |214| 
        MOV       AH,#_FastFPU_API_loadsize+0 >> 16 ; [CPU_] |214| 
        MOVL      XAR4,#_FastFPU_API_runstart ; [CPU_U] |214| 
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_name("_memcpy")
	.dwattr $C$DW$114, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |214| 
        ; call occurs [#_memcpy] ; [] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 218,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 218 | InitPieCtrl(); //PIEIER È«Çå0 , ÓÉ BSP_Int_Init ³õÊ¼»¯ ÏòÁ¿µØÖ·        
;----------------------------------------------------------------------
$C$DW$115	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$115, DW_AT_low_pc(0x00)
	.dwattr $C$DW$115, DW_AT_name("_InitPieCtrl")
	.dwattr $C$DW$115, DW_AT_TI_call

        LCR       #_InitPieCtrl         ; [CPU_] |218| 
        ; call occurs [#_InitPieCtrl] ; [] |218| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 221,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | BSP_Int_Init();     /*  ¿ªÆô PIE,1~128 ÖÐ¶Ï Ö¸Ïò BSP_IntHandlerDummy, I
;     | NT14--TIMER2, RTOSINT-->CPU_RTOS */                                    
;----------------------------------------------------------------------
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_name("_BSP_Int_Init")
	.dwattr $C$DW$116, DW_AT_TI_call

        LCR       #_BSP_Int_Init        ; [CPU_] |221| 
        ; call occurs [#_BSP_Int_Init] ; [] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 224,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | BSP_PLL_Init(); /* ³õÊ¼»¯ Ê±ÖÓ 150Mhz */                               
; 227 |     //--- Initialize the Flash and OTP , »á¹Øµô EALLOW, »áµ÷ÓÃ EDIS ---
;     | -------                                                                
;----------------------------------------------------------------------
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_name("_BSP_PLL_Init")
	.dwattr $C$DW$117, DW_AT_TI_call

        LCR       #_BSP_PLL_Init        ; [CPU_] |224| 
        ; call occurs [#_BSP_PLL_Init] ; [] |224| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 228,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | InitFlash();                    // Óë 2.2.6 without OS Í¬       // Init
;     | ialize the Flash                                                       
; 232 | //-------³õÊ¼»¯ ÖÜ±ß Éè±¸ Ê±ÖÓ --------------------------              
;----------------------------------------------------------------------
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_InitFlash")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_InitFlash           ; [CPU_] |228| 
        ; call occurs [#_InitFlash] ; [] |228| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 233,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | InitPeripheralClocks();  // Óë BSP_PLL_Init ºÏ²¢ ²ÅÍê³É InitSysCtrl µÄ¹
;     | ¦ÄÜ                                                                    
; 235 | //---- Initialize DMA, ADC, ÖÐ¶Ï Î´¿ª ------                           
;----------------------------------------------------------------------
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_InitPeripheralClocks")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_InitPeripheralClocks ; [CPU_] |233| 
        ; call occurs [#_InitPeripheralClocks] ; [] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | DMAInitialize();        // Ö» reset DMA,                               
;----------------------------------------------------------------------
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_name("_DMAInitialize")
	.dwattr $C$DW$120, DW_AT_TI_call

        LCR       #_DMAInitialize       ; [CPU_] |236| 
        ; call occurs [#_DMAInitialize] ; [] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 237,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | InitAdc_iecho();    // Ö» reset ADC , Î´Åä                             
;----------------------------------------------------------------------
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_name("_InitAdc_iecho")
	.dwattr $C$DW$121, DW_AT_TI_call

        LCR       #_InitAdc_iecho       ; [CPU_] |237| 
        ; call occurs [#_InitAdc_iecho] ; [] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 238,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | ADCcalibrationDriverInit(); // ³õÊ¼»¯ ADCÐ£Õý ³ÌÐò                     
; 240 |     //---------³õ Ê¼ IO ¿Ú --------------                              
;----------------------------------------------------------------------
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_name("_ADCcalibrationDriverInit")
	.dwattr $C$DW$122, DW_AT_TI_call

        LCR       #_ADCcalibrationDriverInit ; [CPU_] |238| 
        ; call occurs [#_ADCcalibrationDriverInit] ; [] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 241,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | InitGpio();                                                            
;----------------------------------------------------------------------
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_InitGpio")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_InitGpio            ; [CPU_] |241| 
        ; call occurs [#_InitGpio] ; [] |241| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 242,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | InitSpiaGpio();                     // FPGA ¶ÁÐ´¿Ú--SPIA,------GPIO54,5
;     | 5,56,57                                                                
;----------------------------------------------------------------------
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_name("_InitSpiaGpio")
	.dwattr $C$DW$124, DW_AT_TI_call

        LCR       #_InitSpiaGpio        ; [CPU_] |242| 
        ; call occurs [#_InitSpiaGpio] ; [] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 243,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | InitMcbspbGpioTospiB();     // EEprom,   mcbsp_spi_b  eeprom           
;----------------------------------------------------------------------
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_InitMcbspbGpioTospiB")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_InitMcbspbGpioTospiB ; [CPU_] |243| 
        ; call occurs [#_InitMcbspbGpioTospiB] ; [] |243| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 244,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | InitSciGpio();                      // communication by scia scib scic
;     |                                                                        
;----------------------------------------------------------------------
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_name("_InitSciGpio")
	.dwattr $C$DW$126, DW_AT_TI_call

        LCR       #_InitSciGpio         ; [CPU_] |244| 
        ; call occurs [#_InitSciGpio] ; [] |244| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 245,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | InitializeXintForspi();  //FPGA---INT ,RESET,SUCCEED ¿Ú, SPIA ¸¨Öú IO ¿
;     | Ú                                                                      
;----------------------------------------------------------------------
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_InitializeXintForspi")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_InitializeXintForspi ; [CPU_] |245| 
        ; call occurs [#_InitializeXintForspi] ; [] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | spi_fifo_init();                 //FPGA READ/WRITE---SPIA ¶ÁÐ´ GPIO54,5
;     | 5,56,57                                                                
; 248 | // for high check  interrupt, Auto adjust high                         
;----------------------------------------------------------------------
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_spi_fifo_init")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_spi_fifo_init       ; [CPU_] |246| 
        ; call occurs [#_spi_fifo_init] ; [] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 249,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | initializeHsensor();                //Initialize Hsensor for Hight     
; 252 |     //--- ¹ØËùÓÐ ÖÐ¶Ï -----------                                      
;----------------------------------------------------------------------
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_name("_initializeHsensor")
	.dwattr $C$DW$129, DW_AT_TI_call

        LCR       #_initializeHsensor   ; [CPU_] |249| 
        ; call occurs [#_initializeHsensor] ; [] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 253,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | IER = 0x0000;                                                          
;----------------------------------------------------------------------
        AND       IER,#0x0000           ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 254,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | IFR = 0x0000;  // ÇåÖÐ¶Ï±êÖ¾                                           
; 256 |     //InitPieCtrl(); // Ç°ÃæÒÑÓÐ , PIEIER È«Çå0                        
; 257 |     //InitPieVectTable(); //ÓÉ Ç°ÃæµÄ BSP_Int_Init È¡´ú                
; 259 |     //------ 3 ´®¿Ú ÖÐ¶ÏÏòÁ¿ ³õÊ¼»¯ , ËùÓÐÖÐ¶Ï¶¼ ²»¿ª , ÓÉ PIE_Interrup
;     | t_Start Í³Ò» ¿ªÆô ---------------------                                
;----------------------------------------------------------------------
        AND       IFR,#0x0000           ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | EALLOW;                                                                
; 261 | // spiRx,spiTx;( fiforx,fifotx, Î´ÓÃ )                                 
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | BSP_IntVectSet(BSP_INT_ID_INT6_1,&spiRxFifoIsr);        // Î´ÓÃ 6.1 FPG
;     | A ½ÓÊÕ ÖÐ¶Ï                                                            
;----------------------------------------------------------------------
        MOVB      AL,#72                ; [CPU_] |262| 
        SPM       #0                    ; [CPU_] 
        MOVL      XAR4,#_spiRxFifoIsr   ; [CPU_U] |262| 
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$130, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |262| 
        ; call occurs [#_BSP_IntVectSet] ; [] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | BSP_IntVectSet(BSP_INT_ID_INT6_2,&spiTxFifoIsr);        // Î´ÓÃ 6.2 FPG
;     | A ·¢ËÍ ÖÐ¶Ï                                                            
; 264 | // timer0, timer1                                                      
;----------------------------------------------------------------------
        MOVB      AL,#73                ; [CPU_] |263| 
        MOVL      XAR4,#_spiTxFifoIsr   ; [CPU_U] |263| 
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |263| 
        ; call occurs [#_BSP_IntVectSet] ; [] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | BSP_IntVectSet(BSP_INT_ID_INT1_7,&cpu_timer0_isr);      // 1.7-->38 Tim
;     | er0 ÖÐ¶Ï 5ms                                                           
;----------------------------------------------------------------------
        MOVB      AL,#38                ; [CPU_] |265| 
        MOVL      XAR4,#_cpu_timer0_isr ; [CPU_U] |265| 
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |265| 
        ; call occurs [#_BSP_IntVectSet] ; [] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 266,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | BSP_IntVectSet(BSP_INT_ID_INT13, &cpu_timer1_isr);      // xint13 Timer
;     | 1 ¶¨Ê± ÖÐ¶Ï                                                            
; 267 | // scia,scib,scic                                                      
;----------------------------------------------------------------------
        MOVB      AL,#13                ; [CPU_] |266| 
        MOVL      XAR4,#_cpu_timer1_isr ; [CPU_U] |266| 
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$133, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |266| 
        ; call occurs [#_BSP_IntVectSet] ; [] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 268,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | BSP_IntVectSet(BSP_INT_ID_INT9_1,sciaRxFifoIsr);  // Êý¾Ý Rx scia      
;----------------------------------------------------------------------
        MOVB      AL,#96                ; [CPU_] |268| 
        MOVL      XAR4,#_sciaRxFifoIsr  ; [CPU_U] |268| 
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$134, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |268| 
        ; call occurs [#_BSP_IntVectSet] ; [] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | BSP_IntVectSet(BSP_INT_ID_INT9_2,sciaTxFifoIsr);  // Êý¾Ý Tx scia      
;----------------------------------------------------------------------
        MOVB      AL,#97                ; [CPU_] |269| 
        MOVL      XAR4,#_sciaTxFifoIsr  ; [CPU_U] |269| 
$C$DW$135	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$135, DW_AT_low_pc(0x00)
	.dwattr $C$DW$135, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$135, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |269| 
        ; call occurs [#_BSP_IntVectSet] ; [] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | BSP_IntVectSet(BSP_INT_ID_INT9_3,scibRxFifoIsr);  // ¼à¿Ø Rx scib      
;----------------------------------------------------------------------
        MOVB      AL,#98                ; [CPU_] |270| 
        MOVL      XAR4,#_scibRxFifoIsr  ; [CPU_U] |270| 
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$136, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |270| 
        ; call occurs [#_BSP_IntVectSet] ; [] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | BSP_IntVectSet(BSP_INT_ID_INT9_4,scibTxFifoIsr);  // ¼à¿Ø Tx scib      
;----------------------------------------------------------------------
        MOVB      AL,#99                ; [CPU_] |271| 
        MOVL      XAR4,#_scibTxFifoIsr  ; [CPU_U] |271| 
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$137, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |271| 
        ; call occurs [#_BSP_IntVectSet] ; [] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | BSP_IntVectSet(BSP_INT_ID_INT8_5,scicRxFifoIsr);  // FZ1 scic Rx       
;----------------------------------------------------------------------
        MOVB      AL,#92                ; [CPU_] |272| 
        MOVL      XAR4,#_scicRxFifoIsr  ; [CPU_U] |272| 
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$138, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |272| 
        ; call occurs [#_BSP_IntVectSet] ; [] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | BSP_IntVectSet(BSP_INT_ID_INT8_6,scicTxFifoIsr);  // FZ1 scic Tx       
; 274 | // xint,highchk, Âö³å·¢ËÍÖÐ¶Ï Óë ¸ß¶È¼ì²â ÖÐ ¶Ï                        
;----------------------------------------------------------------------
        MOVB      AL,#93                ; [CPU_] |273| 
        MOVL      XAR4,#_scicTxFifoIsr  ; [CPU_U] |273| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |273| 
        ; call occurs [#_BSP_IntVectSet] ; [] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | BSP_IntVectSet(BSP_INT_ID_INT12_1,&xint3_isr);          // 12_1 FPGA ¶Á
;     | ÊýÇëÇó ÖÐ¶Ï, Íâ²¿ÖÐ¶Ï                                                  
;----------------------------------------------------------------------
        MOVB      AL,#120               ; [CPU_] |275| 
        MOVL      XAR4,#_xint3_isr      ; [CPU_U] |275| 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |275| 
        ; call occurs [#_BSP_IntVectSet] ; [] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | BSP_IntVectSet(BSP_INT_ID_INT1_5 ,&HSensorChk_isr);     // 1_5 ¸ß¶È¼ì²â
;     |  ÖÐ¶Ï                                                                  
; 277 | // ADC, DMA2,DMA3                                                      
;----------------------------------------------------------------------
        MOVB      AL,#36                ; [CPU_] |276| 
        MOVL      XAR4,#_HSensorChk_isr ; [CPU_U] |276| 
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$141, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |276| 
        ; call occurs [#_BSP_IntVectSet] ; [] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | BSP_IntVectSet(BSP_INT_ID_INT7_1,&local_DINTCH1_ISR);  //7.1  Calculate
;     |  ADC value       // Point to DMA CH1 ISR                               
;----------------------------------------------------------------------
        MOVB      AL,#80                ; [CPU_] |278| 
        MOVL      XAR4,#_local_DINTCH1_ISR ; [CPU_U] |278| 
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$142, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |278| 
        ; call occurs [#_BSP_IntVectSet] ; [] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | BSP_IntVectSet(BSP_INT_ID_INT7_2,&local_DINTCH2_ISR);  //7.2 Set DMA2 d
;     | ata  finish      // Point to DMA CH2 ISR                               
;----------------------------------------------------------------------
        MOVB      AL,#81                ; [CPU_] |279| 
        MOVL      XAR4,#_local_DINTCH2_ISR ; [CPU_U] |279| 
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$143, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |279| 
        ; call occurs [#_BSP_IntVectSet] ; [] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 280,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | BSP_IntVectSet(BSP_INT_ID_INT7_3,&local_DINTCH3_ISR);  //7.3 Set DMA3 d
;     | ata  finish      // Point to DMA CH3 ISR                               
; 282 | //------CANa,b ÖÐ¶ÏÏòÁ¿ --------------                                 
;----------------------------------------------------------------------
        MOVB      AL,#82                ; [CPU_] |280| 
        MOVL      XAR4,#_local_DINTCH3_ISR ; [CPU_U] |280| 
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |280| 
        ; call occurs [#_BSP_IntVectSet] ; [] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | BSP_IntVectSet(BSP_INT_ID_INT9_5,&ECanaINT0_Isr);  //9.5 ECAN0INTA     
;----------------------------------------------------------------------
        MOVB      AL,#100               ; [CPU_] |283| 
        MOVL      XAR4,#_ECanaINT0_Isr  ; [CPU_U] |283| 
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |283| 
        ; call occurs [#_BSP_IntVectSet] ; [] |283| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 284,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | BSP_IntVectSet(BSP_INT_ID_INT9_6,&ECanaINT1_Isr);  //9.6 ECAN1INTA     
;----------------------------------------------------------------------
        MOVB      AL,#101               ; [CPU_] |284| 
        MOVL      XAR4,#_ECanaINT1_Isr  ; [CPU_U] |284| 
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |284| 
        ; call occurs [#_BSP_IntVectSet] ; [] |284| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 285,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | BSP_IntVectSet(BSP_INT_ID_INT9_7,&ECanbINT0_Isr);  //9.7 ECAN0INTB     
;----------------------------------------------------------------------
        MOVB      AL,#102               ; [CPU_] |285| 
        MOVL      XAR4,#_ECanbINT0_Isr  ; [CPU_U] |285| 
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |285| 
        ; call occurs [#_BSP_IntVectSet] ; [] |285| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 286,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | BSP_IntVectSet(BSP_INT_ID_INT9_8,&ECanbINT1_Isr);  //9.8 ECAN1INTB     
;----------------------------------------------------------------------
        MOVB      AL,#103               ; [CPU_] |286| 
        MOVL      XAR4,#_ECanbINT1_Isr  ; [CPU_U] |286| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |286| 
        ; call occurs [#_BSP_IntVectSet] ; [] |286| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 288,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | EDIS;                                                                  
; 290 | //------RAM  ³õÊ¼»¯ Íâ´æ Éè±¸----------------                          
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | init_zone7();           //Set XINTF   Read XRam                        
; 292 | //------- ram ³É¹¦ ¼ì²â -------------------                            
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_init_zone7")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_init_zone7          ; [CPU_] |291| 
        ; call occurs [#_init_zone7] ; [] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 293,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | XintfSetChk(0);  // XINTF Éè ÖÃ ÊÇ ·ñ ³É ¹¦ ¼ì ²â , ²» ³É ¹¦ Ôò ¸´ Î»  
; 295 | //spi_fifo_init();     // Ç°Ãæ ÒÑÓÐ , Read FPGA , Initialize the SPI on
;     | ly                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |293| 
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_name("_XintfSetChk")
	.dwattr $C$DW$150, DW_AT_TI_call

        LCR       #_XintfSetChk         ; [CPU_] |293| 
        ; call occurs [#_XintfSetChk] ; [] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 296,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | mcbsp_init_dlb();      // Read EEprom, only initialize the Mcbsp       
; 298 |      //-------- SCIA,B,C 3 ´®¿Ú ³õÊ¼»¯ ----------------                
;----------------------------------------------------------------------
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_mcbsp_init_dlb")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_mcbsp_init_dlb      ; [CPU_] |296| 
        ; call occurs [#_mcbsp_init_dlb] ; [] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 299,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | scia_fifo_init();  // Init SCI-A                                       
;----------------------------------------------------------------------
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_scia_fifo_init")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_scia_fifo_init      ; [CPU_] |299| 
        ; call occurs [#_scia_fifo_init] ; [] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | scib_fifo_init();  // Init SCI-B // ¼à¿Ø                               
; 301 | //scic_fifo_init();     //init SCI-C                                   
; 303 | //------Ö»³õÊ¼»¯FPGAËùÐèÊý --------------------                        
;----------------------------------------------------------------------
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_scib_fifo_init")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_scib_fifo_init      ; [CPU_] |300| 
        ; call occurs [#_scib_fifo_init] ; [] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 304,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | InitFPGAData();      //Ö»³õÊ¼»¯FPGAËùÐèÊý  , µ« ²» ËÍ Èë FPGA , bTakeaw
;     | ay(¾ÉµÄ×Ô¶¯¶Ôµ¶) Çå 0 (±íÊ¾µ¶¾ßÎ´·ÅºÃ                                  
; 306 |     //------- timer0,timer1 Ê±ÖÓ ÖÐ¶Ï -----------------                
;----------------------------------------------------------------------
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_InitFPGAData")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_InitFPGAData        ; [CPU_] |304| 
        ; call occurs [#_InitFPGAData] ; [] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 307,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | InitCpuTimers();   //timer0,1, timer2 ÏµÍ³ Ê±ÖÓ                        
; 309 | //-------- TIME0 5MS ---------                                         
;----------------------------------------------------------------------
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_InitCpuTimers")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_InitCpuTimers       ; [CPU_] |307| 
        ; call occurs [#_InitCpuTimers] ; [] |307| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 310,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | ConfigCpuTimer(&CpuTimer0, 150, 5000); //5ms                           
;----------------------------------------------------------------------
        MOVL      XAR5,#5000            ; [CPU_U] |310| 
        MOVL      XAR4,#_CpuTimer0      ; [CPU_U] |310| 
        MOVIZ     R0H,#17174            ; [CPU_] |310| 
        MOVL      ACC,XAR5              ; [CPU_] |310| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_ConfigCpuTimer")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_ConfigCpuTimer      ; [CPU_] |310| 
        ; call occurs [#_ConfigCpuTimer] ; [] |310| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 311,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | StartTimer0();                                                         
; 312 |      // Ê±ÖÓÉèÖÃ                                                       
;----------------------------------------------------------------------
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_StartTimer0")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_StartTimer0         ; [CPU_] |311| 
        ; call occurs [#_StartTimer0] ; [] |311| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 313,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 313 | ConfigTimer_clock(&CpuTimer1);       //28 S  ÊµÎª real: 0xFFFFFFFF  //6
;     | 5535 ms                                                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_CpuTimer1      ; [CPU_U] |313| 
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_ConfigTimer_clock")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_ConfigTimer_clock   ; [CPU_] |313| 
        ; call occurs [#_ConfigTimer_clock] ; [] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 314,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | ClrT1funtimer();     // ÇëËùÓÐ T1 ¼ÆÊ±Çø                               
;----------------------------------------------------------------------
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_ClrT1funtimer")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_ClrT1funtimer       ; [CPU_] |314| 
        ; call occurs [#_ClrT1funtimer] ; [] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 315,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | StartTimer1();                                                         
; 317 | //CpuTimer0Regs.TCR.all = 0x4001; //TIE = 1,TSS = 0 start timer, Use wr
;     | ite-only instruction to set TSS bit = 0                                
; 318 | //CpuTimer1Regs.TCR.all = 0x4001; //TIE = 1,TSS = 0 start timer, Use wr
;     | ite-only instruction to set TSS bit = 0                                
; 319 |      //setTimer1(200000); // ²âÊÔÓÃ                                    
; 320 |      //-------xint interrupt  FPGA------------                         
;----------------------------------------------------------------------
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_name("_StartTimer1")
	.dwattr $C$DW$160, DW_AT_TI_call

        LCR       #_StartTimer1         ; [CPU_] |315| 
        ; call occurs [#_StartTimer1] ; [] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 321,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 321 | XIntruptRegs.XINT3CR.bit.POLARITY = 1;          //rising edge interrupt
;----------------------------------------------------------------------
        MOVW      DP,#_XIntruptRegs+2   ; [CPU_U] 
        AND       AL,@_XIntruptRegs+2,#0xfff3 ; [CPU_] |321| 
        ORB       AL,#0x04              ; [CPU_] |321| 
        MOV       @_XIntruptRegs+2,AL   ; [CPU_] |321| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 322,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 322 | XIntruptRegs.XINT3CR.bit.ENABLE = 0;            //12_1 ÖÐ¶Ï ½ûÖ¹ Âö³å·¢
;     |  ËÍÖÐ¶Ï //xint3                                                        
; 324 | // ------BK3 ¶Ôµ¶·½Ê½ HighChk ÖÐ¶ÏÓÃ , ¸ß¶È¼ì²âÓÃ---------             
;----------------------------------------------------------------------
        AND       @_XIntruptRegs+2,#0xfffe ; [CPU_] |322| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 325,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | XIntruptRegs.XINT2CR.bit.ENABLE = 0;    // 1_5 ½ûÖ¹ ¸ß¶È ÖÐ¶Ï
;     |  // ÔÊ Ðí XINT2 ÖÐ ¶Ï , ¸ß ¶È ×Ô ¶¯ ¼ì ²â  ÓÃ                          
;----------------------------------------------------------------------
        AND       @_XIntruptRegs+1,#0xfffe ; [CPU_] |325| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 326,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 326 | XIntruptRegs.XINT2CR.bit.POLARITY =1;   //rising edge interrupt        
; 328 | //------------ RAM ¼ì²âÊ±»áÇå³ý £¬ ÐèÖØÐÂ³õÊ¼»¯ --------------------   
;----------------------------------------------------------------------
        AND       AL,@_XIntruptRegs+1,#0xfff3 ; [CPU_] |326| 
        ORB       AL,#0x04              ; [CPU_] |326| 
        MOV       @_XIntruptRegs+1,AL   ; [CPU_] |326| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 329,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | KoryComm_ini();                 // ±äÁ¿³õÊ¼»¯, ¿ªÖÐ¶ÏÇ°Ê¹ÓÃ            
; 331 | // ----------¿ª ¶ÔÓ¦ ¾Ö²¿ ÖÐ¶Ï ¼° PIE ÖÐ¶Ï, ÓÉ PIE_Interrupt_Start Í³Ò»
;     |  ¿ª----------------------                                              
; 332 | //      PIE_Interrupt_Start Í³Ò» ¿ªÆô ×éÖÐ¶Ï                           
;----------------------------------------------------------------------
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_name("_KoryComm_ini")
	.dwattr $C$DW$161, DW_AT_TI_call

        LCR       #_KoryComm_ini        ; [CPU_] |329| 
        ; call occurs [#_KoryComm_ini] ; [] |329| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 333,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | PieCtrlRegs.PIECTRL.bit.ENPIE = 1;   // Enable the PIE block           
; 334 | //-------------------------------------------------------------        
; 336 | //----------MotionVarBlock ------//³õ Ê¼ »¯ ÔË ¶¯ Ãü Áî ,fpgaÎ´Æô -----
;     | --------------------------------------------                           
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs      ; [CPU_U] 
        OR        @_PieCtrlRegs,#0x0001 ; [CPU_] |333| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 337,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | InitialMotion();     //³õ Ê¼ »¯ ÔË ¶¯ Ãü Áî ,fpgaÎ´Æô                  
; 339 |      //----- ·Ç DspInitialize ÖÐµÄ ³ÌÐò, Ô­Ö÷³ÌÐò ÓÃ ------            
; 340 |      //MutexSingleINI();     // »¥³âÐÅºÅ ³õÊ¼»¯      , Î´¿ªÖÐ¶Ï        
;----------------------------------------------------------------------
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_InitialMotion")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_InitialMotion       ; [CPU_] |337| 
        ; call occurs [#_InitialMotion] ; [] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 342,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 342 | DspInitialize2();                                                      
; 343 | //-------------Initialize the DSP-, Íê³Éºó ÖÐ¶Ï¿ÉÓÃ -------------------
;     | ---------                                                              
;----------------------------------------------------------------------
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_DspInitialize2")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_DspInitialize2      ; [CPU_] |342| 
        ; call occurs [#_DspInitialize2] ; [] |342| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 345,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | CPU_IntEn();  /* ¿ªÖÐ¶Ï, ½ö½ö ÉÏµçÓÃÒ»´Î,   */                         
;----------------------------------------------------------------------
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_CPU_IntEn")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_CPU_IntEn           ; [CPU_] |345| 
        ; call occurs [#_CPU_IntEn] ; [] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 346,column 1,is_stmt,isa 0
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$108, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$108, DW_AT_TI_end_line(0x15a)
	.dwattr $C$DW$108, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$108

	.sect	".text"
	.clink
	.global	_BSP_Tick_Init

$C$DW$166	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$166, DW_AT_name("BSP_Tick_Init")
	.dwattr $C$DW$166, DW_AT_low_pc(_BSP_Tick_Init)
	.dwattr $C$DW$166, DW_AT_high_pc(0x00)
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_BSP_Tick_Init")
	.dwattr $C$DW$166, DW_AT_external
	.dwattr $C$DW$166, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$166, DW_AT_TI_begin_line(0x16d)
	.dwattr $C$DW$166, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$166, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 366,column 1,is_stmt,address _BSP_Tick_Init,isa 0

	.dwfde $C$DW$CIE, _BSP_Tick_Init
;----------------------------------------------------------------------
; 365 | void BSP_Tick_Init (void) /* ÅäÖÃ Timer2 µÄ tick ´ÎÊý Îª OS_TICKS_PER_S
;     | EC/Ãë, ²¢¿ª timer2 ÖÐ¶Ï INT14 */                                       
; 367 | #if (!defined(OS_CFG_DYN_TICK_EN) || (OS_CFG_DYN_TICK_EN != DEF_ENABLED
;     | )) /* Ê±¼ä tick ²»¶¯Ì¬¸Ä±ä */                                          
; 368 | CPU_INT32U  cpu_clk_freq;   /* ÓÐÐ§ */                                 
; 369 | CPU_INT32U  cnts;                                                      
; 370 | #endif                                                                 
; 373 | #if (defined(OS_CFG_DYN_TICK_EN) && (OS_CFG_DYN_TICK_EN == DEF_ENABLED)
;     | ) /* ÎÞÐ§ */                                                           
; 374 | BSP_OS_Dyn_TickInit();                                      /* Init uC/
;     | OS dynamic time source.                      */                        
; 375 | #else                                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _BSP_Tick_Init                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_BSP_Tick_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _cpu_clk_freq
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("cpu_clk_freq")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_cpu_clk_freq")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg2]

;* PL    assigned to _cnts
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("cnts")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_cnts")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg2]

	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 376,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | cpu_clk_freq = BSP_CPU_ClkFreq();     /* ÓÐÐ§, 150000000hz */
;     |   /* Determine TIMER2 reference freq.                     */           
; 378 | #if (OS_VERSION >= 30000u)                                             
; 379 | cnts = cpu_clk_freq / (CPU_INT32U)OSCfg_TickRate_Hz;   /* ÎÞÐ§ */  /* D
;     | etermine nbr TIMER2 increments.                     */                 
; 380 | #else                                                                  
;----------------------------------------------------------------------
$C$DW$169	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$169, DW_AT_low_pc(0x00)
	.dwattr $C$DW$169, DW_AT_name("_BSP_CPU_ClkFreq")
	.dwattr $C$DW$169, DW_AT_TI_call

        LCR       #_BSP_CPU_ClkFreq     ; [CPU_] |376| 
        ; call occurs [#_BSP_CPU_ClkFreq] ; [] |376| 
        MOVL      P,ACC                 ; [CPU_] |376| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 381,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | cnts = cpu_clk_freq / (CPU_INT32U)OS_TICKS_PER_SEC; /*  ÓÐÐ§ */  /* Det
;     | ermine nbr TIMER2 increments.                     */                   
; 382 | #endif                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#500             ; [CPU_U] |381| 
        MOVB      ACC,#0                ; [CPU_] |381| 
        RPT       #31
||     SUBCUL    ACC,XAR4              ; [CPU_] |381| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 383,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | BSP_OS_TIMER2_TickInit(cnts);  /*ÅäÖÃ Timer2 µÄ tick ´ÎÊý Îª OS_TICKS_P
;     | ER_SEC/Ãë, ²¢¿ª ÖÐ¶Ï INT14*/     /* Init uC/OS periodic time src (TIMER
;     | 2).               */                                                   
; 384 | #endif                                                                 
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |383| 
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_BSP_OS_TIMER2_TickInit")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_BSP_OS_TIMER2_TickInit ; [CPU_] |383| 
        ; call occurs [#_BSP_OS_TIMER2_TickInit] ; [] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 385,column 1,is_stmt,isa 0
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$166, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$166, DW_AT_TI_end_line(0x181)
	.dwattr $C$DW$166, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$166

	.sect	".text"
	.clink
	.global	_BSP_CPU_ClkFreq

$C$DW$172	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$172, DW_AT_name("BSP_CPU_ClkFreq")
	.dwattr $C$DW$172, DW_AT_low_pc(_BSP_CPU_ClkFreq)
	.dwattr $C$DW$172, DW_AT_high_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_BSP_CPU_ClkFreq")
	.dwattr $C$DW$172, DW_AT_external
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$172, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$172, DW_AT_TI_begin_line(0x194)
	.dwattr $C$DW$172, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$172, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 405,column 1,is_stmt,address _BSP_CPU_ClkFreq,isa 0

	.dwfde $C$DW$CIE, _BSP_CPU_ClkFreq
;----------------------------------------------------------------------
; 404 | CPU_INT32U  BSP_CPU_ClkFreq (void)                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _BSP_CPU_ClkFreq              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_BSP_CPU_ClkFreq:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 406,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | return ((CPU_INT32U)150000000UL);                             /* The bo
;     | ard runs the CPU at 150 MHz.                   */                      
;----------------------------------------------------------------------
        MOV       AL,#53632             ; [CPU_] |406| 
        MOV       AH,#2288              ; [CPU_] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 407,column 1,is_stmt,isa 0
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$172, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$172, DW_AT_TI_end_line(0x197)
	.dwattr $C$DW$172, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$172

	.sect	".text"
	.clink

$C$DW$174	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$174, DW_AT_name("BSP_Int_Init")
	.dwattr $C$DW$174, DW_AT_low_pc(_BSP_Int_Init)
	.dwattr $C$DW$174, DW_AT_high_pc(0x00)
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_BSP_Int_Init")
	.dwattr $C$DW$174, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$174, DW_AT_TI_begin_line(0x1aa)
	.dwattr $C$DW$174, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$174, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 427,column 1,is_stmt,address _BSP_Int_Init,isa 0

	.dwfde $C$DW$CIE, _BSP_Int_Init
;----------------------------------------------------------------------
; 426 | void  BSP_Int_Init (void)  /*¿ªÆô PIE,1~128 ÖÐ¶Ï Ö¸Ïò BSP_IntHandlerDum
;     | my, INT14--TIMER2, RTOSINT-->CPU_RTOS */                               
; 428 | CPU_DATA  intid;            // unsigned short                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _BSP_Int_Init                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_BSP_Int_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _intid
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("intid")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_intid")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 431,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 431 | BSP_PIE_CTRL |= BSP_PIE_CTRL_ENPIE;         /* ¿ªÆô PIE, PIE_CTR(R0xce0
;     | ) = 1 */                                                               
;----------------------------------------------------------------------
        MOV       AL,*(0:0x0ce0)        ; [CPU_] |431| 
        ORB       AL,#0x01              ; [CPU_] |431| 
        MOV       *(0:0x0ce0),AL        ; [CPU_] |431| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 434,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | for (intid = 1; intid < BSP_INT_SRC_NBR; ++intid) {                    
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |434| 
        MOV       AL,AR1                ; [CPU_] |434| 
        CMPB      AL,#128               ; [CPU_] |434| 
        B         $C$L2,HIS             ; [CPU_] |434| 
        ; branchcc occurs ; [] |434| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 435,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 435 | BSP_IntVectSet(intid, BSP_IntHandlerDummy);             /* BSP_IntHandl
;     | erDummyÖÐ¶Ï Ç¶Ì× ¼ÆÊý,Çå PIE  Ó¦´ð,ÈÎÎñÇÐ»», ½« ÖÐ¶Ï ÏòÁ¿µØÖ· ËÍÈë __BS
;     | P_VectorTable ÖÐ */                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_BSP_IntHandlerDummy ; [CPU_U] |435| 
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |435| 
        ; call occurs [#_BSP_IntVectSet] ; [] |435| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 434,column 46,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |434| 
        MOV       AL,AR1                ; [CPU_] |434| 
        CMPB      AL,#128               ; [CPU_] |434| 
        B         $C$L1,LO              ; [CPU_] |434| 
        ; branchcc occurs ; [] |434| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 438,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 438 | BSP_IntVectSet(BSP_INT_ID_INT14  , BSP_OS_TIMER2_TickHandler);  /* Ê±»ù
;     |  ÖÐ¶Ï */                                                               
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |438| 
        MOVL      XAR4,#_BSP_OS_TIMER2_TickHandler ; [CPU_U] |438| 
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |438| 
        ; call occurs [#_BSP_IntVectSet] ; [] |438| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 440,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 440 | BSP_IntVectSet(BSP_INT_ID_RTOSINT, OS_CPU_RTOSINT_Handler); /* »ã±àÊµ Ê
;     | ± ÉÏÏÂÎÄ ÇÐ»» */                                                       
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |440| 
        MOVL      XAR4,#_OS_CPU_RTOSINT_Handler ; [CPU_U] |440| 
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |440| 
        ; call occurs [#_BSP_IntVectSet] ; [] |440| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 442,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 442 | BSP_IntVectSet(BSP_INT_ID_ILLEGAL,ILLEGAL_ISR); // ·Ç·¨Ö¸Áî ÏÝÚå       
;----------------------------------------------------------------------
        MOVB      AL,#19                ; [CPU_] |442| 
        MOVL      XAR4,#_ILLEGAL_ISR    ; [CPU_U] |442| 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_BSP_IntVectSet")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_BSP_IntVectSet      ; [CPU_] |442| 
        ; call occurs [#_BSP_IntVectSet] ; [] |442| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 443,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$174, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$174, DW_AT_TI_end_line(0x1bb)
	.dwattr $C$DW$174, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$174

	.sect	".text"
	.clink

$C$DW$181	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$181, DW_AT_name("BSP_PLL_Init")
	.dwattr $C$DW$181, DW_AT_low_pc(_BSP_PLL_Init)
	.dwattr $C$DW$181, DW_AT_high_pc(0x00)
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_BSP_PLL_Init")
	.dwattr $C$DW$181, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$181, DW_AT_TI_begin_line(0x1f5)
	.dwattr $C$DW$181, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$181, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 502,column 1,is_stmt,address _BSP_PLL_Init,isa 0

	.dwfde $C$DW$CIE, _BSP_PLL_Init
;----------------------------------------------------------------------
; 501 | void  BSP_PLL_Init (void)   // Éè¶¨ Ê±ÖÓ 150Mhz                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _BSP_PLL_Init                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_BSP_PLL_Init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 504,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 504 | while ((BSP_PLL_STS & BSP_PLL_STS_MCLKSTS) > 0u) {  /* ÎÞ¾§Õñ, ËÀËø, if
;     | (SysCtrlRegs.PLLSTS.bit.MCLKSTS != 0) */                               
; 505 |     ;                                                                  
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7011)        ; [CPU_] |504| 
        TBIT      AL,#3                 ; [CPU_] |504| 
        B         $C$L3,TC              ; [CPU_] |504| 
        ; branchcc occurs ; [] |504| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 509,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | BSP_PLL_STS = (BSP_PLL_STS & ~BSP_PLL_STS_DIVSEL_MASK) | BSP_PLL_STS_DI
;     | VSEL_DIV4;                                                             
; 512 | BSP_PLL_STS |= BSP_PLL_STS_MCLKOFF;  /* ¹Ø±Õ¼ì²â±êÖ¾ */                
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7011)        ; [CPU_] |509| 
        AND       AL,#0xfe7f            ; [CPU_] |509| 
        MOV       *(0:0x7011),AL        ; [CPU_] |509| 
        MOV       AL,*(0:0x7011)        ; [CPU_] |509| 
        ORB       AL,#0x40              ; [CPU_] |509| 
        MOV       *(0:0x7011),AL        ; [CPU_] |509| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 514,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | BSP_PLL_CR = (BSP_PLL_CR & ~BSP_PLL_CR_DIV_MASK) | BSP_PLL_CR_DIV_SIX; 
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7021)        ; [CPU_] |514| 
        AND       AL,#0xfff0            ; [CPU_] |514| 
        MOV       *(0:0x7021),AL        ; [CPU_] |514| 
        MOV       AL,*(0:0x7021)        ; [CPU_] |514| 
        ORB       AL,#0x06              ; [CPU_] |514| 
        MOV       *(0:0x7021),AL        ; [CPU_] |514| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 516,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | while ((BSP_PLL_STS & BSP_PLL_STS_PLLLOCKS) == 0u) {                   
; 517 |     ;                                                                  
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7011)        ; [CPU_] |516| 
        TBIT      AL,#0                 ; [CPU_] |516| 
        B         $C$L4,NTC             ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 520,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 520 | BSP_PLL_STS = (BSP_PLL_STS & ~BSP_PLL_STS_DIVSEL_MASK) | BSP_PLL_STS_DI
;     | VSEL_DIV2;                                                             
; 523 | BSP_PLL_STS &= ~BSP_PLL_STS_MCLKOFF; /* ´ò¿ª¼ì²â±êÖ¾ */                
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7011)        ; [CPU_] |520| 
        AND       AL,#0xff3f            ; [CPU_] |520| 
        MOV       *(0:0x7011),AL        ; [CPU_] |520| 
        MOV       AL,*(0:0x7011)        ; [CPU_] |520| 
        OR        AL,#0x0100            ; [CPU_] |520| 
        MOV       *(0:0x7011),AL        ; [CPU_] |520| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 525,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 525 | while ((BSP_PLL_STS & BSP_PLL_STS_PLLLOCKS) == 0u) {                   
; 526 |     ;                                                                  
;----------------------------------------------------------------------
        MOV       AL,*(0:0x7011)        ; [CPU_] |525| 
        TBIT      AL,#0                 ; [CPU_] |525| 
        B         $C$L5,NTC             ; [CPU_] |525| 
        ; branchcc occurs ; [] |525| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 529,column 1,is_stmt,isa 0
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$181, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$181, DW_AT_TI_end_line(0x211)
	.dwattr $C$DW$181, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$181

	.sect	".text"
	.clink
	.global	_PIE_Interrupt_Start

$C$DW$183	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$183, DW_AT_name("PIE_Interrupt_Start")
	.dwattr $C$DW$183, DW_AT_low_pc(_PIE_Interrupt_Start)
	.dwattr $C$DW$183, DW_AT_high_pc(0x00)
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_PIE_Interrupt_Start")
	.dwattr $C$DW$183, DW_AT_external
	.dwattr $C$DW$183, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$183, DW_AT_TI_begin_line(0x213)
	.dwattr $C$DW$183, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$183, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 532,column 1,is_stmt,address _PIE_Interrupt_Start,isa 0

	.dwfde $C$DW$CIE, _PIE_Interrupt_Start
;----------------------------------------------------------------------
; 531 | void PIE_Interrupt_Start()                                             
; 533 | // FPGA ·¢ËÍ ½ÓÊÕ ÖÐ¶Ï                                                 
; 534 | //BSP_IntEn(BSP_INT_ID_INT6_1); // ½ÓÊÕ ÖÐ¶Ï                           
; 535 | //BSP_IntEn(BSP_INT_ID_INT6_2); // ·¢ËÍ ÖÐ¶Ï                           
; 536 | // timer0 , 5ms, ÖÐ¶Ï, ÓÉ Ê¹ÓÃÔò´ò¿ª CutterMain ´ò¿ª                   
; 537 | //BSP_IntEn(BSP_INT_ID_INT1_7); // timer0 , 5ms ÖÐ¶Ï , FPGA ¶ÁÊýÖÐ¶Ï,  
; 538 | // timer1  ¶¨Ê± ÖÐ¶Ï                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PIE_Interrupt_Start          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PIE_Interrupt_Start:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 539,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | BSP_IntEn(BSP_INT_ID_INT13);    // timer1 , ¶¨Ê± ÖÐ¶Ï                  
; 540 | // scia,scib,scic                                                      
;----------------------------------------------------------------------
        MOVB      AL,#13                ; [CPU_] |539| 
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |539| 
        ; call occurs [#_BSP_IntEn] ; [] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | BSP_IntEn(BSP_INT_ID_INT9_1); // SCIA   RX                             
;----------------------------------------------------------------------
        MOVB      AL,#96                ; [CPU_] |541| 
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |541| 
        ; call occurs [#_BSP_IntEn] ; [] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 542,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | BSP_IntEn(BSP_INT_ID_INT9_2); // SCIA   TX                             
;----------------------------------------------------------------------
        MOVB      AL,#97                ; [CPU_] |542| 
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |542| 
        ; call occurs [#_BSP_IntEn] ; [] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 543,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | BSP_IntEn(BSP_INT_ID_INT9_3); // SCIB   RX                             
;----------------------------------------------------------------------
        MOVB      AL,#98                ; [CPU_] |543| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |543| 
        ; call occurs [#_BSP_IntEn] ; [] |543| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 544,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | BSP_IntEn(BSP_INT_ID_INT9_4); // SCIB    TX                            
;----------------------------------------------------------------------
        MOVB      AL,#99                ; [CPU_] |544| 
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |544| 
        ; call occurs [#_BSP_IntEn] ; [] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 545,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | BSP_IntEn(BSP_INT_ID_INT8_5); // SCIC   FZ1     RX                     
;----------------------------------------------------------------------
        MOVB      AL,#92                ; [CPU_] |545| 
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |545| 
        ; call occurs [#_BSP_IntEn] ; [] |545| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 546,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | BSP_IntEn(BSP_INT_ID_INT8_6); // SCIC   FZ1     TX                     
; 547 | // xint,highchk, Âö³å·¢ËÍÖÐ¶Ï Óë ¸ß¶È¼ì²â ÖÐ ¶Ï                        
;----------------------------------------------------------------------
        MOVB      AL,#93                ; [CPU_] |546| 
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$190, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |546| 
        ; call occurs [#_BSP_IntEn] ; [] |546| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 548,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 548 | BSP_IntEn(BSP_INT_ID_INT12_1);  // FPGA ·¢ËÍ ÇëÇó ÖÐ¶Ï,  xint3         
; 549 | // ¸ß¶È¼ì²â                                                            
; 550 | //BSP_IntEn(BSP_INT_ID_INT1_5); //²»Ðè¿ªÆô, ÓÉ µ÷ÓÃ ³ÌÐò ¿ªÆô  1.5 ¸ß¶È
;     | ¼ì²â ÖÐ¶Ï                                                              
; 551 | // ADC, DMA ÖÐ ¶Ï                                                      
;----------------------------------------------------------------------
        MOVB      AL,#120               ; [CPU_] |548| 
$C$DW$191	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$191, DW_AT_low_pc(0x00)
	.dwattr $C$DW$191, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$191, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |548| 
        ; call occurs [#_BSP_IntEn] ; [] |548| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 552,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 552 | BSP_IntEn(BSP_INT_ID_INT7_1);   //7.1 Calculate ADC value       // Poin
;     | t to DMA CH1 ISR                                                       
;----------------------------------------------------------------------
        MOVB      AL,#80                ; [CPU_] |552| 
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$192, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |552| 
        ; call occurs [#_BSP_IntEn] ; [] |552| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 553,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 553 | BSP_IntEn(BSP_INT_ID_INT7_2);   //7.2 Set DMA2 data  finish     // Poin
;     | t to DMA CH2 ISR                                                       
;----------------------------------------------------------------------
        MOVB      AL,#81                ; [CPU_] |553| 
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$193, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |553| 
        ; call occurs [#_BSP_IntEn] ; [] |553| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 554,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 554 | BSP_IntEn(BSP_INT_ID_INT7_3);   //7.3 Set DMA3 data  finish     // Poin
;     | t to DMA CH3 ISR                                                       
; 555 | // CANa,b ÖÐ¶ÏÏòÁ¿ , ²»ÐèÒª ÔÚ´Ë¿ªÆô , ³õÊ¼»¯²Å ÓÉ³õÈç³ÌÐò ¿ªÆô        
; 556 | //BSP_IntEn(BSP_INT_ID_INT9_5);  //9.5 ECAN0INTA                       
; 557 | //BSP_IntEn(BSP_INT_ID_INT9_6);  //9.6 ECAN1INTA                       
; 558 | //BSP_IntEn(BSP_INT_ID_INT9_7);  //9.7 ECAN0INTB                       
; 559 | //BSP_IntEn(BSP_INT_ID_INT9_8);  //9.8 ECAN1INTB                       
; 561 | //------- ÒÔÉÏ ×éÖÐ¶Ï --6,1,9,8,12,7,9------                           
; 562 | //BSP_IntEn(BSP_INT_ID_INT6);  // IER6                                 
;----------------------------------------------------------------------
        MOVB      AL,#82                ; [CPU_] |554| 
$C$DW$194	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$194, DW_AT_low_pc(0x00)
	.dwattr $C$DW$194, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$194, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |554| 
        ; call occurs [#_BSP_IntEn] ; [] |554| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 563,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 563 | BSP_IntEn(BSP_INT_ID_INT1);  // IER1                                   
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |563| 
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |563| 
        ; call occurs [#_BSP_IntEn] ; [] |563| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 564,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 564 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9                                   
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |564| 
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$196, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |564| 
        ; call occurs [#_BSP_IntEn] ; [] |564| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 565,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 565 | BSP_IntEn(BSP_INT_ID_INT8);  // IER8                                   
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |565| 
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$197, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |565| 
        ; call occurs [#_BSP_IntEn] ; [] |565| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 566,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | BSP_IntEn(BSP_INT_ID_INT12); // IER12                                  
;----------------------------------------------------------------------
        MOVB      AL,#12                ; [CPU_] |566| 
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$198, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |566| 
        ; call occurs [#_BSP_IntEn] ; [] |566| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 567,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 567 | BSP_IntEn(BSP_INT_ID_INT7);  // IER7                                   
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |567| 
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |567| 
        ; call occurs [#_BSP_IntEn] ; [] |567| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 568,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9                                   
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |568| 
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |568| 
        ; call occurs [#_BSP_IntEn] ; [] |568| 
	.dwpsn	file "F:/iECHO_LASER_cut/bsp.c",line 570,column 1,is_stmt,isa 0
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$183, DW_AT_TI_end_file("F:/iECHO_LASER_cut/bsp.c")
	.dwattr $C$DW$183, DW_AT_TI_end_line(0x23a)
	.dwattr $C$DW$183, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$183

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_StartTimer1
	.global	_DMAInitialize
	.global	_ConfigTimer_clock
	.global	_StartTimer0
	.global	_InitSciGpio
	.global	_InitSpiaGpio
	.global	_InitGpio
	.global	_InitPieCtrl
	.global	_InitialMotion
	.global	_OS_CPU_RTOSINT_Handler
	.global	_scia_fifo_init
	.global	_scib_fifo_init
	.global	_InitCpuTimers
	.global	_ConfigCpuTimer
	.global	_BSP_OS_TIMER2_TickInit
	.global	_ADCcalibrationDriverInit
	.global	_InitializeXintForspi
	.global	_DspInitialize2
	.global	_InitFlash
	.global	_InitFPGAData
	.global	_BSP_OS_TIMER2_TickHandler
	.global	_InitPeripheralClocks
	.global	_init_zone7
	.global	_initializeHsensor
	.global	_ClrT1funtimer
	.global	_KoryComm_ini
	.global	_cpu_timer1_isr
	.global	_sciaRxFifoIsr
	.global	_spiTxFifoIsr
	.global	_cpu_timer0_isr
	.global	_scibTxFifoIsr
	.global	_scicRxFifoIsr
	.global	_sciaTxFifoIsr
	.global	_BSP_IntEn
	.global	_BSP_IntVectSet
	.global	_CPU_IntDis
	.global	_CPU_IntEn
	.global	_spiRxFifoIsr
	.global	_scibRxFifoIsr
	.global	_BSP_IntHandlerDummy
	.global	_ILLEGAL_ISR
	.global	_ECanbINT1_Isr
	.global	_InitAdc_iecho
	.global	_ECanaINT1_Isr
	.global	_ECanbINT0_Isr
	.global	_XintfSetChk
	.global	_mcbsp_init_dlb
	.global	_InitMcbspbGpioTospiB
	.global	_spi_fifo_init
	.global	_ECanaINT0_Isr
	.global	_local_DINTCH2_ISR
	.global	_local_DINTCH3_ISR
	.global	_local_DINTCH1_ISR
	.global	_xint3_isr
	.global	_HSensorChk_isr
	.global	_scicTxFifoIsr
	.global	_DELAYUS_loadstart
	.global	_DELAYUS_loadsize
	.global	_CRC16_Table_loadsize
	.global	_CRC16_Table_loadstart
	.global	_RamFuncs_runstart
	.global	_DELAYUS_runstart
	.global	_RamFuncs_loadstart
	.global	_RamFuncs_loadsize
	.global	_FPUTABLES_loadsize
	.global	_FPUTABLES_loadstart
	.global	_FastFPU_API_runstart
	.global	_FastFPU_API_loadsize
	.global	_CRC16_Table_runstart
	.global	_FPUTABLES_runstart
	.global	_FastFPU_API_loadstart
	.global	_sin
	.global	_sqrt
	.global	_cos
	.global	_CpuTimer1
	.global	_CpuTimer0
	.global	_XIntruptRegs
	.global	_PieCtrlRegs
	.global	_memcpy

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("CPUTIMER_REGS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x08)
$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$202, DW_AT_name("TIM")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_TIM")
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$203, DW_AT_name("PRD")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_PRD")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$204, DW_AT_name("TCR")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_TCR")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$205, DW_AT_name("rsvd1")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$206, DW_AT_name("TPR")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_TPR")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$207, DW_AT_name("TPRH")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_TPRH")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$208	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$20)

$C$DW$T$21	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$208)

$C$DW$T$22	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_address_class(0x20)


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("CPUTIMER_VARS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x08)
$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$209, DW_AT_name("RegsAddr")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_RegsAddr")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$210, DW_AT_name("InterruptCount")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_InterruptCount")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$211, DW_AT_name("CPUFreqInMHz")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_CPUFreqInMHz")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$212, DW_AT_name("PeriodInUSec")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_PeriodInUSec")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$50	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$50, DW_AT_address_class(0x20)


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$213, DW_AT_name("ACK1")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$213, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$213, DW_AT_bit_size(0x01)
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$214, DW_AT_name("ACK2")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$214, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$214, DW_AT_bit_size(0x01)
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_name("ACK3")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$215, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$215, DW_AT_bit_size(0x01)
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_name("ACK4")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$216, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$216, DW_AT_bit_size(0x01)
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$217, DW_AT_name("ACK5")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$217, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$217, DW_AT_bit_size(0x01)
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$218, DW_AT_name("ACK6")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$218, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$218, DW_AT_bit_size(0x01)
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$219, DW_AT_name("ACK7")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$219, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$219, DW_AT_bit_size(0x01)
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$220, DW_AT_name("ACK8")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$220, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$220, DW_AT_bit_size(0x01)
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$221, DW_AT_name("ACK9")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$221, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$221, DW_AT_bit_size(0x01)
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$222, DW_AT_name("ACK10")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$222, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$222, DW_AT_bit_size(0x01)
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$223, DW_AT_name("ACK11")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$223, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$223, DW_AT_bit_size(0x01)
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$224, DW_AT_name("ACK12")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$224, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$224, DW_AT_bit_size(0x01)
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$225, DW_AT_name("rsvd")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$225, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$225, DW_AT_bit_size(0x04)
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$26, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$226, DW_AT_name("all")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$227, DW_AT_name("bit")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$228, DW_AT_name("ENPIE")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$228, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$228, DW_AT_bit_size(0x01)
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$229, DW_AT_name("PIEVECT")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$229, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$229, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$28, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$230, DW_AT_name("all")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$231, DW_AT_name("bit")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$232, DW_AT_name("INTx1")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$232, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$232, DW_AT_bit_size(0x01)
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$233, DW_AT_name("INTx2")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$233, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$233, DW_AT_bit_size(0x01)
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$234, DW_AT_name("INTx3")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$234, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$234, DW_AT_bit_size(0x01)
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$235, DW_AT_name("INTx4")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$235, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$235, DW_AT_bit_size(0x01)
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$236, DW_AT_name("INTx5")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$236, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$236, DW_AT_bit_size(0x01)
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$237, DW_AT_name("INTx6")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$237, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$237, DW_AT_bit_size(0x01)
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$238, DW_AT_name("INTx7")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$238, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$238, DW_AT_bit_size(0x01)
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$239, DW_AT_name("INTx8")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$239, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$239, DW_AT_bit_size(0x01)
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$240, DW_AT_name("rsvd")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$240, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$240, DW_AT_bit_size(0x08)
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$241, DW_AT_name("all")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$242, DW_AT_name("bit")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$243, DW_AT_name("INTx1")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$243, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$243, DW_AT_bit_size(0x01)
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$244, DW_AT_name("INTx2")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$244, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$244, DW_AT_bit_size(0x01)
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$245, DW_AT_name("INTx3")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$245, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$245, DW_AT_bit_size(0x01)
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$246, DW_AT_name("INTx4")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$246, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$246, DW_AT_bit_size(0x01)
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$247, DW_AT_name("INTx5")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$247, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$247, DW_AT_bit_size(0x01)
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$248, DW_AT_name("INTx6")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$248, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$248, DW_AT_bit_size(0x01)
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$249, DW_AT_name("INTx7")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$249, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$249, DW_AT_bit_size(0x01)
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$250, DW_AT_name("INTx8")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$250, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$250, DW_AT_bit_size(0x01)
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$251, DW_AT_name("rsvd")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$251, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$251, DW_AT_bit_size(0x08)
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$252, DW_AT_name("all")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$253, DW_AT_name("bit")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x1a)
$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$254, DW_AT_name("PIECTRL")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$255, DW_AT_name("PIEACK")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$256, DW_AT_name("PIEIER1")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$257, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$258, DW_AT_name("PIEIER2")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$259, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$260, DW_AT_name("PIEIER3")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$261, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$262, DW_AT_name("PIEIER4")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$263, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$264, DW_AT_name("PIEIER5")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$265, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$266, DW_AT_name("PIEIER6")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$267, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$268, DW_AT_name("PIEIER7")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$269, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$270, DW_AT_name("PIEIER8")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$271, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$272, DW_AT_name("PIEIER9")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$273, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$274, DW_AT_name("PIEIER10")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$275, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$276	.dwtag  DW_TAG_member
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$276, DW_AT_name("PIEIER11")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$276, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$276, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$277, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$278, DW_AT_name("PIEIER12")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$279, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33

$C$DW$280	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$33)

$C$DW$T$53	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$280)


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("PRD_GROUP")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x02)
$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$281, DW_AT_name("all")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$282, DW_AT_name("half")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("PRD_REG")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x02)
$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$283, DW_AT_name("LSW")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_LSW")
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$284, DW_AT_name("MSW")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_MSW")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$36, DW_AT_name("TCR_BITS")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$285, DW_AT_name("rsvd1")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$285, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$285, DW_AT_bit_size(0x04)
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$286, DW_AT_name("TSS")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_TSS")
	.dwattr $C$DW$286, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$286, DW_AT_bit_size(0x01)
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$287, DW_AT_name("TRB")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_TRB")
	.dwattr $C$DW$287, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$287, DW_AT_bit_size(0x01)
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$288, DW_AT_name("rsvd2")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$288, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$288, DW_AT_bit_size(0x04)
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$289, DW_AT_name("SOFT")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$289, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$289, DW_AT_bit_size(0x01)
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$290, DW_AT_name("FREE")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$290, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$290, DW_AT_bit_size(0x01)
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$291, DW_AT_name("rsvd3")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$291, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$291, DW_AT_bit_size(0x02)
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$292, DW_AT_name("TIE")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_TIE")
	.dwattr $C$DW$292, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$292, DW_AT_bit_size(0x01)
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$293, DW_AT_name("TIF")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_TIF")
	.dwattr $C$DW$293, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$293, DW_AT_bit_size(0x01)
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$37, DW_AT_name("TCR_REG")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$294, DW_AT_name("all")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$295, DW_AT_name("bit")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("TIM_GROUP")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x02)
$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$296, DW_AT_name("all")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$297, DW_AT_name("half")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("TIM_REG")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x02)
$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$298, DW_AT_name("LSW")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_LSW")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$299, DW_AT_name("MSW")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_MSW")
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$40, DW_AT_name("TPRH_BITS")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$300, DW_AT_name("TDDRH")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_TDDRH")
	.dwattr $C$DW$300, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$300, DW_AT_bit_size(0x08)
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$301, DW_AT_name("PSCH")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_PSCH")
	.dwattr $C$DW$301, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$301, DW_AT_bit_size(0x08)
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$41, DW_AT_name("TPRH_REG")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$302, DW_AT_name("all")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$303, DW_AT_name("bit")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$42, DW_AT_name("TPR_BITS")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$304, DW_AT_name("TDDR")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_TDDR")
	.dwattr $C$DW$304, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$304, DW_AT_bit_size(0x08)
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$305, DW_AT_name("PSC")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_PSC")
	.dwattr $C$DW$305, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$305, DW_AT_bit_size(0x08)
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$43, DW_AT_name("TPR_REG")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$306, DW_AT_name("all")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$307, DW_AT_name("bit")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$44, DW_AT_name("XINTCR_BITS")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$308, DW_AT_name("ENABLE")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_ENABLE")
	.dwattr $C$DW$308, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$308, DW_AT_bit_size(0x01)
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$309, DW_AT_name("rsvd1")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$309, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$309, DW_AT_bit_size(0x01)
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$310, DW_AT_name("POLARITY")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_POLARITY")
	.dwattr $C$DW$310, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$310, DW_AT_bit_size(0x02)
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$311, DW_AT_name("rsvd2")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$311, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$311, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$45, DW_AT_name("XINTCR_REG")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x01)
$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$312, DW_AT_name("all")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$313, DW_AT_name("bit")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("XINTRUPT_REGS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x10)
$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$314, DW_AT_name("XINT1CR")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_XINT1CR")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$315, DW_AT_name("XINT2CR")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_XINT2CR")
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$316, DW_AT_name("XINT3CR")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_XINT3CR")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$317, DW_AT_name("XINT4CR")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_XINT4CR")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$318, DW_AT_name("XINT5CR")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_XINT5CR")
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$319, DW_AT_name("XINT6CR")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_XINT6CR")
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$320, DW_AT_name("XINT7CR")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_XINT7CR")
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$321, DW_AT_name("XNMICR")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_XNMICR")
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$322, DW_AT_name("XINT1CTR")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_XINT1CTR")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$323, DW_AT_name("XINT2CTR")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_XINT2CTR")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$324, DW_AT_name("rsvd")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$325, DW_AT_name("XNMICTR")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_XNMICTR")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47

$C$DW$326	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$47)

$C$DW$T$56	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$326)


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("XNMICR_BITS")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$327, DW_AT_name("ENABLE")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_ENABLE")
	.dwattr $C$DW$327, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$327, DW_AT_bit_size(0x01)
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$328, DW_AT_name("SELECT")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_SELECT")
	.dwattr $C$DW$328, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$328, DW_AT_bit_size(0x01)
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$329, DW_AT_name("POLARITY")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_POLARITY")
	.dwattr $C$DW$329, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$329, DW_AT_bit_size(0x02)
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$330, DW_AT_name("rsvd2")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$330, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$330, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$49, DW_AT_name("XNMICR_REG")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x01)
$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$331, DW_AT_name("all")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$332, DW_AT_name("bit")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$333	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$2)

$C$DW$T$57	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$333)

$C$DW$T$58	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$T$58, DW_AT_address_class(0x20)


$C$DW$T$60	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$60

$C$DW$T$61	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$61, DW_AT_address_class(0x20)

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("CPU_FNCT_VOID")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)

$C$DW$T$4	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$4, DW_AT_encoding(DW_ATE_boolean)
	.dwattr $C$DW$T$4, DW_AT_name("bool")
	.dwattr $C$DW$T$4, DW_AT_byte_size(0x01)

$C$DW$T$5	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$5, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$5, DW_AT_name("signed char")
	.dwattr $C$DW$T$5, DW_AT_byte_size(0x01)

$C$DW$T$6	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$6, DW_AT_encoding(DW_ATE_unsigned_char)
	.dwattr $C$DW$T$6, DW_AT_name("unsigned char")
	.dwattr $C$DW$T$6, DW_AT_byte_size(0x01)

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$63	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$63, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$64, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)


$C$DW$T$46	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x05)
$C$DW$334	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$334, DW_AT_upper_bound(0x04)

	.dwendtag $C$DW$T$46

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$71	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$71, DW_AT_name("CPU_INT32U")
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)

$C$DW$T$23	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$23, DW_AT_name("Uint32")
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$23, DW_AT_language(DW_LANG_C)

$C$DW$T$14	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$14, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$14, DW_AT_name("long long")
	.dwattr $C$DW$T$14, DW_AT_byte_size(0x04)

$C$DW$T$15	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$15, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$15, DW_AT_name("unsigned long long")
	.dwattr $C$DW$T$15, DW_AT_byte_size(0x04)

$C$DW$T$16	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$16, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$16, DW_AT_name("float")
	.dwattr $C$DW$T$16, DW_AT_byte_size(0x02)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

	.dwattr $C$DW$CU, DW_AT_language(DW_LANG_C)

;***************************************************************
;* DWARF CIE ENTRIES                                           *
;***************************************************************

$C$DW$CIE	.dwcie 26
	.dwcfi	cfa_register, 20
	.dwcfi	cfa_offset, 0
	.dwcfi	undefined, 0
	.dwcfi	undefined, 1
	.dwcfi	undefined, 2
	.dwcfi	undefined, 3
	.dwcfi	undefined, 20
	.dwcfi	undefined, 21
	.dwcfi	undefined, 22
	.dwcfi	undefined, 23
	.dwcfi	undefined, 24
	.dwcfi	undefined, 25
	.dwcfi	undefined, 26
	.dwcfi	same_value, 28
	.dwcfi	undefined, 29
	.dwcfi	undefined, 30
	.dwcfi	undefined, 31
	.dwcfi	undefined, 32
	.dwcfi	undefined, 33
	.dwcfi	undefined, 34
	.dwcfi	undefined, 35
	.dwcfi	undefined, 36
	.dwcfi	undefined, 37
	.dwcfi	undefined, 38
	.dwcfi	undefined, 75
	.dwcfi	undefined, 76
	.dwcfi	undefined, 77
	.dwcfi	undefined, 4
	.dwcfi	undefined, 5
	.dwcfi	same_value, 6
	.dwcfi	same_value, 7
	.dwcfi	same_value, 8
	.dwcfi	same_value, 9
	.dwcfi	same_value, 10
	.dwcfi	same_value, 11
	.dwcfi	undefined, 12
	.dwcfi	undefined, 13
	.dwcfi	undefined, 14
	.dwcfi	undefined, 15
	.dwcfi	undefined, 16
	.dwcfi	undefined, 17
	.dwcfi	undefined, 18
	.dwcfi	undefined, 19
	.dwcfi	undefined, 43
	.dwcfi	undefined, 44
	.dwcfi	undefined, 47
	.dwcfi	undefined, 48
	.dwcfi	undefined, 51
	.dwcfi	undefined, 52
	.dwcfi	undefined, 55
	.dwcfi	undefined, 56
	.dwcfi	same_value, 59
	.dwcfi	same_value, 60
	.dwcfi	same_value, 63
	.dwcfi	same_value, 64
	.dwcfi	same_value, 67
	.dwcfi	same_value, 68
	.dwcfi	same_value, 71
	.dwcfi	same_value, 72
	.dwcfi	undefined, 73
	.dwcfi	undefined, 74
	.dwcfi	undefined, 39
	.dwcfi	undefined, 40
	.dwcfi	undefined, 27
	.dwendentry

;***************************************************************
;* DWARF REGISTER MAP                                          *
;***************************************************************

$C$DW$335	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$335, DW_AT_name("AL")
	.dwattr $C$DW$335, DW_AT_location[DW_OP_reg0]

$C$DW$336	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$336, DW_AT_name("AH")
	.dwattr $C$DW$336, DW_AT_location[DW_OP_reg1]

$C$DW$337	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$337, DW_AT_name("PL")
	.dwattr $C$DW$337, DW_AT_location[DW_OP_reg2]

$C$DW$338	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$338, DW_AT_name("PH")
	.dwattr $C$DW$338, DW_AT_location[DW_OP_reg3]

$C$DW$339	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$339, DW_AT_name("SP")
	.dwattr $C$DW$339, DW_AT_location[DW_OP_reg20]

$C$DW$340	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$340, DW_AT_name("XT")
	.dwattr $C$DW$340, DW_AT_location[DW_OP_reg21]

$C$DW$341	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$341, DW_AT_name("T")
	.dwattr $C$DW$341, DW_AT_location[DW_OP_reg22]

$C$DW$342	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$342, DW_AT_name("ST0")
	.dwattr $C$DW$342, DW_AT_location[DW_OP_reg23]

$C$DW$343	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$343, DW_AT_name("ST1")
	.dwattr $C$DW$343, DW_AT_location[DW_OP_reg24]

$C$DW$344	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$344, DW_AT_name("PC")
	.dwattr $C$DW$344, DW_AT_location[DW_OP_reg25]

$C$DW$345	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$345, DW_AT_name("RPC")
	.dwattr $C$DW$345, DW_AT_location[DW_OP_reg26]

$C$DW$346	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$346, DW_AT_name("FP")
	.dwattr $C$DW$346, DW_AT_location[DW_OP_reg28]

$C$DW$347	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$347, DW_AT_name("DP")
	.dwattr $C$DW$347, DW_AT_location[DW_OP_reg29]

$C$DW$348	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$348, DW_AT_name("SXM")
	.dwattr $C$DW$348, DW_AT_location[DW_OP_reg30]

$C$DW$349	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$349, DW_AT_name("PM")
	.dwattr $C$DW$349, DW_AT_location[DW_OP_reg31]

$C$DW$350	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$350, DW_AT_name("OVM")
	.dwattr $C$DW$350, DW_AT_location[DW_OP_regx 0x20]

$C$DW$351	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$351, DW_AT_name("PAGE0")
	.dwattr $C$DW$351, DW_AT_location[DW_OP_regx 0x21]

$C$DW$352	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$352, DW_AT_name("AMODE")
	.dwattr $C$DW$352, DW_AT_location[DW_OP_regx 0x22]

$C$DW$353	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$353, DW_AT_name("INTM")
	.dwattr $C$DW$353, DW_AT_location[DW_OP_regx 0x23]

$C$DW$354	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$354, DW_AT_name("IFR")
	.dwattr $C$DW$354, DW_AT_location[DW_OP_regx 0x24]

$C$DW$355	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$355, DW_AT_name("IER")
	.dwattr $C$DW$355, DW_AT_location[DW_OP_regx 0x25]

$C$DW$356	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$356, DW_AT_name("V")
	.dwattr $C$DW$356, DW_AT_location[DW_OP_regx 0x26]

$C$DW$357	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$357, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$357, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$358	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$358, DW_AT_name("VOL")
	.dwattr $C$DW$358, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$359	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$359, DW_AT_name("AR0")
	.dwattr $C$DW$359, DW_AT_location[DW_OP_reg4]

$C$DW$360	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$360, DW_AT_name("XAR0")
	.dwattr $C$DW$360, DW_AT_location[DW_OP_reg5]

$C$DW$361	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$361, DW_AT_name("AR1")
	.dwattr $C$DW$361, DW_AT_location[DW_OP_reg6]

$C$DW$362	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$362, DW_AT_name("XAR1")
	.dwattr $C$DW$362, DW_AT_location[DW_OP_reg7]

$C$DW$363	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$363, DW_AT_name("AR2")
	.dwattr $C$DW$363, DW_AT_location[DW_OP_reg8]

$C$DW$364	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$364, DW_AT_name("XAR2")
	.dwattr $C$DW$364, DW_AT_location[DW_OP_reg9]

$C$DW$365	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$365, DW_AT_name("AR3")
	.dwattr $C$DW$365, DW_AT_location[DW_OP_reg10]

$C$DW$366	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$366, DW_AT_name("XAR3")
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg11]

$C$DW$367	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$367, DW_AT_name("AR4")
	.dwattr $C$DW$367, DW_AT_location[DW_OP_reg12]

$C$DW$368	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$368, DW_AT_name("XAR4")
	.dwattr $C$DW$368, DW_AT_location[DW_OP_reg13]

$C$DW$369	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$369, DW_AT_name("AR5")
	.dwattr $C$DW$369, DW_AT_location[DW_OP_reg14]

$C$DW$370	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$370, DW_AT_name("XAR5")
	.dwattr $C$DW$370, DW_AT_location[DW_OP_reg15]

$C$DW$371	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$371, DW_AT_name("AR6")
	.dwattr $C$DW$371, DW_AT_location[DW_OP_reg16]

$C$DW$372	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$372, DW_AT_name("XAR6")
	.dwattr $C$DW$372, DW_AT_location[DW_OP_reg17]

$C$DW$373	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$373, DW_AT_name("AR7")
	.dwattr $C$DW$373, DW_AT_location[DW_OP_reg18]

$C$DW$374	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$374, DW_AT_name("XAR7")
	.dwattr $C$DW$374, DW_AT_location[DW_OP_reg19]

$C$DW$375	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$375, DW_AT_name("R0HL")
	.dwattr $C$DW$375, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$376	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$376, DW_AT_name("R0H")
	.dwattr $C$DW$376, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$377	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$377, DW_AT_name("R1HL")
	.dwattr $C$DW$377, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$378	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$378, DW_AT_name("R1H")
	.dwattr $C$DW$378, DW_AT_location[DW_OP_regx 0x30]

$C$DW$379	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$379, DW_AT_name("R2HL")
	.dwattr $C$DW$379, DW_AT_location[DW_OP_regx 0x33]

$C$DW$380	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$380, DW_AT_name("R2H")
	.dwattr $C$DW$380, DW_AT_location[DW_OP_regx 0x34]

$C$DW$381	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$381, DW_AT_name("R3HL")
	.dwattr $C$DW$381, DW_AT_location[DW_OP_regx 0x37]

$C$DW$382	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$382, DW_AT_name("R3H")
	.dwattr $C$DW$382, DW_AT_location[DW_OP_regx 0x38]

$C$DW$383	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$383, DW_AT_name("R4HL")
	.dwattr $C$DW$383, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$384	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$384, DW_AT_name("R4H")
	.dwattr $C$DW$384, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$385	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$385, DW_AT_name("R5HL")
	.dwattr $C$DW$385, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$386	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$386, DW_AT_name("R5H")
	.dwattr $C$DW$386, DW_AT_location[DW_OP_regx 0x40]

$C$DW$387	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$387, DW_AT_name("R6HL")
	.dwattr $C$DW$387, DW_AT_location[DW_OP_regx 0x43]

$C$DW$388	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$388, DW_AT_name("R6H")
	.dwattr $C$DW$388, DW_AT_location[DW_OP_regx 0x44]

$C$DW$389	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$389, DW_AT_name("R7HL")
	.dwattr $C$DW$389, DW_AT_location[DW_OP_regx 0x47]

$C$DW$390	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$390, DW_AT_name("R7H")
	.dwattr $C$DW$390, DW_AT_location[DW_OP_regx 0x48]

$C$DW$391	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$391, DW_AT_name("RBL")
	.dwattr $C$DW$391, DW_AT_location[DW_OP_regx 0x49]

$C$DW$392	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$392, DW_AT_name("RB")
	.dwattr $C$DW$392, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$393	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$393, DW_AT_name("STFL")
	.dwattr $C$DW$393, DW_AT_location[DW_OP_regx 0x27]

$C$DW$394	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$394, DW_AT_name("STF")
	.dwattr $C$DW$394, DW_AT_location[DW_OP_regx 0x28]

$C$DW$395	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$395, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$395, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

