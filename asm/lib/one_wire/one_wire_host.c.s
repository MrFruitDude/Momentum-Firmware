@ Main firmware build of lib/one_wire/one_wire_host.c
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
	.file	"one_wire_host.c"
	.text
	.section	.text.onewire_host_read.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_read.part.0, %function
onewire_host_read.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	onewire_host_read.part.0, .-onewire_host_read.part.0
	.thumb_set onewire_host_set_overdrive.part.0,onewire_host_read.part.0
	.thumb_set onewire_host_reset_search.part.0,onewire_host_read.part.0
	.thumb_set onewire_host_stop.part.0,onewire_host_read.part.0
	.thumb_set onewire_host_write.part.0,onewire_host_read.part.0
	.section	.text.onewire_host_reset,"ax",%progbits
	.align	1
	.global	onewire_host_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_reset, %function
onewire_host_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L3
	mov	ip, #2
	.syntax unified
	sukima21:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ldrd	r3, r6, [r0]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	movs	r4, #125
.L5:
	subs	r4, r4, #1
	ands	r4, r4, #255
	beq	.L4
	movs	r0, #2
	bl	furi_delay_us
	ldr	r3, [r5]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	beq	.L5
	ldrh	r0, [r6, #12]
	bl	furi_delay_us
	ldr	r3, [r5]
	ldrh	r0, [r6, #14]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bl	furi_delay_us
	ldr	r3, [r5]
	ldrh	r0, [r6, #16]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	bl	furi_delay_us
	ldr	r3, [r5]
	ldrh	r0, [r6, #18]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ite	eq
	moveq	r4, #1
	movne	r4, #0
	bl	furi_delay_us
.L4:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	onewire_host_reset, .-onewire_host_reset
	.section	.text.onewire_host_read_bit,"ax",%progbits
	.align	1
	.global	onewire_host_read_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_read_bit, %function
onewire_host_read_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L10
	mov	ip, #2
	.syntax unified
	sukima96:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldrd	r3, r5, [r0]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldrh	r0, [r5]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r0, [r5, #8]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r0, [r5, #10]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ite	ne
	movne	r4, #1
	moveq	r4, #0
	bl	furi_delay_us
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	onewire_host_read_bit, .-onewire_host_read_bit
	.section	.text.onewire_host_read,"ax",%progbits
	.align	1
	.global	onewire_host_read
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_read, %function
onewire_host_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L14
	bl	onewire_host_read.part.0
.L14:
	movs	r7, #8
	movs	r4, #1
	movs	r6, #0
.L12:
	mov	r0, r5
	bl	onewire_host_read_bit
	cbz	r0, .L13
	orrs	r6, r6, r4
.L13:
	lsls	r4, r4, #1
	subs	r7, r7, #1
	uxtb	r4, r4
	bne	.L12
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
	.size	onewire_host_read, .-onewire_host_read
	.section	.text.onewire_host_read_bytes,"ax",%progbits
	.align	1
	.global	onewire_host_read_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_read_bytes, %function
onewire_host_read_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	cbnz	r0, .L20
.L21:
	mov	ip, #2
	.syntax unified
	sukima186:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	cmp	r1, #0
	beq	.L21
	adds	r5, r1, r2
.L22:
	cmp	r4, r5
	bne	.L23
	pop	{r4, r5, r6, pc}
.L23:
	mov	r0, r6
	bl	onewire_host_read
	strb	r0, [r4], #1
	b	.L22
	.size	onewire_host_read_bytes, .-onewire_host_read_bytes
	.section	.text.onewire_host_write_bit,"ax",%progbits
	.align	1
	.global	onewire_host_write_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_write_bit, %function
onewire_host_write_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima222:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldrd	r3, r5, [r0]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	cbz	r1, .L26
	ldrh	r0, [r5]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r0, [r5, #2]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
.L27:
	pop	{r3, r4, r5, lr}
	b	furi_delay_us
.L26:
	ldrh	r0, [r5, #4]
	bl	furi_delay_us
	ldr	r3, [r4]
	ldrh	r0, [r5, #6]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	b	.L27
	.size	onewire_host_write_bit, .-onewire_host_write_bit
	.section	.text.onewire_host_write,"ax",%progbits
	.align	1
	.global	onewire_host_write
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_write, %function
onewire_host_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L30
	bl	onewire_host_write.part.0
.L30:
	movs	r6, #8
	movs	r4, #1
.L29:
	tst	r7, r4
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mov	r0, r5
	bl	onewire_host_write_bit
	lsls	r4, r4, #1
	subs	r6, r6, #1
	uxtb	r4, r4
	bne	.L29
	pop	{r3, r4, r5, r6, r7, pc}
	.size	onewire_host_write, .-onewire_host_write
	.section	.text.onewire_host_write_bytes,"ax",%progbits
	.align	1
	.global	onewire_host_write_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_write_bytes, %function
onewire_host_write_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	cbnz	r0, .L33
.L34:
	mov	ip, #2
	.syntax unified
	sukima313:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #0
	beq	.L34
	adds	r5, r1, r2
.L35:
	cmp	r4, r5
	bne	.L36
	pop	{r4, r5, r6, pc}
.L36:
	ldrb	r1, [r4], #1	@ zero_extendqisi2
	mov	r0, r6
	bl	onewire_host_write
	b	.L35
	.size	onewire_host_write_bytes, .-onewire_host_write_bytes
	.section	.text.onewire_host_start,"ax",%progbits
	.align	1
	.global	onewire_host_start
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_start, %function
onewire_host_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima348:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r0, [r0]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	pop	{r4, lr}
	mov	r2, r3
	movs	r1, #2
	b	furi_hal_gpio_init
	.size	onewire_host_start, .-onewire_host_start
	.section	.text.onewire_host_stop,"ax",%progbits
	.align	1
	.global	onewire_host_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_stop, %function
onewire_host_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L40
	bl	onewire_host_stop.part.0
.L40:
	ldr	r0, [r0]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	pop	{r4, lr}
	mov	r2, r3
	movs	r1, #5
	b	furi_hal_gpio_init
	.size	onewire_host_stop, .-onewire_host_stop
	.section	.text.onewire_host_free,"ax",%progbits
	.align	1
	.global	onewire_host_free
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_free, %function
onewire_host_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima399:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	bl	onewire_host_stop
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	onewire_host_free, .-onewire_host_free
	.section	.text.onewire_host_reset_search,"ax",%progbits
	.align	1
	.global	onewire_host_reset_search
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_reset_search, %function
onewire_host_reset_search:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L44
	bl	onewire_host_reset_search.part.0
.L44:
	movs	r3, #0
	str	r3, [r0, #8]	@ unaligned
	strb	r3, [r0, #15]
	strh	r3, [r0, #16]	@ movhi
	strb	r3, [r0, #18]
	str	r3, [r0, #11]	@ unaligned
	pop	{r3, pc}
	.size	onewire_host_reset_search, .-onewire_host_reset_search
	.section	.text.onewire_host_target_search,"ax",%progbits
	.align	1
	.global	onewire_host_target_search
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_target_search, %function
onewire_host_target_search:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima443:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	movs	r3, #0
	movs	r2, #64
	strb	r1, [r0, #8]
	strb	r3, [r0, #9]
	strh	r3, [r0, #10]	@ movhi
	str	r3, [r0, #12]
	strh	r2, [r0, #16]	@ movhi
	strb	r3, [r0, #18]
	pop	{r3, pc}
	.size	onewire_host_target_search, .-onewire_host_target_search
	.section	.text.onewire_host_search,"ax",%progbits
	.align	1
	.global	onewire_host_search
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_search, %function
onewire_host_search:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima472:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldrb	r3, [r0, #18]	@ zero_extendqisi2
	cbz	r3, .L49
.L67:
	movs	r0, #0
.L81:
	strh	r0, [r4, #16]	@ movhi
	strb	r0, [r4, #18]
.L52:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L49:
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L81
	cbz	r5, .L53
	cmp	r5, #1
	beq	.L54
.L55:
	movs	r5, #1
	movs	r7, #0
	mov	r9, r7
	mov	r6, r5
.L66:
	mov	r0, r4
	bl	onewire_host_read_bit
	mov	r10, r0
	mov	r0, r4
	bl	onewire_host_read_bit
	cmp	r10, #0
	beq	.L56
	cbz	r0, .L58
.L57:
	cmp	r6, #64
	bls	.L67
	strb	r9, [r4, #16]
	cmp	r9, #0
	bne	.L68
	movs	r3, #1
	strb	r3, [r4, #18]
.L68:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L67
	adds	r3, r4, #7
	add	r1, r8, #-1
	adds	r4, r4, #15
.L69:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	strb	r2, [r1, #1]!
	cmp	r3, r4
	bne	.L69
	movs	r0, #1
	b	.L52
.L53:
	movs	r1, #236
.L80:
	mov	r0, r4
	bl	onewire_host_write
	b	.L55
.L54:
	movs	r1, #240
	b	.L80
.L56:
	adds	r3, r4, r7
	cbnz	r0, .L59
	ldrb	r2, [r4, #16]	@ zero_extendqisi2
	cmp	r2, r6
	bls	.L60
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	tst	r5, r2
	beq	.L61
.L58:
	adds	r2, r4, r7
	movs	r1, #1
	ldrb	r3, [r2, #8]	@ zero_extendqisi2
	orrs	r3, r3, r5
	strb	r3, [r2, #8]
.L64:
	mov	r0, r4
	lsls	r5, r5, #1
	bl	onewire_host_write_bit
	adds	r6, r6, #1
	ands	r5, r5, #255
	uxtb	r6, r6
	bne	.L66
	adds	r7, r7, #1
	uxtb	r7, r7
	cmp	r7, #8
	beq	.L57
	movs	r5, #1
	b	.L66
.L60:
	beq	.L58
.L61:
	cmp	r6, #8
	bls	.L62
.L63:
	mov	r9, r6
.L59:
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	bic	r2, r2, r5
	strb	r2, [r3, #8]
	movs	r1, #0
	b	.L64
.L62:
	strb	r6, [r4, #17]
	b	.L63
	.size	onewire_host_search, .-onewire_host_search
	.section	.text.onewire_host_set_overdrive,"ax",%progbits
	.align	1
	.global	onewire_host_set_overdrive
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_set_overdrive, %function
onewire_host_set_overdrive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L83
	bl	onewire_host_set_overdrive.part.0
.L83:
	ldr	r3, .L86
	ldr	r2, .L86+4
	cmp	r1, #0
	it	ne
	movne	r3, r2
	str	r3, [r0, #4]
	pop	{r3, pc}
.L87:
	.align	2
.L86:
	.word	onewire_host_timings_normal
	.word	onewire_host_timings_overdrive
	.size	onewire_host_set_overdrive, .-onewire_host_set_overdrive
	.section	.text.onewire_host_alloc,"ax",%progbits
	.align	1
	.global	onewire_host_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_alloc, %function
onewire_host_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L89
	mov	ip, #2
	.syntax unified
	sukima673:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	movs	r0, #20
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	bl	onewire_host_reset_search
	mov	r0, r4
	movs	r1, #0
	bl	onewire_host_set_overdrive
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	onewire_host_alloc, .-onewire_host_alloc
	.section	.text.onewire_host_set_timings_default,"ax",%progbits
	.align	1
	.global	onewire_host_set_timings_default
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_set_timings_default, %function
onewire_host_set_timings_default:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L91
	mov	ip, #2
	.syntax unified
	sukima701:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r3, .L92
	str	r3, [r0, #4]
	pop	{r3, pc}
.L93:
	.align	2
.L92:
	.word	onewire_host_timings_normal
	.size	onewire_host_set_timings_default, .-onewire_host_set_timings_default
	.section	.text.onewire_host_set_timings_tm01x,"ax",%progbits
	.align	1
	.global	onewire_host_set_timings_tm01x
	.syntax unified
	.thumb
	.thumb_func
	.type	onewire_host_set_timings_tm01x, %function
onewire_host_set_timings_tm01x:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L95
	mov	ip, #2
	.syntax unified
	sukima727:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldr	r3, .L96
	str	r3, [r0, #4]
	pop	{r3, pc}
.L97:
	.align	2
.L96:
	.word	onewire_host_timings_tm01x
	.size	onewire_host_set_timings_tm01x, .-onewire_host_set_timings_tm01x
	.section	.rodata.onewire_host_timings_tm01x,"a"
	.align	1
	.type	onewire_host_timings_tm01x, %object
	.size	onewire_host_timings_tm01x, 20
onewire_host_timings_tm01x:
	.short	5
	.short	80
	.short	70
	.short	10
	.short	5
	.short	70
	.short	0
	.short	740
	.short	140
	.short	410
	.section	.rodata.onewire_host_timings_overdrive,"a"
	.align	1
	.type	onewire_host_timings_overdrive, %object
	.size	onewire_host_timings_overdrive, 20
onewire_host_timings_overdrive:
	.short	1
	.short	8
	.short	8
	.short	3
	.short	1
	.short	7
	.short	3
	.short	70
	.short	9
	.short	40
	.section	.rodata.onewire_host_timings_normal,"a"
	.align	1
	.type	onewire_host_timings_normal, %object
	.size	onewire_host_timings_normal, 20
onewire_host_timings_normal:
	.short	9
	.short	64
	.short	64
	.short	14
	.short	9
	.short	55
	.short	0
	.short	480
	.short	70
	.short	410
