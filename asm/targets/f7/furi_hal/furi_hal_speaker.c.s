@ Main firmware build of targets/f7/furi_hal/furi_hal_speaker.c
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
	.file	"furi_hal_speaker.c"
	.text
	.section	.text.furi_hal_speaker_calculate_compare,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_calculate_compare, %function
furi_hal_speaker_calculate_compare:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	bmi	.L3
	vmov.f32	s15, #1.0e+0
	vcmp.f32	s0, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s0, s15
.L2:
	ldr	r3, .L5
	vmul.f32	s14, s0, s0
	vldr.32	s15, [r3, #44]	@ int
	vmul.f32	s14, s14, s0
	vcvt.f32.u32	s15, s15
	vmul.f32	s15, s15, s14
	vmov.f32	s14, #5.0e-1
	vmul.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vmov	r0, s15	@ int
	cmp	r0, #1
	it	cc
	movcc	r0, #1
	bx	lr
.L3:
	vldr.32	s0, .L5+4
	b	.L2
.L6:
	.align	2
.L5:
	.word	1073824768
	.word	0
	.size	furi_hal_speaker_calculate_compare, .-furi_hal_speaker_calculate_compare
	.section	.rodata.furi_hal_speaker_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalSpeaker\000"
	.section	.text.furi_hal_speaker_init,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_init, %function
furi_hal_speaker_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L8
	ldr	r2, .L8+4
	str	r0, [r3]
	ldr	r1, .L8+8
	pop	{r3, lr}
	movs	r0, #4
	b	furi_log_print_format
.L9:
	.align	2
.L8:
	.word	furi_hal_speaker_mutex
	.word	.LC0
	.word	.LC1
	.size	furi_hal_speaker_init, .-furi_hal_speaker_init
	.section	.text.furi_hal_speaker_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_deinit, %function
furi_hal_speaker_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L12
	ldr	r0, [r4]
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima84:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	bl	furi_mutex_free
	movs	r3, #0
	str	r3, [r4]
	pop	{r4, pc}
.L13:
	.align	2
.L12:
	.word	furi_hal_speaker_mutex
	.size	furi_hal_speaker_deinit, .-furi_hal_speaker_deinit
	.section	.text.furi_hal_speaker_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_acquire, %function
furi_hal_speaker_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r1, r0
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L15
	mov	ip, #2
	.syntax unified
	sukima113:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	ldr	r3, .L18
	ldr	r0, [r3]
	bl	furi_mutex_acquire
	mov	r5, r0
	cbnz	r0, .L17
	bl	furi_hal_power_insomnia_enter
	movs	r0, #39
	bl	furi_hal_bus_enable
	movs	r3, #14
	ldr	r0, .L18+4
	str	r3, [sp]
	mov	r2, r5
	mov	r3, r5
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	movs	r0, #1
.L16:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L17:
	mov	r0, r4
	b	.L16
.L19:
	.align	2
.L18:
	.word	furi_hal_speaker_mutex
	.word	gpio_speaker
	.size	furi_hal_speaker_acquire, .-furi_hal_speaker_acquire
	.section	.text.furi_hal_speaker_is_mine,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_is_mine
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_is_mine, %function
furi_hal_speaker_is_mine:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L22
	ldr	r3, .L23
	ldr	r0, [r3]
	bl	furi_mutex_get_owner
	mov	r4, r0
	bl	furi_thread_get_current_id
	subs	r3, r4, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L21:
	pop	{r4, pc}
.L22:
	movs	r0, #1
	b	.L21
.L24:
	.align	2
.L23:
	.word	furi_hal_speaker_mutex
	.size	furi_hal_speaker_is_mine, .-furi_hal_speaker_is_mine
	.section	.text.furi_hal_speaker_stop,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_stop, %function
furi_hal_speaker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_speaker_is_mine
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima208:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r3, .L27
	ldr	r2, [r3, #68]
	bic	r2, r2, #32768
	str	r2, [r3, #68]
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	pop	{r3, pc}
.L28:
	.align	2
.L27:
	.word	1073824768
	.size	furi_hal_speaker_stop, .-furi_hal_speaker_stop
	.section	.text.furi_hal_speaker_release,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_release, %function
furi_hal_speaker_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L30
.L34:
	mov	ip, #2
	.syntax unified
	sukima241:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	bl	furi_hal_speaker_is_mine
	cmp	r0, #0
	beq	.L34
	bl	furi_hal_speaker_stop
	mov	r3, r4
	movs	r2, #2
	movs	r1, #5
	ldr	r0, .L35
	bl	furi_hal_gpio_init
	movs	r0, #39
	bl	furi_hal_bus_disable
	bl	furi_hal_power_insomnia_exit
	ldr	r3, .L35+4
	ldr	r0, [r3]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L34
	pop	{r4, pc}
.L36:
	.align	2
.L35:
	.word	gpio_speaker
	.word	furi_hal_speaker_mutex
	.size	furi_hal_speaker_release, .-furi_hal_speaker_release
	.section	.text.furi_hal_speaker_start,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_start, %function
furi_hal_speaker_start:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	vpush.64	{d8}
	sub	sp, sp, #56
	vmov.f32	s17, s0
	vmov.f32	s16, s1
	bl	furi_hal_speaker_is_mine
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	vcmpe.f32	s16, #0
	vmrs	APSR_nzcv, FPSCR
	bhi	.L42
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, lr}
	b	furi_hal_speaker_stop
.L42:
	movs	r2, #18
	movs	r1, #0
	add	r0, sp, #6
	bl	memset
	movw	r3, #499
	strh	r3, [sp, #4]	@ movhi
	ldr	r3, .L43
	ldr	r4, .L43+4
	ldr	r3, [r3]
	mov	r2, #500
	udiv	r3, r3, r2
	vmov	s15, r3	@ int
	vcvt.f32.s32	s14, s15
	movw	r3, #65535
	vdiv.f32	s15, s14, s17
	add	r1, sp, #4
	mov	r0, r4
	vmov.f32	s14, #1.0e+0
	vsub.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vmov	r2, s15	@ int
	cmp	r2, r3
	it	cs
	movcs	r2, r3
	cmp	r2, #2
	mov	r3, r2
	it	cc
	movcc	r3, #2
	str	r3, [sp, #12]
	bl	LL_TIM_Init
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #32
	bl	memset
	movs	r3, #96
	movs	r1, #1
	vmov.f32	s0, s16
	strd	r3, r1, [sp, #24]
	bl	furi_hal_speaker_calculate_compare
	add	r2, sp, #24
	str	r0, [sp, #36]
	mov	r0, r4
	bl	LL_TIM_OC_Init
	ldr	r3, [r4, #68]
	orr	r3, r3, #32768
	str	r3, [r4, #68]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, pc}
.L44:
	.align	2
.L43:
	.word	SystemCoreClock
	.word	1073824768
	.size	furi_hal_speaker_start, .-furi_hal_speaker_start
	.section	.text.furi_hal_speaker_set_volume,"ax",%progbits
	.align	1
	.global	furi_hal_speaker_set_volume
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_speaker_set_volume, %function
furi_hal_speaker_set_volume:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vpush.64	{d8}
	vmov.f32	s16, s0
	bl	furi_hal_speaker_is_mine
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima392:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	vcmpe.f32	s16, #0
	vmrs	APSR_nzcv, FPSCR
	bhi	.L50
	vldm	sp!, {d8}
	pop	{r3, lr}
	b	furi_hal_speaker_stop
.L50:
	vmov.f32	s0, s16
	bl	furi_hal_speaker_calculate_compare
	vldm	sp!, {d8}
	ldr	r3, .L51
	str	r0, [r3, #52]
	pop	{r3, pc}
.L52:
	.align	2
.L51:
	.word	1073824768
	.size	furi_hal_speaker_set_volume, .-furi_hal_speaker_set_volume
	.section	.bss.furi_hal_speaker_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_speaker_mutex, %object
	.size	furi_hal_speaker_mutex, 4
furi_hal_speaker_mutex:
	.space	4
