@ Main firmware build of lib/toolbox/strint.c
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
	.file	"strint.c"
	.text
	.section	.rodata.strint_to_uint64_internal.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"0x\000"
.LC1:
	.ascii	"0b\000"
	.global	__aeabi_uldivmod
	.section	.text.strint_to_uint64_internal,"ax",%progbits
	.align	1
	.global	strint_to_uint64_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_uint64_internal, %function
strint_to_uint64_internal:
	@ args = 24, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	strd	r2, r1, [sp]
	ldrd	r6, r9, [sp, #64]
	ldrd	fp, r10, [sp, #72]
	ldrb	r5, [sp, #56]	@ zero_extendqisi2
	str	r3, [sp, #8]
.L2:
	ldrb	r3, [r0]	@ zero_extendqisi2
	sub	r2, r3, #9
	cmp	r2, #4
	mov	r4, r0
	add	r0, r0, #1
	bls	.L2
	cmp	r3, #32
	beq	.L2
	cmp	r3, #43
	beq	.L25
	cmp	r3, #45
	bne	.L26
	movs	r7, #1
.L4:
	adds	r4, r4, #1
.L5:
	ldrb	r8, [r4]	@ zero_extendqisi2
	cmp	r8, #43
	beq	.L29
	cmp	r8, #45
	beq	.L29
	orrs	r3, r6, r9
	bne	.L7
	cmp	r7, #0
	bne	.L29
.L7:
	ldr	r1, .L46
	movs	r2, #2
	mov	r0, r4
	bl	strncasecmp
	cmp	r0, #0
	bne	.L8
	adds	r4, r4, #2
	mov	r8, #16
.L9:
	cmp	r5, #0
	it	eq
	moveq	r5, r8
	cmp	r7, #0
	itt	eq
	moveq	r6, fp
	moveq	r9, r10
	mov	r10, #0
	mov	r3, r10
	mov	r2, r5
	mov	r0, r6
	mov	r1, r9
	bl	__aeabi_uldivmod
	mov	r3, r10
	str	r0, [sp, #12]
	mov	fp, r1
	mov	r0, r4
	mov	r1, r10
.L13:
	mov	ip, r0
	ldrb	r2, [ip], #1	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L20
	sub	lr, r2, #48
	uxtb	r10, lr
	cmp	r10, #9
	bhi	.L14
	mov	r2, lr
.L15:
	cmp	r5, r2
	ble	.L20
	ldr	r0, [sp, #12]
	cmp	r0, r1
	sbcs	r0, fp, r3
	bcc	.L32
	umull	r1, r0, r5, r1
	subs	r10, r6, r2
	mla	r0, r5, r3, r0
	sbc	lr, r9, r2, asr #31
	cmp	r10, r1
	sbcs	lr, lr, r0
	asr	r3, r2, #31
	bcc	.L32
	adds	r1, r2, r1
	adc	r3, r0, r3
	mov	r0, ip
	b	.L13
.L25:
	movs	r7, #0
	b	.L4
.L26:
	movs	r7, #0
	b	.L5
.L8:
	ldr	r1, .L46+4
	movs	r2, #2
	mov	r0, r4
	bl	strncasecmp
	cbnz	r0, .L10
	adds	r4, r4, #2
	mov	r8, #2
	b	.L9
.L10:
	cmp	r8, #48
	itte	eq
	addeq	r4, r4, #1
	moveq	r8, #8
	movne	r8, #10
	b	.L9
.L14:
	sub	lr, r2, #65
	cmp	lr, #25
	bhi	.L16
	subs	r2, r2, #55
	b	.L15
.L16:
	sub	lr, r2, #97
	cmp	lr, #25
	bls	.L17
.L20:
	subs	r4, r0, r4
	beq	.L18
.L19:
	ldr	r2, [sp]
	cbz	r2, .L22
	strd	r1, r3, [r2]
.L22:
	ldr	r3, [sp, #8]
	cbz	r3, .L23
	strb	r7, [r3]
.L23:
	ldr	r3, [sp, #4]
	cbz	r3, .L24
	str	r0, [r3]
.L24:
	movs	r0, #0
.L6:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L17:
	subs	r2, r2, #87
	b	.L15
.L18:
	cmp	r8, #8
	bne	.L33
	mov	r1, r4
	mov	r3, r4
	b	.L19
.L29:
	movs	r0, #1
	b	.L6
.L32:
	movs	r0, #3
	b	.L6
.L33:
	movs	r0, #2
	b	.L6
.L47:
	.align	2
.L46:
	.word	.LC0
	.word	.LC1
	.size	strint_to_uint64_internal, .-strint_to_uint64_internal
	.section	.text.strint_to_uint64,"ax",%progbits
	.align	1
	.global	strint_to_uint64
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_uint64, %function
strint_to_uint64:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	mov	r6, #-1
	sub	sp, sp, #40
	mov	r7, #-1
	strd	r6, [sp, #16]
	movs	r6, #0
	movs	r7, #0
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L49
	cbz	r4, .L49
	ldrb	r1, [sp, #31]	@ zero_extendqisi2
	ldrd	r3, r2, [sp, #32]
	cbz	r1, .L51
	negs	r3, r3
	sbc	r2, r2, r2, lsl #1
.L51:
	strd	r3, r2, [r4]
.L49:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_uint64, .-strint_to_uint64
	.section	.text.strint_to_int64,"ax",%progbits
	.align	1
	.global	strint_to_int64
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_int64, %function
strint_to_int64:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	mov	r6, #-1
	sub	sp, sp, #40
	mvn	r7, #-2147483648
	strd	r6, [sp, #16]
	movs	r6, #0
	mov	r7, #-2147483648
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L57
	cbz	r4, .L57
	ldrb	r1, [sp, #31]	@ zero_extendqisi2
	ldrd	r3, r2, [sp, #32]
	cbz	r1, .L59
	negs	r3, r3
	sbc	r2, r2, r2, lsl #1
.L59:
	strd	r3, r2, [r4]
.L57:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_int64, .-strint_to_int64
	.section	.text.strint_to_uint32,"ax",%progbits
	.align	1
	.global	strint_to_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_uint32, %function
strint_to_uint32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	mov	r6, #-1
	sub	sp, sp, #40
	movs	r7, #0
	strd	r6, [sp, #16]
	movs	r6, #0
	movs	r7, #0
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L65
	cbz	r4, .L65
	ldrb	r2, [sp, #31]	@ zero_extendqisi2
	ldr	r3, [sp, #32]
	cbz	r2, .L67
	rsbs	r3, r3, #0
.L67:
	str	r3, [r4]
.L65:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_uint32, .-strint_to_uint32
	.section	.text.strint_to_int32,"ax",%progbits
	.align	1
	.global	strint_to_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_int32, %function
strint_to_int32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	mvn	r6, #-2147483648
	sub	sp, sp, #40
	movs	r7, #0
	strd	r6, [sp, #16]
	mov	r6, #-2147483648
	movs	r7, #0
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L73
	cbz	r4, .L73
	ldrb	r2, [sp, #31]	@ zero_extendqisi2
	ldr	r3, [sp, #32]
	cbz	r2, .L75
	rsbs	r3, r3, #0
.L75:
	str	r3, [r4]
.L73:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_int32, .-strint_to_int32
	.section	.text.strint_to_uint16,"ax",%progbits
	.align	1
	.global	strint_to_uint16
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_uint16, %function
strint_to_uint16:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	movw	r6, #65535
	sub	sp, sp, #40
	movs	r7, #0
	strd	r6, [sp, #16]
	movs	r6, #0
	movs	r7, #0
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L81
	cbz	r4, .L81
	ldrb	r2, [sp, #31]	@ zero_extendqisi2
	ldrh	r3, [sp, #32]
	cbz	r2, .L83
	rsbs	r3, r3, #0
	uxth	r3, r3
.L83:
	strh	r3, [r4]	@ movhi
.L81:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_uint16, .-strint_to_uint16
	.section	.text.strint_to_int16,"ax",%progbits
	.align	1
	.global	strint_to_int16
	.syntax unified
	.thumb
	.thumb_func
	.type	strint_to_int16, %function
strint_to_int16:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	movw	r6, #32767
	sub	sp, sp, #40
	movs	r7, #0
	strd	r6, [sp, #16]
	mov	r6, #32768
	movs	r7, #0
	mov	r4, r2
	str	r3, [sp]
	strd	r6, [sp, #8]
	add	r3, sp, #31
	add	r2, sp, #32
	bl	strint_to_uint64_internal
	cbnz	r0, .L89
	cbz	r4, .L89
	ldrb	r2, [sp, #31]	@ zero_extendqisi2
	ldr	r3, [sp, #32]
	cbz	r2, .L91
	rsbs	r3, r3, #0
.L91:
	sxth	r3, r3
	strh	r3, [r4]	@ movhi
.L89:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r6, r7, pc}
	.size	strint_to_int16, .-strint_to_int16
