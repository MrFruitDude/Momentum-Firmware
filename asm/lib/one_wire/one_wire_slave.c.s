@ Main firmware build of lib/one_wire/one_wire_slave.c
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
	.file	"one_wire_slave.c"
	.text
	.section	.text.onewire_slave_wait_while_gpio_is,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_wait_while_gpio_is, %function
onewire_slave_wait_while_gpio_is:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L6
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	ldr	r8, [r7, #4]
	bl	furi_hal_cortex_instructions_per_microsecond
	ldr	r3, [r5]
	mul	r1, r6, r0
	ldr	r2, [r3]
	ldrh	r0, [r3, #4]
.L4:
	ldr	r3, [r7, #4]
	ldr	r5, [r2, #16]
	tst	r5, r0
	ite	ne
	movne	r5, #1
	moveq	r5, #0
	cmp	r5, r4
	sub	r3, r3, r8
	beq	.L2
	cmp	r1, r3
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
.L3:
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	cmp	r1, r3
	bhi	.L4
	movs	r0, #0
	b	.L3
.L7:
	.align	2
.L6:
	.word	-536866816
	.size	onewire_slave_wait_while_gpio_is, .-onewire_slave_wait_while_gpio_is
	.section	.text.onewire_slave_alloc,"ax",%progbits
	.align	1
	.global	onewire_slave_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_alloc, %function
onewire_slave_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima66:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r0, #36
	bl	malloc
	ldr	r2, .L10
	str	r2, [r0, #4]
	movs	r2, #0
	strb	r2, [r0, #8]
	str	r4, [r0]
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	onewire_slave_timings_normal
	.size	onewire_slave_alloc, .-onewire_slave_alloc
	.section	.text.onewire_slave_start,"ax",%progbits
	.align	1
	.global	onewire_slave_start
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_start, %function
onewire_slave_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima99:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	mov	r2, r0
	ldr	r1, .L14
	ldr	r0, [r0]
	bl	furi_hal_gpio_add_int_callback
	ldr	r0, [r4]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	pop	{r4, lr}
	mov	r2, r3
	movs	r1, #8
	b	furi_hal_gpio_init
.L15:
	.align	2
.L14:
	.word	onewire_slave_exti_callback
	.size	onewire_slave_start, .-onewire_slave_start
	.section	.text.onewire_slave_stop,"ax",%progbits
	.align	1
	.global	onewire_slave_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_stop, %function
onewire_slave_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima136:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r0, [r0]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	ldr	r0, [r4]
	pop	{r4, lr}
	b	furi_hal_gpio_remove_int_callback
	.size	onewire_slave_stop, .-onewire_slave_stop
	.section	.text.onewire_slave_free,"ax",%progbits
	.align	1
	.global	onewire_slave_free
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_free, %function
onewire_slave_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima165:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	bl	onewire_slave_stop
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	onewire_slave_free, .-onewire_slave_free
	.section	.text.onewire_slave_set_reset_callback,"ax",%progbits
	.align	1
	.global	onewire_slave_set_reset_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_set_reset_callback, %function
onewire_slave_set_reset_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima186:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	str	r1, [r0, #12]
	str	r2, [r0, #24]
	pop	{r3, pc}
	.size	onewire_slave_set_reset_callback, .-onewire_slave_set_reset_callback
	.section	.text.onewire_slave_set_command_callback,"ax",%progbits
	.align	1
	.global	onewire_slave_set_command_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_set_command_callback, %function
onewire_slave_set_command_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima206:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	str	r1, [r0, #16]
	str	r2, [r0, #32]
	pop	{r3, pc}
	.size	onewire_slave_set_command_callback, .-onewire_slave_set_command_callback
	.section	.text.onewire_slave_set_result_callback,"ax",%progbits
	.align	1
	.global	onewire_slave_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_set_result_callback, %function
onewire_slave_set_result_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima226:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	str	r1, [r0, #20]
	str	r2, [r0, #28]
	pop	{r3, pc}
	.size	onewire_slave_set_result_callback, .-onewire_slave_set_result_callback
	.section	.text.onewire_slave_receive_bit,"ax",%progbits
	.align	1
	.global	onewire_slave_receive_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_receive_bit, %function
onewire_slave_receive_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima247:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r5, [r0, #4]
	movs	r2, #0
	ldrh	r1, [r5, #12]
	bl	onewire_slave_wait_while_gpio_is
	cbz	r0, .L31
	movs	r2, #1
	movw	r1, #15000
	mov	r0, r4
	bl	onewire_slave_wait_while_gpio_is
	cbnz	r0, .L29
	movs	r3, #4
.L28:
	strb	r3, [r4, #8]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L31:
	movs	r3, #1
	b	.L28
.L29:
	ldrh	r1, [r5, #14]
	mov	r0, r4
	movs	r2, #0
	pop	{r3, r4, r5, lr}
	b	onewire_slave_wait_while_gpio_is
	.size	onewire_slave_receive_bit, .-onewire_slave_receive_bit
	.section	.text.onewire_slave_send_bit,"ax",%progbits
	.align	1
	.global	onewire_slave_send_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_send_bit, %function
onewire_slave_send_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima305:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r6, [r0, #4]
	movs	r2, #0
	ldrh	r1, [r6, #12]
	bl	onewire_slave_wait_while_gpio_is
	cbz	r0, .L40
	movs	r2, #1
	movw	r1, #15000
	mov	r0, r4
	bl	onewire_slave_wait_while_gpio_is
	mov	r5, r0
	cbnz	r0, .L36
	movs	r3, #4
.L35:
	strb	r3, [r4, #8]
	movs	r5, #0
.L37:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L40:
	movs	r3, #1
	b	.L35
.L36:
	cbnz	r7, .L38
	ldr	r3, [r4]
	ldrh	r0, [r6, #16]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
.L39:
	bl	furi_delay_us
	ldr	r3, [r4]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	b	.L37
.L38:
	ldrh	r0, [r6, #10]
	b	.L39
	.size	onewire_slave_send_bit, .-onewire_slave_send_bit
	.section	.text.onewire_slave_send,"ax",%progbits
	.align	1
	.global	onewire_slave_send
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_send, %function
onewire_slave_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	mov	r6, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima381:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	ldr	r3, [r0]
	ldr	r1, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r1, #24]
	adds	r5, r4, r2
.L43:
	cmp	r4, r5
	bne	.L46
	movs	r0, #1
.L44:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L46:
	ldrb	r9, [r4], #1	@ zero_extendqisi2
	mov	r8, #8
	movs	r7, #1
.L45:
	tst	r9, r7
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mov	r0, r6
	bl	onewire_slave_send_bit
	cmp	r0, #0
	beq	.L44
	lsls	r7, r7, #1
	subs	r8, r8, #1
	uxtb	r7, r7
	bne	.L45
	b	.L43
	.size	onewire_slave_send, .-onewire_slave_send
	.section	.text.onewire_slave_receive,"ax",%progbits
	.align	1
	.global	onewire_slave_receive
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_receive, %function
onewire_slave_receive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima442:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r3, [r0]
	ldr	r1, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r1, #24]
	adds	r6, r4, r2
.L53:
	cmp	r4, r6
	bne	.L58
	movs	r0, #1
.L55:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L58:
	mov	r9, #8
	movs	r7, #1
	mov	r8, #0
.L56:
	mov	r0, r5
	bl	onewire_slave_receive_bit
	cbz	r0, .L54
	orr	r8, r8, r7
.L54:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbnz	r3, .L57
	lsls	r7, r7, #1
	subs	r9, r9, #1
	uxtb	r7, r7
	bne	.L56
	strb	r8, [r4], #1
	b	.L53
.L57:
	movs	r0, #0
	b	.L55
	.size	onewire_slave_receive, .-onewire_slave_receive
	.section	.text.onewire_slave_exti_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_exti_callback, %function
onewire_slave_exti_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	push	{r4, r5, r6, r7, lr}
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	sub	sp, sp, #20
	tst	r3, r2
	ite	ne
	movne	r3, #1
	moveq	r3, #0
	strb	r3, [sp, #6]
	ldrb	r1, [sp, #6]	@ zero_extendqisi2
	ldr	r2, .L90
	ldr	r3, .L90+4
	mov	r4, r0
	cmp	r1, #0
	beq	.L64
	ldr	r5, [r3]
	ldr	r0, [r2, #4]
	subs	r5, r0, r5
	bl	furi_hal_cortex_instructions_per_microsecond
	udiv	r0, r5, r0
	sub	r3, r0, #48
	cmp	r3, #1152
	bhi	.L63
	cmp	r0, #80
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	movw	r3, #257
	add	r6, sp, #8
	strh	r3, [r4, #8]	@ movhi
	strb	r0, [r4, #10]
	mov	r0, r6
	bl	__furi_critical_enter
	ldr	r0, [r4]
	bl	furi_hal_gpio_disable_int_callback
	movs	r3, #0
	ldr	r0, [r4]
	mov	r2, r3
	movs	r1, #2
	bl	furi_hal_gpio_init
	movs	r7, #0
.L76:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L67
	ldrb	r2, [r4, #9]	@ zero_extendqisi2
	cbnz	r2, .L68
	movs	r1, #64
	mov	r0, r4
	bl	onewire_slave_wait_while_gpio_is
	strb	r0, [r4, #10]
.L69:
	ldr	r3, [r4, #12]
	ldr	r1, [r4, #24]
	ldrb	r0, [r4, #10]	@ zero_extendqisi2
	blx	r3
	cbz	r0, .L73
	ldr	r5, [r4, #4]
	movs	r2, #0
	ldrh	r1, [r5, #2]
	mov	r0, r4
	bl	onewire_slave_wait_while_gpio_is
	ldrh	r0, [r5, #4]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r0, [r5, #6]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r1, [r5, #8]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	ldrh	r3, [r5, #6]
	movs	r2, #0
	subs	r1, r1, r3
	mov	r0, r4
	bl	onewire_slave_wait_while_gpio_is
	cbz	r0, .L71
	movs	r3, #0
	strb	r3, [r4, #8]
	b	.L76
.L68:
	strb	r7, [r4, #9]
	b	.L69
.L71:
	movs	r3, #2
	strb	r3, [r4, #8]
.L73:
	movs	r3, #0
	movs	r1, #8
	ldr	r0, [r4]
	ldrb	r5, [r4, #8]	@ zero_extendqisi2
	mov	r2, r3
	bl	furi_hal_gpio_init
	ldr	r0, [r4]
	bl	furi_hal_gpio_enable_int_callback
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	cbnz	r5, .L63
	ldr	r3, [r4, #20]
	cbz	r3, .L63
	ldr	r0, [r4, #28]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	r3	@ indirect register sibling call
.L67:
	cmp	r3, #0
	bne	.L73
	movs	r2, #1
	add	r1, sp, #7
	mov	r0, r4
	bl	onewire_slave_receive
	cbnz	r0, .L74
.L75:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L76
	b	.L73
.L74:
	ldr	r3, [r4, #16]
	ldr	r1, [r4, #32]
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	blx	r3
	cmp	r0, #0
	beq	.L75
	b	.L76
.L64:
	ldr	r2, [r2, #4]
	str	r2, [r3]
.L63:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L91:
	.align	2
.L90:
	.word	-536866816
	.word	pulse_start.0
	.size	onewire_slave_exti_callback, .-onewire_slave_exti_callback
	.section	.text.onewire_slave_set_overdrive,"ax",%progbits
	.align	1
	.global	onewire_slave_set_overdrive
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_slave_set_overdrive, %function
onewire_slave_set_overdrive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L93
	mov	ip, #2
	.syntax unified
	sukima714:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	ldr	r3, .L97
	ldr	r5, .L97+4
	cmp	r1, #0
	it	ne
	movne	r5, r3
	ldr	r3, [r0, #4]
	cmp	r3, r5
	beq	.L92
	ldrh	r1, [r3, #12]
	movs	r2, #0
	bl	onewire_slave_wait_while_gpio_is
	str	r5, [r4, #4]
.L92:
	pop	{r3, r4, r5, pc}
.L98:
	.align	2
.L97:
	.word	onewire_slave_timings_overdrive
	.word	onewire_slave_timings_normal
	.size	onewire_slave_set_overdrive, .-onewire_slave_set_overdrive
	.section	.bss.pulse_start.0,"aw",%nobits
	.align	2
	.type	pulse_start.0, %object
	.size	pulse_start.0, 4
pulse_start.0:
	.space	4
	.section	.rodata.onewire_slave_timings_overdrive,"a"
	.align	1
	.type	onewire_slave_timings_overdrive, %object
	.size	onewire_slave_timings_overdrive, 18
onewire_slave_timings_overdrive:
	.short	48
	.short	80
	.short	0
	.short	8
	.short	24
	.short	6
	.short	16
	.short	2
	.short	3
	.section	.rodata.onewire_slave_timings_normal,"a"
	.align	1
	.type	onewire_slave_timings_normal, %object
	.size	onewire_slave_timings_normal, 18
onewire_slave_timings_normal:
	.short	270
	.short	1200
	.short	20
	.short	100
	.short	480
	.short	60
	.short	135
	.short	20
	.short	30
