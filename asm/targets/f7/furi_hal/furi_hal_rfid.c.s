@ Main firmware build of targets/f7/furi_hal/furi_hal_rfid.c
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
	.file	"furi_hal_rfid.c"
	.text
	.section	.text.furi_hal_rfid_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_dma_isr, %function
furi_hal_rfid_dma_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L7
	ldr	r3, [r4]
	lsls	r2, r3, #29
	bpl	.L2
	movs	r3, #4
	str	r3, [r4, #4]
	ldr	r3, .L7+4
	ldr	r3, [r3]
	movs	r0, #1
	ldr	r2, [r3]
	ldr	r1, [r3, #8]
	blx	r2
.L2:
	ldr	r3, [r4]
	lsls	r3, r3, #30
	bpl	.L1
	movs	r3, #2
	str	r3, [r4, #4]
	ldr	r3, .L7+4
	ldr	r3, [r3]
	pop	{r4, lr}
	ldr	r2, [r3]
	ldr	r1, [r3, #8]
	movs	r0, #0
	bx	r2	@ indirect register sibling call
.L1:
	pop	{r4, pc}
.L8:
	.align	2
.L7:
	.word	1073873920
	.word	furi_hal_rfid
	.size	furi_hal_rfid_dma_isr, .-furi_hal_rfid_dma_isr
	.section	.text.furi_hal_capture_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_capture_dma_isr, %function
furi_hal_capture_dma_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1073741824
	push	{r4, lr}
	ldr	r2, [r3, #16]
	lsls	r1, r2, #28
	bpl	.L10
	mvn	r2, #8
	str	r2, [r3, #16]
	ldr	r2, .L15
	ldr	r1, [r3, #60]
	ldr	r2, [r2]
	movs	r0, #1
	ldrd	r3, r2, [r2, #4]
	blx	r3
.L10:
	mov	r3, #1073741824
	ldr	r2, [r3, #16]
	lsls	r2, r2, #27
	bpl	.L9
	mvn	r2, #16
	str	r2, [r3, #16]
	ldr	r2, .L15
	movs	r0, #0
	ldr	r2, [r2]
	str	r0, [r3, #36]
	ldr	r1, [r3, #64]
	pop	{r4, lr}
	ldrd	r3, r2, [r2, #4]
	bx	r3	@ indirect register sibling call
.L9:
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	furi_hal_rfid
	.size	furi_hal_capture_dma_isr, .-furi_hal_capture_dma_isr
	.section	.text.furi_hal_rfid_pins_reset,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_pins_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_pins_reset, %function
furi_hal_rfid_pins_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L18
	bl	furi_hal_ibutton_pin_reset
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r4, .L18+4
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldr	r3, [r4]
	ldrh	r2, [r4, #4]
	str	r2, [r3, #24]
	ldr	r0, .L18+8
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	movs	r3, #0
	pop	{r4, lr}
	ldr	r0, .L18+12
	mov	r2, r3
	movs	r1, #5
	b	furi_hal_gpio_init
.L19:
	.align	2
.L18:
	.word	gpio_rfid_carrier_out
	.word	gpio_nfc_irq_rfid_pull
	.word	gpio_rfid_carrier
	.word	gpio_rfid_data_in
	.size	furi_hal_rfid_pins_reset, .-furi_hal_rfid_pins_reset
	.section	.text.furi_hal_rfid_init,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_init, %function
furi_hal_rfid_init:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L24
	ldr	r4, [r5]
	sub	sp, sp, #28
	cbz	r4, .L21
	mov	ip, #2
	.syntax unified
	sukima162:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	movs	r0, #20
	bl	malloc
	strd	r4, r4, [r0, #12]
	str	r0, [r5]
	bl	furi_hal_rfid_pins_reset
	mov	r1, r4
	movs	r2, #20
	add	r0, sp, #4
	bl	memset
	ldr	r1, .L24+4
	ldr	r0, .L24+8
	movs	r3, #4
	str	r3, [sp]
	mov	r3, #196608
	strd	r1, r3, [sp, #8]
	mov	r1, sp
	bl	LL_COMP_Init
	ldr	r2, .L24+12
	ldr	r3, [r2, #516]
	bic	r3, r3, #512
	str	r3, [r2, #516]
	ldr	r3, .L24+16
	mov	r2, #1048576
	str	r2, [r3, #12]
	ldr	r2, [r3, #4]
	orr	r2, r2, #1048576
	str	r2, [r3, #4]
	ldr	r2, [r3]
	orr	r2, r2, #1048576
	str	r2, [r3]
	ldr	r2, [r3, #132]
	bic	r2, r2, #1048576
	str	r2, [r3, #132]
	ldr	r2, [r3, #128]
	orr	r2, r2, #1048576
	str	r2, [r3, #128]
	ldr	r3, .L24+20
	ldr	r3, [r3, #12]
	ubfx	r3, r3, #8, #3
	rsb	r2, r3, #7
	cmp	r2, #4
	add	r1, r3, #4
	it	cs
	movcs	r2, #4
	cmp	r1, #6
	mov	r1, #-1
	lsl	r1, r1, r2
	mvn	r1, r1
	it	hi
	subhi	r4, r3, #3
	and	r1, r1, #5
	lsls	r1, r1, r4
	ldr	r3, .L24+24
	lsls	r1, r1, #4
	uxtb	r1, r1
	strb	r1, [r3, #790]
	mov	r2, #4194304
	str	r2, [r3]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L25:
	.align	2
.L24:
	.word	furi_hal_rfid
	.word	12582928
	.word	1073807872
	.word	1073807360
	.word	1476397056
	.word	-536810240
	.word	-536813312
	.size	furi_hal_rfid_init, .-furi_hal_rfid_init
	.section	.text.furi_hal_rfid_pin_pull_release,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_pin_pull_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_pin_pull_release, %function
furi_hal_rfid_pin_pull_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L27
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	bx	lr
.L28:
	.align	2
.L27:
	.word	gpio_nfc_irq_rfid_pull
	.size	furi_hal_rfid_pin_pull_release, .-furi_hal_rfid_pin_pull_release
	.section	.text.furi_hal_rfid_pin_pull_pulldown,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_pin_pull_pulldown
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_pin_pull_pulldown, %function
furi_hal_rfid_pin_pull_pulldown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L30
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bx	lr
.L31:
	.align	2
.L30:
	.word	gpio_nfc_irq_rfid_pull
	.size	furi_hal_rfid_pin_pull_pulldown, .-furi_hal_rfid_pin_pull_pulldown
	.section	.text.furi_hal_rfid_tim_read_continue,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_continue
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_continue, %function
furi_hal_rfid_tim_read_continue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L33
	ldr	r3, [r2, #68]
	orr	r3, r3, #32768
	str	r3, [r2, #68]
	bx	lr
.L34:
	.align	2
.L33:
	.word	1073818624
	.size	furi_hal_rfid_tim_read_continue, .-furi_hal_rfid_tim_read_continue
	.section	.text.furi_hal_rfid_tim_read_start,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_start, %function
furi_hal_rfid_tim_read_start:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	vpush.64	{d8}
	movs	r0, #36
	sub	sp, sp, #68
	vmov.f32	s17, s0
	vmov.f32	s16, s1
	ldr	r4, .L36
	bl	furi_hal_bus_enable
	bl	furi_hal_ibutton_pin_configure
	movs	r0, #0
	bl	furi_hal_ibutton_pin_write
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r0, .L36+4
	ldr	r4, .L36+8
	lsls	r3, r3, #16
	movs	r5, #1
	str	r3, [r2, #24]
	movs	r3, #0
	mov	r2, r3
	str	r5, [sp]
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L36+12
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #12
	bl	memset
	ldr	r3, .L36+16
	vldr.32	s14, [r3]	@ int
	vcvt.f32.u32	s14, s14
	add	r1, sp, #12
	vdiv.f32	s15, s14, s17
	mov	r0, r4
	vmov.f32	s14, #1.0e+0
	vsub.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #20]	@ int
	bl	LL_TIM_Init
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	movs	r2, #28
	movs	r1, #0
	add	r0, sp, #36
	bl	memset
	vldr.32	s15, [sp, #20]	@ int
	str	r5, [sp, #40]
	vcvt.f32.u32	s15, s15
	movs	r3, #96
	vmul.f32	s1, s15, s16
	add	r2, sp, #32
	vcvt.u32.f32	s1, s1
	mov	r1, r5
	mov	r0, r4
	str	r3, [sp, #32]
	vstr.32	s1, [sp, #44]	@ int
	bl	LL_TIM_OC_Init
	ldr	r3, [r4]
	orrs	r3, r3, r5
	str	r3, [r4]
	bl	furi_hal_rfid_tim_read_continue
	add	sp, sp, #68
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, pc}
.L37:
	.align	2
.L36:
	.word	gpio_nfc_irq_rfid_pull
	.word	gpio_rfid_carrier_out
	.word	1073818624
	.word	gpio_rfid_data_in
	.word	SystemCoreClock
	.size	furi_hal_rfid_tim_read_start, .-furi_hal_rfid_tim_read_start
	.section	.text.furi_hal_rfid_tim_read_pause,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_pause
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_pause, %function
furi_hal_rfid_tim_read_pause:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L39
	ldr	r3, [r2, #68]
	bic	r3, r3, #32768
	str	r3, [r2, #68]
	bx	lr
.L40:
	.align	2
.L39:
	.word	1073818624
	.size	furi_hal_rfid_tim_read_pause, .-furi_hal_rfid_tim_read_pause
	.section	.text.furi_hal_rfid_tim_read_stop,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_stop, %function
furi_hal_rfid_tim_read_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #36
	b	furi_hal_bus_disable
	.size	furi_hal_rfid_tim_read_stop, .-furi_hal_rfid_tim_read_stop
	.section	.text.furi_hal_rfid_tim_emulate_dma_start,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_emulate_dma_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_emulate_dma_start, %function
furi_hal_rfid_tim_emulate_dma_start:
	@ args = 4, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	strd	r2, r1, [sp, #8]
	ldr	r2, .L44
	ldr	r2, [r2]
	mov	r5, r0
	cbnz	r2, .L43
	mov	ip, #2
	.syntax unified
	sukima443:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	str	r3, [r2]
	ldr	r3, [sp, #104]
	str	r3, [r2, #8]
	bl	furi_hal_ibutton_pin_configure
	movs	r0, #0
	movs	r7, #1
	bl	furi_hal_ibutton_pin_write
	movs	r3, #0
	ldr	r4, .L44+4
	ldr	r0, .L44+8
	str	r7, [sp]
	mov	r2, r3
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	movs	r3, #0
	mov	r2, r3
	mov	r1, r7
	mov	r0, r4
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r0, .L44+12
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	mov	r9, #2
	movs	r3, #0
	mov	r4, #1073741824
	mov	r2, r3
	movs	r1, #3
	str	r9, [sp]
	movs	r6, #0
	bl	furi_hal_gpio_init_ex
	movs	r0, #24
	bl	furi_hal_bus_enable
	str	r6, [r4, #40]
	ldr	r3, [r4]
	bic	r3, r3, #112
	str	r3, [r4]
	str	r7, [r4, #44]
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	str	r6, [r4, #48]
	ldr	r3, [r4]
	bic	r3, r3, #768
	str	r3, [r4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #81920
	bic	r3, r3, #7
	orr	r3, r3, #16384
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	bic	r3, r3, #48896
	orr	r3, r3, #32768
	str	r3, [r4, #8]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #28
	bl	memset
	movs	r3, #96
	add	r2, sp, #20
	mov	r1, #256
	mov	r0, r4
	strd	r3, r7, [sp, #20]
	str	r7, [sp, #32]
	bl	LL_TIM_OC_Init
	ldr	r3, [r4, #20]
	orrs	r3, r3, r7
	str	r3, [r4, #20]
	ldr	r3, [r4, #32]
	bic	r3, r3, #512
	str	r3, [r4, #32]
	ldr	r3, [r4, #12]
	orr	r3, r3, #256
	str	r3, [r4, #12]
	mov	r1, r6
	movs	r2, #28
	add	r0, sp, #36
	bl	memset
	ldr	r3, .L44+16
	mov	r8, #32
	strd	r3, r5, [sp, #20]
	movs	r3, #16
	ldr	r5, .L44+20
	strd	r3, r8, [sp, #28]
	mov	r3, #2048
	str	r3, [sp, #48]
	ldr	r3, [sp, #8]
	mov	fp, #128
	mov	r10, #512
	add	r2, sp, #20
	mov	r1, r7
	mov	r0, r5
	strd	r3, r8, [sp, #52]
	strd	fp, r10, [sp, #40]
	bl	LL_DMA_Init
	ldr	r2, [r5, #8]
	ldr	r3, [sp, #12]
	orrs	r2, r2, r7
	str	r2, [r5, #8]
	str	r3, [sp, #24]
	movs	r3, #16
	strd	r3, r8, [sp, #28]
	mov	r3, #2048
	str	r3, [sp, #48]
	ldr	r2, .L44+24
	ldr	r3, [sp, #8]
	str	r2, [sp, #20]
	mov	r1, r9
	add	r2, sp, #20
	mov	r0, r5
	strd	r3, r8, [sp, #52]
	strd	r6, fp, [sp, #36]
	str	r10, [sp, #44]
	str	r6, [sp, #60]
	bl	LL_DMA_Init
	ldr	r3, [r5, #28]
	ldr	r1, .L44+28
	orrs	r3, r3, r7
	str	r3, [r5, #28]
	mov	r2, r6
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r5, #8]
	orr	r3, r3, r9
	str	r3, [r5, #8]
	ldr	r3, [r5, #8]
	orr	r3, r3, #4
	str	r3, [r5, #8]
	ldr	r3, [r4, #68]
	orr	r3, r3, #32768
	str	r3, [r4, #68]
	str	r6, [r4, #36]
	ldr	r3, [r4]
	orrs	r3, r3, r7
	str	r3, [r4]
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L45:
	.align	2
.L44:
	.word	furi_hal_rfid
	.word	gpio_rfid_carrier_out
	.word	gpio_nfc_irq_rfid_pull
	.word	gpio_rfid_carrier
	.word	1073741868
	.word	1073873920
	.word	1073741884
	.word	furi_hal_rfid_dma_isr
	.size	furi_hal_rfid_tim_emulate_dma_start, .-furi_hal_rfid_tim_emulate_dma_start
	.section	.text.furi_hal_rfid_tim_emulate_dma_stop,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_emulate_dma_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_emulate_dma_stop, %function
furi_hal_rfid_tim_emulate_dma_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1073741824
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r2, [r3]
	ldr	r4, .L47
	bic	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3, #68]
	bic	r2, r2, #32768
	str	r2, [r3, #68]
	movs	r2, #0
	mov	r1, r2
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4, #8]
	bic	r3, r3, #2
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	mov	r5, sp
	bic	r3, r3, #4
	str	r3, [r4, #8]
	mov	r0, r5
	bl	__furi_critical_enter
	movs	r1, #1
	mov	r0, r4
	bl	LL_DMA_DeInit
	movs	r1, #2
	mov	r0, r4
	bl	LL_DMA_DeInit
	movs	r0, #24
	bl	furi_hal_bus_disable
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L48:
	.align	2
.L47:
	.word	1073873920
	.size	furi_hal_rfid_tim_emulate_dma_stop, .-furi_hal_rfid_tim_emulate_dma_stop
	.section	.text.furi_hal_rfid_set_read_period,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_set_read_period
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_set_read_period, %function
furi_hal_rfid_set_read_period:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L50
	str	r0, [r3, #44]
	bx	lr
.L51:
	.align	2
.L50:
	.word	1073818624
	.size	furi_hal_rfid_set_read_period, .-furi_hal_rfid_set_read_period
	.section	.text.furi_hal_rfid_set_read_pulse,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_set_read_pulse
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_set_read_pulse, %function
furi_hal_rfid_set_read_pulse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L53
	str	r0, [r3, #52]
	bx	lr
.L54:
	.align	2
.L53:
	.word	1073818624
	.size	furi_hal_rfid_set_read_pulse, .-furi_hal_rfid_set_read_pulse
	.section	.text.furi_hal_rfid_comp_start,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_comp_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_comp_start, %function
furi_hal_rfid_comp_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L56
	ldr	r3, [r2, #512]
	orr	r3, r3, #1
	str	r3, [r2, #512]
	bx	lr
.L57:
	.align	2
.L56:
	.word	1073807360
	.size	furi_hal_rfid_comp_start, .-furi_hal_rfid_comp_start
	.section	.text.furi_hal_rfid_tim_read_capture_start,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_capture_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_capture_start, %function
furi_hal_rfid_tim_read_capture_start:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L60
	ldr	r3, [r3]
	sub	sp, sp, #24
	cbnz	r3, .L59
	mov	ip, #2
	.syntax unified
	sukima720:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	strd	r0, r1, [r3, #4]
	movs	r0, #24
	bl	furi_hal_bus_enable
	movs	r2, #18
	movs	r1, #0
	add	r0, sp, #6
	mov	r4, #1073741824
	bl	memset
	movs	r3, #63
	strh	r3, [sp, #4]	@ movhi
	add	r1, sp, #4
	mov	r3, #-1
	mov	r0, #1073741824
	str	r3, [sp, #12]
	bl	LL_TIM_Init
	ldr	r3, [r4, #8]
	ldr	r1, .L60+4
	bic	r3, r3, #81920
	bic	r3, r3, #7
	str	r3, [r4, #8]
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #3145728
	bic	r3, r3, #112
	orr	r3, r3, #96
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	bic	r3, r3, #65536
	bic	r3, r3, #7
	str	r3, [r4, #8]
	ldr	r3, [r4, #4]
	bic	r3, r3, #112
	str	r3, [r4, #4]
	ldr	r3, [r4, #8]
	orr	r3, r3, #128
	str	r3, [r4, #8]
	ldr	r3, [r4, #12]
	bic	r3, r3, #16384
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #64
	str	r3, [r4, #12]
	ldr	r3, [r4, #80]
	bic	r3, r3, #15
	orr	r3, r3, #4
	str	r3, [r4, #80]
	ldr	r3, [r4, #28]
	bic	r3, r3, #3
	orr	r3, r3, #2
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	bic	r3, r3, #12
	str	r3, [r4, #28]
	ldr	r3, [r4, #32]
	bic	r3, r3, #2560
	orr	r3, r3, #512
	str	r3, [r4, #32]
	ldr	r3, [r4, #28]
	bic	r3, r3, #240
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	bic	r3, r3, #768
	orr	r3, r3, #256
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	bic	r3, r3, #3072
	str	r3, [r4, #28]
	ldr	r3, [r4, #32]
	bic	r3, r3, #40960
	str	r3, [r4, #32]
	ldr	r3, [r4, #28]
	bic	r3, r3, #61440
	str	r3, [r4, #28]
	movs	r2, #0
	movs	r0, #3
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4, #12]
	orr	r3, r3, #8
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	orr	r3, r3, #16
	str	r3, [r4, #12]
	ldr	r3, [r4, #32]
	orr	r3, r3, #256
	str	r3, [r4, #32]
	ldr	r3, [r4, #32]
	orr	r3, r3, #4096
	str	r3, [r4, #32]
	movs	r3, #0
	str	r3, [r4, #36]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	bl	furi_hal_rfid_comp_start
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L61:
	.align	2
.L60:
	.word	furi_hal_rfid
	.word	furi_hal_capture_dma_isr
	.size	furi_hal_rfid_tim_read_capture_start, .-furi_hal_rfid_tim_read_capture_start
	.section	.text.furi_hal_rfid_comp_stop,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_comp_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_comp_stop, %function
furi_hal_rfid_comp_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L63
	ldr	r3, [r2, #512]
	bic	r3, r3, #1
	str	r3, [r2, #512]
	bx	lr
.L64:
	.align	2
.L63:
	.word	1073807360
	.size	furi_hal_rfid_comp_stop, .-furi_hal_rfid_comp_stop
	.section	.text.furi_hal_rfid_tim_read_capture_stop,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_tim_read_capture_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_tim_read_capture_stop, %function
furi_hal_rfid_tim_read_capture_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rfid_comp_stop
	movs	r2, #0
	movs	r0, #3
	mov	r1, r2
	bl	furi_hal_interrupt_set_isr
	pop	{r3, lr}
	movs	r0, #24
	b	furi_hal_bus_disable
	.size	furi_hal_rfid_tim_read_capture_stop, .-furi_hal_rfid_tim_read_capture_stop
	.section	.text.furi_hal_rfid_comp_set_callback,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_comp_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_comp_set_callback, %function
furi_hal_rfid_comp_set_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, sp
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	__furi_critical_enter
	ldr	r3, .L67
	str	r6, [r3]
	ldr	r3, .L67+4
	str	r5, [r3]
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldm	r4, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	__furi_critical_exit
.L68:
	.align	2
.L67:
	.word	furi_hal_rfid_comp_callback
	.word	furi_hal_rfid_comp_callback_context
	.size	furi_hal_rfid_comp_set_callback, .-furi_hal_rfid_comp_set_callback
	.section	.text.COMP_IRQHandler,"ax",%progbits
	.align	1
	.global	COMP_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	COMP_IRQHandler, %function
COMP_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L75
	ldr	r2, [r3, #12]
	lsls	r2, r2, #11
	itt	mi
	movmi	r2, #1048576
	strmi	r2, [r3, #12]
	ldr	r3, .L75+4
	ldr	r3, [r3]
	cbz	r3, .L69
	ldr	r2, .L75+8
	ldr	r0, [r2, #512]
	ldr	r2, .L75+12
	mvn	r0, r0, lsr #30
	ldr	r1, [r2]
	and	r0, r0, #1
	bx	r3	@ indirect register sibling call
.L69:
	bx	lr
.L76:
	.align	2
.L75:
	.word	1476397056
	.word	furi_hal_rfid_comp_callback
	.word	1073807360
	.word	furi_hal_rfid_comp_callback_context
	.size	COMP_IRQHandler, .-COMP_IRQHandler
	.section	.text.furi_hal_rfid_field_detect_start,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_field_detect_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_field_detect_start, %function
furi_hal_rfid_field_detect_start:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #44
	bl	furi_hal_ibutton_pin_configure
	ldr	r4, .L78
	ldr	r6, .L78+4
	movs	r0, #0
	bl	furi_hal_ibutton_pin_write
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r4, .L78+8
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r0, .L78+12
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r3, #2
	str	r3, [sp]
	movs	r3, #0
	mov	r4, #1073741824
	mov	r2, r3
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	movs	r5, #0
	movs	r0, #24
	bl	furi_hal_bus_enable
	str	r5, [r4, #40]
	ldr	r3, [r4]
	bic	r3, r3, #112
	str	r3, [r4]
	mov	r3, #-1
	str	r3, [r4, #44]
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	str	r5, [r4, #48]
	ldr	r3, [r4]
	bic	r3, r3, #768
	str	r3, [r4]
	ldr	r3, [r4, #8]
	ands	r3, r3, r6
	orr	r3, r3, #16384
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	bic	r3, r3, #48896
	orr	r3, r3, #32768
	str	r3, [r4, #8]
	mov	r1, r5
	movs	r2, #24
	add	r0, sp, #16
	bl	memset
	movs	r3, #1
	movs	r2, #96
	strd	r2, r3, [sp, #8]
	mov	r1, #256
	add	r2, sp, #8
	mov	r0, r4
	str	r3, [sp, #20]
	bl	LL_TIM_OC_Init
	ldr	r3, [r4, #20]
	orr	r3, r3, #1
	str	r3, [r4, #20]
	ldr	r3, [r4, #32]
	bic	r3, r3, #512
	str	r3, [r4, #32]
	ldr	r3, [r4, #12]
	orr	r3, r3, #256
	str	r3, [r4, #12]
	movs	r0, #36
	bl	furi_hal_bus_enable
	ldr	r3, .L78+16
	ldr	lr, .L78+36
	ldr	ip, .L78+40
	ldr	r0, .L78+20
	movw	r2, #63999
	str	r2, [r3, #40]
	ldr	r2, [r3]
	bic	r2, r2, #112
	str	r2, [r3]
	movs	r2, #99
	str	r2, [r3, #44]
	ldr	r2, [r3]
	bic	r2, r2, #768
	str	r2, [r3]
	ldr	r2, [r3, #8]
	ands	r2, r2, r6
	str	r2, [r3, #8]
	ldr	r2, [r3]
	ldr	r6, .L78+24
	bic	r2, r2, #128
	str	r2, [r3]
	ldr	r2, [r3, #12]
	orr	r2, r2, #256
	str	r2, [r3, #12]
	ldr	r2, [r3, #20]
	orr	r2, r2, #1
	str	r2, [r3, #20]
	ldr	r2, .L78+28
	ldr	r7, [r2]
	ldr	r2, .L78+32
	add	r1, r7, #12
	str	r1, [r2, #20]
	str	lr, [r2, #16]
	ldr	r1, [r2, #8]
	and	r1, r1, ip
	orr	r1, r1, #6688
	str	r1, [r2, #8]
	ldr	r1, [r2, #12]
	ands	r1, r1, r6
	orr	r1, r1, #1
	str	r1, [r2, #12]
	ldr	r1, [r0, #2076]
	bic	r1, r1, #63
	orr	r1, r1, #25
	str	r1, [r0, #2076]
	ldr	r1, [r2, #8]
	adds	r7, r7, #16
	orr	r1, r1, #1
	str	r1, [r2, #8]
	str	r7, [r2, #40]
	str	lr, [r2, #36]
	ldr	r1, [r2, #28]
	and	r1, r1, ip
	orr	r1, r1, #2608
	str	r1, [r2, #28]
	ldr	r1, [r2, #32]
	ands	r1, r1, r6
	orr	r1, r1, #1
	str	r1, [r2, #32]
	ldr	r1, [r0, #2080]
	bic	r1, r1, #63
	orr	r1, r1, #25
	str	r1, [r0, #2080]
	ldr	r1, [r2, #28]
	orr	r1, r1, #1
	str	r1, [r2, #28]
	ldr	r2, [r4, #68]
	orr	r2, r2, #32768
	str	r2, [r4, #68]
	str	r5, [r4, #36]
	ldr	r2, [r4]
	orr	r2, r2, #1
	str	r2, [r4]
	str	r5, [r3, #36]
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3, #12]
	orr	r2, r2, #1
	str	r2, [r3, #12]
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L79:
	.align	2
.L78:
	.word	gpio_nfc_irq_rfid_pull
	.word	-81928
	.word	gpio_rfid_carrier_out
	.word	gpio_rfid_carrier
	.word	1073818624
	.word	1073872896
	.word	-65536
	.word	furi_hal_rfid
	.word	1073873920
	.word	1073741860
	.word	-32753
	.size	furi_hal_rfid_field_detect_start, .-furi_hal_rfid_field_detect_start
	.section	.text.furi_hal_rfid_field_detect_stop,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_field_detect_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_field_detect_stop, %function
furi_hal_rfid_field_detect_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1073741824
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r2, [r3]
	ldr	r5, .L81
	bic	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3, #68]
	bic	r2, r2, #32768
	str	r2, [r3, #68]
	ldr	r2, .L81+4
	ldr	r3, [r2]
	mov	r4, sp
	bic	r3, r3, #1
	str	r3, [r2]
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r1, #1
	mov	r0, r5
	bl	LL_DMA_DeInit
	movs	r1, #2
	mov	r0, r5
	bl	LL_DMA_DeInit
	movs	r0, #24
	bl	furi_hal_bus_disable
	movs	r0, #36
	bl	furi_hal_bus_disable
	bl	furi_hal_rfid_pins_reset
	ldm	r4, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L82:
	.align	2
.L81:
	.word	1073873920
	.word	1073818624
	.size	furi_hal_rfid_field_detect_stop, .-furi_hal_rfid_field_detect_stop
	.section	.text.furi_hal_rfid_field_is_present,"ax",%progbits
	.align	1
	.global	furi_hal_rfid_field_is_present
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rfid_field_is_present, %function
furi_hal_rfid_field_is_present:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L84
	mov	ip, #2
	.syntax unified
	sukima1194:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldr	r3, .L85
	ldr	r3, [r3]
	ldr	r3, [r3, #12]
	movs	r2, #10
	muls	r3, r2, r3
	str	r3, [r0]
	ldr	r0, .L85+4
	sub	r3, r3, #79872
	subs	r3, r3, #128
	cmp	r3, r0
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r3, pc}
.L86:
	.align	2
.L85:
	.word	furi_hal_rfid
	.word	120000
	.size	furi_hal_rfid_field_is_present, .-furi_hal_rfid_field_is_present
	.global	furi_hal_rfid_comp_callback_context
	.section	.bss.furi_hal_rfid_comp_callback_context,"aw",%nobits
	.align	2
	.type	furi_hal_rfid_comp_callback_context, %object
	.size	furi_hal_rfid_comp_callback_context, 4
furi_hal_rfid_comp_callback_context:
	.space	4
	.global	furi_hal_rfid_comp_callback
	.section	.bss.furi_hal_rfid_comp_callback,"aw",%nobits
	.align	2
	.type	furi_hal_rfid_comp_callback, %object
	.size	furi_hal_rfid_comp_callback, 4
furi_hal_rfid_comp_callback:
	.space	4
	.global	furi_hal_rfid
	.section	.bss.furi_hal_rfid,"aw",%nobits
	.align	2
	.type	furi_hal_rfid, %object
	.size	furi_hal_rfid, 4
furi_hal_rfid:
	.space	4
