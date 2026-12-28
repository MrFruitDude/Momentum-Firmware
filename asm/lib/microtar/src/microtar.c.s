@ Main firmware build of lib/microtar/src/microtar.c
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
	.file	"microtar.c"
	.text
	.section	.text.parse_octal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_octal, %function
parse_octal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r1, r1, r0
	movs	r3, #0
.L2:
	ldrb	r4, [r0], #1	@ zero_extendqisi2
	cbz	r4, .L6
	subs	r4, r4, #48
	uxtb	r4, r4
	cmp	r4, #9
	bhi	.L9
	cmp	r3, #536870912
	bcs	.L9
	lsls	r3, r3, #3
	adds	r3, r4, r3
	bcc	.L12
.L9:
	mvn	r0, #9
	b	.L1
.L12:
	cmp	r0, r1
	bne	.L2
.L6:
	str	r3, [r2]
	movs	r0, #0
.L1:
	pop	{r4, pc}
	.size	parse_octal, .-parse_octal
	.section	.text.print_octal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	print_octal, %function
print_octal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #1
	movs	r3, #0
	push	{r4, lr}
	strb	r3, [r0, r1]
	mov	r4, r2
	adds	r2, r0, r1
.L14:
	cbnz	r4, .L16
	subs	r2, r2, r0
	movs	r1, #48
	bl	memset
	mov	r0, r4
.L13:
	pop	{r4, pc}
