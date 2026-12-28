@ Main firmware build of lib/print/printf_tiny.c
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
	.file	"printf_tiny.c"
	.text
	.section	.text._out_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_out_buffer, %function
_out_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r2, r3
	it	cc
	strbcc	r0, [r1, r2]
	bx	lr
	.size	_out_buffer, .-_out_buffer
	.section	.text._out_null,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_out_null, %function
_out_null:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	_out_null, .-_out_null
	.section	.text._out_rev,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_out_rev, %function
_out_rev:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r3
	ldr	r3, [sp, #52]
	mov	r5, r2
	lsls	r2, r3, #30
	ldrd	r4, r9, [sp, #44]
	mov	r6, r0
	mov	r7, r1
	beq	.L13
	mov	r2, r5
.L8:
	ldr	r3, [sp, #40]
	add	r10, r3, r4
	add	r4, r4, r2
.L6:
	cmp	r2, r4
	bne	.L9
	ldr	r3, [sp, #52]
	lsls	r3, r3, #30
	bpl	.L4
	sub	r10, r2, r5
.L11:
	cmp	r9, r10
	add	r4, r5, r10
	bhi	.L12
.L4:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L7:
	mov	r3, r8
	mov	r1, r7
	movs	r0, #32
	blx	r6
	add	r10, r10, #1
.L5:
	cmp	r10, r9
	add	r2, r10, fp
	bcc	.L7
	sub	r2, r9, r4
	cmp	r4, r9
	it	hi
	movhi	r2, #0
	add	r2, r2, r5
	b	.L8
.L13:
	mov	r10, r4
	sub	fp, r5, r4
	b	.L5
.L9:
	add	fp, r2, #1
	ldrb	r0, [r10, #-1]!	@ zero_extendqisi2
	mov	r3, r8
	mov	r1, r7
	blx	r6
	mov	r2, fp
	b	.L6
.L12:
	mov	r3, r8
	mov	r2, r4
	mov	r1, r7
	movs	r0, #32
	blx	r6
	add	r10, r10, #1
	b	.L11
	.size	_out_rev, .-_out_rev
	.section	.text._ntoa_format,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ntoa_format, %function
_ntoa_format:
	@ args = 28, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	lr, r3
	ldrd	r3, ip, [sp, #52]
	tst	ip, #2
	ldrd	r7, r4, [sp, #32]
	ldrd	r6, r5, [sp, #44]
	ldrb	r8, [sp, #40]	@ zero_extendqisi2
	bne	.L18
	and	r9, ip, #1
	cbz	r3, .L19
	cmp	r9, #0
	beq	.L19
	cmp	r8, #0
	bne	.L20
	tst	ip, #12
	beq	.L19
.L20:
	subs	r3, r3, #1
.L19:
	mov	r10, #48
	b	.L21
.L23:
	strb	r10, [r7, r4]
	adds	r4, r4, #1
.L21:
	cmp	r5, r4
	bls	.L22
	cmp	r4, #32
	bne	.L23
.L22:
	cmp	r9, #0
	beq	.L18
	mov	r9, #48
.L24:
	cmp	r3, r4
	bls	.L18
	cmp	r4, #32
	bne	.L25
.L18:
	tst	ip, #16
	beq	.L26
	tst	ip, #1024
	bne	.L27
	cbz	r4, .L28
	cmp	r4, r5
	beq	.L29
	cmp	r4, r3
	bne	.L27
.L29:
	subs	r5, r4, #1
	beq	.L28
	cmp	r6, #16
	bne	.L31
	tst	ip, #32
	sub	r4, r4, #2
	bne	.L32
	movs	r6, #120
	strb	r6, [r7, r4]
.L33:
	movs	r6, #48
	strb	r6, [r7, r5]
	adds	r4, r5, #1
.L26:
	cmp	r4, #32
	beq	.L41
	b	.L36
.L25:
	strb	r9, [r7, r4]
	adds	r4, r4, #1
	b	.L24
.L28:
	cmp	r6, #16
	bne	.L34
	tst	ip, #32
	bne	.L35
	movs	r4, #120
.L37:
	strb	r4, [r7]
	movs	r4, #48
	strb	r4, [r7, #1]
	movs	r4, #2
.L36:
	cmp	r8, #0
	beq	.L46
	movs	r5, #45
.L86:
	strb	r5, [r7, r4]
	adds	r4, r4, #1
	b	.L45
.L48:
	movs	r4, #98
	b	.L37
.L34:
	cmp	r6, #2
	beq	.L48
	movs	r4, #48
	strb	r4, [r7]
	movs	r4, #1
	b	.L36
.L27:
	cmp	r6, #16
	bne	.L39
	tst	ip, #32
	bne	.L40
	cmp	r4, #32
	beq	.L41
	adds	r5, r4, #1
	movs	r6, #120
.L85:
	strb	r6, [r7, r4]
.L42:
	cmp	r5, #32
	bne	.L33
.L41:
	movs	r4, #32
.L45:
	strd	r3, ip, [sp, #40]
	strd	r7, r4, [sp, #32]
	mov	r3, lr
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_out_rev
.L31:
	cmp	r6, #2
	bne	.L33
.L43:
	movs	r4, #98
	strb	r4, [r7, r5]
	adds	r5, r5, #1
	b	.L42
.L35:
	movs	r4, #88
	b	.L37
.L39:
	cmp	r6, #2
	bne	.L49
	cmp	r4, #32
	beq	.L41
	mov	r5, r4
	b	.L43
.L49:
	mov	r5, r4
	b	.L42
.L46:
	tst	ip, #4
	beq	.L47
	movs	r5, #43
	b	.L86
.L47:
	tst	ip, #8
	beq	.L45
	movs	r5, #32
	b	.L86
.L40:
	cmp	r4, #32
	beq	.L41
.L32:
	adds	r5, r4, #1
	movs	r6, #88
	b	.L85
	.size	_ntoa_format, .-_ntoa_format
	.section	.text._ntoa_long,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ntoa_long, %function
_ntoa_long:
	@ args = 24, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #68
	ldr	r5, [sp, #96]
	ldr	r7, [sp, #104]
	ldr	r6, [sp, #116]
	cbnz	r5, .L88
	bic	r4, r6, #16
	tst	r6, #1024
	mov	r6, r4
	bne	.L89
.L88:
	tst	r6, #32
	ite	ne
	movne	lr, #65
	moveq	lr, #97
	mov	ip, r5
	add	r8, sp, #32
	movs	r5, #0
	sub	lr, lr, #10
.L92:
	udiv	r9, ip, r7
	mls	r9, r7, r9, ip
	uxtb	r4, r9
	cmp	r9, #9
	ite	ls
	addls	r4, r4, #48
	addhi	r4, r4, lr
	uxtb	r4, r4
	cmp	ip, r7
	strb	r4, [r8], #1
	udiv	r4, ip, r7
	add	r5, r5, #1
	bcc	.L89
	cmp	r5, #32
	bne	.L94
.L89:
	ldr	r4, [sp, #112]
	str	r4, [sp, #20]
	ldr	r4, [sp, #108]
	str	r6, [sp, #24]
	strd	r7, r4, [sp, #12]
	ldrb	r4, [sp, #100]	@ zero_extendqisi2
	strd	r5, r4, [sp, #4]
	add	r4, sp, #32
	str	r4, [sp]
	bl	_ntoa_format
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L94:
	mov	ip, r4
	b	.L92
	.size	_ntoa_long, .-_ntoa_long
	.global	__aeabi_uldivmod
	.section	.text._ntoa_long_long,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ntoa_long_long, %function
_ntoa_long_long:
	@ args = 36, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #84
	ldrd	r7, r6, [sp, #120]
	strd	r2, r3, [sp, #40]
	orrs	r3, r7, r6
	strd	r0, r1, [sp, #32]
	ldrd	r9, fp, [sp, #136]
	ldr	r4, [sp, #152]
	bne	.L97
	bic	r3, r4, #16
	tst	r4, #1024
	mov	r4, r3
	bne	.L102
.L97:
	tst	r4, #32
	ite	ne
	movne	r3, #65
	moveq	r3, #97
	add	r10, sp, #48
	movs	r5, #0
	sub	r8, r3, #10
.L101:
	mov	r1, r6
	mov	r2, r9
	mov	r3, fp
	mov	r0, r7
	bl	__aeabi_uldivmod
	uxtb	r2, r2
	cmp	r2, #9
	ite	ls
	addls	r2, r2, #48
	addhi	r2, r2, r8
	cmp	r7, r9
	uxtb	r2, r2
	sbcs	r6, r6, fp
	strb	r2, [r10], #1
	add	r5, r5, #1
	bcc	.L98
	cmp	r5, #32
	bne	.L103
.L98:
	ldr	r3, [sp, #148]
	str	r3, [sp, #20]
	ldr	r3, [sp, #144]
	str	r4, [sp, #24]
	strd	r9, r3, [sp, #12]
	ldrb	r3, [sp, #128]	@ zero_extendqisi2
	strd	r5, r3, [sp, #4]
	add	r3, sp, #48
	str	r3, [sp]
	ldrd	r0, r1, [sp, #32]
	ldrd	r2, r3, [sp, #40]
	bl	_ntoa_format
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L103:
	mov	r7, r0
	mov	r6, r1
	b	.L101
.L102:
	movs	r5, #0
	b	.L98
	.size	_ntoa_long_long, .-_ntoa_long_long
	.global	__aeabi_dcmpeq
	.global	__aeabi_dcmpgt
	.global	__aeabi_dcmplt
	.global	__aeabi_dsub
	.global	__aeabi_dmul
	.global	__aeabi_f2d
	.global	__aeabi_dadd
	.global	__aeabi_d2iz
	.global	__aeabi_ddiv
	.global	__aeabi_dcmpge
	.section	.text._etoa,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_etoa, %function
_etoa:
	@ args = 12, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #76
	mov	r7, r3
	ldrd	r5, r3, [sp, #120]
	str	r2, [sp, #44]
	str	r3, [sp, #56]
	vmov	r2, r3, d0
	strd	r0, r1, [sp, #36]
	mov	r0, r2
	mov	r1, r3
	vstr.64	d0, [sp, #24]
	ldr	r6, [sp, #128]
	bl	__aeabi_dcmpeq
	cbz	r0, .L106
	ldrd	r0, [sp, #24]
	ldr	r3, .L166+24
	mov	r2, #-1
	bl	__aeabi_dcmpgt
	cbnz	r0, .L106
	ldrd	r0, [sp, #24]
	mov	r2, #-1
	mvn	r3, #1048576
	bl	__aeabi_dcmplt
	cbz	r0, .L164
.L106:
	ldr	r3, [sp, #56]
	ldr	r0, [sp, #36]
	str	r6, [sp, #128]
	vldr.64	d0, [sp, #24]
	ldrd	r1, r2, [sp, #40]
	strd	r5, r3, [sp, #120]
	mov	r3, r7
	add	sp, sp, #76
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	_ftoa
.L164:
	ldrd	r0, [sp, #24]
	movs	r2, #0
	movs	r3, #0
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.L165
	ldrd	r10, r3, [sp, #24]
	add	fp, r3, #-2147483648
.L109:
	ands	r3, r6, #1024
	str	r3, [sp, #60]
	ubfx	r3, fp, #20, #11
	subw	r3, r3, #1023
	vmov	s15, r3	@ int
	ubfx	r2, fp, #0, #20
	vcvt.f32.s32	s15, s15
	vldr.32	s14, .L166+28
	vldr.32	s16, .L166+32
	ldr	r3, .L166+36
	orr	r1, r2, #1069547520
	mov	r0, r10
	mov	r2, #0
	orr	r1, r1, #3145728
	it	eq
	moveq	r5, #6
	vfma.f32	s16, s15, s14
	bl	__aeabi_dsub
	adr	r3, .L166
	ldrd	r2, [r3]
	bl	__aeabi_dmul
	mov	r8, r0
	vmov	r0, s16
	mov	r9, r1
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_dadd
	bl	__aeabi_d2iz
	vmov	s15, r0	@ int
	vcvt.f32.s32	s14, s15
	vldr.32	s15, .L166+40
	vmov.f32	s16, #5.0e-1
	vfma.f32	s16, s14, s15
	mov	r4, r0
	vldr.32	s15, .L166+44
	vcvt.s32.f32	s16, s16
	vcvt.f32.s32	s13, s16
	vnmul.f32	s15, s15, s13
	vldr.32	s13, .L166+48
	vfma.f32	s15, s14, s13
	vmov	r0, s15
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp, #48]
	bl	__aeabi_dmul
	ldrd	r2, [sp, #48]
	mov	r8, r0
	mov	r9, r1
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_dadd
	ldr	r3, .L166+52
	strd	r0, [sp, #64]
	movs	r2, #0
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ddiv
	ldr	r3, .L166+56
	movs	r2, #0
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ddiv
	ldr	r3, .L166+60
	movs	r2, #0
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ddiv
	ldrd	r2, [sp, #48]
	mov	r8, r0
	mov	r9, r1
	movs	r0, #0
	mov	r1, #1073741824
	bl	__aeabi_dsub
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, [sp, #64]
	bl	__aeabi_ddiv
	ldr	r3, .L166+64
	movs	r2, #0
	bl	__aeabi_dadd
	vmov	r3, s16	@ int
	addw	ip, r3, #1023
	movs	r2, #0
	lsl	r3, ip, #20
	bl	__aeabi_dmul
	mov	r2, r10
	mov	r3, fp
	mov	r8, r0
	mov	r9, r1
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	bne	.L112
	strd	r8, [sp, #48]
.L113:
	add	r3, r4, #99
	cmp	r3, #199
	ite	cc
	movcc	r8, #4
	movcs	r8, #5
	lsls	r1, r6, #20
	bpl	.L115
	adr	r3, .L166+8
	ldrd	r2, [r3]
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmpge
	cmp	r0, #0
	beq	.L116
	adr	r3, .L166+16
	ldrd	r2, [r3]
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.L116
	cmp	r5, r4
	it	gt
	subgt	r4, r5, r4
	mov	r8, #0
	ite	gt
	addgt	r5, r4, #-1
	movle	r5, #0
	orr	r6, r6, #1024
	mov	r4, r8
.L115:
	ldr	r3, [sp, #56]
	cmp	r8, r3
	ite	cc
	subcc	r9, r3, r8
	movcs	r9, #0
	ands	r3, r6, #2
	str	r3, [sp, #60]
	beq	.L121
	cmp	r8, #0
	it	ne
	movne	r9, #0
.L121:
	cbz	r4, .L122
	mov	r0, r10
	mov	r1, fp
	ldrd	r2, [sp, #48]
	bl	__aeabi_ddiv
	mov	r10, r0
	mov	fp, r1
.L122:
	ldrd	r0, [sp, #24]
	movs	r2, #0
	movs	r3, #0
	bl	__aeabi_dcmplt
	cbz	r0, .L123
	add	r3, fp, #-2147483648
	mov	fp, r3
.L123:
	bic	r3, r6, #2048
	strd	r9, r3, [sp, #4]
	ldrd	r1, r2, [sp, #40]
	vmov	d0, r10, fp
	ldr	r0, [sp, #36]
	str	r5, [sp]
	mov	r3, r7
	bl	_ftoa
	mov	r2, r0
	cmp	r8, #0
	beq	.L105
	tst	r6, #32
	add	r5, r0, #1
	ldr	r1, [sp, #40]
	ldr	r6, [sp, #36]
	ite	eq
	moveq	r0, #101
	movne	r0, #69
	mov	r3, r7
	blx	r6
	movs	r3, #5
	str	r3, [sp, #20]
	add	r3, r8, #-1
	str	r3, [sp, #16]
	movs	r2, #0
	movs	r3, #10
	cmp	r4, #0
	strd	r3, r2, [sp, #8]
	lsr	r3, r4, #31
	it	lt
	rsblt	r4, r4, #0
	str	r3, [sp, #4]
	mov	r2, r5
	mov	r3, r7
	ldrd	r0, r1, [sp, #36]
	str	r4, [sp]
	bl	_ntoa_long
	ldr	r3, [sp, #60]
	mov	r2, r0
	cbz	r3, .L105
	ldr	r3, [sp, #44]
	subs	r4, r0, r3
.L127:
	ldr	r3, [sp, #44]
	adds	r2, r3, r4
	ldr	r3, [sp, #56]
	cmp	r3, r4
	bhi	.L128
.L105:
	mov	r0, r2
	add	sp, sp, #76
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L165:
	ldrd	r10, [sp, #24]
	b	.L109
.L112:
	ldr	r3, .L166+56
	movs	r2, #0
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ddiv
	subs	r4, r4, #1
	strd	r0, [sp, #48]
	b	.L113
.L116:
	cmp	r5, #0
	beq	.L115
	ldr	r3, [sp, #60]
	cmp	r3, #0
	beq	.L115
	subs	r5, r5, #1
	b	.L115
.L128:
	ldr	r1, [sp, #40]
	ldr	r5, [sp, #36]
	mov	r3, r7
	movs	r0, #32
	blx	r5
	adds	r4, r4, #1
	b	.L127
.L167:
	.align	3
.L166:
	.word	1610612736
	.word	1070761895
	.word	-536870912
	.word	1058682594
	.word	0
	.word	1093567616
	.word	2146435071
	.word	1050288283
	.word	1043616068
	.word	1073217536
	.word	1079286392
	.word	1060205080
	.word	1075010958
	.word	1076625408
	.word	1076101120
	.word	1075314688
	.word	1072693248
	.size	_etoa, .-_etoa
	.section	.rodata._ftoa.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"fni+\000"
.LC1:
	.ascii	"fni\000"
.LC2:
	.ascii	"nan\000"
.LC3:
	.ascii	"fni-\000"
	.global	__aeabi_i2d
	.global	__aeabi_d2uiz
	.global	__aeabi_ui2d
	.global	__aeabi_dcmple
	.section	.text._ftoa,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ftoa, %function
_ftoa:
	@ args = 12, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vmov	r10, fp, d0
	sub	sp, sp, #92
	strd	r0, r1, [sp, #20]
	strd	r2, r3, [sp, #28]
	mov	r0, r10
	mov	r2, r10
	mov	r3, fp
	mov	r1, fp
	ldrd	r5, r7, [sp, #128]
	ldr	r6, [sp, #136]
	bl	__aeabi_dcmpeq
	cbnz	r0, .L257
	movs	r3, #3
	strd	r7, r6, [sp, #8]
	str	r3, [sp, #4]
	ldr	r3, .L266+16
.L265:
	str	r3, [sp]
	ldrd	r0, r1, [sp, #20]
	ldrd	r2, r3, [sp, #28]
	bl	_out_rev
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L257:
	mov	r2, #-1
	mvn	r3, #1048576
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmplt
	cbz	r0, .L258
	movs	r3, #4
	str	r3, [sp, #4]
	strd	r7, r6, [sp, #8]
	ldr	r3, .L266+20
	b	.L265
.L258:
	ldr	r3, .L266+24
	mov	r2, #-1
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmpgt
	cbz	r0, .L259
	ldr	r2, .L266+28
	and	r3, r6, #4
	cmp	r3, #0
	it	eq
	moveq	r2, #3
	ldr	r3, .L266+32
	itt	ne
	movne	r3, r2
	movne	r2, #4
	strd	r7, r6, [sp, #8]
	str	r2, [sp, #4]
	b	.L265
.L259:
	adr	r3, .L266
	ldrd	r2, [r3]
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmpgt
	cbnz	r0, .L177
	adr	r3, .L266+8
	ldrd	r2, [r3]
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmplt
	cbz	r0, .L260
.L177:
	ldrd	r2, r3, [sp, #28]
	ldrd	r0, r1, [sp, #20]
	vmov	d0, r10, fp
	strd	r7, r6, [sp, #132]
	str	r5, [sp, #128]
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	_etoa
.L260:
	movs	r2, #0
	movs	r3, #0
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.L261
	mov	r3, fp
	mov	r2, r10
	movs	r0, #0
	movs	r1, #0
	bl	__aeabi_dsub
	movs	r3, #1
	mov	r10, r0
	mov	fp, r1
	str	r3, [sp, #36]
.L180:
	ands	r4, r6, #1024
	beq	.L213
	cmp	r5, #9
	bls	.L214
	add	r3, sp, #56
	sub	r2, r5, #9
	movs	r4, #0
	movs	r1, #48
.L183:
	adds	r4, r4, #1
	cmp	r4, #32
	strb	r1, [r3], #1
	sub	r9, r5, r4
	beq	.L182
	cmp	r4, r2
	bne	.L183
.L182:
	mov	r1, fp
	mov	r0, r10
	bl	__aeabi_d2iz
	ldr	r3, .L266+36
	add	r3, r3, r9, lsl #3
	vldr.64	d7, [r3]
	mov	r5, r0
	vstr.64	d7, [sp, #40]
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dsub
	ldrd	r2, [sp, #40]
	bl	__aeabi_dmul
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp, #48]
	bl	__aeabi_d2uiz
	mov	r8, r0
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, [sp, #48]
	bl	__aeabi_dsub
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp, #48]
	ldr	r3, .L266+40
	movs	r2, #0
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	beq	.L262
	add	r8, r8, #1
	mov	r0, r8
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, [sp, #40]
	bl	__aeabi_dcmple
	cbz	r0, .L186
	adds	r5, r5, #1
	mov	r8, #0
.L186:
	cmp	r9, #0
	bne	.L189
	mov	r0, r5
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r10
	mov	r1, fp
	bl	__aeabi_dsub
	ldr	r3, .L266+40
	movs	r2, #0
	mov	r8, r0
	mov	r9, r1
	bl	__aeabi_dcmplt
	cbz	r0, .L190
	ldr	r3, .L266+40
	movs	r2, #0
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_dcmpgt
	cbz	r0, .L192
.L190:
	lsls	r0, r5, #31
	bpl	.L192
	adds	r5, r5, #1
.L192:
	add	r3, sp, #56
	adds	r2, r3, r4
	movs	r1, #10
.L201:
	cmp	r4, #32
	beq	.L200
	sdiv	r0, r5, r1
	mls	r5, r1, r0, r5
	adds	r5, r5, #48
	strb	r5, [r2], #1
	adds	r4, r4, #1
	mov	r5, r0
	cmp	r0, #0
	bne	.L201
.L200:
	and	r2, r6, #3
	cmp	r2, #1
	bne	.L203
	cmp	r7, #0
	beq	.L203
	ldr	r2, [sp, #36]
	cbnz	r2, .L204
	tst	r6, #12
	beq	.L205
.L204:
	subs	r7, r7, #1
.L205:
	movs	r2, #48
	b	.L206
.L261:
	str	r0, [sp, #36]
	b	.L180
.L213:
	mov	r9, #6
	b	.L182
.L214:
	mov	r9, r5
	movs	r4, #0
	b	.L182
.L262:
	ldrd	r0, [sp, #48]
	ldr	r3, .L266+40
	movs	r2, #0
	bl	__aeabi_dcmplt
	cmp	r0, #0
	bne	.L186
	cmp	r8, #0
	beq	.L188
	tst	r8, #1
	beq	.L186
.L188:
	add	r8, r8, #1
	b	.L186
.L189:
	add	r3, sp, #56
	add	r3, r3, r4
	movs	r1, #10
.L194:
	cmp	r4, #32
	beq	.L197
	udiv	r0, r8, r1
	mls	r2, r1, r0, r8
	adds	r2, r2, #48
	cmp	r8, #9
	strb	r2, [r3], #1
	add	r9, r9, #-1
	add	r4, r4, #1
	bhi	.L215
.L197:
	add	r9, r9, r4
	add	r2, sp, #56
	movs	r1, #48
.L195:
	cmp	r4, #32
	beq	.L192
	cmp	r9, r4
	add	r3, r4, #1
	bne	.L198
	mov	r4, r3
	add	r3, r9, #88
	add	r9, sp, r3
	movs	r3, #46
	strb	r3, [r9, #-32]
	b	.L192
.L215:
	mov	r8, r0
	b	.L194
.L198:
	strb	r1, [r4, r2]
	mov	r4, r3
	b	.L195
.L207:
	strb	r2, [r3, r4]
	adds	r4, r4, #1
.L206:
	cmp	r7, r4
	bls	.L203
	cmp	r4, #32
	bne	.L207
.L208:
	strd	r7, r6, [sp, #8]
	str	r4, [sp, #4]
	b	.L265
.L203:
	cmp	r4, #32
	beq	.L208
	ldr	r2, [sp, #36]
	cbz	r2, .L209
	add	r2, r4, #88
	add	r2, sp, r2
	movs	r1, #45
.L264:
	strb	r1, [r2, #-32]
	adds	r4, r4, #1
	b	.L208
.L209:
	lsls	r1, r6, #29
	bpl	.L210
	add	r2, r4, #88
	add	r2, sp, r2
	movs	r1, #43
	b	.L264
.L210:
	lsls	r2, r6, #28
	bpl	.L208
	add	r2, r4, #88
	add	r2, sp, r2
	movs	r1, #32
	b	.L264
.L267:
	.align	3
.L266:
	.word	0
	.word	1104006501
	.word	0
	.word	-1043477147
	.word	.LC2
	.word	.LC3
	.word	2146435071
	.word	.LC0
	.word	.LC1
	.word	pow10.0
	.word	1071644672
	.size	_ftoa, .-_ftoa
	.section	.text._out_char,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_out_char, %function
_out_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L268
	b	_putchar
.L268:
	bx	lr
	.size	_out_char, .-_out_char
	.section	.text._out_fct,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_out_fct, %function
_out_fct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L270
	ldrd	r3, r1, [r1]
	bx	r3	@ indirect register sibling call
.L270:
	bx	lr
	.size	_out_fct, .-_out_fct
	.section	.text._vsnprintf,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_vsnprintf, %function
_vsnprintf:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	mov	fp, r3
	subs	r3, r1, #0
	str	r3, [sp, #40]
	ldr	r3, .L426
	ldr	r6, [sp, #104]
	mov	r8, r2
	ite	ne
	movne	r9, r0
	moveq	r9, r3
	movs	r4, #0
.L367:
	ldrb	r0, [fp]	@ zero_extendqisi2
	cbnz	r0, .L368
	cmp	r4, r8
	ldr	r1, [sp, #40]
	ite	cs
	addcs	r2, r8, #-1
	movcc	r2, r4
	mov	r3, r8
	movs	r0, #0
	blx	r9
	mov	r0, r4
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L368:
	cmp	r0, #37
	add	fp, fp, #1
	beq	.L370
.L306:
	mov	r2, r4
	ldr	r1, [sp, #40]
	adds	r5, r4, #1
	mov	r3, r8
	blx	r9
	mov	r4, r5
	b	.L367
.L370:
	movs	r3, #0
	b	.L274
.L277:
	cmp	r2, #45
	beq	.L282
	cmp	r2, #48
	beq	.L283
	subs	r2, r2, #48
	cmp	r2, #9
	mov	r7, #0
	bhi	.L281
	movs	r5, #10
	b	.L284
.L283:
	orr	r3, r3, #1
.L285:
	mov	fp, r1
.L274:
	mov	r1, fp
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cmp	r2, #43
	beq	.L276
	bhi	.L277
	cmp	r2, #32
	beq	.L278
	cmp	r2, #35
	beq	.L279
	cmp	r2, #42
	beq	.L280
	movs	r7, #0
.L281:
	ldrb	r2, [fp]	@ zero_extendqisi2
	cmp	r2, #46
	bne	.L372
	ldrb	r1, [fp, #1]	@ zero_extendqisi2
	sub	r0, r1, #48
	cmp	r0, #9
	add	r2, fp, #1
	orr	r3, r3, #1024
	bhi	.L408
	movs	r5, #0
	mov	ip, #10
	b	.L290
.L282:
	orr	r3, r3, #2
	b	.L285
.L276:
	orr	r3, r3, #4
	b	.L285
.L278:
	orr	r3, r3, #8
	b	.L285
.L279:
	orr	r3, r3, #16
	b	.L285
.L286:
	mla	r2, r5, r7, r2
	sub	r7, r2, #48
	mov	fp, r1
.L284:
	mov	r1, fp
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	sub	r0, r2, #48
	cmp	r0, #9
	bls	.L286
	b	.L281
.L280:
	ldr	r7, [r6], #4
	cmp	r7, #0
	itt	lt
	orrlt	r3, r3, #2
	rsblt	r7, r7, #0
	mov	fp, r1
	b	.L281
.L292:
	mla	r1, ip, r5, r1
	sub	r5, r1, #48
	mov	r2, r0
.L290:
	mov	r0, r2
	ldrb	r1, [r0], #1	@ zero_extendqisi2
	sub	lr, r1, #48
	cmp	lr, #9
	bls	.L292
.L289:
	mov	r1, r2
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	cmp	r0, #108
	beq	.L293
	bhi	.L294
	cmp	r0, #104
	beq	.L295
	cmp	r0, #106
	beq	.L296
.L417:
	mov	r1, r2
.L297:
	mov	fp, r1
	ldrb	r0, [fp], #1	@ zero_extendqisi2
	cmp	r0, #103
	bhi	.L301
	cmp	r0, #87
	bhi	.L302
	cmp	r0, #69
	beq	.L303
	bls	.L306
	cmp	r0, #70
	beq	.L317
	cmp	r0, #71
	bne	.L306
	orr	r3, r3, #2048
.L303:
	orr	r3, r3, #32
	b	.L346
.L408:
	cmp	r1, #42
	bne	.L374
	ldr	r5, [r6], #4
	add	r2, fp, #2
	bic	r5, r5, r5, asr #31
	b	.L289
.L372:
	mov	r2, fp
.L374:
	movs	r5, #0
	b	.L289
.L294:
	cmp	r0, #116
	beq	.L298
	cmp	r0, #122
	bne	.L417
.L298:
	orr	r3, r3, #256
	b	.L297
.L293:
	ldrb	r0, [r2, #1]	@ zero_extendqisi2
	cmp	r0, #108
	bne	.L298
	orr	r3, r3, #768
.L416:
	adds	r1, r2, #2
	b	.L297
.L295:
	ldrb	r0, [r2, #1]	@ zero_extendqisi2
	cmp	r0, #104
	beq	.L300
	orr	r3, r3, #128
	b	.L297
.L300:
	orr	r3, r3, #192
	b	.L416
.L296:
	orr	r3, r3, #512
	b	.L297
.L307:
	cmp	r2, #10
	beq	.L310
	cmp	r2, #7
	bne	.L306
	orr	r3, r3, #33
	str	r3, [sp, #20]
	movs	r3, #8
	strd	r5, r3, [sp, #12]
	movs	r3, #16
	strd	r1, r3, [sp, #4]
	ldr	r3, [r6], #4
	str	r3, [sp]
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long
	b	.L422
.L302:
	sub	r2, r0, #88
	cmp	r2, #15
	bhi	.L306
	adr	r1, .L313
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L313:
	.word	.L315+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L306+1
	.word	.L315+1
	.word	.L316+1
	.word	.L315+1
	.word	.L312+1
	.word	.L314+1
	.word	.L312+1
	.p2align 1
.L301:
	sub	r2, r0, #105
	uxtb	r2, r2
	cmp	r2, #15
	bhi	.L306
	movs	r1, #1
	lsls	r1, r1, r2
	movw	ip, #36929
	ands	r1, r1, ip
	beq	.L307
	cmp	r0, #120
	and	r1, r3, #1024
	bne	.L409
	cmp	r1, #0
	beq	.L322
	bic	r2, r3, #13
.L418:
	movs	r3, #16
	b	.L323
.L315:
	cmp	r0, #98
	and	r2, r3, #1024
	bne	.L411
	cbnz	r2, .L327
	bic	r2, r3, #12
.L419:
	movs	r3, #2
.L323:
	ands	r1, r2, #512
	beq	.L340
	strd	r7, r2, [sp, #28]
	movs	r2, #0
	strd	r3, r2, [sp, #16]
	add	r10, r6, #7
	bic	r10, r10, #7
	str	r5, [sp, #24]
	str	r2, [sp, #8]
	ldrd	r2, [r10], #8
	strd	r2, [sp]
	b	.L425
.L409:
	cmp	r0, #111
	bne	.L324
	bic	r2, r3, #12
	cbz	r1, .L375
	bic	r2, r3, #13
.L375:
	movs	r3, #8
	b	.L323
.L411:
	cmp	r0, #88
	bne	.L412
	cmp	r2, #0
	bne	.L332
	bic	r2, r3, #12
.L423:
	orr	r2, r2, #32
	b	.L418
.L327:
	bic	r2, r3, #13
	b	.L419
.L324:
	cmp	r0, #105
	bic	r2, r3, #16
	beq	.L413
	bic	r2, r3, #28
	cbz	r1, .L376
	bic	r2, r3, #29
.L376:
	movs	r3, #10
	b	.L323
.L427:
	.align	2
.L426:
	.word	_out_null
.L412:
	cbnz	r2, .L330
	bic	r2, r3, #16
.L331:
	lsls	r3, r2, #22
	bpl	.L333
	adds	r6, r6, #7
	bic	r6, r6, #7
	mov	r10, r6
	ldr	r1, [r6, #4]
	ldr	r3, [r10], #8
	str	r5, [sp, #24]
	strd	r7, r2, [sp, #28]
	movs	r6, #10
	lsrs	r2, r1, #31
	movs	r7, #0
	cmp	r1, #0
	strd	r6, [sp, #16]
	str	r2, [sp, #8]
	bge	.L334
	negs	r3, r3
	sbc	r1, r1, r1, lsl #1
.L334:
	strd	r3, r1, [sp]
.L425:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long_long
.L420:
	mov	r4, r0
	mov	r6, r10
	b	.L367
.L332:
	bic	r2, r3, #13
	b	.L423
.L413:
	cmp	r1, #0
	beq	.L331
.L330:
	bic	r2, r3, #17
	b	.L331
.L333:
	lsls	r0, r2, #23
	add	r10, r6, #4
	bpl	.L336
.L339:
	ldr	r3, [r6]
	b	.L338
.L336:
	lsls	r1, r2, #25
	bpl	.L337
	ldrb	r3, [r6]	@ zero_extendqisi2
.L338:
	str	r5, [sp, #12]
	strd	r7, r2, [sp, #16]
	movs	r2, #10
	str	r2, [sp, #8]
	cmp	r3, #0
	lsr	r2, r3, #31
	str	r2, [sp, #4]
	it	lt
	rsblt	r3, r3, #0
.L424:
	str	r3, [sp]
.L421:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long
	b	.L420
.L337:
	lsls	r3, r2, #24
	bpl	.L339
	ldrsh	r3, [r6]
	b	.L338
.L322:
	bic	r2, r3, #12
	b	.L418
.L340:
	lsls	r0, r2, #23
	add	r10, r6, #4
	bpl	.L341
	strd	r7, r2, [sp, #16]
	strd	r3, r5, [sp, #8]
	str	r1, [sp, #4]
	ldr	r3, [r6]
	b	.L424
.L341:
	lsls	r1, r2, #25
	bpl	.L342
	ldrb	r1, [r6]	@ zero_extendqisi2
.L343:
	strd	r3, r5, [sp, #8]
	movs	r3, #0
	strd	r7, r2, [sp, #16]
	strd	r1, r3, [sp]
	b	.L421
.L342:
	ldr	r1, [r6]
	tst	r2, #128
	it	ne
	uxthne	r1, r1
	b	.L343
.L317:
	orr	r3, r3, #32
.L314:
	strd	r7, r3, [sp, #4]
	adds	r6, r6, #7
	bic	r6, r6, #7
	str	r5, [sp]
	vldmia.64	r6!, {d0}
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ftoa
.L422:
	mov	r4, r0
	b	.L367
.L312:
	cmp	r0, #103
	bne	.L346
	orr	r3, r3, #2048
.L346:
	strd	r7, r3, [sp, #4]
	adds	r6, r6, #7
	bic	r6, r6, #7
	str	r5, [sp]
	vldmia.64	r6!, {d0}
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_etoa
	b	.L422
.L316:
	ands	r5, r3, #2
	beq	.L377
	mov	r10, #1
.L348:
	adds	r3, r4, #1
	str	r3, [sp, #44]
	ldr	r1, [sp, #40]
	ldrb	r0, [r6], #4	@ zero_extendqisi2
	mov	r3, r8
	mov	r2, r4
	blx	r9
	cbz	r5, .L351
	ldr	r2, [sp, #44]
	mov	r4, r10
	b	.L350
.L349:
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
.L347:
	add	r2, r10, r4
	add	r10, r10, #1
	cmp	r7, r10
	bhi	.L349
	cmp	r7, #0
	add	r3, r7, #-1
	it	eq
	moveq	r3, #0
	add	r10, r7, #1
	add	r4, r4, r3
	it	eq
	moveq	r10, #2
	b	.L348
.L377:
	mov	r10, r5
	b	.L347
.L352:
	adds	r5, r2, #1
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	adds	r4, r4, #1
	mov	r2, r5
.L350:
	cmp	r4, r7
	bcc	.L352
	ldr	r2, [sp, #44]
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r2, r2, r3
	str	r2, [sp, #44]
.L351:
	ldr	r4, [sp, #44]
	b	.L367
.L310:
	mov	r2, r6
	cmp	r5, #0
	ldr	r6, [r2], #4
	str	r2, [sp, #44]
	ite	ne
	movne	r1, r5
	moveq	r1, #-1
	add	r1, r1, r6
	mov	r2, r6
.L354:
	ldrb	r0, [r2]	@ zero_extendqisi2
	cbz	r0, .L355
	cmp	r2, r1
	bne	.L356
.L355:
	sub	r10, r2, r6
	ands	r2, r3, #1024
	str	r2, [sp, #48]
	beq	.L357
	cmp	r10, r5
	it	cs
	movcs	r10, r5
.L357:
	ands	r3, r3, #2
	str	r3, [sp, #52]
	bne	.L359
	sub	r3, r10, r4
	mov	r2, r4
	str	r3, [sp, #60]
	b	.L358
.L356:
	adds	r2, r2, #1
	b	.L354
.L360:
	adds	r3, r2, #1
	str	r3, [sp, #56]
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	ldr	r2, [sp, #56]
.L358:
	ldr	r3, [sp, #60]
	adds	r3, r2, r3
	cmp	r7, r3
	bhi	.L360
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r2, r10, #1
	add	r4, r4, r3
	add	r10, r3, r2
.L359:
	subs	r3, r4, r6
	str	r3, [sp, #56]
	b	.L361
.L381:
	mov	r5, r3
.L363:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	blx	r9
.L361:
	ldr	r3, [sp, #56]
	adds	r4, r6, r3
	ldrb	r0, [r6], #1	@ zero_extendqisi2
	cbz	r0, .L362
	ldr	r3, [sp, #48]
	cmp	r3, #0
	beq	.L363
	subs	r3, r5, #1
	cmp	r5, #0
	bne	.L381
.L362:
	ldr	r3, [sp, #52]
	cbz	r3, .L365
	mov	r2, r4
	sub	r5, r10, r4
	b	.L364
.L366:
	adds	r6, r2, #1
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	mov	r2, r6
.L364:
	adds	r3, r2, r5
	cmp	r7, r3
	bhi	.L366
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r4, r4, r3
.L365:
	ldr	r6, [sp, #44]
	b	.L367
	.size	_vsnprintf, .-_vsnprintf
	.section	.text.printf_,"ax",%progbits
	.align	1
	.global	printf_
	.syntax unified
	.thumb
	.thumb_func
	.type	printf_, %function
printf_:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, r3, r4, lr}
	add	r2, sp, #24
	add	r1, sp, #8
	ldr	r3, [r2], #4
	str	r2, [sp, #12]
	str	r2, [sp]
	ldr	r0, .L429
	mov	r2, #-1
	bl	_vsnprintf
	add	sp, sp, #20
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #16
	bx	lr
.L430:
	.align	2
.L429:
	.word	_out_char
	.size	printf_, .-printf_
	.section	.text.sprintf_,"ax",%progbits
	.align	1
	.global	sprintf_
	.syntax unified
	.thumb
	.thumb_func
	.type	sprintf_, %function
sprintf_:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, r2, r3, lr}
	add	r2, sp, #20
	mov	r1, r0
	ldr	r3, [r2], #4
	str	r2, [sp, #12]
	str	r2, [sp]
	ldr	r0, .L432
	mov	r2, #-1
	bl	_vsnprintf
	add	sp, sp, #16
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
.L433:
	.align	2
.L432:
	.word	_out_buffer
	.size	sprintf_, .-sprintf_
	.section	.text.snprintf_,"ax",%progbits
	.align	1
	.global	snprintf_
	.syntax unified
	.thumb
	.thumb_func
	.type	snprintf_, %function
snprintf_:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, r3, r4, lr}
	add	r4, sp, #24
	mov	r2, r1
	ldr	r3, [r4], #4
	str	r4, [sp]
	mov	r1, r0
	ldr	r0, .L435
	str	r4, [sp, #12]
	bl	_vsnprintf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	add	sp, sp, #8
	bx	lr
.L436:
	.align	2
.L435:
	.word	_out_buffer
	.size	snprintf_, .-snprintf_
	.section	.text.vprintf_,"ax",%progbits
	.align	1
	.global	vprintf_
	.syntax unified
	.thumb
	.thumb_func
	.type	vprintf_, %function
vprintf_:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, r0
	str	r1, [sp]
	mov	r2, #-1
	add	r1, sp, #12
	ldr	r0, .L438
	bl	_vsnprintf
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L439:
	.align	2
.L438:
	.word	_out_char
	.size	vprintf_, .-vprintf_
	.section	.text.vsnprintf_,"ax",%progbits
	.align	1
	.global	vsnprintf_
	.syntax unified
	.thumb
	.thumb_func
	.type	vsnprintf_, %function
vsnprintf_:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	str	r3, [sp]
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, .L441
	bl	_vsnprintf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L442:
	.align	2
.L441:
	.word	_out_buffer
	.size	vsnprintf_, .-vsnprintf_
	.section	.text.fctprintf,"ax",%progbits
	.align	1
	.global	fctprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	fctprintf, %function
fctprintf:
	@ args = 4, pretend = 8, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r2, sp, #32
	str	r1, [sp, #20]
	ldr	r3, [r2], #4
	str	r2, [sp]
	strd	r2, r0, [sp, #12]
	add	r1, sp, #16
	mov	r2, #-1
	ldr	r0, .L444
	bl	_vsnprintf
	add	sp, sp, #28
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
.L445:
	.align	2
.L444:
	.word	_out_fct
	.size	fctprintf, .-fctprintf
	.section	.rodata.pow10.0,"a"
	.align	3
	.type	pow10.0, %object
	.size	pow10.0, 80
pow10.0:
	.word	0
	.word	1072693248
	.word	0
	.word	1076101120
	.word	0
	.word	1079574528
	.word	0
	.word	1083129856
	.word	0
	.word	1086556160
	.word	0
	.word	1090021888
	.word	0
	.word	1093567616
	.word	0
	.word	1097011920
	.word	0
	.word	1100470148
	.word	0
	.word	1104006501
