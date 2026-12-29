@ Main firmware build of targets/f7/src/stm32wb55_startup.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"stm32wb55_startup.c"
	.text
	.section	.rodata.Default_Handler.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NotImplemented\000"
	.section	.text.Default_Handler,"ax",%progbits
	.align	1
	.global	Default_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	Default_Handler, %function
Default_Handler:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	Default_Handler, .-Default_Handler
	.weak	DMAMUX1_OVR_IRQHandler
	.thumb_set DMAMUX1_OVR_IRQHandler,Default_Handler
	.weak	DMA2_Channel7_IRQHandler
	.thumb_set DMA2_Channel7_IRQHandler,Default_Handler
	.weak	DMA2_Channel6_IRQHandler
	.thumb_set DMA2_Channel6_IRQHandler,Default_Handler
	.weak	DMA2_Channel5_IRQHandler
	.thumb_set DMA2_Channel5_IRQHandler,Default_Handler
	.weak	DMA2_Channel4_IRQHandler
	.thumb_set DMA2_Channel4_IRQHandler,Default_Handler
	.weak	DMA2_Channel3_IRQHandler
	.thumb_set DMA2_Channel3_IRQHandler,Default_Handler
	.weak	DMA2_Channel2_IRQHandler
	.thumb_set DMA2_Channel2_IRQHandler,Default_Handler
	.weak	DMA2_Channel1_IRQHandler
	.thumb_set DMA2_Channel1_IRQHandler,Default_Handler
	.weak	FPU_IRQHandler
	.thumb_set FPU_IRQHandler,Default_Handler
	.weak	RNG_IRQHandler
	.thumb_set RNG_IRQHandler,Default_Handler
	.weak	AES2_IRQHandler
	.thumb_set AES2_IRQHandler,Default_Handler
	.weak	AES1_IRQHandler
	.thumb_set AES1_IRQHandler,Default_Handler
	.weak	QUADSPI_IRQHandler
	.thumb_set QUADSPI_IRQHandler,Default_Handler
	.weak	LCD_IRQHandler
	.thumb_set LCD_IRQHandler,Default_Handler
	.weak	LPTIM2_IRQHandler
	.thumb_set LPTIM2_IRQHandler,Default_Handler
	.weak	LPTIM1_IRQHandler
	.thumb_set LPTIM1_IRQHandler,Default_Handler
	.weak	HSEM_IRQHandler
	.thumb_set HSEM_IRQHandler,Default_Handler
	.weak	IPCC_C1_TX_IRQHandler
	.thumb_set IPCC_C1_TX_IRQHandler,Default_Handler
	.weak	IPCC_C1_RX_IRQHandler
	.thumb_set IPCC_C1_RX_IRQHandler,Default_Handler
	.weak	PWR_SOTF_BLEACT_802ACT_RFPHASE_IRQHandler
	.thumb_set PWR_SOTF_BLEACT_802ACT_RFPHASE_IRQHandler,Default_Handler
	.weak	CRS_IRQHandler
	.thumb_set CRS_IRQHandler,Default_Handler
	.weak	RTC_Alarm_IRQHandler
	.thumb_set RTC_Alarm_IRQHandler,Default_Handler
	.weak	EXTI15_10_IRQHandler
	.thumb_set EXTI15_10_IRQHandler,Default_Handler
	.weak	TSC_IRQHandler
	.thumb_set TSC_IRQHandler,Default_Handler
	.weak	SAI1_IRQHandler
	.thumb_set SAI1_IRQHandler,Default_Handler
	.weak	LPUART1_IRQHandler
	.thumb_set LPUART1_IRQHandler,Default_Handler
	.weak	USART1_IRQHandler
	.thumb_set USART1_IRQHandler,Default_Handler
	.weak	SPI2_IRQHandler
	.thumb_set SPI2_IRQHandler,Default_Handler
	.weak	SPI1_IRQHandler
	.thumb_set SPI1_IRQHandler,Default_Handler
	.weak	I2C3_ER_IRQHandler
	.thumb_set I2C3_ER_IRQHandler,Default_Handler
	.weak	I2C3_EV_IRQHandler
	.thumb_set I2C3_EV_IRQHandler,Default_Handler
	.weak	I2C1_ER_IRQHandler
	.thumb_set I2C1_ER_IRQHandler,Default_Handler
	.weak	I2C1_EV_IRQHandler
	.thumb_set I2C1_EV_IRQHandler,Default_Handler
	.weak	PKA_IRQHandler
	.thumb_set PKA_IRQHandler,Default_Handler
	.weak	TIM2_IRQHandler
	.thumb_set TIM2_IRQHandler,Default_Handler
	.weak	TIM1_CC_IRQHandler
	.thumb_set TIM1_CC_IRQHandler,Default_Handler
	.weak	TIM1_TRG_COM_TIM17_IRQHandler
	.thumb_set TIM1_TRG_COM_TIM17_IRQHandler,Default_Handler
	.weak	TIM1_UP_TIM16_IRQHandler
	.thumb_set TIM1_UP_TIM16_IRQHandler,Default_Handler
	.weak	TIM1_BRK_IRQHandler
	.thumb_set TIM1_BRK_IRQHandler,Default_Handler
	.weak	EXTI9_5_IRQHandler
	.thumb_set EXTI9_5_IRQHandler,Default_Handler
	.weak	COMP_IRQHandler
	.thumb_set COMP_IRQHandler,Default_Handler
	.weak	C2SEV_PWR_C2H_IRQHandler
	.thumb_set C2SEV_PWR_C2H_IRQHandler,Default_Handler
	.weak	USB_LP_IRQHandler
	.thumb_set USB_LP_IRQHandler,Default_Handler
	.weak	USB_HP_IRQHandler
	.thumb_set USB_HP_IRQHandler,Default_Handler
	.weak	ADC1_IRQHandler
	.thumb_set ADC1_IRQHandler,Default_Handler
	.weak	DMA1_Channel7_IRQHandler
	.thumb_set DMA1_Channel7_IRQHandler,Default_Handler
	.weak	DMA1_Channel6_IRQHandler
	.thumb_set DMA1_Channel6_IRQHandler,Default_Handler
	.weak	DMA1_Channel5_IRQHandler
	.thumb_set DMA1_Channel5_IRQHandler,Default_Handler
	.weak	DMA1_Channel4_IRQHandler
	.thumb_set DMA1_Channel4_IRQHandler,Default_Handler
	.weak	DMA1_Channel3_IRQHandler
	.thumb_set DMA1_Channel3_IRQHandler,Default_Handler
	.weak	DMA1_Channel2_IRQHandler
	.thumb_set DMA1_Channel2_IRQHandler,Default_Handler
	.weak	DMA1_Channel1_IRQHandler
	.thumb_set DMA1_Channel1_IRQHandler,Default_Handler
	.weak	EXTI4_IRQHandler
	.thumb_set EXTI4_IRQHandler,Default_Handler
	.weak	EXTI3_IRQHandler
	.thumb_set EXTI3_IRQHandler,Default_Handler
	.weak	EXTI2_IRQHandler
	.thumb_set EXTI2_IRQHandler,Default_Handler
	.weak	EXTI1_IRQHandler
	.thumb_set EXTI1_IRQHandler,Default_Handler
	.weak	EXTI0_IRQHandler
	.thumb_set EXTI0_IRQHandler,Default_Handler
	.weak	RCC_IRQHandler
	.thumb_set RCC_IRQHandler,Default_Handler
	.weak	FLASH_IRQHandler
	.thumb_set FLASH_IRQHandler,Default_Handler
	.weak	RTC_WKUP_IRQHandler
	.thumb_set RTC_WKUP_IRQHandler,Default_Handler
	.weak	TAMP_STAMP_LSECSS_IRQHandler
	.thumb_set TAMP_STAMP_LSECSS_IRQHandler,Default_Handler
	.weak	PVD_PVM_IRQHandler
	.thumb_set PVD_PVM_IRQHandler,Default_Handler
	.weak	WWDG_IRQHandler
	.thumb_set WWDG_IRQHandler,Default_Handler
	.weak	SysTick_Handler
	.thumb_set SysTick_Handler,Default_Handler
	.weak	PendSV_Handler
	.thumb_set PendSV_Handler,Default_Handler
	.weak	DebugMon_Handler
	.thumb_set DebugMon_Handler,Default_Handler
	.weak	SVC_Handler
	.thumb_set SVC_Handler,Default_Handler
	.weak	UsageFault_Handler
	.thumb_set UsageFault_Handler,Default_Handler
	.weak	BusFault_Handler
	.thumb_set BusFault_Handler,Default_Handler
	.weak	MemManage_Handler
	.thumb_set MemManage_Handler,Default_Handler
	.weak	HardFault_Handler
	.thumb_set HardFault_Handler,Default_Handler
	.weak	NMI_Handler
	.thumb_set NMI_Handler,Default_Handler
	.section	.text.SystemInit,"ax",%progbits
	.align	1
	.global	SystemInit
	.syntax unified
	.thumb
	.thumb_func
	.type	SystemInit, %function
SystemInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	movs	r1, #0
	str	r1, [r3, #8]
	ldr	r2, [r3, #136]
	orr	r2, r2, #15728640
	str	r2, [r3, #136]
	mov	r3, #1476395008
	mvn	ip, #260
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	mov	r2, #458752
	str	r2, [r3, #8]
	ldr	r0, [r3]
	sub	r2, r2, #84934656
	add	r2, r2, ip
	ands	r2, r2, r0
	str	r2, [r3]
	ldr	r2, [r3, #148]
	bic	r2, r2, #5
	str	r2, [r3, #148]
	ldr	r2, [r3, #152]
	bic	r2, r2, #1
	str	r2, [r3, #152]
	ldr	r2, .L5+4
	str	r2, [r3, #12]
	str	r2, [r3, #16]
	ldr	r2, [r3]
	bic	r2, r2, #262144
	str	r2, [r3]
	str	r1, [r3, #24]
	bx	lr
.L6:
	.align	2
.L5:
	.word	-536810240
	.word	570691584
	.size	SystemInit, .-SystemInit
	.section	.rodata.Reset_Handler.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"WhyExit?\000"
	.section	.text.Reset_Handler,"ax",%progbits
	.align	1
	.global	Reset_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	Reset_Handler, %function
Reset_Handler:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	ldr r0, =_stack_end
	mov sp, r0
	.thumb
	.syntax unified
	bl	SystemInit
	ldr	r0, .L8
	ldr	r2, .L8+4
	ldr	r1, .L8+8
	subs	r2, r2, r0
	bl	memcpy
	ldr	r0, .L8+12
	ldr	r2, .L8+16
	movs	r1, #0
	subs	r2, r2, r0
	bl	memset
	ldr	r0, .L8+20
	ldr	r2, .L8+24
	movs	r1, #0
	subs	r2, r2, r0
	bl	memset
	bl	__libc_init_array
	bl	main
	ldr	ip, .L8+28
	.syntax unified
	sukima93:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	.align	2
.L8:
	.word	_sdata
	.word	_edata
	.word	_sidata
	.word	_sbss
	.word	_ebss
	.word	_sMB_MEM2
	.word	_eMB_MEM2
	.word	.LC1
	.size	Reset_Handler, .-Reset_Handler
	.global	reset_vector
	.section	.isr_vector,"a"
	.align	2
	.type	reset_vector, %object
	.size	reset_vector, 316
reset_vector:
	.word	_stack_end
	.word	Reset_Handler
	.word	NMI_Handler
	.word	HardFault_Handler
	.word	MemManage_Handler
	.word	BusFault_Handler
	.word	UsageFault_Handler
	.word	0
	.word	0
	.word	0
	.word	0
	.word	SVC_Handler
	.word	DebugMon_Handler
	.word	0
	.word	PendSV_Handler
	.word	SysTick_Handler
	.word	WWDG_IRQHandler
	.word	PVD_PVM_IRQHandler
	.word	TAMP_STAMP_LSECSS_IRQHandler
	.word	RTC_WKUP_IRQHandler
	.word	FLASH_IRQHandler
	.word	RCC_IRQHandler
	.word	EXTI0_IRQHandler
	.word	EXTI1_IRQHandler
	.word	EXTI2_IRQHandler
	.word	EXTI3_IRQHandler
	.word	EXTI4_IRQHandler
	.word	DMA1_Channel1_IRQHandler
	.word	DMA1_Channel2_IRQHandler
	.word	DMA1_Channel3_IRQHandler
	.word	DMA1_Channel4_IRQHandler
	.word	DMA1_Channel5_IRQHandler
	.word	DMA1_Channel6_IRQHandler
	.word	DMA1_Channel7_IRQHandler
	.word	ADC1_IRQHandler
	.word	USB_HP_IRQHandler
	.word	USB_LP_IRQHandler
	.word	C2SEV_PWR_C2H_IRQHandler
	.word	COMP_IRQHandler
	.word	EXTI9_5_IRQHandler
	.word	TIM1_BRK_IRQHandler
	.word	TIM1_UP_TIM16_IRQHandler
	.word	TIM1_TRG_COM_TIM17_IRQHandler
	.word	TIM1_CC_IRQHandler
	.word	TIM2_IRQHandler
	.word	PKA_IRQHandler
	.word	I2C1_EV_IRQHandler
	.word	I2C1_ER_IRQHandler
	.word	I2C3_EV_IRQHandler
	.word	I2C3_ER_IRQHandler
	.word	SPI1_IRQHandler
	.word	SPI2_IRQHandler
	.word	USART1_IRQHandler
	.word	LPUART1_IRQHandler
	.word	SAI1_IRQHandler
	.word	TSC_IRQHandler
	.word	EXTI15_10_IRQHandler
	.word	RTC_Alarm_IRQHandler
	.word	CRS_IRQHandler
	.word	PWR_SOTF_BLEACT_802ACT_RFPHASE_IRQHandler
	.word	IPCC_C1_RX_IRQHandler
	.word	IPCC_C1_TX_IRQHandler
	.word	HSEM_IRQHandler
	.word	LPTIM1_IRQHandler
	.word	LPTIM2_IRQHandler
	.word	LCD_IRQHandler
	.word	QUADSPI_IRQHandler
	.word	AES1_IRQHandler
	.word	AES2_IRQHandler
	.word	RNG_IRQHandler
	.word	FPU_IRQHandler
	.word	DMA2_Channel1_IRQHandler
	.word	DMA2_Channel2_IRQHandler
	.word	DMA2_Channel3_IRQHandler
	.word	DMA2_Channel4_IRQHandler
	.word	DMA2_Channel5_IRQHandler
	.word	DMA2_Channel6_IRQHandler
	.word	DMA2_Channel7_IRQHandler
	.word	DMAMUX1_OVR_IRQHandler
	.global	MSIRangeTable
	.section	.rodata.MSIRangeTable,"a"
	.align	2
	.type	MSIRangeTable, %object
	.size	MSIRangeTable, 64
MSIRangeTable:
	.word	100000
	.word	200000
	.word	400000
	.word	800000
	.word	1000000
	.word	2000000
	.word	4000000
	.word	8000000
	.word	16000000
	.word	24000000
	.word	32000000
	.word	48000000
	.word	0
	.word	0
	.word	0
	.word	0
	.global	APBPrescTable
	.section	.rodata.APBPrescTable,"a"
	.align	2
	.type	APBPrescTable, %object
	.size	APBPrescTable, 32
APBPrescTable:
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.global	AHBPrescTable
	.section	.rodata.AHBPrescTable,"a"
	.align	2
	.type	AHBPrescTable, %object
	.size	AHBPrescTable, 64
AHBPrescTable:
	.word	1
	.word	3
	.word	5
	.word	1
	.word	1
	.word	6
	.word	10
	.word	32
	.word	2
	.word	4
	.word	8
	.word	16
	.word	64
	.word	128
	.word	256
	.word	512
	.global	SystemCoreClock
	.section	.data.SystemCoreClock,"aw"
	.align	2
	.type	SystemCoreClock, %object
	.size	SystemCoreClock, 4
SystemCoreClock:
	.word	4000000
