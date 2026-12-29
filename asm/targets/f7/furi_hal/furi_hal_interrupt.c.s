@ Main firmware build of targets/f7/furi_hal/furi_hal_interrupt.c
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
	.file	"furi_hal_interrupt.c"
	.text
	.section	.text.__NVIC_SystemReset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_SystemReset, %function
__NVIC_SystemReset:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
	ldr	r1, .L3
	ldr	r3, .L3+4
	ldr	r2, [r1, #12]
	and	r2, r2, #1792
	orrs	r3, r3, r2
	str	r3, [r1, #12]
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
.L2:
	.syntax unified
	nop
	.thumb
	.syntax unified
	b	.L2
.L4:
	.align	2
.L3:
	.word	-536810240
	.word	100270084
	.size	__NVIC_SystemReset, .-__NVIC_SystemReset
	.section	.text.NVIC_EncodePriority.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	NVIC_EncodePriority.constprop.0, %function
NVIC_EncodePriority.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	and	r0, r0, #7
	rsb	r2, r0, #7
	adds	r3, r0, #4
	cmp	r2, #4
	it	cs
	movcs	r2, #4
	cmp	r3, #6
	mov	r3, #-1
	lsl	r3, r3, r2
	ite	hi
	subhi	r0, r0, #3
	movls	r0, #0
	bic	r1, r1, r3
	lsl	r0, r1, r0
	bx	lr
	.size	NVIC_EncodePriority.constprop.0, .-NVIC_EncodePriority.constprop.0
	.section	.rodata.furi_hal_interrupt_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalInterrupt\000"
	.section	.text.furi_hal_interrupt_init,"ax",%progbits
	.align	1
	.global	furi_hal_interrupt_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_interrupt_init, %function
furi_hal_interrupt_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L9
	ldr	r6, .L9+4
	ldr	r0, [r4, #12]
	movs	r1, #0
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r6, #770]
	movs	r5, #4
	str	r5, [r6]
	ldr	r0, [r4, #12]
	movs	r1, #0
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, r5
	uxtb	r0, r0
	strb	r0, [r4, #31]
	ldr	r0, [r4, #12]
	movs	r1, #15
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, r5
	uxtb	r0, r0
	strb	r0, [r4, #34]
	ldr	r0, [r4, #12]
	movs	r1, #15
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, r5
	uxtb	r0, r0
	strb	r0, [r6, #822]
	mov	r3, #4194304
	str	r3, [r6, #4]
	ldr	r3, .L9+8
	ldr	r1, .L9+12
	ldr	r2, [r3, #4]
	bic	r2, r2, #67108864
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #134217728
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #268435456
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #536870912
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #1073741824
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #-2147483648
	str	r2, [r3, #4]
	ldr	r3, [r4, #36]
	ldr	r2, .L9+16
	orr	r3, r3, #262144
	str	r3, [r4, #36]
	ldr	r3, [r4, #36]
	orr	r3, r3, #131072
	str	r3, [r4, #36]
	ldr	r3, [r4, #36]
	orr	r3, r3, #65536
	str	r3, [r4, #36]
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	furi_log_print_format
.L10:
	.align	2
.L9:
	.word	-536810240
	.word	-536813312
	.word	1073807360
	.word	.LC1
	.word	.LC0
	.size	furi_hal_interrupt_init, .-furi_hal_interrupt_init
	.section	.text.furi_hal_interrupt_set_isr_ex,"ax",%progbits
	.align	1
	.global	furi_hal_interrupt_set_isr_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_interrupt_set_isr_ex, %function
furi_hal_interrupt_set_isr_ex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #25
	push	{r3, r4, r5, r6, r7, lr}
	bls	.L12
.L24:
	mov	ip, #2
	.syntax unified
	sukima164:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	adds	r4, r1, #3
	uxtb	r4, r4
	cmp	r4, #6
	bls	.L13
	cmp	r1, #6
	bne	.L24
.L13:
	rsb	r1, r1, #10
	ldr	r4, .L25
	ldr	r6, .L25+4
	uxth	r1, r1
	lsls	r5, r0, #3
	cbz	r2, .L14
	ldr	r7, [r4, r0, lsl #3]
	cmp	r7, #0
	bne	.L24
	str	r2, [r4, r0, lsl #3]
	add	r4, r4, r5
	str	r3, [r4, #4]
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldrsb	r4, [r6, r0]
	cmp	r4, #0
	blt	.L18
	lsrs	r5, r4, #5
	lsls	r5, r5, #2
	add	r5, r5, #-536870912
	and	r3, r4, #31
	add	r5, r5, #57600
	movs	r6, #1
	lsls	r6, r6, r3
	ldr	r3, .L25+8
	str	r6, [r5, #384]
	ldr	r0, [r3, #12]
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	add	r4, r4, #-536870912
	add	r4, r4, #57600
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r4, #768]
	str	r6, [r5]
	b	.L11
.L14:
	ldrsb	r1, [r6, r0]
	cmp	r1, #0
	bge	.L16
.L22:
	add	r5, r5, r4
	str	r2, [r4, r0, lsl #3]
	str	r3, [r5, #4]
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
.L11:
	pop	{r3, r4, r5, r6, r7, pc}
.L16:
	and	r7, r1, #31
	lsrs	r1, r1, #5
	lsls	r1, r1, #2
	add	r1, r1, #-536870912
	add	r1, r1, #57600
	movs	r6, #1
	lsls	r6, r6, r7
	str	r6, [r1, #128]
	.syntax unified
	dsb 0xF
	isb 0xF
	.thumb
	.syntax unified
	str	r6, [r1, #384]
	b	.L22
.L18:
	ldr	r5, .L25+8
	ldr	r0, [r5, #12]
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	and	r4, r4, #15
	subs	r4, r4, #4
	lsls	r0, r0, #4
	add	r5, r5, r4
	uxtb	r0, r0
	strb	r0, [r5, #24]
	b	.L11
.L26:
	.align	2
.L25:
	.word	furi_hal_interrupt
	.word	furi_hal_interrupt_irqn
	.word	-536810240
	.size	furi_hal_interrupt_set_isr_ex, .-furi_hal_interrupt_set_isr_ex
	.section	.text.furi_hal_interrupt_set_isr,"ax",%progbits
	.align	1
	.global	furi_hal_interrupt_set_isr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_interrupt_set_isr, %function
furi_hal_interrupt_set_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	movs	r1, #0
	b	furi_hal_interrupt_set_isr_ex
	.size	furi_hal_interrupt_set_isr, .-furi_hal_interrupt_set_isr
	.section	.text.TIM2_IRQHandler,"ax",%progbits
	.align	1
	.global	TIM2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	TIM2_IRQHandler, %function
TIM2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L30
	ldr	r3, [r4, #24]
	cbnz	r3, .L29
	mov	ip, #2
	.syntax unified
	sukima309:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r5, .L30+4
	ldr	r0, [r4, #28]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L31:
	.align	2
.L30:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	TIM2_IRQHandler, .-TIM2_IRQHandler
	.section	.text.TIM1_UP_TIM16_IRQHandler,"ax",%progbits
	.align	1
	.global	TIM1_UP_TIM16_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	TIM1_UP_TIM16_IRQHandler, %function
TIM1_UP_TIM16_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L34
	ldr	r3, [r4, #16]
	cbnz	r3, .L33
	mov	ip, #2
	.syntax unified
	sukima345:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	ldr	r5, .L34+4
	ldr	r0, [r4, #20]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L35:
	.align	2
.L34:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	TIM1_UP_TIM16_IRQHandler, .-TIM1_UP_TIM16_IRQHandler
	.section	.text.TIM1_TRG_COM_TIM17_IRQHandler,"ax",%progbits
	.align	1
	.global	TIM1_TRG_COM_TIM17_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	TIM1_TRG_COM_TIM17_IRQHandler, %function
TIM1_TRG_COM_TIM17_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L38
	ldr	r3, [r4]
	cbnz	r3, .L37
	mov	ip, #2
	.syntax unified
	sukima381:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	ldr	r5, .L38+4
	ldr	r0, [r4, #4]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L39:
	.align	2
.L38:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	TIM1_TRG_COM_TIM17_IRQHandler, .-TIM1_TRG_COM_TIM17_IRQHandler
	.section	.text.TIM1_CC_IRQHandler,"ax",%progbits
	.align	1
	.global	TIM1_CC_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	TIM1_CC_IRQHandler, %function
TIM1_CC_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L42
	ldr	r3, [r4, #8]
	cbnz	r3, .L41
	mov	ip, #2
	.syntax unified
	sukima417:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r5, .L42+4
	ldr	r0, [r4, #12]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L43:
	.align	2
.L42:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	TIM1_CC_IRQHandler, .-TIM1_CC_IRQHandler
	.section	.text.DMA1_Channel1_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel1_IRQHandler, %function
DMA1_Channel1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L46
	ldr	r3, [r4, #32]
	cbnz	r3, .L45
	mov	ip, #2
	.syntax unified
	sukima453:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	ldr	r5, .L46+4
	ldr	r0, [r4, #36]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L47:
	.align	2
.L46:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel1_IRQHandler, .-DMA1_Channel1_IRQHandler
	.section	.text.DMA1_Channel2_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel2_IRQHandler, %function
DMA1_Channel2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L50
	ldr	r3, [r4, #40]
	cbnz	r3, .L49
	mov	ip, #2
	.syntax unified
	sukima489:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	ldr	r5, .L50+4
	ldr	r0, [r4, #44]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L51:
	.align	2
.L50:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel2_IRQHandler, .-DMA1_Channel2_IRQHandler
	.section	.text.DMA1_Channel3_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel3_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel3_IRQHandler, %function
DMA1_Channel3_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L54
	ldr	r3, [r4, #48]
	cbnz	r3, .L53
	mov	ip, #2
	.syntax unified
	sukima525:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r5, .L54+4
	ldr	r0, [r4, #52]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L55:
	.align	2
.L54:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel3_IRQHandler, .-DMA1_Channel3_IRQHandler
	.section	.text.DMA1_Channel4_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel4_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel4_IRQHandler, %function
DMA1_Channel4_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L58
	ldr	r3, [r4, #56]
	cbnz	r3, .L57
	mov	ip, #2
	.syntax unified
	sukima561:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	ldr	r5, .L58+4
	ldr	r0, [r4, #60]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L59:
	.align	2
.L58:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel4_IRQHandler, .-DMA1_Channel4_IRQHandler
	.section	.text.DMA1_Channel5_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel5_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel5_IRQHandler, %function
DMA1_Channel5_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L62
	ldr	r3, [r4, #64]
	cbnz	r3, .L61
	mov	ip, #2
	.syntax unified
	sukima597:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	ldr	r5, .L62+4
	ldr	r0, [r4, #68]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L63:
	.align	2
.L62:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel5_IRQHandler, .-DMA1_Channel5_IRQHandler
	.section	.text.DMA1_Channel6_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel6_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel6_IRQHandler, %function
DMA1_Channel6_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L66
	ldr	r3, [r4, #72]
	cbnz	r3, .L65
	mov	ip, #2
	.syntax unified
	sukima633:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r5, .L66+4
	ldr	r0, [r4, #76]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L67:
	.align	2
.L66:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel6_IRQHandler, .-DMA1_Channel6_IRQHandler
	.section	.text.DMA1_Channel7_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA1_Channel7_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA1_Channel7_IRQHandler, %function
DMA1_Channel7_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L70
	ldr	r3, [r4, #80]
	cbnz	r3, .L69
	mov	ip, #2
	.syntax unified
	sukima669:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	ldr	r5, .L70+4
	ldr	r0, [r4, #84]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L71:
	.align	2
.L70:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA1_Channel7_IRQHandler, .-DMA1_Channel7_IRQHandler
	.section	.text.DMA2_Channel1_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel1_IRQHandler, %function
DMA2_Channel1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L74
	ldr	r3, [r4, #88]
	cbnz	r3, .L73
	mov	ip, #2
	.syntax unified
	sukima705:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldr	r5, .L74+4
	ldr	r0, [r4, #92]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L75:
	.align	2
.L74:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel1_IRQHandler, .-DMA2_Channel1_IRQHandler
	.section	.text.DMA2_Channel2_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel2_IRQHandler, %function
DMA2_Channel2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L78
	ldr	r3, [r4, #96]
	cbnz	r3, .L77
	mov	ip, #2
	.syntax unified
	sukima741:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	ldr	r5, .L78+4
	ldr	r0, [r4, #100]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L79:
	.align	2
.L78:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel2_IRQHandler, .-DMA2_Channel2_IRQHandler
	.section	.text.DMA2_Channel3_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel3_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel3_IRQHandler, %function
DMA2_Channel3_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L82
	ldr	r3, [r4, #104]
	cbnz	r3, .L81
	mov	ip, #2
	.syntax unified
	sukima777:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L81:
	ldr	r5, .L82+4
	ldr	r0, [r4, #108]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L83:
	.align	2
.L82:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel3_IRQHandler, .-DMA2_Channel3_IRQHandler
	.section	.text.DMA2_Channel4_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel4_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel4_IRQHandler, %function
DMA2_Channel4_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L86
	ldr	r3, [r4, #112]
	cbnz	r3, .L85
	mov	ip, #2
	.syntax unified
	sukima813:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	ldr	r5, .L86+4
	ldr	r0, [r4, #116]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L87:
	.align	2
.L86:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel4_IRQHandler, .-DMA2_Channel4_IRQHandler
	.section	.text.DMA2_Channel5_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel5_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel5_IRQHandler, %function
DMA2_Channel5_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L90
	ldr	r3, [r4, #120]
	cbnz	r3, .L89
	mov	ip, #2
	.syntax unified
	sukima849:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	ldr	r5, .L90+4
	ldr	r0, [r4, #124]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L91:
	.align	2
.L90:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel5_IRQHandler, .-DMA2_Channel5_IRQHandler
	.section	.text.DMA2_Channel6_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel6_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel6_IRQHandler, %function
DMA2_Channel6_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L94
	ldr	r3, [r4, #128]
	cbnz	r3, .L93
	mov	ip, #2
	.syntax unified
	sukima885:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	ldr	r5, .L94+4
	ldr	r0, [r4, #132]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L95:
	.align	2
.L94:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel6_IRQHandler, .-DMA2_Channel6_IRQHandler
	.section	.text.DMA2_Channel7_IRQHandler,"ax",%progbits
	.align	1
	.global	DMA2_Channel7_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	DMA2_Channel7_IRQHandler, %function
DMA2_Channel7_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L98
	ldr	r3, [r4, #136]
	cbnz	r3, .L97
	mov	ip, #2
	.syntax unified
	sukima921:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	ldr	r5, .L98+4
	ldr	r0, [r4, #140]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L99:
	.align	2
.L98:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	DMA2_Channel7_IRQHandler, .-DMA2_Channel7_IRQHandler
	.section	.text.RTC_Alarm_IRQHandler,"ax",%progbits
	.align	1
	.global	RTC_Alarm_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	RTC_Alarm_IRQHandler, %function
RTC_Alarm_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L102
	ldr	r3, [r4, #160]
	cbnz	r3, .L101
	mov	ip, #2
	.syntax unified
	sukima957:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L101:
	ldr	r5, .L102+4
	ldr	r0, [r4, #164]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L103:
	.align	2
.L102:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	RTC_Alarm_IRQHandler, .-RTC_Alarm_IRQHandler
	.section	.text.HSEM_IRQHandler,"ax",%progbits
	.align	1
	.global	HSEM_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	HSEM_IRQHandler, %function
HSEM_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L106
	ldr	r3, [r4, #168]
	cbnz	r3, .L105
	mov	ip, #2
	.syntax unified
	sukima993:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldr	r5, .L106+4
	ldr	r0, [r4, #172]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L107:
	.align	2
.L106:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	HSEM_IRQHandler, .-HSEM_IRQHandler
	.section	.rodata.TAMP_STAMP_LSECSS_IRQHandler.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"LSE CSS fired: resetting system\000"
.LC3:
	.ascii	"LSE CSS fired: but LSE is alive\000"
	.section	.text.TAMP_STAMP_LSECSS_IRQHandler,"ax",%progbits
	.align	1
	.global	TAMP_STAMP_LSECSS_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	TAMP_STAMP_LSECSS_IRQHandler, %function
TAMP_STAMP_LSECSS_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r2, [r3, #28]
	lsls	r2, r2, #22
	bpl	.L108
	ldr	r2, [r3, #32]
	orr	r2, r2, #512
	str	r2, [r3, #32]
	ldr	r3, [r3, #144]
	lsls	r3, r3, #30
	bmi	.L110
	ldr	r2, .L111
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	bl	__NVIC_SystemReset
.L110:
	pop	{r3, lr}
	ldr	r2, .L111+8
	ldr	r1, .L111+4
	movs	r0, #2
	b	furi_log_print_format
.L108:
	pop	{r3, pc}
.L112:
	.align	2
.L111:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.size	TAMP_STAMP_LSECSS_IRQHandler, .-TAMP_STAMP_LSECSS_IRQHandler
	.section	.text.RCC_IRQHandler,"ax",%progbits
	.align	1
	.global	RCC_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	RCC_IRQHandler, %function
RCC_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L115
	ldr	r3, [r4, #144]
	cbnz	r3, .L114
	mov	ip, #2
	.syntax unified
	sukima1077:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	ldr	r5, .L115+4
	ldr	r0, [r4, #148]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L116:
	.align	2
.L115:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	RCC_IRQHandler, .-RCC_IRQHandler
	.section	.rodata.NMI_Handler.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"HSE CSS fired: resetting system\000"
	.section	.text.NMI_Handler,"ax",%progbits
	.align	1
	.global	NMI_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	NMI_Handler, %function
NMI_Handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r2, [r3, #28]
	lsls	r2, r2, #23
	bpl	.L117
	ldr	r2, [r3, #32]
	ldr	r1, .L119
	orr	r2, r2, #256
	str	r2, [r3, #32]
	movs	r0, #2
	ldr	r2, .L119+4
	bl	furi_log_print_format
	bl	__NVIC_SystemReset
.L117:
	pop	{r3, pc}
.L120:
	.align	2
.L119:
	.word	.LC1
	.word	.LC4
	.size	NMI_Handler, .-NMI_Handler
	.section	.rodata.HardFault_Handler.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"HardFault\000"
	.section	.text.HardFault_Handler,"ax",%progbits
	.align	1
	.global	HardFault_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	HardFault_Handler, %function
HardFault_Handler:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L122
	.syntax unified
	sukima1141:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	.align	2
.L122:
	.word	.LC5
	.size	HardFault_Handler, .-HardFault_Handler
	.section	.rodata.MemManage_Handler.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"NULL pointer dereference\000"
.LC7:
	.ascii	"MPU fault, possibly stack overflow\000"
.LC8:
	.ascii	"MemManage fault, possibly stack overflow\000"
.LC9:
	.ascii	"MemManage\000"
	.section	.text.MemManage_Handler,"ax",%progbits
	.align	1
	.global	MemManage_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	MemManage_Handler, %function
MemManage_Handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L129
	ldr	r2, [r3, #40]
	lsls	r2, r2, #24
	bpl	.L125
	ldr	r3, [r3, #52]
	cmp	r3, #1048576
	ite	cc
	ldrcc	ip, .L129+4
	ldrcs	ip, .L129+8
.L128:
	.syntax unified
	sukima1168:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L125:
	ldr	r3, [r3, #40]
	lsls	r3, r3, #27
	ite	mi
	ldrmi	ip, .L129+12
	ldrpl	ip, .L129+16
	b	.L128
.L130:
	.align	2
.L129:
	.word	-536810240
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	MemManage_Handler, .-MemManage_Handler
	.section	.rodata.BusFault_Handler.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"\015\012\033[0;31mBus fault:\015\012\000"
.LC11:
	.ascii	" - lazy stacking for exception entry\015\012\000"
.LC12:
	.ascii	" - stacking for exception entry\015\012\000"
.LC13:
	.ascii	" - unstacking for exception return\015\012\000"
.LC14:
	.ascii	" - imprecise data access\015\012\000"
.LC15:
	.ascii	" - precise data access\015\012\000"
.LC16:
	.ascii	" - instruction\015\012\000"
.LC17:
	.ascii	" -- at 0x\000"
.LC19:
	.ascii	"\015\012\000"
.LC20:
	.ascii	" -- NULL pointer dereference\015\012\000"
.LC21:
	.ascii	"\033[0m\000"
.LC22:
	.ascii	"BusFault\000"
.LC18:
	.ascii	"0xFFFFFFFF\000"
	.section	.text.BusFault_Handler,"ax",%progbits
	.align	1
	.global	BusFault_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	BusFault_Handler, %function
BusFault_Handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r4, .L161
	ldr	r0, .L161+4
	bl	furi_log_puts
	ldr	r3, [r4, #40]
	lsls	r0, r3, #18
	bpl	.L132
	ldr	r0, .L161+8
	bl	furi_log_puts
.L132:
	ldr	r3, [r4, #40]
	lsls	r1, r3, #19
	bpl	.L133
	ldr	r0, .L161+12
	bl	furi_log_puts
.L133:
	ldr	r3, [r4, #40]
	lsls	r2, r3, #20
	bpl	.L134
	ldr	r0, .L161+16
	bl	furi_log_puts
.L134:
	ldr	r4, .L161
	ldr	r3, [r4, #40]
	lsls	r3, r3, #21
	bpl	.L135
	ldr	r0, .L161+20
	bl	furi_log_puts
.L135:
	ldr	r3, [r4, #40]
	lsls	r0, r3, #22
	bpl	.L136
	ldr	r0, .L161+24
	bl	furi_log_puts
.L136:
	ldr	r3, [r4, #40]
	lsls	r1, r3, #23
	bpl	.L137
	ldr	r0, .L161+28
	bl	furi_log_puts
.L137:
	ldr	r3, .L161
	ldr	r2, [r3, #40]
	lsls	r2, r2, #16
	bpl	.L138
	ldr	r0, .L161+32
	ldr	r4, [r3, #56]
	bl	furi_log_puts
	ldr	r2, .L161+36
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	add	r3, sp, #4
	stmia	r3!, {r0, r1}
	ldrh	r1, [r2, #8]	@ unaligned
	ldrb	r2, [r2, #10]	@ zero_extendqisi2
	strh	r1, [r3]	@ unaligned
	strb	r2, [r3, #2]
	add	r1, sp, #4
	movs	r2, #16
	mov	r0, r4
	bl	itoa
	add	r0, sp, #4
	bl	furi_log_puts
	ldr	r0, .L161+40
	bl	furi_log_puts
	cbnz	r4, .L138
	ldr	r0, .L161+44
	bl	furi_log_puts
.L138:
	ldr	r0, .L161+48
	bl	furi_log_puts
	ldr	ip, .L161+52
	.syntax unified
	sukima1291:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	.align	2
.L161:
	.word	-536810240
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.size	BusFault_Handler, .-BusFault_Handler
	.section	.rodata.UsageFault_Handler.str1.1,"aMS",%progbits,1
.LC23:
	.ascii	"UsageFault\000"
	.section	.text.UsageFault_Handler,"ax",%progbits
	.align	1
	.global	UsageFault_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	UsageFault_Handler, %function
UsageFault_Handler:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L164
	.syntax unified
	sukima1320:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L165:
	.align	2
.L164:
	.word	.LC23
	.size	UsageFault_Handler, .-UsageFault_Handler
	.section	.text.SysTick_Handler,"ax",%progbits
	.align	1
	.global	SysTick_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	SysTick_Handler, %function
SysTick_Handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L168
	ldr	r5, [r4, #4]
	bl	furi_hal_os_tick
	ldr	r2, .L168+4
	ldr	r3, [r4, #4]
	ldr	r1, [r2, #208]
	add	r3, r3, r1
	subs	r3, r3, r5
	str	r3, [r2, #208]
	pop	{r3, r4, r5, pc}
.L169:
	.align	2
.L168:
	.word	-536866816
	.word	furi_hal_interrupt
	.size	SysTick_Handler, .-SysTick_Handler
	.section	.text.USB_LP_IRQHandler,"ax",%progbits
	.align	1
	.global	USB_LP_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	USB_LP_IRQHandler, %function
USB_LP_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L171
	ldr	r0, .L171+4
	ldr	r5, [r4, #4]
	bl	usbd_poll
	ldr	r2, .L171+8
	ldr	r3, [r4, #4]
	ldr	r1, [r2, #208]
	add	r3, r3, r1
	subs	r3, r3, r5
	str	r3, [r2, #208]
	pop	{r3, r4, r5, pc}
.L172:
	.align	2
.L171:
	.word	-536866816
	.word	udev
	.word	furi_hal_interrupt
	.size	USB_LP_IRQHandler, .-USB_LP_IRQHandler
	.section	.text.USB_HP_IRQHandler,"ax",%progbits
	.align	1
	.global	USB_HP_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	USB_HP_IRQHandler, %function
USB_HP_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	USB_LP_IRQHandler
	.size	USB_HP_IRQHandler, .-USB_HP_IRQHandler
	.section	.text.IPCC_C1_TX_IRQHandler,"ax",%progbits
	.align	1
	.global	IPCC_C1_TX_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	IPCC_C1_TX_IRQHandler, %function
IPCC_C1_TX_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L175
	ldr	r5, [r4, #4]
	bl	HW_IPCC_Tx_Handler
	ldr	r2, .L175+4
	ldr	r3, [r4, #4]
	ldr	r1, [r2, #208]
	add	r3, r3, r1
	subs	r3, r3, r5
	str	r3, [r2, #208]
	pop	{r3, r4, r5, pc}
.L176:
	.align	2
.L175:
	.word	-536866816
	.word	furi_hal_interrupt
	.size	IPCC_C1_TX_IRQHandler, .-IPCC_C1_TX_IRQHandler
	.section	.text.IPCC_C1_RX_IRQHandler,"ax",%progbits
	.align	1
	.global	IPCC_C1_RX_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	IPCC_C1_RX_IRQHandler, %function
IPCC_C1_RX_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L178
	ldr	r5, [r4, #4]
	bl	HW_IPCC_Rx_Handler
	ldr	r2, .L178+4
	ldr	r3, [r4, #4]
	ldr	r1, [r2, #208]
	add	r3, r3, r1
	subs	r3, r3, r5
	str	r3, [r2, #208]
	pop	{r3, r4, r5, pc}
.L179:
	.align	2
.L178:
	.word	-536866816
	.word	furi_hal_interrupt
	.size	IPCC_C1_RX_IRQHandler, .-IPCC_C1_RX_IRQHandler
	.section	.rodata.FPU_IRQHandler.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"FpuFault\000"
	.section	.text.FPU_IRQHandler,"ax",%progbits
	.align	1
	.global	FPU_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	FPU_IRQHandler, %function
FPU_IRQHandler:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L181
	.syntax unified
	sukima1454:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L182:
	.align	2
.L181:
	.word	.LC24
	.size	FPU_IRQHandler, .-FPU_IRQHandler
	.section	.text.LPTIM1_IRQHandler,"ax",%progbits
	.align	1
	.global	LPTIM1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	LPTIM1_IRQHandler, %function
LPTIM1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L185
	ldr	r3, [r4, #176]
	cbnz	r3, .L184
	mov	ip, #2
	.syntax unified
	sukima1475:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L184:
	ldr	r5, .L185+4
	ldr	r0, [r4, #180]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L186:
	.align	2
.L185:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	LPTIM1_IRQHandler, .-LPTIM1_IRQHandler
	.section	.text.LPTIM2_IRQHandler,"ax",%progbits
	.align	1
	.global	LPTIM2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	LPTIM2_IRQHandler, %function
LPTIM2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L189
	ldr	r3, [r4, #184]
	cbnz	r3, .L188
	mov	ip, #2
	.syntax unified
	sukima1511:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L188:
	ldr	r5, .L189+4
	ldr	r0, [r4, #188]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L190:
	.align	2
.L189:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	LPTIM2_IRQHandler, .-LPTIM2_IRQHandler
	.section	.text.USART1_IRQHandler,"ax",%progbits
	.align	1
	.global	USART1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	USART1_IRQHandler, %function
USART1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L193
	ldr	r3, [r4, #192]
	cbnz	r3, .L192
	mov	ip, #2
	.syntax unified
	sukima1547:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L192:
	ldr	r5, .L193+4
	ldr	r0, [r4, #196]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L194:
	.align	2
.L193:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	USART1_IRQHandler, .-USART1_IRQHandler
	.section	.text.LPUART1_IRQHandler,"ax",%progbits
	.align	1
	.global	LPUART1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	LPUART1_IRQHandler, %function
LPUART1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L197
	ldr	r3, [r4, #200]
	cbnz	r3, .L196
	mov	ip, #2
	.syntax unified
	sukima1583:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L196:
	ldr	r5, .L197+4
	ldr	r0, [r4, #204]
	ldr	r6, [r5, #4]
	blx	r3
	ldr	r3, [r5, #4]
	ldr	r2, [r4, #208]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #208]
	pop	{r4, r5, r6, pc}
.L198:
	.align	2
.L197:
	.word	furi_hal_interrupt
	.word	-536866816
	.size	LPUART1_IRQHandler, .-LPUART1_IRQHandler
	.section	.text.furi_hal_interrupt_get_name,"ax",%progbits
	.align	1
	.global	furi_hal_interrupt_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_interrupt_get_name, %function
furi_hal_interrupt_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #2
	cmp	r0, #76
	itte	ls
	ldrls	r3, .L202
	ldrls	r0, [r3, r0, lsl #2]
	movhi	r0, #0
	bx	lr
.L203:
	.align	2
.L202:
	.word	CSWTCH.78
	.size	furi_hal_interrupt_get_name, .-furi_hal_interrupt_get_name
	.section	.text.furi_hal_interrupt_get_time_in_isr_total,"ax",%progbits
	.align	1
	.global	furi_hal_interrupt_get_time_in_isr_total
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_interrupt_get_time_in_isr_total, %function
furi_hal_interrupt_get_time_in_isr_total:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L205
	ldr	r0, [r3, #208]
	bx	lr
.L206:
	.align	2
.L205:
	.word	furi_hal_interrupt
	.size	furi_hal_interrupt_get_time_in_isr_total, .-furi_hal_interrupt_get_time_in_isr_total
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC25:
	.ascii	"NMI\000"
.LC26:
	.ascii	"MemMgmt\000"
.LC27:
	.ascii	"SVC\000"
.LC28:
	.ascii	"DebugMon\000"
.LC29:
	.ascii	"PendSV\000"
.LC30:
	.ascii	"SysTick\000"
.LC31:
	.ascii	"WWDG\000"
.LC32:
	.ascii	"PVD_PVM\000"
.LC33:
	.ascii	"TAMP\000"
.LC34:
	.ascii	"RTC_WKUP\000"
.LC35:
	.ascii	"FLASH\000"
.LC36:
	.ascii	"RCC\000"
.LC37:
	.ascii	"EXTI0\000"
.LC38:
	.ascii	"EXTI1\000"
.LC39:
	.ascii	"EXTI2\000"
.LC40:
	.ascii	"EXTI3\000"
.LC41:
	.ascii	"EXTI4\000"
.LC42:
	.ascii	"DMA1_Ch1\000"
.LC43:
	.ascii	"DMA1_Ch2\000"
.LC44:
	.ascii	"DMA1_Ch3\000"
.LC45:
	.ascii	"DMA1_Ch4\000"
.LC46:
	.ascii	"DMA1_Ch5\000"
.LC47:
	.ascii	"DMA1_Ch6\000"
.LC48:
	.ascii	"DMA1_Ch7\000"
.LC49:
	.ascii	"ADC1\000"
.LC50:
	.ascii	"USB_HP\000"
.LC51:
	.ascii	"USB_LP\000"
.LC52:
	.ascii	"C2SEV_PWR_C2H\000"
.LC53:
	.ascii	"COMP\000"
.LC54:
	.ascii	"EXTI9_5\000"
.LC55:
	.ascii	"TIM1_BRK\000"
.LC56:
	.ascii	"TIM1_UP_TIM16\000"
.LC57:
	.ascii	"TIM1_TRG_COM_TIM17\000"
.LC58:
	.ascii	"TIM1_CC\000"
.LC59:
	.ascii	"TIM2\000"
.LC60:
	.ascii	"PKA\000"
.LC61:
	.ascii	"I2C1_EV\000"
.LC62:
	.ascii	"I2C1_ER\000"
.LC63:
	.ascii	"I2C3_EV\000"
.LC64:
	.ascii	"I2C3_ER\000"
.LC65:
	.ascii	"SPI1\000"
.LC66:
	.ascii	"SPI2\000"
.LC67:
	.ascii	"USART1\000"
.LC68:
	.ascii	"LPUART1\000"
.LC69:
	.ascii	"SAI1\000"
.LC70:
	.ascii	"TSC\000"
.LC71:
	.ascii	"EXTI15_10\000"
.LC72:
	.ascii	"RTC_Alarm\000"
.LC73:
	.ascii	"CRS\000"
.LC74:
	.ascii	"PWR_SOTF_BLE\000"
.LC75:
	.ascii	"IPCC_C1_RX\000"
.LC76:
	.ascii	"IPCC_C1_TX\000"
.LC77:
	.ascii	"HSEM\000"
.LC78:
	.ascii	"LPTIM1\000"
.LC79:
	.ascii	"LPTIM2\000"
.LC80:
	.ascii	"LCD\000"
.LC81:
	.ascii	"QUADSPI\000"
.LC82:
	.ascii	"AES1\000"
.LC83:
	.ascii	"AES2\000"
.LC84:
	.ascii	"RNG\000"
.LC85:
	.ascii	"FPU\000"
.LC86:
	.ascii	"DMA2_Ch1\000"
.LC87:
	.ascii	"DMA2_Ch2\000"
.LC88:
	.ascii	"DMA2_Ch3\000"
.LC89:
	.ascii	"DMA2_Ch4\000"
.LC90:
	.ascii	"DMA2_Ch5\000"
.LC91:
	.ascii	"DMA2_Ch6\000"
.LC92:
	.ascii	"DMA2_Ch7\000"
.LC93:
	.ascii	"DMAMUX1_OVR\000"
	.section	.rodata.CSWTCH.78,"a"
	.align	2
	.type	CSWTCH.78, %object
	.size	CSWTCH.78, 308
CSWTCH.78:
	.word	.LC25
	.word	.LC5
	.word	.LC26
	.word	.LC22
	.word	.LC23
	.word	0
	.word	0
	.word	0
	.word	0
	.word	.LC27
	.word	.LC28
	.word	0
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.word	.LC66
	.word	.LC67
	.word	.LC68
	.word	.LC69
	.word	.LC70
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC77
	.word	.LC78
	.word	.LC79
	.word	.LC80
	.word	.LC81
	.word	.LC82
	.word	.LC83
	.word	.LC84
	.word	.LC85
	.word	.LC86
	.word	.LC87
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.word	.LC91
	.word	.LC92
	.word	.LC93
	.global	furi_hal_interrupt_irqn
	.section	.rodata.furi_hal_interrupt_irqn,"a"
	.type	furi_hal_interrupt_irqn, %object
	.size	furi_hal_interrupt_irqn, 26
furi_hal_interrupt_irqn:
	.byte	26
	.byte	27
	.byte	25
	.byte	28
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.byte	16
	.byte	17
	.byte	55
	.byte	56
	.byte	57
	.byte	58
	.byte	59
	.byte	60
	.byte	61
	.byte	5
	.byte	22
	.byte	41
	.byte	46
	.byte	47
	.byte	48
	.byte	36
	.byte	37
	.section	.bss.furi_hal_interrupt,"aw",%nobits
	.align	2
	.type	furi_hal_interrupt, %object
	.size	furi_hal_interrupt, 212
furi_hal_interrupt:
	.space	212
@ The same code is also used as:
	.global	folded_targets_f7_furi_hal_furi_hal_interrupt_c___NVIC_SystemReset
	.thumb_set	folded_targets_f7_furi_hal_furi_hal_interrupt_c___NVIC_SystemReset, __NVIC_SystemReset
	.global	furi_hal_power_reset
	.thumb_set	furi_hal_power_reset, __NVIC_SystemReset
	.global	folded_targets_f7_furi_hal_furi_hal_interrupt_c_NVIC_EncodePriority_constprop_0
	.thumb_set	folded_targets_f7_furi_hal_furi_hal_interrupt_c_NVIC_EncodePriority_constprop_0, NVIC_EncodePriority.constprop.0
