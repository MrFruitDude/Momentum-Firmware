@ Main firmware build of targets/f7/furi_hal/furi_hal_cortex.c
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
	.file	"furi_hal_cortex.c"
	.text
	.section	.text.furi_hal_cortex_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_init_early, %function
furi_hal_cortex_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L2
	ldr	r3, [r2, #252]
	orr	r3, r3, #16777216
	orr	r3, r3, #65536
	str	r3, [r2, #252]
	ldr	r3, .L2+4
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	movs	r2, #0
	str	r2, [r3, #4]
	ldr	r2, .L2+8
	ldr	r3, [r2]
	orr	r3, r3, #256
	str	r3, [r2]
	bx	lr
.L3:
	.align	2
.L2:
	.word	-536810240
	.word	-536866816
	.word	1476411392
	.size	furi_hal_cortex_init_early, .-furi_hal_cortex_init_early
	.section	.text.furi_hal_cortex_delay_us,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_delay_us
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_delay_us, %function
furi_hal_cortex_delay_us:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L8
	ldr	r2, .L8+4
	ldr	r3, [r3]
	udiv	r3, r3, r2
	mov	r2, #-1
	udiv	r2, r2, r3
	cmp	r2, r0
	push	{r4, lr}
	bhi	.L5
	mov	ip, #2
	.syntax unified
	sukima48:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldr	r1, .L8+8
	ldr	r4, [r1, #4]
	muls	r3, r0, r3
.L6:
	ldr	r2, [r1, #4]
	subs	r2, r2, r4
	cmp	r2, r3
	bcc	.L6
	pop	{r4, pc}
.L9:
	.align	2
.L8:
	.word	SystemCoreClock
	.word	1000000
	.word	-536866816
	.size	furi_hal_cortex_delay_us, .-furi_hal_cortex_delay_us
	.section	.text.furi_hal_cortex_instructions_per_microsecond,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_instructions_per_microsecond
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_instructions_per_microsecond, %function
furi_hal_cortex_instructions_per_microsecond:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L11
	ldr	r0, [r3]
	ldr	r3, .L11+4
	udiv	r0, r0, r3
	bx	lr
.L12:
	.align	2
.L11:
	.word	SystemCoreClock
	.word	1000000
	.size	furi_hal_cortex_instructions_per_microsecond, .-furi_hal_cortex_instructions_per_microsecond
	.section	.text.furi_hal_cortex_timer_get,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_timer_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_timer_get, %function
furi_hal_cortex_timer_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L15
	push	{r4, lr}
	ldr	r3, [r3]
	ldr	r4, .L15+4
	udiv	r3, r3, r4
	mov	r4, #-1
	udiv	r4, r4, r3
	cmp	r4, r1
	bhi	.L14
	mov	ip, #2
	.syntax unified
	sukima111:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r4, .L15+8
	muls	r3, r1, r3
	ldr	r4, [r4, #4]
	str	r4, [r0]
	str	r3, [r0, #4]
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	SystemCoreClock
	.word	1000000
	.word	-536866816
	.size	furi_hal_cortex_timer_get, .-furi_hal_cortex_timer_get
	.section	.text.furi_hal_cortex_timer_is_expired,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_timer_is_expired
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_timer_is_expired, %function
furi_hal_cortex_timer_is_expired:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	ldr	r3, .L18
	ldr	r3, [r3, #4]
	subs	r3, r3, r0
	cmp	r3, r1
	mov	r0, r1
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
	add	sp, sp, #8
	@ sp needed
	bx	lr
.L19:
	.align	2
.L18:
	.word	-536866816
	.size	furi_hal_cortex_timer_is_expired, .-furi_hal_cortex_timer_is_expired
	.section	.text.furi_hal_cortex_timer_wait,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_timer_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_timer_wait, %function
furi_hal_cortex_timer_wait:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	mov	r1, r0
	ldr	r2, [sp, #4]
	ldr	r0, .L23
.L21:
	ldr	r3, [r0, #4]
	subs	r3, r3, r1
	cmp	r3, r2
	bcc	.L21
	add	sp, sp, #8
	@ sp needed
	bx	lr
.L24:
	.align	2
.L23:
	.word	-536866816
	.size	furi_hal_cortex_timer_wait, .-furi_hal_cortex_timer_wait
	.section	.rodata.furi_hal_cortex_comp_enable.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Invalid parameter\000"
	.section	.text.furi_hal_cortex_comp_enable,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_comp_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_comp_enable, %function
furi_hal_cortex_comp_enable:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r4, [sp, #16]	@ zero_extendqisi2
	orr	r1, r1, r4, lsl #10
	ldr	r4, .L33
	cmp	r0, #3
	bhi	.L26
	tbb	[pc, r0]
.L28:
	.byte	(.L31-.L28)/2
	.byte	(.L30-.L28)/2
	.byte	(.L29-.L28)/2
	.byte	(.L27-.L28)/2
	.p2align 1
.L31:
	str	r2, [r4, #32]
	str	r3, [r4, #36]
	str	r1, [r4, #40]
.L25:
	pop	{r3, r4, r5, pc}
.L30:
	str	r2, [r4, #48]
	str	r3, [r4, #52]
	str	r1, [r4, #56]
	b	.L25
.L29:
	str	r2, [r4, #64]
	str	r3, [r4, #68]
	str	r1, [r4, #72]
	b	.L25
.L27:
	str	r2, [r4, #80]
	str	r3, [r4, #84]
	str	r1, [r4, #88]
	b	.L25
.L26:
	ldr	ip, .L33+4
	.syntax unified
	sukima246:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	.align	2
.L33:
	.word	-536866816
	.word	.LC0
	.size	furi_hal_cortex_comp_enable, .-furi_hal_cortex_comp_enable
	.section	.text.furi_hal_cortex_comp_reset,"ax",%progbits
	.align	1
	.global	furi_hal_cortex_comp_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cortex_comp_reset, %function
furi_hal_cortex_comp_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #0
	ldr	r3, .L43
	cmp	r0, #3
	bhi	.L36
	tbb	[pc, r0]
.L38:
	.byte	(.L41-.L38)/2
	.byte	(.L40-.L38)/2
	.byte	(.L39-.L38)/2
	.byte	(.L37-.L38)/2
	.p2align 1
.L41:
	str	r2, [r3, #32]
	str	r2, [r3, #36]
	str	r2, [r3, #40]
.L35:
	pop	{r3, pc}
.L40:
	str	r2, [r3, #48]
	str	r2, [r3, #52]
	str	r2, [r3, #56]
	b	.L35
.L39:
	str	r2, [r3, #64]
	str	r2, [r3, #68]
	str	r2, [r3, #72]
	b	.L35
.L37:
	str	r2, [r3, #80]
	str	r2, [r3, #84]
	str	r2, [r3, #88]
	b	.L35
.L36:
	ldr	ip, .L43+4
	.syntax unified
	sukima303:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	.align	2
.L43:
	.word	-536866816
	.word	.LC0
	.size	furi_hal_cortex_comp_reset, .-furi_hal_cortex_comp_reset
