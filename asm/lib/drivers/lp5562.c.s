@ Main firmware build of lib/drivers/lp5562.c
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
	.file	"lp5562.c"
	.text
	.section	.text.lp5562_reset,"ax",%progbits
	.align	1
	.global	lp5562_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_reset, %function
lp5562_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #13
	movs	r3, #255
	movs	r1, #96
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	lp5562_reset, .-lp5562_reset
	.section	.text.lp5562_configure,"ax",%progbits
	.align	1
	.global	lp5562_configure
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_configure, %function
lp5562_configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r5, #50
	mov	r4, r0
	str	r5, [sp]
	movs	r3, #97
	movs	r2, #8
	movs	r1, #96
	bl	furi_hal_i2c_write_reg_8
	str	r5, [sp]
	movs	r3, #0
	movs	r2, #112
	movs	r1, #96
	mov	r0, r4
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	lp5562_configure, .-lp5562_configure
	.section	.text.lp5562_enable,"ax",%progbits
	.align	1
	.global	lp5562_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_enable, %function
lp5562_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #192
	movs	r1, #96
	bl	furi_hal_i2c_write_reg_8
	mov	r0, #500
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	furi_delay_us
	.size	lp5562_enable, .-lp5562_enable
	.section	.text.lp5562_set_channel_current,"ax",%progbits
	.align	1
	.global	lp5562_set_channel_current
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_set_channel_current, %function
lp5562_set_channel_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	subs	r1, r1, #1
	mov	r3, r2
	cmp	r1, #7
	bhi	.L4
	tbb	[pc, r1]
.L7:
	.byte	(.L10-.L7)/2
	.byte	(.L11-.L7)/2
	.byte	(.L4-.L7)/2
	.byte	(.L8-.L7)/2
	.byte	(.L4-.L7)/2
	.byte	(.L4-.L7)/2
	.byte	(.L4-.L7)/2
	.byte	(.L6-.L7)/2
	.p2align 1
.L10:
	movs	r2, #7
.L9:
	movs	r1, #50
	str	r1, [sp]
	movs	r1, #96
	bl	furi_hal_i2c_write_reg_8
.L4:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L8:
	movs	r2, #5
	b	.L9
.L6:
	movs	r2, #15
	b	.L9
.L11:
	movs	r2, #6
	b	.L9
	.size	lp5562_set_channel_current, .-lp5562_set_channel_current
	.section	.text.lp5562_set_channel_value,"ax",%progbits
	.align	1
	.global	lp5562_set_channel_value
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_set_channel_value, %function
lp5562_set_channel_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	subs	r1, r1, #1
	mov	r3, r2
	cmp	r1, #7
	bhi	.L13
	tbb	[pc, r1]
.L16:
	.byte	(.L19-.L16)/2
	.byte	(.L20-.L16)/2
	.byte	(.L13-.L16)/2
	.byte	(.L17-.L16)/2
	.byte	(.L13-.L16)/2
	.byte	(.L13-.L16)/2
	.byte	(.L13-.L16)/2
	.byte	(.L15-.L16)/2
	.p2align 1
.L19:
	movs	r2, #4
.L18:
	movs	r1, #50
	str	r1, [sp]
	movs	r1, #96
	bl	furi_hal_i2c_write_reg_8
.L13:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L17:
	movs	r2, #2
	b	.L18
.L15:
	movs	r2, #14
	b	.L18
.L20:
	movs	r2, #3
	b	.L18
	.size	lp5562_set_channel_value, .-lp5562_set_channel_value
	.section	.text.lp5562_get_channel_value,"ax",%progbits
	.align	1
	.global	lp5562_get_channel_value
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_get_channel_value, %function
lp5562_get_channel_value:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	subs	r1, r1, #1
	cmp	r1, #7
	bhi	.L29
	tbb	[pc, r1]
