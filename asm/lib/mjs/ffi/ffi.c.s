@ Main firmware build of lib/mjs/ffi/ffi.c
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
	.file	"ffi.c"
	.text
	.section	.text.ffi_set_word,"ax",%progbits
	.align	1
	.global	ffi_set_word
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_set_word, %function
ffi_set_word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0]
	asrs	r3, r1, #31
	strd	r1, r3, [r0, #8]
	bx	lr
	.size	ffi_set_word, .-ffi_set_word
	.section	.text.ffi_set_bool,"ax",%progbits
	.align	1
	.global	ffi_set_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_set_bool, %function
ffi_set_bool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	movs	r3, #0
	str	r1, [r0, #8]
	str	r3, [r0, #12]
	bx	lr
	.size	ffi_set_bool, .-ffi_set_bool
	.section	.text.ffi_set_ptr,"ax",%progbits
	.align	1
	.global	ffi_set_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_set_ptr, %function
ffi_set_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0]
	asrs	r3, r1, #31
	strd	r1, r3, [r0, #8]
	bx	lr
	.size	ffi_set_ptr, .-ffi_set_ptr
	.section	.text.ffi_set_double,"ax",%progbits
	.align	1
	.global	ffi_set_double
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_set_double, %function
ffi_set_double:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #3
	vstr.64	d0, [r0, #8]
	strb	r3, [r0]
	bx	lr
	.size	ffi_set_double, .-ffi_set_double
	.section	.text.ffi_set_float,"ax",%progbits
	.align	1
	.global	ffi_set_float
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_set_float, %function
ffi_set_float:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	vstr.32	s0, [r0, #8]
	bx	lr
	.size	ffi_set_float, .-ffi_set_float
	.global	__aeabi_f2d
	.global	__aeabi_d2f
	.section	.text.ffi_call_mjs,"ax",%progbits
	.align	1
	.global	ffi_call_mjs
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_call_mjs, %function
ffi_call_mjs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #6
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r2
	mov	r4, r3
	bgt	.L103
	movs	r3, #0
	mov	r2, r3
	mov	r0, r3
.L8:
	cmp	r0, r1
	blt	.L9
	cbz	r2, .L10
	cmp	r3, #0
	bne	.L103
.L10:
	ldrb	r0, [r6]	@ zero_extendqisi2
	cmp	r0, #3
	bhi	.L11
	tbh	[pc, r0, lsl #1]
.L13:
	.2byte	(.L15-.L13)/2
	.2byte	(.L15-.L13)/2
	.2byte	(.L14-.L13)/2
	.2byte	(.L12-.L13)/2
	.p2align 1
.L9:
	lsls	r7, r0, #4
	adds	r0, r0, #1
	ldrb	r7, [r4, r7]	@ zero_extendqisi2
	cmp	r7, #3
	it	eq
	addeq	r2, r2, #1
	cmp	r7, #2
	it	eq
	addeq	r3, r3, #1
	b	.L8
.L29:
	bl	abort
.L15:
	cmp	r2, #0
	bne	.L45
	cbnz	r3, .L46
	cmp	r1, #4
	ldr	r3, [r4, #56]
	bgt	.L47
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
.L48:
	asrs	r3, r0, #31
	strd	r0, r3, [r6, #8]
.L11:
	movs	r0, #0
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L47:
	cmp	r1, #5
	ldr	r2, [r4, #72]
	bne	.L49
	str	r2, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L49:
	ldr	r1, [r4, #88]
	strd	r2, r1, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L46:
	cmp	r1, #2
	bgt	.L50
	cmp	r1, #0
	bge	.L51
.L103:
	mov	r0, #-1
	b	.L6
.L50:
	cmp	r1, #3
	bne	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L55
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L56
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L29
	vldr.32	s0, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L51:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L53
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	vldr.32	s0, [r4, #8]
	cmp	r3, #2
	bne	.L54
	vldr.32	s1, [r4, #24]
	blx	r5
	b	.L48
.L54:
	ldr	r0, [r4, #24]
	blx	r5
	b	.L48
.L53:
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L56:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L57
	ldr	r1, [r4, #40]
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L57:
	cmp	r3, #2
	bne	.L29
	vldr.32	s1, [r4, #40]
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L55:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L58
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L59
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L48
.L59:
	cmp	r3, #2
	bne	.L29
	vldr.32	s1, [r4, #40]
	ldr	r0, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L48
.L58:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L60
	ldr	r0, [r4, #40]
	vldr.32	s1, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L48
.L60:
	cmp	r3, #2
	bne	.L29
	vldr.32	s2, [r4, #40]
	vldr.32	s1, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L48
.L45:
	cmp	r1, #2
	bgt	.L61
	cmp	r1, #0
	blt	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L64
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L65
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	blx	r5
	b	.L48
.L61:
	cmp	r1, #3
	bne	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L66
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L67
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L29
	vldr.64	d0, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L65:
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L48
.L64:
	vldr.64	d0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L67:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L68
	vldr.64	d0, [r4, #24]
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L68:
	cmp	r3, #3
	bne	.L29
	vldr.64	d1, [r4, #40]
	vldr.64	d0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L48
.L66:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L69
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L70
	vldr.64	d0, [r4, #8]
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L48
.L70:
	cmp	r3, #3
	bne	.L29
	vldr.64	d1, [r4, #40]
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L48
.L69:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L71
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #40]
	blx	r5
	b	.L48
.L71:
	cmp	r3, #3
	bne	.L29
	vldr.64	d2, [r4, #40]
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	blx	r5
	b	.L48
.L12:
	cbnz	r2, .L72
	cmp	r1, #4
	ldr	r3, [r4, #56]
	bgt	.L73
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
.L74:
	vstr.64	d0, [r6, #8]
	b	.L11
.L73:
	cmp	r1, #5
	ldr	r2, [r4, #72]
	bne	.L75
	str	r2, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L75:
	ldr	r1, [r4, #88]
	strd	r2, r1, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L72:
	cmp	r1, #2
	bgt	.L76
	cmp	r1, #0
	blt	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L79
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L80
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	blx	r5
	b	.L74
.L76:
	cmp	r1, #3
	bne	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L81
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L82
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L29
	vldr.64	d0, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L80:
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L74
.L79:
	vldr.64	d0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L82:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L83
	vldr.64	d0, [r4, #24]
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L83:
	cmp	r3, #3
	bne	.L29
	vldr.64	d1, [r4, #40]
	vldr.64	d0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L74
.L81:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L84
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L85
	vldr.64	d0, [r4, #8]
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L74
.L85:
	cmp	r3, #3
	bne	.L29
	vldr.64	d1, [r4, #40]
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #24]
	blx	r5
	b	.L74
.L84:
	cmp	r3, #3
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L86
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	ldr	r0, [r4, #40]
	blx	r5
	b	.L74
.L86:
	cmp	r3, #3
	bne	.L29
	vldr.64	d2, [r4, #40]
	vldr.64	d1, [r4, #24]
	vldr.64	d0, [r4, #8]
	blx	r5
	b	.L74
.L14:
	cbnz	r3, .L87
	cmp	r1, #4
	ldr	r3, [r4, #56]
	bgt	.L88
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
.L108:
	vmov	r0, s0
	bl	__aeabi_f2d
	bl	__aeabi_d2f
	str	r0, [r6, #8]	@ float
	b	.L11
.L88:
	cmp	r1, #5
	ldr	r2, [r4, #72]
	bne	.L90
	str	r2, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L90:
	ldr	r1, [r4, #88]
	strd	r2, r1, [sp]
	ldr	r2, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L87:
	cmp	r1, #2
	bgt	.L91
	cmp	r1, #0
	blt	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L94
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	vldr.32	s0, [r4, #8]
	cmp	r3, #2
	bne	.L95
	vldr.32	s1, [r4, #24]
	blx	r5
	b	.L108
.L91:
	cmp	r1, #3
	bne	.L103
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L96
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L97
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L29
	vldr.32	s0, [r4, #40]
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L95:
	ldr	r0, [r4, #24]
	blx	r5
	b	.L108
.L94:
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L97:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L98
	ldr	r1, [r4, #40]
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L98:
	cmp	r3, #2
	bne	.L29
	vldr.32	s1, [r4, #40]
	vldr.32	s0, [r4, #24]
	ldr	r0, [r4, #8]
	blx	r5
	b	.L108
.L96:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L99
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L100
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L108
.L100:
	cmp	r3, #2
	bne	.L29
	vldr.32	s1, [r4, #40]
	ldr	r0, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L108
.L99:
	cmp	r3, #2
	bne	.L29
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbnz	r3, .L101
	ldr	r0, [r4, #40]
	vldr.32	s1, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L108
.L101:
	cmp	r3, #2
	bne	.L29
	vldr.32	s2, [r4, #40]
	vldr.32	s1, [r4, #24]
	vldr.32	s0, [r4, #8]
	blx	r5
	b	.L108
	.size	ffi_call_mjs, .-ffi_call_mjs