.L16:
	cmp	r2, r0
	beq	.L17
	and	r3, r4, #7
	adds	r3, r3, #48
	strb	r3, [r2, #-1]!
	lsrs	r4, r4, #3
	b	.L14
.L17:
	mvn	r0, #9
	b	.L13
	.size	print_octal, .-print_octal
	.section	.text.twrite,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	twrite, %function
twrite:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #760]
	push	{r4, lr}
	ldr	r3, [r3, #4]
	mov	r4, r0
	ldr	r0, [r0, #764]
	blx	r3
	cmp	r0, #0
	ittt	ge
	ldrge	r3, [r4, #520]
	addge	r3, r3, r0
	strge	r3, [r4, #520]
	pop	{r4, pc}
	.size	twrite, .-twrite
	.section	.text.tseek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	tseek, %function
tseek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #760]
	mov	r4, r0
	mov	r5, r1
	ldr	r3, [r3, #8]
	ldr	r0, [r0, #764]
	blx	r3
	str	r5, [r4, #520]
	pop	{r3, r4, r5, pc}
	.size	tseek, .-tseek
	.section	.text.checksum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	checksum, %function
checksum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	subs	r2, r0, #1
	add	r1, r0, #147
	mov	r0, #256
.L23:
	ldrb	r4, [r2, #1]!	@ zero_extendqisi2
	cmp	r2, r1
	add	r0, r0, r4
	bne	.L23
	add	r2, r3, #155
	addw	r3, r3, #511
.L24:
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	cmp	r3, r2
	add	r0, r0, r1
	bne	.L24
	pop	{r4, pc}
	.size	checksum, .-checksum
	.section	.text.write_null_bytes,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	write_null_bytes, %function
write_null_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r2, #512
	mov	r4, r1
	movs	r1, #0
	mov	r5, r0
	bl	memset
.L28:
	cbnz	r4, .L30
	mov	r0, r4
.L27:
	pop	{r4, r5, r6, pc}
.L30:
	cmp	r4, #512
	mov	r6, r4
	it	cs
	movcs	r6, #512
	mov	r2, r6
	mov	r1, r5
	mov	r0, r5
	bl	twrite
	cmp	r0, #0
	blt	.L27
	cmp	r6, r0
	bne	.L31
	subs	r4, r4, r6
	b	.L28
.L31:
	mvn	r0, #3
	b	.L27
	.size	write_null_bytes, .-write_null_bytes
	.section	.text.find_foreach_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	find_foreach_cb, %function
find_foreach_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	adds	r1, r1, #24
	mov	r0, r2
	bl	strcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	find_foreach_cb, .-find_foreach_cb
	.section	.text.header_to_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	header_to_raw, %function
header_to_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	mov	r2, #512
	movs	r1, #0
	bl	memset
	ldr	r2, [r5]
	movs	r1, #8
	add	r0, r4, #100
	bl	print_octal
	cmp	r0, #0
	bne	.L33
	ldr	r2, [r5, #4]
	movs	r1, #8
	add	r0, r4, #108
	bl	print_octal
	cbnz	r0, .L33
	ldr	r2, [r5, #8]
	movs	r1, #8
	add	r0, r4, #116
	bl	print_octal
	cbnz	r0, .L33
	ldr	r2, [r5, #12]
	movs	r1, #12
	add	r0, r4, #124
	bl	print_octal
	cbnz	r0, .L33
	ldr	r2, [r5, #16]
	movs	r1, #12
	add	r0, r4, #136
	bl	print_octal
	cbnz	r0, .L33
	ldr	r3, [r5, #20]
	cmp	r3, #0
	it	eq
	moveq	r3, #48
	strb	r3, [r4, #156]
	movs	r2, #100
	add	r1, r5, #24
	mov	r0, r4
	bl	strncpy
	movs	r2, #100
	add	r1, r5, #125
	add	r0, r4, #157
	bl	strncpy
	mov	r0, r4
	bl	checksum
	movs	r1, #7
	mov	r2, r0
	add	r0, r4, #148
	bl	print_octal
	cbnz	r0, .L33
	movs	r3, #32
	strb	r3, [r4, #155]
.L33:
	pop	{r3, r4, r5, pc}
	.size	header_to_raw, .-header_to_raw
	.section	.rodata.mtar_strerror.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"unknown error\000"
	.section	.text.mtar_strerror,"ax",%progbits
	.align	1
	.global	mtar_strerror
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_strerror, %function
mtar_strerror:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #14
	cmp	r0, #14
	itte	ls
	ldrls	r3, .L40
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L40+4
	bx	lr
.L41:
	.align	2
.L40:
	.word	CSWTCH.26
	.word	.LC0
	.size	mtar_strerror, .-mtar_strerror
	.section	.text.mtar_init,"ax",%progbits
	.align	1
	.global	mtar_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_init, %function
mtar_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	mov	r2, #768
	movs	r1, #0
	bl	memset
	strd	r6, r5, [r4, #760]
	str	r7, [r4, #516]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mtar_init, .-mtar_init
	.section	.text.mtar_close,"ax",%progbits
	.align	1
	.global	mtar_close
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_close, %function
mtar_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #760]
	mov	r4, r0
	ldr	r3, [r3, #12]
	ldr	r0, [r0, #764]
	blx	r3
	movs	r3, #0
	strd	r3, r3, [r4, #760]
	pop	{r4, pc}
	.size	mtar_close, .-mtar_close
	.section	.text.mtar_is_open,"ax",%progbits
	.align	1
	.global	mtar_is_open
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_is_open, %function
mtar_is_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #760]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
	.size	mtar_is_open, .-mtar_is_open
	.section	.text.mtar_get_header,"ax",%progbits
	.align	1
	.global	mtar_get_header
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_get_header, %function
mtar_get_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #512]
	mov	r2, r0
	ands	r0, r3, #1
	it	ne
	addne	r0, r2, #532
	bx	lr
	.size	mtar_get_header, .-mtar_get_header
	.section	.text.mtar_access_mode,"ax",%progbits
	.align	1
	.global	mtar_access_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_access_mode, %function
mtar_access_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #516]
	bx	lr
	.size	mtar_access_mode, .-mtar_access_mode
	.section	.text.mtar_rewind,"ax",%progbits
	.align	1
	.global	mtar_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_rewind, %function
mtar_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #0
	mov	r4, r0
	bl	tseek
	movs	r3, #0
	str	r3, [r4, #512]
	pop	{r4, pc}
	.size	mtar_rewind, .-mtar_rewind
	.section	.text.mtar_next,"ax",%progbits
	.align	1
	.global	mtar_next
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_next, %function
mtar_next:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #512]
	push	{r0, r1, r2, r4, r5, lr}
	lsls	r2, r3, #31
	mov	r5, r0
	bmi	.L51
.L56:
	ldr	r3, [r5, #520]
	cmn	r3, #512
	bcc	.L70
.L52:
	mvn	r4, #9
.L50:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L51:
	ldr	r1, [r0, #524]
	addw	r1, r1, #511
	bic	r3, r3, #1
	bic	r1, r1, #510
	str	r3, [r0, #512]
	bic	r1, r1, #1
	bl	tseek
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	ldr	r3, [r5, #512]
	lsls	r3, r3, #31
	bpl	.L56
.L55:
	movs	r4, #0
	b	.L50
.L70:
	str	r3, [r5, #528]
	add	r3, r3, #512
	str	r3, [r5, #524]
	ldr	r3, [r5, #760]
	ldr	r0, [r5, #764]
	ldr	r3, [r3]
	mov	r2, #512
	mov	r1, r5
	blx	r3
	subs	r4, r0, #0
	blt	.L50
	ldr	r3, [r5, #520]
	cmp	r4, #512
	add	r3, r3, r4
	str	r3, [r5, #520]
	bne	.L69
	ldrb	r3, [r5, #148]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L57
	add	r2, sp, #4
	movs	r1, #8
	add	r0, r5, #148
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	mov	r0, r5
	bl	checksum
	ldr	r3, [sp, #4]
	cmp	r0, r3
	bne	.L59
	add	r2, r5, #532
	movs	r1, #8
	add	r0, r5, #100
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	add	r2, r5, #536
	movs	r1, #8
	add	r0, r5, #108
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	add	r2, r5, #540
	movs	r1, #8
	add	r0, r5, #116
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	add	r2, r5, #544
	movs	r1, #12
	add	r0, r5, #124
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	add	r2, r5, #548
	movs	r1, #12
	add	r0, r5, #136
	bl	parse_octal
	mov	r4, r0
	cmp	r0, #0
	bne	.L50
	ldrb	r3, [r5, #156]	@ zero_extendqisi2
	cmp	r3, #0
	it	eq
	moveq	r3, #48
	str	r3, [r5, #552]
	movs	r2, #100
	mov	r1, r5
	add	r0, r5, #556
	bl	memcpy
	movs	r2, #100
	strb	r4, [r5, #656]
	add	r1, r5, #157
	addw	r0, r5, #657
	bl	memcpy
	ldr	r2, [r5, #524]
	ldr	r3, [r5, #544]
	strb	r4, [r5, #757]
	adds	r3, r3, r2
	bcs	.L52
	str	r3, [r5, #524]
	ldr	r3, [r5, #512]
	orr	r3, r3, #1
	str	r3, [r5, #512]
	b	.L55
.L59:
	mvn	r4, #6
	b	.L50
.L57:
	mvn	r4, #7
	b	.L50
.L69:
	mvn	r4, #2
	b	.L50
	.size	mtar_next, .-mtar_next
	.section	.text.mtar_foreach,"ax",%progbits
	.align	1
	.global	mtar_foreach
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_foreach, %function
mtar_foreach:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	bl	mtar_rewind
	mov	r4, r0
	cbnz	r0, .L71
	add	r8, r5, #532
.L73:
	mov	r0, r5
	bl	mtar_next
	cbz	r0, .L74
	cmn	r0, #8
	it	ne
	movne	r4, r0
.L71:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L74:
	mov	r2, r7
	mov	r1, r8
	mov	r0, r5
	blx	r6
	cmp	r0, #0
	beq	.L73
	mov	r4, r0
	b	.L71
	.size	mtar_foreach, .-mtar_foreach
	.section	.text.mtar_find,"ax",%progbits
	.align	1
	.global	mtar_find
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_find, %function
mtar_find:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r1
	push	{r3, lr}
	ldr	r1, .L80
	bl	mtar_foreach
	cmp	r0, #1
	beq	.L79
	cmp	r0, #0
	it	eq
	mvneq	r0, #8
.L77:
	pop	{r3, pc}
.L79:
	movs	r0, #0
	b	.L77
.L81:
	.align	2
.L80:
	.word	find_foreach_cb
	.size	mtar_find, .-mtar_find
	.section	.text.mtar_read_data,"ax",%progbits
	.align	1
	.global	mtar_read_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_read_data, %function
mtar_read_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldrd	r0, r3, [r0, #520]
	cmp	r0, r3
	bcs	.L85
	subs	r3, r3, r0
	ldr	r0, [r4, #760]
	cmp	r2, r3
	ldr	r5, [r0]
	ldr	r0, [r4, #764]
	it	cs
	movcs	r2, r3
	blx	r5
	cmp	r0, #0
	blt	.L82
	ldr	r3, [r4, #520]
	add	r3, r3, r0
	str	r3, [r4, #520]
.L82:
	pop	{r3, r4, r5, pc}
.L85:
	movs	r0, #0
	b	.L82
	.size	mtar_read_data, .-mtar_read_data
	.section	.text.mtar_seek_data,"ax",%progbits
	.align	1
	.global	mtar_seek_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_seek_data, %function
mtar_seek_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #528]
	cmp	r2, #1
	push	{r4}
	add	r3, r3, #512
	ldr	r4, [r0, #524]
	beq	.L87
	cmp	r2, #2
	beq	.L88
	cbnz	r2, .L93
	cmp	r1, #0
	blt	.L97
	add	r1, r1, r3
.L90:
	ldr	r4, [sp], #4
	b	tseek
.L87:
	cmp	r1, #0
	ldr	r2, [r0, #520]
	ble	.L91
	subs	r4, r4, r2
	cmp	r4, r1
	bcs	.L92
.L97:
	mvn	r0, #5
	b	.L86
.L91:
	beq	.L92
	rsbs	r4, r1, #0
	subs	r3, r2, r3
	cmp	r4, r3
	bhi	.L97
.L92:
	add	r1, r1, r2
	b	.L90
.L88:
	cmp	r1, #0
	bgt	.L97
	add	r1, r1, r4
	b	.L90
.L93:
	mvn	r0, #10
.L86:
	ldr	r4, [sp], #4
	bx	lr
	.size	mtar_seek_data, .-mtar_seek_data
	.section	.text.mtar_tell_data,"ax",%progbits
	.align	1
	.global	mtar_tell_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_tell_data, %function
mtar_tell_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #520]
	ldr	r0, [r0, #528]
	sub	r3, r3, #512
	subs	r0, r3, r0
	bx	lr
	.size	mtar_tell_data, .-mtar_tell_data
	.section	.text.mtar_eof_data,"ax",%progbits
	.align	1
	.global	mtar_eof_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_eof_data, %function
mtar_eof_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #512]
	lsls	r3, r3, #31
	bpl	.L101
	ldrd	r3, r0, [r0, #520]
	cmp	r3, r0
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
	bx	lr
.L101:
	movs	r0, #1
	bx	lr
	.size	mtar_eof_data, .-mtar_eof_data
	.section	.text.mtar_write_header,"ax",%progbits
	.align	1
	.global	mtar_write_header
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_write_header, %function
mtar_write_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #512]
	ldr	r2, [r0, #520]
	bic	r3, r3, #15
	str	r3, [r0, #512]
	ldr	r3, [r1, #12]
	addw	r3, r3, #511
	bic	r3, r3, #510
	bic	r3, r3, #1
	rsb	r3, r3, #-16777216
	add	r3, r3, #16711935
	add	r3, r3, #64768
	cmp	r2, r3
	mov	r4, r0
	bhi	.L105
	add	r3, r0, #532
	str	r2, [r0, #528]
	cmp	r3, r1
	add	r2, r2, #512
	str	r2, [r0, #524]
	beq	.L104
	mov	r0, r3
	movs	r2, #228
	bl	memcpy
	mov	r3, r0
.L104:
	mov	r1, r3
	mov	r0, r4
	bl	header_to_raw
	mov	r5, r0
	cbnz	r0, .L102
	mov	r2, #512
	mov	r1, r4
	mov	r0, r4
	bl	twrite
	cmp	r0, #0
	blt	.L106
	cmp	r0, #512
	bne	.L107
	ldr	r3, [r4, #512]
	orr	r3, r3, #3
	str	r3, [r4, #512]
.L102:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L105:
	mvn	r5, #9
	b	.L102
.L106:
	mov	r5, r0
	b	.L102
.L107:
	mvn	r5, #3
	b	.L102
	.size	mtar_write_header, .-mtar_write_header
	.section	.text.mtar_update_header,"ax",%progbits
	.align	1
	.global	mtar_update_header
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_update_header, %function
mtar_update_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r1, [r0, #528]
	ldr	r3, [r5, #12]
	add	r2, r1, #512
	adds	r3, r3, r2
	mov	r4, r0
	bcs	.L110
	ldr	r6, [r0, #520]
	bl	tseek
	cbz	r0, .L115
.L108:
	pop	{r4, r5, r6, pc}
.L110:
	mvn	r0, #9
	b	.L108
.L115:
	add	r3, r4, #532
	cmp	r3, r5
	beq	.L112
	mov	r0, r3
	movs	r2, #228
	mov	r1, r5
	bl	memcpy
	mov	r3, r0
.L112:
	mov	r1, r3
	mov	r0, r4
	bl	header_to_raw
	cmp	r0, #0
	bne	.L108
	mov	r2, #512
	mov	r1, r4
	mov	r0, r4
	bl	twrite
	cmp	r0, #0
	blt	.L108
	cmp	r0, #512
	bne	.L114
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	tseek
.L114:
	mvn	r0, #3
	b	.L108
	.size	mtar_update_header, .-mtar_update_header
	.section	.text.mtar_write_file_header,"ax",%progbits
	.align	1
	.global	mtar_write_file_header
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_write_file_header, %function
mtar_write_file_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	mov	r7, r2
	bl	strlen
	cmp	r0, #100
	bhi	.L117
	movs	r5, #0
	mov	r3, #420
	strd	r3, r5, [r4, #532]
	movs	r3, #48
	mov	r1, r6
	strd	r5, r7, [r4, #540]
	str	r5, [r4, #548]
	str	r3, [r4, #552]
	adds	r2, r0, #1
	add	r0, r4, #556
	bl	memcpy
	strb	r5, [r4, #657]
	add	r1, r4, #532
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	mtar_write_header
.L117:
	mvn	r0, #11
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mtar_write_file_header, .-mtar_write_file_header
	.section	.text.mtar_write_dir_header,"ax",%progbits
	.align	1
	.global	mtar_write_dir_header
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_write_dir_header, %function
mtar_write_dir_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	cmp	r0, #100
	bhi	.L119
	movs	r5, #0
	movw	r3, #493
	strd	r3, r5, [r4, #532]
	movs	r3, #53
	mov	r1, r6
	strd	r5, r5, [r4, #540]
	str	r5, [r4, #548]
	str	r3, [r4, #552]
	adds	r2, r0, #1
	add	r0, r4, #556
	bl	memcpy
	strb	r5, [r4, #657]
	add	r1, r4, #532
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mtar_write_header
.L119:
	mvn	r0, #11
	pop	{r4, r5, r6, pc}
	.size	mtar_write_dir_header, .-mtar_write_dir_header
	.section	.text.mtar_write_data,"ax",%progbits
	.align	1
	.global	mtar_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_write_data, %function
mtar_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #512]
	orr	r3, r3, #4
	push	{r4, lr}
	mov	r4, r0
	str	r3, [r0, #512]
	bl	twrite
	ldrd	r3, r2, [r4, #520]
	cmp	r3, r2
	it	hi
	strhi	r3, [r4, #524]
	pop	{r4, pc}
	.size	mtar_write_data, .-mtar_write_data
	.section	.text.mtar_update_file_size,"ax",%progbits
	.align	1
	.global	mtar_update_file_size
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_update_file_size, %function
mtar_update_file_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #524]
	ldr	r2, [r0, #528]
	sub	r3, r3, #512
	subs	r3, r3, r2
	ldr	r2, [r0, #544]
	cmp	r2, r3
	beq	.L123
	str	r3, [r0, #544]
	add	r1, r0, #532
	b	mtar_update_header
.L123:
	movs	r0, #0
	bx	lr
	.size	mtar_update_file_size, .-mtar_update_file_size
	.section	.text.mtar_end_data,"ax",%progbits
	.align	1
	.global	mtar_end_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_end_data, %function
mtar_end_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #544]
	ldr	r2, [r0, #528]
	ldr	r1, [r0, #524]
	add	r3, r3, r2
	add	r3, r3, #512
	cmp	r1, r3
	push	{r4, lr}
	mov	r4, r0
	bne	.L129
	ldr	r3, [r0, #520]
	cmp	r1, r3
	bne	.L126
.L128:
	ldr	r1, [r4, #520]
	addw	r3, r1, #511
	bic	r3, r3, #510
	bic	r3, r3, #1
	subs	r1, r3, r1
	mov	r0, r4
	bl	write_null_bytes
	cbz	r0, .L130
.L124:
	pop	{r4, pc}
.L126:
	bl	tseek
	cmp	r0, #0
	beq	.L128
	b	.L124
.L130:
	ldr	r3, [r4, #512]
	orr	r3, r3, #8
	str	r3, [r4, #512]
	b	.L124
.L129:
	mvn	r0, #12
	b	.L124
	.size	mtar_end_data, .-mtar_end_data
	.section	.text.mtar_finalize,"ax",%progbits
	.align	1
	.global	mtar_finalize
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_finalize, %function
mtar_finalize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #512]
	orr	r2, r2, #16
	str	r2, [r0, #512]
	mov	r1, #1024
	b	write_null_bytes
	.size	mtar_finalize, .-mtar_finalize
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"wrong access mode\000"
.LC2:
	.ascii	"wrong amount of data written\000"
.LC3:
	.ascii	"name too long\000"
.LC4:
	.ascii	"API usage error\000"
.LC5:
	.ascii	"overflow\000"
.LC6:
	.ascii	"file not found\000"
.LC7:
	.ascii	"null record\000"
.LC8:
	.ascii	"bad checksum\000"
.LC9:
	.ascii	"seek out of bounds\000"
.LC10:
	.ascii	"could not seek\000"
.LC11:
	.ascii	"could not write\000"
.LC12:
	.ascii	"could not read\000"
.LC13:
	.ascii	"could not open\000"
.LC14:
	.ascii	"failure\000"
.LC15:
	.ascii	"success\000"
	.section	.rodata.CSWTCH.26,"a"
	.align	2
	.type	CSWTCH.26, %object
	.size	CSWTCH.26, 60
CSWTCH.26:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