.L25:
	.byte	(.L28-.L25)/2
	.byte	(.L30-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L28:
	movs	r2, #4
.L27:
	movs	r3, #50
	str	r3, [sp]
	movs	r1, #96
	add	r3, sp, #15
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
.L23:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L26:
	movs	r2, #2
	b	.L27
.L24:
	movs	r2, #14
	b	.L27
.L30:
	movs	r2, #3
	b	.L27
.L29:
	movs	r0, #0
	b	.L23
	.size	lp5562_get_channel_value, .-lp5562_get_channel_value
	.section	.text.lp5562_set_channel_src,"ax",%progbits
	.align	1
	.global	lp5562_set_channel_src
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_set_channel_src, %function
lp5562_set_channel_src:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	movs	r3, #0
	mov	r5, r0
	mov	r4, r1
	strb	r3, [sp, #15]
	and	r6, r2, #3
.L37:
	lsls	r1, r4, #31
	bpl	.L32
	and	r4, r4, #254
	mov	r8, #4
.L33:
	movs	r7, #50
	add	r3, sp, #15
	movs	r2, #112
	movs	r1, #96
	str	r7, [sp]
	mov	r0, r5
	bl	furi_hal_i2c_read_reg_8
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	str	r7, [sp]
	movs	r2, #3
	lsl	r2, r2, r8
	bic	r3, r3, r2
	lsl	r8, r6, r8
	orr	r3, r3, r8
	uxtb	r3, r3
	movs	r2, #112
	movs	r1, #96
	mov	r0, r5
	strb	r3, [sp, #15]
	bl	furi_hal_i2c_write_reg_8
	cmp	r4, #0
	bne	.L37
.L31:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	ands	r8, r4, #2
	beq	.L34
	and	r4, r4, #253
	mov	r8, #2
	b	.L33
.L34:
	lsls	r2, r4, #29
	bpl	.L35
	and	r4, r4, #251
	b	.L33
.L35:
	lsls	r3, r4, #28
	bpl	.L31
	and	r4, r4, #247
	mov	r8, #6
	b	.L33
	.size	lp5562_set_channel_src, .-lp5562_set_channel_src
	.section	.text.lp5562_execute_program,"ax",%progbits
	.align	1
	.global	lp5562_execute_program
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_execute_program, %function
lp5562_execute_program:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subs	r5, r1, #1
	uxtb	r5, r5
	cmp	r5, #2
	sub	sp, sp, #20
	mov	r4, r0
	mov	r7, r1
	mov	r10, r2
	mov	r8, r3
	bhi	.L42
	mov	fp, #50
	movs	r2, #0
	add	r3, sp, #15
	movs	r1, #96
	str	fp, [sp]
	rsb	r6, r7, #3
	strb	r2, [sp, #14]
	strb	r2, [sp, #15]
	lsls	r6, r6, #1
	bl	furi_hal_i2c_read_reg_8
	add	r3, sp, #14
	movs	r2, #1
	movs	r1, #96
	str	fp, [sp]
	mov	r0, r4
	bl	furi_hal_i2c_read_reg_8
	uxtb	r6, r6
	movs	r3, #3
	ldrb	r2, [sp, #14]	@ zero_extendqisi2
	str	fp, [sp]
	lsls	r3, r3, r6
	mvns	r3, r3
	uxtb	r9, r3
	ands	r3, r3, r2
	movs	r2, #1
	lsl	r1, r2, r6
	orrs	r3, r3, r1
	uxtb	r3, r3
	movs	r1, #96
	mov	r0, r4
	strb	r3, [sp, #14]
	bl	furi_hal_i2c_write_reg_8
	movs	r0, #100
	bl	furi_delay_us
	sub	r3, r8, #2
	add	r1, r8, #30
.L44:
	ldrh	r2, [r3, #2]!
	.syntax unified
	rev16 r2, r2
	.thumb
	.syntax unified
	cmp	r3, r1
	strh	r2, [r3]	@ movhi
	bne	.L44
	lsls	r2, r5, #5
	mov	fp, #50
	movs	r3, #32
	adds	r2, r2, #16
	strd	r3, fp, [sp]
	and	r2, r2, #240
	mov	r3, r8
	movs	r1, #96
	mov	r0, r4
	bl	furi_hal_i2c_write_mem
	add	r3, sp, #14
	movs	r2, #1
	movs	r1, #96
	str	fp, [sp]
	mov	r0, r4
	bl	furi_hal_i2c_read_reg_8
	movs	r5, #2
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	str	fp, [sp]
	lsls	r5, r5, r6
	uxtb	r5, r5
	and	r3, r9, r3
	orrs	r3, r3, r5
	movs	r2, #1
	movs	r1, #96
	mov	r0, r4
	strb	r3, [sp, #14]
	bl	furi_hal_i2c_write_reg_8
	mov	r2, r7
	mov	r1, r10
	mov	r0, r4
	bl	lp5562_set_channel_src
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	str	fp, [sp]
	and	r9, r9, r3
	orr	r3, r5, r9
	movs	r2, #0
	movs	r1, #96
	mov	r0, r4
	strb	r3, [sp, #15]
	bl	furi_hal_i2c_write_reg_8
.L42:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	lp5562_execute_program, .-lp5562_execute_program
	.section	.text.lp5562_stop_program,"ax",%progbits
	.align	1
	.global	lp5562_stop_program
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_stop_program, %function
lp5562_stop_program:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	subs	r3, r1, #1
	cmp	r3, #2
	mov	r5, r0
	mov	r4, r1
	bhi	.L46
	movs	r3, #0
	movs	r6, #50
	rsb	r4, r4, #3
	strb	r3, [sp, #15]
	movs	r2, #1
	add	r3, sp, #15
	movs	r1, #96
	str	r6, [sp]
	lsls	r4, r4, #1
	bl	furi_hal_i2c_read_reg_8
	uxtb	r4, r4
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	str	r6, [sp]
	movs	r2, #3
	lsls	r2, r2, r4
	bic	r3, r3, r2
	movs	r1, #96
	movs	r2, #1
	mov	r0, r5
	strb	r3, [sp, #15]
	bl	furi_hal_i2c_write_reg_8
.L46:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	lp5562_stop_program, .-lp5562_stop_program
	.section	.text.lp5562_execute_ramp,"ax",%progbits
	.align	1
	.global	lp5562_execute_ramp
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_execute_ramp, %function
lp5562_execute_ramp:
	@ args = 8, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #36
	mov	r6, r0
	ldrb	r5, [sp, #64]	@ zero_extendqisi2
	cmp	r3, r5
	mov	r8, r1
	mov	r7, r2
	mov	r9, r3
	beq	.L48
	movs	r2, #0
	mov	r1, r7
	bl	lp5562_set_channel_src
	cmp	r9, r5
	ldrh	r4, [sp, #68]
	ite	cc
	subcc	r2, r5, r9
	subcs	r2, r9, r5
	uxtb	r2, r2
	lsls	r4, r4, #1
	udiv	r4, r4, r2
	uxth	r4, r4
	cmp	r4, #63
	itte	hi
	lsrhi	r4, r4, #5
	movhi	r3, #1
	movls	r3, #0
	cmp	r4, #63
	it	cs
	movcs	r4, #63
	cmp	r4, #1
	it	cc
	movcc	r4, #1
	lsls	r4, r4, #8
	cmp	r9, r5
	sxth	r4, r4
	lsr	r2, r2, #1
	lsl	r3, r3, #14
	itett	cs
	orrcs	r4, r4, r2
	orrcc	r3, r3, r2
	orrcs	r3, r3, r4
	orrcs	r3, r3, #128
	itte	cc
	orrcc	r4, r4, r3
	uxthcc	r3, r4
	uxthcs	r3, r3
	orr	r1, r9, #16384
	strh	r3, [sp, #2]	@ movhi
	ldr	r3, .L57
	strh	r1, [sp]	@ movhi
	str	r3, [sp, #4]
	movs	r2, #8
	mov	r1, r8
	mov	r0, r6
	mov	r3, sp
	bl	lp5562_execute_program
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl	lp5562_set_channel_value
.L48:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L58:
	.align	2
.L57:
	.word	-1073700735
	.size	lp5562_execute_ramp, .-lp5562_execute_ramp
	.section	.text.lp5562_execute_blink,"ax",%progbits
	.align	1
	.global	lp5562_execute_blink
	.syntax unified
	.thumb
	.thumb_func
	.type	lp5562_execute_blink, %function
lp5562_execute_blink:
	@ args = 8, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r2
	sub	sp, sp, #36
	mov	r7, r3
	mov	r5, r1
	movs	r2, #0
	mov	r1, r6
	mov	r4, r0
	bl	lp5562_set_channel_src
	lsls	r2, r7, #1
	uxth	r2, r2
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	cmp	r2, #63
	it	hi
	lsrhi	r2, r2, #5
	orr	r3, r3, #16384
	strh	r3, [sp]	@ movhi
	ite	hi
	movhi	r3, #1
	movls	r3, #0
	cmp	r2, #63
	it	cs
	movcs	r2, #63
	cmp	r2, #1
	it	cc
	movcc	r2, #1
	lsls	r3, r3, #14
	orr	r3, r3, r2, lsl #8
	strh	r3, [sp, #2]	@ movhi
	mov	r3, #16384
	strh	r3, [sp, #4]	@ movhi
	ldrh	r3, [sp, #56]
	subs	r3, r3, r7
	lsls	r3, r3, #1
	uxth	r3, r3
	cmp	r3, #63
	itte	hi
	lsrhi	r3, r3, #5
	movhi	r2, #1
	movls	r2, #0
	cmp	r3, #63
	it	cs
	movcs	r3, #63
	cmp	r3, #1
	it	cc
	movcc	r3, #1
	lsls	r2, r2, #14
	orr	r2, r2, r3, lsl #8
	movs	r3, #0
	strh	r2, [sp, #6]	@ movhi
	strh	r3, [sp, #8]	@ movhi
	mov	r2, r6
	mov	r3, sp
	mov	r1, r5
	mov	r0, r4
	bl	lp5562_execute_program
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	lp5562_execute_blink, .-lp5562_execute_blink
